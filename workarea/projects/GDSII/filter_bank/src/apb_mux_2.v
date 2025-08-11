/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: apb_mux_2
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_mux_2 (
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
        s1_p_slverr_i
    );

    /* icglue keep begin preparameters *//* icglue keep end */    /* icglue keep begin parameters *//* icglue keep end */

    input         m_p_sel_i;
    input         m_p_slavesel_i;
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
    /* icglue keep begin declarations *//* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */

    assign s0_p_sel_o = (m_p_slavesel_i == 1'h0 ? m_p_sel_i : 1'b0);
    assign s1_p_sel_o = (m_p_slavesel_i == 1'h1 ? m_p_sel_i : 1'b0);
    reg [31:0] p_rdata;
    reg        p_ready;
    reg        p_slverr;

    always @(*) begin
        case (m_p_slavesel_i)
            1'h0: begin
                p_rdata  = s0_p_rdata_i;
                p_ready  = s0_p_ready_i;
                p_slverr = s0_p_slverr_i;
            end
            1'h1: begin
                p_rdata  = s1_p_rdata_i;
                p_ready  = s1_p_ready_i;
                p_slverr = s1_p_slverr_i;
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
