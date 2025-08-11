/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: fe_top
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module fe_top (
        apb_rf_sel_i,
        apb_rf_enable_i,
        apb_rf_write_i,
        apb_rf_strb_i,
        apb_rf_addr_i,
        apb_rf_wdata_i,
        apb_rf_rdata_o,
        apb_rf_ready_o,
        apb_rf_slverr_o,
        apb_rf_prot_en_i,
        apb_rf_prot_i,
        clk_d2_i,
        apb_clk_i,
        nrst_i,
        apb_ms_fe_sel_i,
        apb_ms_fe_enable_i,
        apb_ms_fe_addr_i,
        apb_ms_fe_write_i,
        apb_ms_fe_strb_i,
        apb_ms_fe_wdata_i,
        apb_ms_fe_rdata_o,
        apb_ms_fe_ready_o,
        apb_ms_fe_slverr_o,
        b0_p0_wr_en_o,
        b0_p1_wr_en_o,
        b0_p0_rd_en_o,
        b0_p1_rd_en_o,
        b1_p0_wr_en_o,
        b1_p1_wr_en_o,
        b1_p0_rd_en_o,
        b1_p1_rd_en_o,
        b0_p0_wr_data_o,
        b0_p1_wr_data_o,
        b0_p0_rd_data_i,
        b0_p1_rd_data_i,
        b1_p0_wr_data_o,
        b1_p1_wr_data_o,
        b1_p0_rd_data_i,
        b1_p1_rd_data_i,
        b0_p0_bmask_o,
        b0_p1_bmask_o,
        b1_p0_bmask_o,
        b1_p1_bmask_o,
        b0_p0_addr_o,
        b0_p1_addr_o,
        b1_p0_addr_o,
        b1_p1_addr_o
    );

    /* icglue keep begin preparameters */
   	`include "fft_defs.vh"
    /* icglue keep end */
    parameter AWID     = BNK_ADDR_WIDTH;
    parameter DWID     = MAX_CPX_DATA_WIDTH;
    parameter APB_MWID = 4;
    /* icglue keep begin parameters */
    /* icglue keep end */

    input                 apb_rf_sel_i;
    input                 apb_rf_enable_i;
    input                 apb_rf_write_i;
    input           [3:0] apb_rf_strb_i;
    input           [4:0] apb_rf_addr_i;
    input          [31:0] apb_rf_wdata_i;
    output         [31:0] apb_rf_rdata_o;
    output                apb_rf_ready_o;
    output                apb_rf_slverr_o;
    input                 apb_rf_prot_en_i;
    input           [2:0] apb_rf_prot_i;
    input                 clk_d2_i;
    input                 apb_clk_i;
    input                 nrst_i;
    input                 apb_ms_fe_sel_i;
    input                 apb_ms_fe_enable_i;
    input          [31:0] apb_ms_fe_addr_i;
    input                 apb_ms_fe_write_i;
    input  [APB_MWID-1:0] apb_ms_fe_strb_i;
    input      [DWID-1:0] apb_ms_fe_wdata_i;
    output     [DWID-1:0] apb_ms_fe_rdata_o;
    output                apb_ms_fe_ready_o;
    output                apb_ms_fe_slverr_o;
    output                b0_p0_wr_en_o;
    output                b0_p1_wr_en_o;
    output                b0_p0_rd_en_o;
    output                b0_p1_rd_en_o;
    output                b1_p0_wr_en_o;
    output                b1_p1_wr_en_o;
    output                b1_p0_rd_en_o;
    output                b1_p1_rd_en_o;
    output     [DWID-1:0] b0_p0_wr_data_o;
    output     [DWID-1:0] b0_p1_wr_data_o;
    input      [DWID-1:0] b0_p0_rd_data_i;
    input      [DWID-1:0] b0_p1_rd_data_i;
    output     [DWID-1:0] b1_p0_wr_data_o;
    output     [DWID-1:0] b1_p1_wr_data_o;
    input      [DWID-1:0] b1_p0_rd_data_i;
    input      [DWID-1:0] b1_p1_rd_data_i;
    output [APB_MWID-1:0] b0_p0_bmask_o;
    output [APB_MWID-1:0] b0_p1_bmask_o;
    output [APB_MWID-1:0] b1_p0_bmask_o;
    output [APB_MWID-1:0] b1_p1_bmask_o;
    output     [AWID-1:0] b0_p0_addr_o;
    output     [AWID-1:0] b0_p1_addr_o;
    output     [AWID-1:0] b1_p0_addr_o;
    output     [AWID-1:0] b1_p1_addr_o;
    /* icglue keep begin declarations *//* icglue keep end */

    rf_fe i_rf_fe (
        .apb_sel_i     (apb_rf_sel_i),
        .apb_enable_i  (apb_rf_enable_i),
        .apb_write_i   (apb_rf_write_i),
        .apb_strb_i    (apb_rf_strb_i),
        .apb_addr_i    (apb_rf_addr_i),
        .apb_wdata_i   (apb_rf_wdata_i),
        .apb_rdata_o   (apb_rf_rdata_o),
        .apb_ready_o   (apb_rf_ready_o),
        .apb_slverr_o  (apb_rf_slverr_o),
        .apb_prot_en_i (apb_rf_prot_en_i),
        .apb_prot_i    (apb_rf_prot_i),
        .apb_clk_i     (apb_clk_i),
        .apb_resetn_i  (nrst_i)
    );

    fe_ctl i_fe_ctl ();


    /* icglue keep begin instances *//* icglue keep end */


    /* icglue keep begin code *//* icglue keep end */

endmodule
