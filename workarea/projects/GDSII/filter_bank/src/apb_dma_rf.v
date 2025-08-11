/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*-------------------------------------------------------------------------------
 * Company           :  TUD                      
 * Author            :  andreas.dixius            
 * E-Mail            :  andreas.dixius@tu-dresden.de
 *                              
 * Filename          :  apb_dma_rf.v                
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
module apb_dma_rf (
        apb_clk_i,
        apb_resetn_i,
        apb_sel_i,
        apb_enable_i,
        apb_addr_i,
        apb_write_i,
        apb_strb_i,
        apb_wdata_i,
        apb_rdata_o,
        apb_ready_o,
        apb_slverr_o,
        apb_prot_en_i,
        apb_prot_i,
        dma_enable_o,
        dma_reverse_o,
        dma_start_o,
        dma_busy_i,
        src_word_base_o,
        src_word_end_o,
        src_word_idx_o,
        src_increment_o,
        dst_word_base_o,
        dst_word_end_o,
        dst_word_idx_o,
        dst_increment_o,
        req_word_size_o,
        dma_done_irq_ack_rf_o
    );

    /* icglue keep begin preparameters *//* icglue keep end */    /* icglue keep begin parameters *//* icglue keep end */

    input         apb_clk_i;
    input         apb_resetn_i;
    input         apb_sel_i;
    input         apb_enable_i;
    input   [4:0] apb_addr_i;
    input         apb_write_i;
    input   [3:0] apb_strb_i;
    input  [31:0] apb_wdata_i;
    output [31:0] apb_rdata_o;
    output        apb_ready_o;
    output        apb_slverr_o;
    input         apb_prot_en_i;
    input   [2:0] apb_prot_i;
    output        dma_enable_o;
    output        dma_reverse_o;
    output        dma_start_o;
    input         dma_busy_i;
    output [29:0] src_word_base_o;
    output [15:0] src_word_end_o;
    output [15:0] src_word_idx_o;
    output  [1:0] src_increment_o;
    output [29:0] dst_word_base_o;
    output [15:0] dst_word_end_o;
    output [15:0] dst_word_idx_o;
    output  [1:0] dst_increment_o;
    output [15:0] req_word_size_o;
    output        dma_done_irq_ack_rf_o;
    /* icglue keep begin declarations *//* icglue keep end */
    /*************************************************************************/
    /* Regfile ADDRESS definition                                            */
    /*************************************************************************/
    localparam RA_CONTROL   = 5'h00;
    localparam RA_SRC_ADDR  = 5'h04;
    localparam RA_DST_ADDR  = 5'h08;
    localparam RA_SRC_WRAP  = 5'h0C;
    localparam RA_DST_WRAP  = 5'h10;
    localparam RA_REQUEST   = 5'h14;
    localparam RA_INCREMENT = 5'h18;
    /* icglue keep begin regfile-apb_dma-addresses *//* icglue keep end */

    /*************************************************************************/
    /* regfile signal definition                                             */
    /*************************************************************************/
    reg   [31:0] apb_rf_r_data;
    reg          apb_ready;
    reg          apb_slverr;
    wire         rf_w_sel;
    wire         rf_r_sel;
    wire         rf_apb_prot_ok;
    reg          rf_write_permitted;
    reg          rf_next_write_permitted;
    reg          rf_read_permitted;
    reg          rf_next_read_permitted;

    assign rf_apb_prot_ok = apb_prot_i[0] | ~apb_prot_en_i;



    // regfile registers / wires
    wire  [31:0] val_control;
    reg          reg_control_en;
    reg          reg_control_reverse;
    reg          reg_control_start;
    reg          reg_control_irq_ack;

    wire  [31:0] val_src_addr;
    reg   [29:0] reg_src_addr_addr;

    wire  [31:0] val_dst_addr;
    reg   [29:0] reg_dst_addr_addr;

    wire  [31:0] val_src_wrap;
    reg   [15:0] reg_src_wrap_word_end;
    reg   [15:0] reg_src_wrap_word_idx;

    wire  [31:0] val_dst_wrap;
    reg   [15:0] reg_dst_wrap_word_end;
    reg   [15:0] reg_dst_wrap_word_idx;

    wire  [31:0] val_request;
    reg   [15:0] reg_request_word_size;

    wire  [31:0] val_increment;
    reg    [1:0] reg_increment_src;
    reg    [1:0] reg_increment_dst;

    /* icglue keep begin regfile-apb_dma-declaration *//* icglue keep end */


    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code *//* icglue keep end */




    /*************************************************************************/
    /* Regfile - registers (write-logic & read value assignmment)            */
    /*************************************************************************/

    assign rf_r_sel = ~apb_write_i & apb_sel_i;
    assign rf_w_sel =  apb_write_i & apb_sel_i;
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            rf_write_permitted <= 1'b0;
            rf_read_permitted  <= 1'b0;
        end else begin
            if (rf_r_sel == 1'b1) begin
                rf_read_permitted  <= rf_next_read_permitted;
            end
            if (rf_w_sel == 1'b1) begin
                rf_write_permitted <= rf_next_write_permitted;
            end
        end
    end

    // control @ 0x0000
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_control_en      <= 1'b0;
            reg_control_reverse <= 1'b0;
            reg_control_start   <= 1'b0;
            reg_control_irq_ack <= 1'b0;
        end else begin
            reg_control_start   <= 1'b0;
            reg_control_irq_ack <= 1'b0;
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CONTROL) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_control_en             <= apb_wdata_i[    0];
                        reg_control_reverse        <= apb_wdata_i[    1];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_control_start          <= apb_wdata_i[    8];
                        reg_control_irq_ack        <= apb_wdata_i[    9];
                    end
                end
            end
        end
    end
    assign dma_enable_o                 = reg_control_en;
    assign dma_reverse_o                = reg_control_reverse;
    assign dma_start_o                  = reg_control_start;
    assign dma_done_irq_ack_rf_o        = reg_control_irq_ack;

    assign val_control[    0] = reg_control_en;
    assign val_control[    1] = reg_control_reverse;
    assign val_control[ 7: 2] = 6'b0;
    assign val_control[    8] = reg_control_start;
    assign val_control[    9] = reg_control_irq_ack;
    assign val_control[15:10] = 6'b0;
    assign val_control[   16] = dma_busy_i;
    assign val_control[31:17] = 15'b0;

    // src_addr @ 0x0004
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_src_addr_addr <= 30'h0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_SRC_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_src_addr_addr[ 5: 0] <= apb_wdata_i[ 7: 2];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_src_addr_addr[13: 6] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_src_addr_addr[21:14] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_src_addr_addr[29:22] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign src_word_base_o        = reg_src_addr_addr;

    assign val_src_addr[ 1: 0] = 2'b0;
    assign val_src_addr[31: 2] = reg_src_addr_addr;

    // dst_addr @ 0x0008
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_dst_addr_addr <= 30'h0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_DST_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_dst_addr_addr[ 5: 0] <= apb_wdata_i[ 7: 2];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_dst_addr_addr[13: 6] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_dst_addr_addr[21:14] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_dst_addr_addr[29:22] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign dst_word_base_o        = reg_dst_addr_addr;

    assign val_dst_addr[ 1: 0] = 2'b0;
    assign val_dst_addr[31: 2] = reg_dst_addr_addr;

    // src_wrap @ 0x000C
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_src_wrap_word_end <= 16'hffff;
            reg_src_wrap_word_idx <= 16'h0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_SRC_WRAP) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_src_wrap_word_end[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_src_wrap_word_end[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_src_wrap_word_idx[ 7: 0] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_src_wrap_word_idx[15: 8] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign src_word_end_o        = reg_src_wrap_word_end;
    assign src_word_idx_o        = reg_src_wrap_word_idx;

    assign val_src_wrap[15: 0] = reg_src_wrap_word_end;
    assign val_src_wrap[31:16] = reg_src_wrap_word_idx;

    // dst_wrap @ 0x0010
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_dst_wrap_word_end <= 16'hffff;
            reg_dst_wrap_word_idx <= 16'h0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_DST_WRAP) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_dst_wrap_word_end[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_dst_wrap_word_end[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_dst_wrap_word_idx[ 7: 0] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_dst_wrap_word_idx[15: 8] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign dst_word_end_o        = reg_dst_wrap_word_end;
    assign dst_word_idx_o        = reg_dst_wrap_word_idx;

    assign val_dst_wrap[15: 0] = reg_dst_wrap_word_end;
    assign val_dst_wrap[31:16] = reg_dst_wrap_word_idx;

    // request @ 0x0014
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_request_word_size <= 16'h0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_REQUEST) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_request_word_size[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_request_word_size[15: 8] <= apb_wdata_i[15: 8];
                    end
                end
            end
        end
    end
    assign req_word_size_o        = reg_request_word_size;

    assign val_request[15: 0] = reg_request_word_size;
    assign val_request[31:16] = 16'b0;

    // increment @ 0x0018
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_increment_src <= 2'h1;
            reg_increment_dst <= 2'h1;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_INCREMENT) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_increment_src[ 1: 0] <= apb_wdata_i[ 1: 0];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_increment_dst[ 1: 0] <= apb_wdata_i[17:16];
                    end
                end
            end
        end
    end
    assign src_increment_o        = reg_increment_src;
    assign dst_increment_o        = reg_increment_dst;

    assign val_increment[ 1: 0] = reg_increment_src;
    assign val_increment[15: 2] = 14'b0;
    assign val_increment[17:16] = reg_increment_dst;
    assign val_increment[31:18] = 14'b0;

    /*************************************************************************/
    /* apb ready/error generate                                              */
    /*************************************************************************/

    always @(*) begin
        apb_ready = 1'b1;
        apb_slverr = 1'b0;
        if (rf_w_sel && apb_enable_i) begin
            apb_slverr = ~rf_write_permitted;
        end
        if (rf_r_sel && apb_enable_i) begin
            apb_slverr = ~rf_read_permitted;
        end
        /* icglue keep begin generate-apb-ready-error *//* icglue keep end */
    end
    assign apb_ready_o = apb_ready;
    assign apb_slverr_o = apb_slverr;

    /* icglue keep begin regfile-apb_dma-code *//* icglue keep end */

    /*************************************************************************/
    /* Regfile registers (read-logic)                                        */
    /*************************************************************************/
    always @(*) begin
        rf_next_write_permitted = 0;
        rf_next_read_permitted = 1;
        case (apb_addr_i)
            RA_CONTROL: begin
                apb_rf_r_data = val_control;
                rf_next_write_permitted = 1;
            end
            RA_SRC_ADDR: begin
                apb_rf_r_data = val_src_addr;
                rf_next_write_permitted = 1;
            end
            RA_DST_ADDR: begin
                apb_rf_r_data = val_dst_addr;
                rf_next_write_permitted = 1;
            end
            RA_SRC_WRAP: begin
                apb_rf_r_data = val_src_wrap;
                rf_next_write_permitted = 1;
            end
            RA_DST_WRAP: begin
                apb_rf_r_data = val_dst_wrap;
                rf_next_write_permitted = 1;
            end
            RA_REQUEST: begin
                apb_rf_r_data = val_request;
                rf_next_write_permitted = 1;
            end
            RA_INCREMENT: begin
                apb_rf_r_data = val_increment;
                rf_next_write_permitted = 1;
            end
            /* icglue keep begin regfile-apb_dma-outputmux *//* icglue keep end */
            default: begin
                apb_rf_r_data = 32'h00000000;
                rf_next_read_permitted = 0;
            end
        endcase
    end
    assign apb_rdata_o = apb_rf_r_data;
    /* icglue keep begin regfile-apb_dma-outputcode *//* icglue keep end */

endmodule
