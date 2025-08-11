/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*-------------------------------------------------------------------------------
 * Company           :  TUD                      
 * Author            :  andreas.dixius            
 * E-Mail            :  andreas.dixius@tu-dresden.de
 *                              
 * Filename          :  apb_dma_ctrl.v                
 * Project Name      :  S4E
 * Subproject Name   :  PE sub system
 * Description       :  generates uni directional dma transactions over APB.
 *                      
 *						
 *
 * Create Date       :  Thu März 09 16:27:00 2022 
 * Last Change       :  $Date$
 * by                :  $Author$      or$                       
 *-------------------------------------------------------------------------------
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_dma_ctrl (
        clk_i,
        reset_n_i,
        apb_src_sel_o,
        apb_src_enable_o,
        apb_src_addr_o,
        apb_src_write_o,
        apb_src_strb_o,
        apb_src_wdata_o,
        apb_src_rdata_i,
        apb_src_ready_i,
        apb_src_slverr_i,
        apb_dst_sel_o,
        apb_dst_enable_o,
        apb_dst_addr_o,
        apb_dst_write_o,
        apb_dst_strb_o,
        apb_dst_wdata_o,
        apb_dst_rdata_i,
        apb_dst_ready_i,
        apb_dst_slverr_i,
        dma_enable_i,
        dma_start_i,
        dma_busy_o,
        src_word_base_i,
        src_word_end_i,
        src_word_idx_i,
        src_increment_i,
        dst_word_base_i,
        dst_word_end_i,
        dst_word_idx_i,
        dst_increment_i,
        req_word_size_i,
        dma_done_irq_o,
        dma_done_irq_ack_i,
        dma_done_irq_ack_rf_i
    );

    /* icglue keep begin preparameters *//* icglue keep end */    /* icglue keep begin parameters *//* icglue keep end */

    input         clk_i;
    input         reset_n_i;
    output        apb_src_sel_o;
    output        apb_src_enable_o;
    output [31:0] apb_src_addr_o;
    output        apb_src_write_o;
    output  [3:0] apb_src_strb_o;
    output [31:0] apb_src_wdata_o;
    input  [31:0] apb_src_rdata_i;
    input         apb_src_ready_i;
    input         apb_src_slverr_i;
    output        apb_dst_sel_o;
    output        apb_dst_enable_o;
    output [31:0] apb_dst_addr_o;
    output        apb_dst_write_o;
    output  [3:0] apb_dst_strb_o;
    output [31:0] apb_dst_wdata_o;
    input  [31:0] apb_dst_rdata_i;
    input         apb_dst_ready_i;
    input         apb_dst_slverr_i;
    input         dma_enable_i;
    input         dma_start_i;
    output        dma_busy_o;
    input  [29:0] src_word_base_i;
    input  [15:0] src_word_end_i;
    input  [15:0] src_word_idx_i;
    input   [1:0] src_increment_i;
    input  [29:0] dst_word_base_i;
    input  [15:0] dst_word_end_i;
    input  [15:0] dst_word_idx_i;
    input   [1:0] dst_increment_i;
    input  [15:0] req_word_size_i;
    output        dma_done_irq_o;
    input         dma_done_irq_ack_i;
    input         dma_done_irq_ack_rf_i;
    /* icglue keep begin declarations */
    /* Boundary */
    localparam BOUNDARY = 16;

    /* FSM */
    localparam SR_IDLE   = 2'h0;
    localparam SR_INIT   = 2'h2;
    localparam SR_ACCESS = 2'h3;
    localparam SR_STALL  = 2'h1;

    localparam SW_IDLE   = 2'h0;
    localparam SW_WAIT   = 2'h1;
    localparam SW_INIT   = 2'h2;
    localparam SW_ACCESS = 2'h3;

    reg [1:0] state_rd;
    reg [1:0] state_rd_next;

    reg [1:0] state_wr;
    reg [1:0] state_wr_next;

    reg irq;

    /* transfer index + data */
    reg  [BOUNDARY-1:0] idx_src;
    reg  [BOUNDARY-1:0] idx_dst;
    reg  [BOUNDARY-1:0] idx_src_inc;
    reg  [BOUNDARY-1:0] idx_dst_inc;

    reg  [BOUNDARY-1:0] idx_src_calc_base;
    reg  [BOUNDARY-1:0] idx_dst_calc_base;
    reg  [BOUNDARY-1:0] idx_src_next_calc;
    reg  [BOUNDARY-1:0] idx_dst_next_calc;
    reg  [BOUNDARY-1:0] idx_src_next;
    reg  [BOUNDARY-1:0] idx_dst_next;

    wire [BOUNDARY-1:0] idx_src_base;
    wire [BOUNDARY-1:0] idx_dst_base;
    wire [BOUNDARY-1:0] idx_src_end;
    wire [BOUNDARY-1:0] idx_dst_end;

    reg  [BOUNDARY-1:0] idx_req;
    reg  [BOUNDARY-1:0] idx_req_dec;
    reg  [BOUNDARY-1:0] idx_req_base;

    reg          [31:0] transfer_data;
    reg          [31:0] transfer_data_buf;

    /* actions */
    reg do_idx_setup;
    reg do_widx_next;
    reg do_ridx_next;

    reg do_data_wr_buf;
    reg do_data_wr_fwd;
    reg do_data_wr;

    reg do_irq;
    reg do_irq_reset;

    reg is_last_idx;
    /* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code */
    /* FSMs */
    always @(posedge clk_i or negedge reset_n_i) begin
        if (reset_n_i == 1'b0) begin
            state_rd <= SR_IDLE;
            state_wr <= SW_IDLE;
        end else begin
            if (dma_enable_i) begin
                state_rd <= state_rd_next;
                state_wr <= state_wr_next;
            end else begin
                state_rd <= SR_IDLE;
                state_wr <= SW_IDLE;
            end
        end
    end

    always @(*) begin
        state_rd_next = state_rd;
        state_wr_next = state_wr;

        do_idx_setup   = 1'b0;
        do_ridx_next   = 1'b0;
        do_widx_next   = 1'b0;

        do_data_wr     = 1'b0;
        do_data_wr_buf = 1'b0;
        do_data_wr_fwd = 1'b0;

        do_irq         = 1'b0;
        do_irq_reset   = 1'b0;

        case (state_rd)
            SR_IDLE: begin
                if ((state_wr == SW_IDLE) && dma_start_i) begin
                    state_rd_next = SR_INIT;
                end
            end
            SR_INIT: begin
                state_rd_next = SR_ACCESS;
            end
            SR_ACCESS: begin
                if (apb_src_ready_i) begin
                    /* data transfer */
                    if ((state_wr == SW_INIT) || ((state_wr == SW_ACCESS) && !apb_dst_ready_i)) begin
                        /* stall */
                        state_rd_next  = SR_STALL;
                        do_data_wr_buf = 1'b1;
                    end else begin
                        do_data_wr = 1'b1;
                        if (is_last_idx) begin
                            state_rd_next = SR_IDLE;
                        end else begin
                            state_rd_next = SR_INIT;
                            do_ridx_next  = 1'b1;
                        end
                    end
                end
            end
            SR_STALL: begin
                do_data_wr_fwd = 1'b1;
                /* wr FSM can now only be in ACCESS state */
                if (apb_dst_ready_i) begin
                    do_data_wr = 1'b1;
                    if (is_last_idx) begin
                        state_rd_next = SR_IDLE;
                    end else begin
                        state_rd_next = SR_INIT;
                        do_ridx_next  = 1'b1;
                    end
                end
            end
        endcase

        case (state_wr)
            SW_IDLE: begin
                if (dma_start_i) begin
                    do_idx_setup = 1'b1;
                    do_irq_reset = 1'b1;

                    state_wr_next = SW_WAIT;
                end
            end
            SW_WAIT: begin
                if (do_data_wr) begin
                    state_wr_next = SW_INIT;
                end
            end
            SW_INIT: begin
                state_wr_next = SW_ACCESS;
            end
            SW_ACCESS: begin
                if (apb_dst_ready_i) begin
                    do_widx_next  = 1'b1;

                    if ((state_rd == SR_STALL) || ((state_rd == SR_ACCESS) && (apb_src_ready_i))) begin
                        state_wr_next = SW_INIT;
                    end else if (state_rd != SR_IDLE) begin
                        state_wr_next = SW_WAIT;
                    end else begin
                        state_wr_next = SW_IDLE;

                        do_irq = 1'b1;
                    end
                end
            end
        endcase

        if (! do_irq) begin
            if (dma_done_irq_ack_i || dma_done_irq_ack_rf_i) begin
                do_irq_reset = 1'b1;
            end
        end
    end

    assign dma_busy_o = (state_wr != SW_IDLE);


    /* data */
    always @(posedge clk_i) begin
        if (dma_enable_i) begin
            if (do_data_wr_buf) begin
                transfer_data_buf <= apb_src_rdata_i;
            end

            if (do_data_wr) begin
                if (do_data_wr_fwd) begin
                    transfer_data <= transfer_data_buf;
                end else begin
                    transfer_data <= apb_src_rdata_i;
                end
            end
        end
    end

    /* simple state depending outputs */
    assign apb_src_sel_o    = (state_rd == SR_INIT) || (state_rd == SR_ACCESS);
    assign apb_src_enable_o = (state_rd == SR_ACCESS);

    assign apb_dst_sel_o    = (state_wr == SW_INIT) || (state_wr == SW_ACCESS);
    assign apb_dst_enable_o = (state_wr == SW_ACCESS);

    /* fixed outputs: src always reads, dst always writes */
    assign apb_src_write_o  = 1'b0;
    assign apb_src_strb_o   = 4'h0;
    assign apb_src_wdata_o  = 32'h0;

    assign apb_dst_write_o  = 1'b1;
    assign apb_dst_strb_o   = 4'hf;
    assign apb_dst_wdata_o  = transfer_data;

    /* request count */
    always @(*) begin
        if (state_wr == SW_IDLE) begin
            idx_req_base = req_word_size_i;
        end else begin
            idx_req_base = idx_req;
        end

        idx_req_dec = idx_req_base - 14'h1;

        if (idx_req == 0) begin
            is_last_idx = 1'b1;
        end else begin
            is_last_idx = 1'b0;
        end
    end

    always @(posedge clk_i) begin
        if (dma_enable_i) begin
            if (do_idx_setup || do_ridx_next) begin
                idx_req <= idx_req_dec;
            end
        end
    end

    /* addresses / indices */
    assign idx_src_base = src_word_base_i[BOUNDARY-1:0];
    assign idx_dst_base = dst_word_base_i[BOUNDARY-1:0];
    assign idx_src_end  = src_word_end_i;
    assign idx_dst_end  = dst_word_end_i;

    always @(*) begin
        /* +/- 0/1: */
        if (state_wr == SW_IDLE) begin
            idx_src_inc = src_word_idx_i;
            idx_dst_inc = dst_word_idx_i;

            idx_src_calc_base = idx_src_base;
            idx_dst_calc_base = idx_dst_base;
        end else begin
            if (src_increment_i == 2'b01) begin
                idx_src_inc = 16'h1;
            end else if (src_increment_i == 2'b11) begin
                idx_src_inc = {BOUNDARY {1'b1}};
            end else begin
                idx_src_inc = {BOUNDARY {1'b0}};
            end

            if (dst_increment_i == 2'b01) begin
                idx_dst_inc = 16'h1;
            end else if (dst_increment_i == 2'b11) begin
                idx_dst_inc = {BOUNDARY {1'b1}};
            end else begin
                idx_dst_inc = {BOUNDARY {1'b0}};
            end

            idx_src_calc_base = idx_src;
            idx_dst_calc_base = idx_dst;
        end

        /* actual calculation */
        idx_src_next_calc = idx_src_calc_base + idx_src_inc;
        idx_dst_next_calc = idx_dst_calc_base + idx_dst_inc;

        if ((src_increment_i == 2'b01) && (idx_src == idx_src_end)) begin
            idx_src_next = idx_src_base;
        end else if ((src_increment_i == 2'b11) && (idx_src == idx_src_base)) begin
            idx_src_next = idx_src_end;
        end else begin
            idx_src_next = idx_src_next_calc;
        end
        if ((dst_increment_i == 2'b01) && (idx_dst == idx_dst_end)) begin
            idx_dst_next = idx_dst_base;
        end else if ((dst_increment_i == 2'b11) && (idx_dst == idx_dst_base)) begin
            idx_dst_next = idx_dst_end;
        end else begin
            idx_dst_next = idx_dst_next_calc;
        end
    end

    always @(posedge clk_i or negedge reset_n_i) begin
        if (reset_n_i == 1'b0) begin
        	idx_src <= 16'h0000;
        	idx_dst <= 16'h0000;
        end else if (dma_enable_i) begin
            if (do_idx_setup || do_ridx_next) begin
                idx_src <= idx_src_next;
            end
            if (do_idx_setup || do_widx_next) begin
                idx_dst <= idx_dst_next;
            end
        end
    end

    assign apb_src_addr_o = {src_word_base_i[29:BOUNDARY], idx_src, 2'h0};
    assign apb_dst_addr_o = {dst_word_base_i[29:BOUNDARY], idx_dst, 2'h0};


    /* interrupt */
    always @(posedge clk_i or negedge reset_n_i) begin
        if (reset_n_i == 1'b0) begin
            irq <= 1'b0;
        end else begin
            if (dma_enable_i) begin
                if (do_irq_reset) begin
                    irq <= 1'b0;
                end else if (do_irq) begin
                    irq <= 1'b1;
                end
            end else begin
                irq <= 1'b0;
            end
        end
    end

    assign dma_done_irq_o = irq;
    /* icglue keep end */

endmodule
