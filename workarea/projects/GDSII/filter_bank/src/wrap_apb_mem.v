/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
//-------------------------------------------------------------------------------
// Company           :  TUD                      
// Author            :  yaniv.nana            
// E-Mail            :  yaniv.nana@tu-dresden.de
//                              
// Filename          :  wrap_apb_mem.v
// Project Name      :  FBFE
// Subproject Name   :  wrap_apb_mem
// Description       :  warper for single port single cycle SRAM for simulation.
//
// Create Date       :  Wed Jan 27 10:40:17 2022 
// Last Change       :  $Date$
// by                :  $Author$      or$                       
//-------------------------------------------------------------------------------
/* icglue keep end */
`timescale 1ns/1ps
module wrap_apb_mem (
        clk_i,
        nrst_i,
        apb_enable_i,
        apb_sel_i,
        apb_ready_o,
        apb_slverr_o,
        apb_rdata_o,
        apb_write_i,
        apb_strb_i,
        apb_addr_i,
        apb_wdata_i
    );

    /* icglue keep begin preparameters */
    `include	"fft_defs.vh"
    `include	"fb_mem_lparams.sv"
    /* icglue keep end */
    parameter DWID            = 32;
    parameter AWID            = 11;
    parameter APB_MWID        = 4;
    parameter APB_AWID        = 11+2;
    parameter MEM_DATA_WIDTH  = 32;
    parameter MEM_ADDR_WIDTH  = 11+2;
    parameter MEM_BMASK_WIDTH = 4;
    /* icglue keep begin parameters *//* icglue keep end */

    input                 clk_i;
    input                 nrst_i;
    input                 apb_enable_i;
    input                 apb_sel_i;
    output                apb_ready_o;
    output                apb_slverr_o;
    output     [DWID-1:0] apb_rdata_o;
    input                 apb_write_i;
    input  [APB_MWID-1:0] apb_strb_i;
    input  [APB_AWID-1:0] apb_addr_i;
    input      [DWID-1:0] apb_wdata_i;


    wire     [DWID-1:0] wdata_s;
    wire     [DWID-1:0] rdata_s;
    wire [APB_AWID-1:0] apb_adr_s;
    wire     [AWID-1:0] adr_s;
    wire                wen_s;
    wire                oen_s;
    wire [APB_MWID-1:0] bmask_apb_s;
    wire         [31:0] bmask_s;
    /* icglue keep begin declarations */
    localparam 	BIT_WID_MASK	= DWID/APB_MWID									;
    localparam	MASK_PASS_ALL	= {(DWID){1'b1}}								;
    /* icglue keep end */

    apb2strobe_if #(
        .MEM_DATA_WIDTH  (MEM_DATA_WIDTH),
        .MEM_ADDR_WIDTH  (MEM_ADDR_WIDTH),
        .MEM_BMASK_WIDTH (MEM_BMASK_WIDTH)
    ) i_apb2strobe_if (
        .clk_i         (clk_i),
        .reset_n_i     (nrst_i),
        .apb_enable_i  (apb_enable_i),
        .apb_sel_i     (apb_sel_i),
        .apb_ready_o   (apb_ready_o),
        .apb_slverr_o  (apb_slverr_o),
        .apb_rdata_o   (apb_rdata_o),
        .apb_write_i   (apb_write_i),
        .apb_strb_i    (apb_strb_i),
        .apb_addr_i    (apb_addr_i),
        .apb_wdata_i   (apb_wdata_i),
        .mem_busy_i    (1'b0),
        .mem_wr_data_o (wdata_s),
        .mem_rd_data_i (rdata_s),
        .mem_addr_o    (apb_adr_s),
        .mem_wr_en_o   (wen_s),
        .mem_rd_en_o   (oen_s),
        .mem_bmask_o   (bmask_apb_s)
    );

    wrap_spram #(
        .DWID (DWID),
        .AWID (AWID)
    ) i_wrap_spram (
        .clk_i   (clk_i),
        .nrst_i  (nrst_i),
        .wdata_i (wdata_s),
        .rdata_o (rdata_s),
        .adr_i   (adr_s),
        .wen_i   (wen_s),
        .oen_i   (oen_s),
        .bmask_i (bmask_s)
    );


    /* icglue keep begin instances */
	wire	[DWID-1		:0]    data_mask_w										;
    /* icglue keep end */
    /* icglue keep begin code */
    assign adr_s		= apb_adr_s[APB_AWID-1-:AWID]							;
    assign bmask_s		= (wen_s) ? data_mask_w : MASK_PASS_ALL					;
	assign data_mask_w	= { {BIT_WID_MASK{bmask_apb_s[3]}}, 
							{BIT_WID_MASK{bmask_apb_s[2]}},
							{BIT_WID_MASK{bmask_apb_s[1]}}, 
							{BIT_WID_MASK{bmask_apb_s[0]}} }					;
    /* icglue keep end */

endmodule
