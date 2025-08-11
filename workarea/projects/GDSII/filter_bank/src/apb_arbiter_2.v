/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: apb_arbiter_2
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_arbiter_2 (
        clk_i,
        reset_n_i,
        s_p_sel_o,
        s_p_enable_o,
        s_p_ready_i,
        s_p_slverr_i,
        s_p_rdata_i,
        s_p_prot_o,
        s_p_write_o,
        s_p_strb_o,
        s_p_addr_o,
        s_p_wdata_o,
        m0_p_sel_i,
        m0_p_enable_i,
        m0_p_ready_o,
        m0_p_slverr_o,
        m0_p_rdata_o,
        m0_p_prot_i,
        m0_p_write_i,
        m0_p_strb_i,
        m0_p_addr_i,
        m0_p_wdata_i,
        m1_p_sel_i,
        m1_p_enable_i,
        m1_p_ready_o,
        m1_p_slverr_o,
        m1_p_rdata_o,
        m1_p_prot_i,
        m1_p_write_i,
        m1_p_strb_i,
        m1_p_addr_i,
        m1_p_wdata_i
    );

    parameter ADDRW = 32;
    /* icglue keep begin parameters *//* icglue keep end */

    input              clk_i;
    input              reset_n_i;
    output             s_p_sel_o;
    output             s_p_enable_o;
    input              s_p_ready_i;
    input              s_p_slverr_i;
    input       [31:0] s_p_rdata_i;
    output       [2:0] s_p_prot_o;
    output             s_p_write_o;
    output       [3:0] s_p_strb_o;
    output [ADDRW-1:0] s_p_addr_o;
    output      [31:0] s_p_wdata_o;
    input              m0_p_sel_i;
    input              m0_p_enable_i;
    output             m0_p_ready_o;
    output             m0_p_slverr_o;
    output      [31:0] m0_p_rdata_o;
    input        [2:0] m0_p_prot_i;
    input              m0_p_write_i;
    input        [3:0] m0_p_strb_i;
    input  [ADDRW-1:0] m0_p_addr_i;
    input       [31:0] m0_p_wdata_i;
    input              m1_p_sel_i;
    input              m1_p_enable_i;
    output             m1_p_ready_o;
    output             m1_p_slverr_o;
    output      [31:0] m1_p_rdata_o;
    input        [2:0] m1_p_prot_i;
    input              m1_p_write_i;
    input        [3:0] m1_p_strb_i;
    input  [ADDRW-1:0] m1_p_addr_i;
    input       [31:0] m1_p_wdata_i;
    /* icglue keep begin declarations *//* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */

    wire [ 1:0] m_p_sel;
    wire [ 1:0] m_p_enable;
    reg  [ 1:0] m_p_ready;
    reg  [ 1:0] m_p_slverr;
    wire [ 2:0] m_p_prot   [0:1];
    wire [ 1:0] m_p_write;
    wire [ 3:0] m_p_strb   [0:1];
    wire [ADDRW-1:0] m_p_addr   [0:1];
    wire [31:0] m_p_wdata  [0:1];
    assign m_p_sel[0]    = m0_p_sel_i;
    assign m_p_enable[0] = m0_p_enable_i;
    assign m0_p_ready_o = m_p_ready[0];
    assign m0_p_slverr_o = m_p_slverr[0];
    assign m0_p_rdata_o = s_p_rdata_i;
    assign m_p_prot[0]   = m0_p_prot_i;
    assign m_p_write[0]  = m0_p_write_i;
    assign m_p_strb[0]   = m0_p_strb_i;
    assign m_p_addr[0]   = m0_p_addr_i;
    assign m_p_wdata[0]  = m0_p_wdata_i;
    assign m_p_sel[1]    = m1_p_sel_i;
    assign m_p_enable[1] = m1_p_enable_i;
    assign m1_p_ready_o = m_p_ready[1];
    assign m1_p_slverr_o = m_p_slverr[1];
    assign m1_p_rdata_o = s_p_rdata_i;
    assign m_p_prot[1]  = m1_p_prot_i;
    assign m_p_write[1] = m1_p_write_i;
    assign m_p_strb[1]  = m1_p_strb_i;
    assign m_p_addr[1]  = m1_p_addr_i;
    assign m_p_wdata[1] = m1_p_wdata_i;
    /* fsm */
    localparam S_IDLE   = 1'h0;
    localparam S_ACCESS = 1'h1;

    reg state;
    reg state_next;

    reg [0:0] msel_reg;
    reg [0:0] msel_next;
    reg [0:0] msel;

    wire s_p_sel;
    assign s_p_sel     = m_p_sel[msel];
    assign s_p_sel_o    = s_p_sel;

    always @(posedge clk_i or negedge reset_n_i) begin
        if (reset_n_i == 1'b0) begin
            state <= S_IDLE;
        end else begin
            state <= state_next;
        end
    end

    always @(*) begin
        state_next = state;

        case (state)
            S_IDLE: begin
                if (s_p_sel) begin
                    state_next = S_ACCESS;
                end
            end
            S_ACCESS: begin
                if (s_p_ready_i) begin
                    state_next = S_IDLE;
                end
            end
        endcase
    end

    /* selector */
    always @(posedge clk_i) begin
        msel_reg <= msel;
    end

    reg [1:0] imsel;
    always @(*) begin
        msel_next = 1'h0;
        for (imsel = 1; imsel < 2; imsel = imsel + 1) begin
            if (m_p_sel[imsel[0:0]]) begin
                msel_next = imsel[0:0];
            end
        end

        if (state == S_IDLE) begin
            msel = msel_next;
        end else begin
            msel = msel_reg;
        end
    end

    /* mux */
    reg  s_p_enable;
    assign s_p_enable_o = s_p_enable;

    always @(*) begin
        s_p_enable = m_p_enable[msel];
        m_p_ready  = 2'h0;
        m_p_slverr = 2'h0;

        case (state)
            S_IDLE: begin
                s_p_enable = 1'b0;
            end
            S_ACCESS: begin
                m_p_ready[msel_reg]  = s_p_ready_i;
                m_p_slverr[msel_reg] = s_p_slverr_i;
            end
        endcase
    end

    assign s_p_prot_o  = m_p_prot[msel];
    assign s_p_write_o = m_p_write[msel];
    assign s_p_strb_o  = m_p_strb[msel];
    assign s_p_addr_o  = m_p_addr[msel];
    assign s_p_wdata_o = m_p_wdata[msel];

    /* icglue keep begin code *//* icglue keep end */

endmodule
