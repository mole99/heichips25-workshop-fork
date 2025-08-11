/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: apb_mux_7
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_mux_7 (
        m_p_sel_i,
        m_p_slavesel_i,
        m_p_rdata_o,
        m_p_ready_o,
        m_p_slverr_o,
        s0_p_sel_o,
        s0_p_rdata_i,
        s0_p_ready_i,
        s0_p_slverr_i,
        s1_p_sel_o,
        s1_p_rdata_i,
        s1_p_ready_i,
        s1_p_slverr_i,
        s2_p_sel_o,
        s2_p_rdata_i,
        s2_p_ready_i,
        s2_p_slverr_i,
        s3_p_sel_o,
        s3_p_rdata_i,
        s3_p_ready_i,
        s3_p_slverr_i,
        s4_p_sel_o,
        s4_p_rdata_i,
        s4_p_ready_i,
        s4_p_slverr_i,
        s5_p_sel_o,
        s5_p_rdata_i,
        s5_p_ready_i,
        s5_p_slverr_i,
        s6_p_sel_o,
        s6_p_rdata_i,
        s6_p_ready_i,
        s6_p_slverr_i
    );
    /* icglue keep begin parameters *//* icglue keep end */

    input         m_p_sel_i;
    input   [2:0] m_p_slavesel_i;
    output [31:0] m_p_rdata_o;
    output        m_p_ready_o;
    output        m_p_slverr_o;
    output        s0_p_sel_o;
    input  [31:0] s0_p_rdata_i;
    input         s0_p_ready_i;
    input         s0_p_slverr_i;
    output        s1_p_sel_o;
    input  [31:0] s1_p_rdata_i;
    input         s1_p_ready_i;
    input         s1_p_slverr_i;
    output        s2_p_sel_o;
    input  [31:0] s2_p_rdata_i;
    input         s2_p_ready_i;
    input         s2_p_slverr_i;
    output        s3_p_sel_o;
    input  [31:0] s3_p_rdata_i;
    input         s3_p_ready_i;
    input         s3_p_slverr_i;
    output        s4_p_sel_o;
    input  [31:0] s4_p_rdata_i;
    input         s4_p_ready_i;
    input         s4_p_slverr_i;
    output        s5_p_sel_o;
    input  [31:0] s5_p_rdata_i;
    input         s5_p_ready_i;
    input         s5_p_slverr_i;
    output        s6_p_sel_o;
    input  [31:0] s6_p_rdata_i;
    input         s6_p_ready_i;
    input         s6_p_slverr_i;
    /* icglue keep begin declarations *//* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */

    assign s0_p_sel_o = (m_p_slavesel_i == 3'h0 ? m_p_sel_i : 1'b0);
    assign s1_p_sel_o = (m_p_slavesel_i == 3'h1 ? m_p_sel_i : 1'b0);
    assign s2_p_sel_o = (m_p_slavesel_i == 3'h2 ? m_p_sel_i : 1'b0);
    assign s3_p_sel_o = (m_p_slavesel_i == 3'h3 ? m_p_sel_i : 1'b0);
    assign s4_p_sel_o = (m_p_slavesel_i == 3'h4 ? m_p_sel_i : 1'b0);
    assign s5_p_sel_o = (m_p_slavesel_i == 3'h5 ? m_p_sel_i : 1'b0);
    assign s6_p_sel_o = (m_p_slavesel_i == 3'h6 ? m_p_sel_i : 1'b0);
    reg [31:0] p_rdata;
    reg        p_ready;
    reg        p_slverr;

    always @(*) begin
        case (m_p_slavesel_i)
            3'h0: begin
                p_rdata  = s0_p_rdata_i;
                p_ready  = s0_p_ready_i;
                p_slverr = s0_p_slverr_i;
            end
            3'h1: begin
                p_rdata  = s1_p_rdata_i;
                p_ready  = s1_p_ready_i;
                p_slverr = s1_p_slverr_i;
            end
            3'h2: begin
                p_rdata  = s2_p_rdata_i;
                p_ready  = s2_p_ready_i;
                p_slverr = s2_p_slverr_i;
            end
            3'h3: begin
                p_rdata  = s3_p_rdata_i;
                p_ready  = s3_p_ready_i;
                p_slverr = s3_p_slverr_i;
            end
            3'h4: begin
                p_rdata  = s4_p_rdata_i;
                p_ready  = s4_p_ready_i;
                p_slverr = s4_p_slverr_i;
            end
            3'h5: begin
                p_rdata  = s5_p_rdata_i;
                p_ready  = s5_p_ready_i;
                p_slverr = s5_p_slverr_i;
            end
            3'h6: begin
                p_rdata  = s6_p_rdata_i;
                p_ready  = s6_p_ready_i;
                p_slverr = s6_p_slverr_i;
            end
            default: begin
                p_rdata  = s0_p_rdata_i;
                p_ready  = 1'b1;
                p_slverr = 1'b1;
            end
        endcase
    end

    assign m_p_rdata_o  = p_rdata;
    assign m_p_ready_o  = p_ready;
    assign m_p_slverr_o = p_slverr;


    /* icglue keep begin code *//* icglue keep end */

endmodule
