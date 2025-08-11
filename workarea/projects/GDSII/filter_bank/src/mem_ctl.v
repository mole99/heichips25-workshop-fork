
//-------------------------------------------------------------------------------
// Company           :  TUD                      
// Author            :  yaniv.nana            
// E-Mail            :  yaniv.nana@tu-dresden.de
//                              
// Filename          :  mem_ctl.v                
// Project Name      :  FBFE
// Subproject Name   :  mem_top
// Description       :  generates controls for mem_top module.
//						works together with MEM_RF.
//
// processing delay  :  0 cycle.
// Create Date       :  Sun Feb 26 16:01:00 2023
// Last Change       :  $Date$
// by                :  $Author$      or$                       
//-------------------------------------------------------------------------------
 


module mem_ctl 
(
	// input ports
    					clk_i	,
    				   nrst_i	,
    				   srst_i	,
        reg_cnfg_mem_fld_uh_i	,
     	reg_cnfg_mem_fld_ul_i	,
		 reg_eng_fld_enable_i	,

	// output ports
    reg_status_fld_err_acss_o	,
       reg_status_fld_ready_o	,

	// APB port rf (s0)
    		  s0_apb_enable_i	,
    			 s0_apb_sel_i	,
    		   s0_apb_ready_o	,
    		  s0_apb_slverr_o	,
    		   s0_apb_rdata_o	,
    		   s0_apb_write_i	,
    			s0_apb_strb_i	,
    			s0_apb_addr_i	,
    		   s0_apb_wdata_i	,

	// APB port dma (s1)
    		  s1_apb_enable_i	,
    			 s1_apb_sel_i	,
    		   s1_apb_ready_o	,
    		  s1_apb_slverr_o	,
    		   s1_apb_rdata_o	,
    		   s1_apb_write_i	,
    			s1_apb_strb_i	,
    			s1_apb_addr_i	,
    		   s1_apb_wdata_i	,

	// INPUT FE BANK0
    		fe_bk0_wdata_p0_i	,
    		fe_bk0_wdata_p1_i	,
    		fe_bk0_rdata_p0_o	,
    		fe_bk0_rdata_p1_o	,
    		  fe_bk0_adr_p0_i	,
    		  fe_bk0_adr_p1_i	,
    		  fe_bk0_wen_p0_i	,
    		  fe_bk0_wen_p1_i	,
    		  fe_bk0_oen_p0_i	,
    		  fe_bk0_oen_p1_i	,
    		fe_bk0_bmask_p0_i	,
    		fe_bk0_bmask_p1_i	,

	// INPUT FE BANK1
    		fe_bk1_wdata_p0_i	,
    		fe_bk1_wdata_p1_i	,
    		fe_bk1_rdata_p0_o	,
    		fe_bk1_rdata_p1_o	,
    		  fe_bk1_adr_p0_i	,
    		  fe_bk1_adr_p1_i	,
    		  fe_bk1_wen_p0_i	,
    		  fe_bk1_wen_p1_i	,
    		  fe_bk1_oen_p0_i	,
    		  fe_bk1_oen_p1_i	,
    		fe_bk1_bmask_p0_i	,
    		fe_bk1_bmask_p1_i	,

	// INPUT FT BANK0
    		ft_bk0_wdata_p0_i	,
    		ft_bk0_wdata_p1_i	,
    		ft_bk0_rdata_p0_o	,
    		ft_bk0_rdata_p1_o	,
    		  ft_bk0_adr_p0_i	,
    		  ft_bk0_adr_p1_i	,
    		  ft_bk0_wen_p0_i	,
    		  ft_bk0_wen_p1_i	,
    		  ft_bk0_oen_p0_i	,
    		  ft_bk0_oen_p1_i	,
    		ft_bk0_bmask_p0_i	,
    		ft_bk0_bmask_p1_i	,

	// INPUT FT BANK1
    		ft_bk1_wdata_p0_i	,
    		ft_bk1_wdata_p1_i	,
    		ft_bk1_rdata_p0_o	,
    		ft_bk1_rdata_p1_o	,
    		  ft_bk1_adr_p0_i	,
    		  ft_bk1_adr_p1_i	,
    		  ft_bk1_wen_p0_i	,
    		  ft_bk1_wen_p1_i	,
    		  ft_bk1_oen_p0_i	,
    		  ft_bk1_oen_p1_i	,
    		ft_bk1_bmask_p0_i	,
    		ft_bk1_bmask_p1_i	,



	// OUTPUT BANK0 HIGH
    		 bk0_h_wdata_p0_o	,
    		 bk0_h_wdata_p1_o	,
    		 bk0_h_rdata_p0_i	,
    		 bk0_h_rdata_p1_i	,
    		   bk0_h_adr_p0_o	,
    		   bk0_h_adr_p1_o	,
    		   bk0_h_wen_p0_o	,
    		   bk0_h_wen_p1_o	,
    		   bk0_h_oen_p0_o	,
    		   bk0_h_oen_p1_o	,
    		 bk0_h_bmask_p0_o	,
    		 bk0_h_bmask_p1_o	,
			   bk0_h_sp_sel_o	,

	// OUTPUT BANK0 LOW
    		 bk0_l_wdata_p0_o	,
    		 bk0_l_wdata_p1_o	,
    		 bk0_l_rdata_p0_i	,
    		 bk0_l_rdata_p1_i	,
    		   bk0_l_adr_p0_o	,
    		   bk0_l_adr_p1_o	,
    		   bk0_l_wen_p0_o	,
    		   bk0_l_wen_p1_o	,
    		   bk0_l_oen_p0_o	,
    		   bk0_l_oen_p1_o	,
    		 bk0_l_bmask_p0_o	,
    		 bk0_l_bmask_p1_o	,
			   bk0_l_sp_sel_o	,

	// OUTPUT BANK1 HIGH
    		 bk1_h_wdata_p0_o	,
    		 bk1_h_wdata_p1_o	,
    		 bk1_h_rdata_p0_i	,
    		 bk1_h_rdata_p1_i	,
    		   bk1_h_adr_p0_o	,
    		   bk1_h_adr_p1_o	,
    		   bk1_h_wen_p0_o	,
    		   bk1_h_wen_p1_o	,
    		   bk1_h_oen_p0_o	,
    		   bk1_h_oen_p1_o	,
    		 bk1_h_bmask_p0_o	,
    		 bk1_h_bmask_p1_o	,
			   bk1_h_sp_sel_o	,

	// OUTPUT BANK1 LOW
    		 bk1_l_wdata_p0_o	,
    		 bk1_l_wdata_p1_o	,
    		 bk1_l_rdata_p0_i	,
    		 bk1_l_rdata_p1_i	,
    		   bk1_l_adr_p0_o	,
    		   bk1_l_adr_p1_o	,
    		   bk1_l_wen_p0_o	,
    		   bk1_l_wen_p1_o	,
    		   bk1_l_oen_p0_o	,
    		   bk1_l_oen_p1_o	,
    		 bk1_l_bmask_p0_o	,
    		 bk1_l_bmask_p1_o	,									 
			   bk1_l_sp_sel_o
)																				;

	`include "fb_mem_lparams.sv"

	parameter						AWID = 9									;
	parameter						DWID = 32									;
	parameter					APB_AWID = 15									;
	parameter					APB_PWID = 3									;
	parameter					APB_MWID = 4									;


	// input ports
    input														clk_i			;
    input													   nrst_i			;
    input													   srst_i			;
    input 			[RP_CNFG_UH_ADR_NOB-1:0]    reg_cnfg_mem_fld_uh_i			;
    input			[RP_CNFG_UL_ADR_NOB-1:0] 	reg_cnfg_mem_fld_ul_i			;
    input									     reg_eng_fld_enable_i			;

	// output ports
    output	reg [RP_STATUS_ERR_ACCESS_NOB-1:0] reg_status_fld_err_acss_o		;
    output	reg								   reg_status_fld_ready_o			;

	// APB ports
    input											  s0_apb_enable_i			;
    input												 s0_apb_sel_i			;
    output											   s0_apb_ready_o			;
    output											  s0_apb_slverr_o			;
    output			[			   DWID-1:0]		   s0_apb_rdata_o			;
    input											   s0_apb_write_i			;
    input  			[		   APB_MWID-1:0]			s0_apb_strb_i			;
    input  			[		   APB_AWID-1:0]			s0_apb_addr_i			;
    input  			[			   DWID-1:0]		   s0_apb_wdata_i			;

	// APB ports
    input											  s1_apb_enable_i			;
    input												 s1_apb_sel_i			;
    output											   s1_apb_ready_o			;
    output											  s1_apb_slverr_o			;
    output			[			   DWID-1:0]		   s1_apb_rdata_o			;
    input											   s1_apb_write_i			;
    input  			[		   APB_MWID-1:0]			s1_apb_strb_i			;
    input  			[		   APB_AWID-1:0]			s1_apb_addr_i			;
    input  			[			   DWID-1:0]		   s1_apb_wdata_i			;

	// INPUT FE BANK0
    input			[			   DWID-1:0]		fe_bk0_wdata_p0_i			;
    input			[			   DWID-1:0]		fe_bk0_wdata_p1_i			;
    output	reg		[			   DWID-1:0]		fe_bk0_rdata_p0_o			;
    output	reg		[			   DWID-1:0]		fe_bk0_rdata_p1_o			;
    input			[			   AWID-1:0]		  fe_bk0_adr_p0_i			;
    input			[			   AWID-1:0]		  fe_bk0_adr_p1_i			;
    input											  fe_bk0_wen_p0_i			;
    input											  fe_bk0_wen_p1_i			;
    input											  fe_bk0_oen_p0_i			;
    input											  fe_bk0_oen_p1_i			;
    input			[		   APB_MWID-1:0]		fe_bk0_bmask_p0_i			;
    input			[		   APB_MWID-1:0]		fe_bk0_bmask_p1_i			;

	// INPUT FE BANK1
    input			[			   DWID-1:0]		fe_bk1_wdata_p0_i			;
    input			[			   DWID-1:0]		fe_bk1_wdata_p1_i			;
    output	reg		[			   DWID-1:0]		fe_bk1_rdata_p0_o			;
    output	reg		[			   DWID-1:0]		fe_bk1_rdata_p1_o			;
    input			[			   AWID-1:0]		  fe_bk1_adr_p0_i			;
    input			[			   AWID-1:0]		  fe_bk1_adr_p1_i			;
    input											  fe_bk1_wen_p0_i			;
    input											  fe_bk1_wen_p1_i			;
    input											  fe_bk1_oen_p0_i			;
    input											  fe_bk1_oen_p1_i			;
    input  			[		   APB_MWID-1:0]		fe_bk1_bmask_p0_i			;
    input  			[		   APB_MWID-1:0]		fe_bk1_bmask_p1_i			;

	// INPUT FT BANK0
    input			[			   DWID-1:0]		ft_bk0_wdata_p0_i			;
    input			[			   DWID-1:0]		ft_bk0_wdata_p1_i			;
    output	reg		[			   DWID-1:0]		ft_bk0_rdata_p0_o			;
    output	reg		[			   DWID-1:0]		ft_bk0_rdata_p1_o			;
    input			[			   AWID-1:0]		  ft_bk0_adr_p0_i			;
    input			[			   AWID-1:0]		  ft_bk0_adr_p1_i			;
    input											  ft_bk0_wen_p0_i			;
    input											  ft_bk0_wen_p1_i			;
    input											  ft_bk0_oen_p0_i			;
    input											  ft_bk0_oen_p1_i			;
    input  			[		   APB_MWID-1:0]		ft_bk0_bmask_p0_i			;
    input  			[		   APB_MWID-1:0]		ft_bk0_bmask_p1_i			;

	// INPUT FT BANK1
    input  			[			   DWID-1:0]		ft_bk1_wdata_p0_i			;
    input  			[			   DWID-1:0]		ft_bk1_wdata_p1_i			;
    output 	reg		[			   DWID-1:0]		ft_bk1_rdata_p0_o			;
    output	reg		[			   DWID-1:0]		ft_bk1_rdata_p1_o			;
    input			[			   AWID-1:0]		  ft_bk1_adr_p0_i			;
    input			[			   AWID-1:0]		  ft_bk1_adr_p1_i			;
    input											  ft_bk1_wen_p0_i			;
    input											  ft_bk1_wen_p1_i			;
    input											  ft_bk1_oen_p0_i			;
    input											  ft_bk1_oen_p1_i			;
    input			[		   APB_MWID-1:0]		ft_bk1_bmask_p0_i			;
    input			[		   APB_MWID-1:0]		ft_bk1_bmask_p1_i			;



	// OUTPUT BANK0 HIGH
    output	reg		[			   DWID-1:0]		 bk0_h_wdata_p0_o			;
    output	reg		[			   DWID-1:0]		 bk0_h_wdata_p1_o			;
    input			[			   DWID-1:0]		 bk0_h_rdata_p0_i			;
    input			[			   DWID-1:0]		 bk0_h_rdata_p1_i			;
    output	reg		[			   AWID-1:0]		   bk0_h_adr_p0_o			;
    output	reg		[			   AWID-1:0]		   bk0_h_adr_p1_o			;
    output	reg										   bk0_h_wen_p0_o			;
    output	reg										   bk0_h_wen_p1_o			;
    output	reg										   bk0_h_oen_p0_o			;
    output	reg										   bk0_h_oen_p1_o			;
    output	reg		[		   APB_MWID-1:0]		 bk0_h_bmask_p0_o			;
    output	reg		[		   APB_MWID-1:0]		 bk0_h_bmask_p1_o			;
	output	reg										   bk0_h_sp_sel_o			;

	// OUTPUT BANK0 LOW
    output	reg		[			   DWID-1:0]		 bk0_l_wdata_p0_o			;
    output	reg		[			   DWID-1:0]		 bk0_l_wdata_p1_o			;
    input  			[			   DWID-1:0]		 bk0_l_rdata_p0_i			;
    input  			[			   DWID-1:0]		 bk0_l_rdata_p1_i			;
    output	reg		[			   AWID-1:0]		   bk0_l_adr_p0_o			;
    output	reg		[			   AWID-1:0]		   bk0_l_adr_p1_o			;
    output	reg										   bk0_l_wen_p0_o			;
    output	reg										   bk0_l_wen_p1_o			;
    output	reg										   bk0_l_oen_p0_o			;
    output	reg										   bk0_l_oen_p1_o			;
    output	reg		[		   APB_MWID-1:0]		 bk0_l_bmask_p0_o			;
    output	reg		[		   APB_MWID-1:0]		 bk0_l_bmask_p1_o			;
	output	reg										   bk0_l_sp_sel_o			;

	// OUTPUT BANK1 HIGH
    output	reg 	[			   DWID-1:0]		 bk1_h_wdata_p0_o			;
    output	reg 	[			   DWID-1:0]		 bk1_h_wdata_p1_o			;
    input 			[			   DWID-1:0]		 bk1_h_rdata_p0_i			;
    input 			[			   DWID-1:0]		 bk1_h_rdata_p1_i			;
    output	reg 	[			   AWID-1:0]		   bk1_h_adr_p0_o			;
    output	reg 	[			   AWID-1:0]		   bk1_h_adr_p1_o			;
    output	reg										   bk1_h_wen_p0_o			;
    output	reg					     				   bk1_h_wen_p1_o			;
    output	reg					     				   bk1_h_oen_p0_o			;
    output	reg					     				   bk1_h_oen_p1_o			;
    output	reg 	[		   APB_MWID-1:0]		 bk1_h_bmask_p0_o			;
    output	reg 	[		   APB_MWID-1:0]		 bk1_h_bmask_p1_o			;
	output	reg										   bk1_h_sp_sel_o			;

	// OUTPUT BANK1 LOW
    output	reg		[			   DWID-1:0]		 bk1_l_wdata_p0_o			;
    output	reg		[			   DWID-1:0]		 bk1_l_wdata_p1_o			;
    input			[			   DWID-1:0]		 bk1_l_rdata_p0_i			;
    input			[			   DWID-1:0]		 bk1_l_rdata_p1_i			;
    output	reg		[			   AWID-1:0]		   bk1_l_adr_p0_o			;
    output	reg		[			   AWID-1:0]		   bk1_l_adr_p1_o			;
    output	reg										   bk1_l_wen_p0_o			;
    output	reg										   bk1_l_wen_p1_o			;
    output	reg										   bk1_l_oen_p0_o			;
    output	reg										   bk1_l_oen_p1_o			;
    output	reg		[		   APB_MWID-1:0]		 bk1_l_bmask_p0_o			;
    output	reg		[		   APB_MWID-1:0]		 bk1_l_bmask_p1_o			;
	output	reg										   bk1_l_sp_sel_o			;

//-------------------------------------------------------------------------------
// LocalParams
//-------------------------------------------------------------------------------
    localparam  ZERO_ADR_BUS	= {		AWID{1'b0}}								;
    localparam  ZERO_DAT_BUS	= {		DWID{1'b0}}								;
    localparam  ZERO_MSK_BUS	= { APB_MWID{1'b0}}								;

	localparam	BANKS_AWID		= 11											;

//-------------------------------------------------------------------------------
// Registers / Wires
//-------------------------------------------------------------------------------
    wire [ RP_ENGUAGE_FLD_START_NOB-1:0]       reg_eng_fld_start_w				;
    wire [RP_ENGUAGE_FLD_ENABLE_NOB-1:0]      reg_eng_fld_enable_w				;
    wire [ RP_STATUS_ERR_ACCESS_NOB-1:0] reg_status_fld_err_acss_w				;
    wire [      RP_STATUS_READY_NOB-1:0]    reg_status_fld_ready_w				;

	wire [							1:0]			  msb_2b_adr_w				;
	wire [					   AWID-1:0]			msb_9b2b_adr_w				;

	reg												  s1_apb_sel_r				;
	reg												  s0_apb_sel_r				;

    reg  [                     DWID-1:0]			   apb_rdata_r				;
    wire [                     DWID-1:0]			   apb_wdata_w				;
    wire [                 APB_AWID-1:0]                apb_addr_w				;
    wire [                 APB_MWID-1:0]           	   apb_bmask_w				;
	reg												   apb_rd_en_r				;
	reg												   apb_wr_en_r				;
	wire											   apb_rd_en_w				;
	wire											   apb_wr_en_w				;
	wire										  apb_2clk_wr_en_w				;
	wire										  apb_2clk_rd_en_w				;
	reg													apb_busy_r				;

	wire [					   DWID-1:0]		   arb_apb_wdata_w				;
	wire [					   DWID-1:0]		   arb_apb_rdata_w				;
	wire [				   APB_AWID-1:0]			arb_apb_addr_w				;
	wire [				   APB_MWID-1:0]			arb_apb_strb_w				;
	wire											 arb_apb_sel_w				;
	wire										  arb_apb_enable_w				;
	wire										   arb_apb_ready_w				;
	wire										  arb_apb_slverr_w				;
	wire										   arb_apb_write_w				;

//-------------------------------------------------------------------------------
// Assignment
//-------------------------------------------------------------------------------

	assign 	msb_2b_adr_w 		= apb_addr_w[BANKS_AWID+:2]	^ 2'h2				;
	assign 	msb_9b2b_adr_w		= apb_addr_w[2+:(BANKS_AWID-2)]					;

	assign	apb_2clk_wr_en_w	= (apb_wr_en_w) ? 1 :
								  (apb_wr_en_r) ? 1 : 0							;

	assign	apb_2clk_rd_en_w	= (apb_rd_en_w) ? 1 :
								  (apb_rd_en_r) ? 1 : 0							;

    /*
     *  BUSY and ERROR MANAGMENT
     */

    /*  should implement:
        1.  a mechanisim to estimate "processing progress"
        3.  reg_status_fld_err_acss_o
        4.  reg_status_fld_ready_o
     */

//-------------------------------------------------------------------------------
// Process
//-------------------------------------------------------------------------------

	
	// apb_wr_en_r, apb_rd_en_r
	always @ (posedge clk_i or negedge nrst_i)
	if( ~nrst_i )
	begin
		apb_wr_en_r		<= 0													;
		apb_rd_en_r		<= 0													;
	end
	else if( srst_i )
	begin
		apb_wr_en_r		<= 0													;
		apb_rd_en_r		<= 0													;
	end
	else
	begin
		apb_wr_en_r		<= (apb_wr_en_w) ? 1 : 0								;
		apb_rd_en_r		<= (apb_rd_en_w) ? 1 : 0								;
	end
	


	/*

     *  APB, LOW/HIGH ADDR, BANK 0,1 MUX/DEMUX

	 *	bk0_l_sp_sel_o,	bk0_h_sp_sel_o
	 *	bk1_l_sp_sel_o, bk1_h_sp_sel_o

	 *	reg_cnfg_mem_fld_uh	| "0:IDLE, 1: APB, 2:FT, 4:iFT, 8:FF, 16:FE"
	 *  reg_cnfg_mem_fld_ul	| "0:IDLE, 1: APB, 2:FT, 4:iFT, 8:FF, 16:FE"

	 */
	always @(*)
	begin
		// default for dual-port-select
		bk0_h_wdata_p0_o =     ZERO_DAT_BUS                             		;
		bk0_h_wdata_p1_o =     ZERO_DAT_BUS                             		;
		bk1_h_wdata_p0_o =     ZERO_DAT_BUS                             		;
		bk1_h_wdata_p1_o =     ZERO_DAT_BUS                             		;
		
		bk0_l_wdata_p0_o =     ZERO_DAT_BUS                             		;
		bk0_l_wdata_p1_o =     ZERO_DAT_BUS                             		;
		bk1_l_wdata_p0_o =     ZERO_DAT_BUS                             		;
		bk1_l_wdata_p1_o =     ZERO_DAT_BUS                             		;

		bk0_h_bmask_p0_o =     ZERO_MSK_BUS                             		;
		bk0_h_bmask_p1_o =     ZERO_MSK_BUS                             		;
		bk1_h_bmask_p0_o =     ZERO_MSK_BUS                             		;
		bk1_h_bmask_p1_o =     ZERO_MSK_BUS                             		;

		bk0_l_bmask_p0_o =     ZERO_MSK_BUS                             		;
		bk0_l_bmask_p1_o =     ZERO_MSK_BUS                             		;
		bk1_l_bmask_p0_o =     ZERO_MSK_BUS                             		;
		bk1_l_bmask_p1_o =     ZERO_MSK_BUS                             		;

		  bk0_h_adr_p0_o =     ZERO_ADR_BUS                             		;
		  bk0_h_adr_p1_o =     ZERO_ADR_BUS										;
          bk1_h_adr_p0_o =     ZERO_ADR_BUS                             		;
          bk1_h_adr_p1_o =     ZERO_ADR_BUS										;

		  bk0_l_adr_p0_o =     ZERO_ADR_BUS                             		;
		  bk0_l_adr_p1_o =     ZERO_ADR_BUS										;
          bk1_l_adr_p0_o =     ZERO_ADR_BUS                             		;
          bk1_l_adr_p1_o =     ZERO_ADR_BUS										;

			 apb_rdata_r = 	   ZERO_DAT_BUS                             		;
              apb_busy_r =             1'b0                             		;

          bk0_h_wen_p0_o =             1'b0                             		;
          bk0_h_wen_p1_o =			   1'b0                            			;
          bk1_h_wen_p0_o =             1'b0                             		;
          bk1_h_wen_p1_o =			   1'b0                            			;

          bk0_l_wen_p0_o =             1'b0                             		;
          bk0_l_wen_p1_o =			   1'b0                            			;
          bk1_l_wen_p0_o =             1'b0                             		;
          bk1_l_wen_p1_o =			   1'b0                            			;

          bk0_h_oen_p0_o =             1'b0                             		;
          bk0_h_oen_p1_o =			   1'b0                            			;
          bk1_h_oen_p0_o =             1'b0                             		;
          bk1_h_oen_p1_o =			   1'b0                            			;

          bk0_l_oen_p0_o =             1'b0                             		;
          bk0_l_oen_p1_o =			   1'b0                            			;
          bk1_l_oen_p0_o =             1'b0                             		;
          bk1_l_oen_p1_o =			   1'b0                            			;

		  bk0_l_sp_sel_o =			   1'b1										;
		  bk1_l_sp_sel_o =			   1'b1										;
		  bk0_h_sp_sel_o =			   1'b1										;
		  bk1_h_sp_sel_o = 			   1'b1										;

	   fe_bk0_rdata_p0_o =		ZERO_DAT_BUS									;
	   fe_bk0_rdata_p1_o =		ZERO_DAT_BUS									;
	   fe_bk1_rdata_p0_o =		ZERO_DAT_BUS									;
	   fe_bk1_rdata_p1_o =		ZERO_DAT_BUS									;

	   ft_bk0_rdata_p0_o =		ZERO_DAT_BUS									;
	   ft_bk0_rdata_p1_o =		ZERO_DAT_BUS									;
	   ft_bk1_rdata_p0_o =		ZERO_DAT_BUS									;
	   ft_bk1_rdata_p1_o =		ZERO_DAT_BUS									;

		// upper teils single-port-select
        case( {reg_eng_fld_enable_i, reg_cnfg_mem_fld_uh_i, msb_2b_adr_w} )
        {1'b1, USE_HI_ADR_APB, 2'b11}:
        begin
			bk1_h_wdata_p0_o =		apb_wdata_w                             	;
				 apb_rdata_r = bk1_h_rdata_p0_i                             	;
			  bk1_h_adr_p0_o =	 msb_9b2b_adr_w									;
			  bk1_h_wen_p0_o = apb_2clk_wr_en_w                            		;
			  bk1_h_oen_p0_o = apb_2clk_rd_en_w                             	;
			bk1_h_bmask_p0_o =      apb_bmask_w                             	;
                  apb_busy_r =             1'b0                             	;
//			  bk1_h_sp_sel_o =			   1'b1									;
        end
        {1'b1, USE_HI_ADR_APB, 2'b10}:
        begin
            bk0_h_wdata_p0_o =		apb_wdata_w                             	;
				 apb_rdata_r = bk0_h_rdata_p0_i                             	;
              bk0_h_adr_p0_o =	 msb_9b2b_adr_w									;
              bk0_h_wen_p0_o = apb_2clk_wr_en_w                             	;
              bk0_h_oen_p0_o = apb_2clk_rd_en_w                             	;
            bk0_h_bmask_p0_o =      apb_bmask_w                             	;
                  apb_busy_r =             1'b0                             	;
//			  bk0_h_sp_sel_o =			   1'b1									;
        end
		endcase // case

		// lower teils single-port-select
        case( {reg_eng_fld_enable_i, reg_cnfg_mem_fld_ul_i, msb_2b_adr_w} )
        {1'b1, USE_LO_ADR_APB, 2'b01}:
        begin
			bk1_l_wdata_p0_o =		apb_wdata_w                             	;
				 apb_rdata_r = bk1_l_rdata_p0_i                             	;
			  bk1_l_adr_p0_o =	 msb_9b2b_adr_w									;
			  bk1_l_wen_p0_o = apb_2clk_wr_en_w                             	;
			  bk1_l_oen_p0_o = apb_2clk_rd_en_w                             	;
			bk1_l_bmask_p0_o =      apb_bmask_w                             	;
				  apb_busy_r =             1'b0                             	;
//			  bk1_l_sp_sel_o =			   1'b1									;
        end
        {1'b1, USE_LO_ADR_APB, 2'b00}:
        begin
            bk0_l_wdata_p0_o =		apb_wdata_w                             	;
				 apb_rdata_r = bk0_l_rdata_p0_i                             	;
              bk0_l_adr_p0_o =	 msb_9b2b_adr_w									;
              bk0_l_wen_p0_o = apb_2clk_wr_en_w                             	;
              bk0_l_oen_p0_o = apb_2clk_rd_en_w                             	;
            bk0_l_bmask_p0_o =      apb_bmask_w                             	;
                  apb_busy_r =             1'b0                             	;
//			  bk0_l_sp_sel_o =			   1'b1									;
        end
        endcase // case

    /*
     *  FF/FE/FT/iFT, LOW/HIGH ADDR, BANK 0,1 MUX/DEMUX
     */
        case( {reg_eng_fld_enable_i, reg_cnfg_mem_fld_uh_i} )
        {1'b1, USE_HI_ADR_FT },
        {1'b1, USE_HI_ADR_iFT}:
        begin
            bk0_h_wdata_p0_o =ft_bk0_wdata_p0_i                             	;
            bk0_h_wdata_p1_o =ft_bk0_wdata_p1_i                             	;
            bk1_h_wdata_p0_o =ft_bk1_wdata_p0_i                             	;
            bk1_h_wdata_p1_o =ft_bk1_wdata_p1_i                             	;

		   ft_bk0_rdata_p0_o = bk0_h_rdata_p0_i                             	;
		   ft_bk0_rdata_p1_o = bk0_h_rdata_p1_i                             	;
		   ft_bk1_rdata_p0_o = bk1_h_rdata_p0_i                             	;
		   ft_bk1_rdata_p1_o = bk1_h_rdata_p1_i                             	;

              bk0_h_adr_p0_o =	ft_bk0_adr_p0_i									;
              bk0_h_adr_p1_o =	ft_bk0_adr_p1_i									;
              bk1_h_adr_p0_o =	ft_bk1_adr_p0_i									;
              bk1_h_adr_p1_o =	ft_bk1_adr_p1_i									;

              bk0_h_wen_p0_o =	ft_bk0_wen_p0_i                            		;
              bk0_h_wen_p1_o =	ft_bk0_wen_p1_i                            		;
              bk1_h_wen_p0_o =	ft_bk1_wen_p0_i                            		;
              bk1_h_wen_p1_o =	ft_bk1_wen_p1_i                            		;

              bk0_h_oen_p0_o =	ft_bk0_oen_p0_i                            		;
              bk0_h_oen_p1_o =	ft_bk0_oen_p1_i                            		;
              bk1_h_oen_p0_o =	ft_bk1_oen_p0_i                            		;
              bk1_h_oen_p1_o =	ft_bk1_oen_p1_i                            		;

            bk0_h_bmask_p0_o =ft_bk0_bmask_p0_i                             	;
            bk0_h_bmask_p1_o =ft_bk0_bmask_p1_i                             	;
            bk1_h_bmask_p0_o =ft_bk1_bmask_p0_i                             	;
            bk1_h_bmask_p1_o =ft_bk1_bmask_p1_i                             	;

			  bk0_h_sp_sel_o =			   1'b0									;
			  bk1_h_sp_sel_o = 			   1'b0									;

        end
        {1'b1, USE_HI_ADR_FF },
        {1'b1, USE_HI_ADR_FE }:
        begin
            bk0_h_wdata_p0_o =fe_bk0_wdata_p0_i                             	;
            bk0_h_wdata_p1_o =fe_bk0_wdata_p1_i                             	;
            bk1_h_wdata_p0_o =fe_bk1_wdata_p0_i                             	;
            bk1_h_wdata_p1_o =fe_bk1_wdata_p1_i                             	;

		   fe_bk0_rdata_p0_o = bk0_h_rdata_p0_i                             	;
		   fe_bk0_rdata_p1_o = bk0_h_rdata_p1_i                             	;
		   fe_bk1_rdata_p0_o = bk1_h_rdata_p0_i                             	;
		   fe_bk1_rdata_p1_o = bk1_h_rdata_p1_i                             	;

              bk0_h_adr_p0_o =	fe_bk0_adr_p0_i									;
              bk0_h_adr_p1_o =	fe_bk0_adr_p1_i									;
              bk1_h_adr_p0_o =	fe_bk1_adr_p0_i									;
              bk1_h_adr_p1_o =	fe_bk1_adr_p1_i									;

              bk0_h_wen_p0_o =	fe_bk0_wen_p0_i                            		;
              bk0_h_wen_p1_o =	fe_bk0_wen_p1_i                            		;
              bk1_h_wen_p0_o =	fe_bk1_wen_p0_i                            		;
              bk1_h_wen_p1_o =	fe_bk1_wen_p1_i                            		;

              bk0_h_oen_p0_o =	fe_bk0_oen_p0_i                            		;
              bk0_h_oen_p1_o =	fe_bk0_oen_p1_i                            		;
              bk1_h_oen_p0_o =	fe_bk1_oen_p0_i                            		;
              bk1_h_oen_p1_o =	fe_bk1_oen_p1_i                            		;

            bk0_h_bmask_p0_o =fe_bk0_bmask_p0_i                             	;
            bk0_h_bmask_p1_o =fe_bk0_bmask_p1_i                             	;
            bk1_h_bmask_p0_o =fe_bk1_bmask_p0_i                             	;
            bk1_h_bmask_p1_o =fe_bk1_bmask_p1_i                             	;

			  bk0_h_sp_sel_o =			   1'b0									;
			  bk1_h_sp_sel_o = 			   1'b0									;
        end
		endcase // case

        case( {reg_eng_fld_enable_i, reg_cnfg_mem_fld_ul_i} )
        {1'b1, USE_LO_ADR_FT },
        {1'b1, USE_LO_ADR_iFT}:
        begin
            bk0_l_wdata_p0_o =ft_bk0_wdata_p0_i                             	;
            bk0_l_wdata_p1_o =ft_bk0_wdata_p1_i                             	;
            bk1_l_wdata_p0_o =ft_bk1_wdata_p0_i                             	;
            bk1_l_wdata_p1_o =ft_bk1_wdata_p1_i                             	;

		   ft_bk0_rdata_p0_o = bk0_l_rdata_p0_i                             	;
		   ft_bk0_rdata_p1_o = bk0_l_rdata_p1_i                             	;
		   ft_bk1_rdata_p0_o = bk1_l_rdata_p0_i                             	;
		   ft_bk1_rdata_p1_o = bk1_l_rdata_p1_i                             	;

              bk0_l_adr_p0_o =	ft_bk0_adr_p0_i									;
              bk0_l_adr_p1_o =	ft_bk0_adr_p1_i									;
              bk1_l_adr_p0_o =	ft_bk1_adr_p0_i									;
              bk1_l_adr_p1_o =	ft_bk1_adr_p1_i									;

              bk0_l_wen_p0_o =	ft_bk0_wen_p0_i                            		;
              bk0_l_wen_p1_o =	ft_bk0_wen_p1_i                            		;
              bk1_l_wen_p0_o =	ft_bk1_wen_p0_i                            		;
              bk1_l_wen_p1_o =	ft_bk1_wen_p1_i                            		;

              bk0_l_oen_p0_o =	ft_bk0_oen_p0_i                            		;
              bk0_l_oen_p1_o =	ft_bk0_oen_p1_i                            		;
              bk1_l_oen_p0_o =	ft_bk1_oen_p0_i                            		;
              bk1_l_oen_p1_o =	ft_bk1_oen_p1_i                            		;

            bk0_l_bmask_p0_o =ft_bk0_bmask_p0_i                             	;
            bk0_l_bmask_p1_o =ft_bk0_bmask_p1_i                             	;
            bk1_l_bmask_p0_o =ft_bk1_bmask_p0_i                             	;
            bk1_l_bmask_p1_o =ft_bk1_bmask_p1_i                             	;

			  bk0_l_sp_sel_o =			   1'b0									;
			  bk1_l_sp_sel_o =			   1'b0									;
        end
        {1'b1, USE_LO_ADR_FF },
        {1'b1, USE_LO_ADR_FE }:
        begin
            bk0_l_wdata_p0_o =fe_bk0_wdata_p0_i                             	;
            bk0_l_wdata_p1_o =fe_bk0_wdata_p1_i                             	;
            bk1_l_wdata_p0_o =fe_bk1_wdata_p0_i                             	;
            bk1_l_wdata_p1_o =fe_bk1_wdata_p1_i                             	;

		   fe_bk0_rdata_p0_o = bk0_l_rdata_p0_i                             	;
		   fe_bk0_rdata_p1_o = bk0_l_rdata_p1_i                             	;
		   fe_bk1_rdata_p0_o = bk1_l_rdata_p0_i                             	;
		   fe_bk1_rdata_p1_o = bk1_l_rdata_p1_i                             	;

              bk0_l_adr_p0_o =	fe_bk0_adr_p0_i									;
              bk0_l_adr_p1_o =	fe_bk0_adr_p1_i									;
              bk1_l_adr_p0_o =	fe_bk1_adr_p0_i									;
              bk1_l_adr_p1_o =	fe_bk1_adr_p1_i									;

              bk0_l_wen_p0_o =	fe_bk0_wen_p0_i                            		;
              bk0_l_wen_p1_o =	fe_bk0_wen_p1_i                            		;
              bk1_l_wen_p0_o =	fe_bk1_wen_p0_i                            		;
              bk1_l_wen_p1_o =	fe_bk1_wen_p1_i                            		;

              bk0_l_oen_p0_o =	fe_bk0_oen_p0_i                            		;
              bk0_l_oen_p1_o =	fe_bk0_oen_p1_i                            		;
              bk1_l_oen_p0_o =	fe_bk1_oen_p0_i                            		;
              bk1_l_oen_p1_o =	fe_bk1_oen_p1_i                            		;

            bk0_l_bmask_p0_o =fe_bk0_bmask_p0_i                             	;
            bk0_l_bmask_p1_o =fe_bk0_bmask_p1_i                             	;
            bk1_l_bmask_p0_o =fe_bk1_bmask_p0_i                             	;
            bk1_l_bmask_p1_o =fe_bk1_bmask_p1_i                             	;

			  bk0_l_sp_sel_o =			   1'b0									;
			  bk1_l_sp_sel_o =			   1'b0									;
        end
		endcase // case
    end // always @(*) begin


//-------------------------------------------------------------------------------
// Functions
//-------------------------------------------------------------------------------

//-------------------------------------------------------------------------------
// Process
//-------------------------------------------------------------------------------

	//	s1_apb_sel_r, s0_apb_sel_r
/*	always @ ( * )
	begin
		s0_apb_sel_r	= 1'b0												;
		s1_apb_sel_r	= 1'b0												;

		if(s0_apb_addr_i[APB_AWID-1] == 1'b0)
			s0_apb_sel_r	= s0_apb_sel_i									;
		 
		if(s1_apb_addr_i[APB_AWID-1] == 1'b1)
			s1_apb_sel_r	= s1_apb_sel_i									;
	end
*/
//-------------------------------------------------------------------------------
// Submodules instansiations
//-------------------------------------------------------------------------------

    apb_arbiter_2 #(
    	.ADDRW			(			APB_AWID	)
    )
    i_apb_arbiter_2 (
        .clk_i			(			   clk_i	),
        .reset_n_i		(			  nrst_i	),
        .m0_p_sel_i		(		s0_apb_sel_i	),
        .m0_p_enable_i	(	 s0_apb_enable_i	),
        .m0_p_addr_i	(	   s0_apb_addr_i	),
        .m0_p_write_i	(	  s0_apb_write_i	),
        .m0_p_strb_i	(	   s0_apb_strb_i	),
        .m0_p_wdata_i	(	  s0_apb_wdata_i	),
        .m0_p_rdata_o	(	  s0_apb_rdata_o	),
        .m0_p_ready_o	(	  s0_apb_ready_o	),
        .m0_p_slverr_o	( 	 s0_apb_slverr_o	),
        .m1_p_sel_i		(		s1_apb_sel_i	),
        .m1_p_enable_i	( 	 s1_apb_enable_i	),
        .m1_p_addr_i	(	   s1_apb_addr_i	),
        .m1_p_write_i	(	  s1_apb_write_i	),
        .m1_p_strb_i	(	   s1_apb_strb_i	),
        .m1_p_wdata_i	(	  s1_apb_wdata_i	),
        .m1_p_rdata_o	(	  s1_apb_rdata_o	),
        .m1_p_ready_o	(	  s1_apb_ready_o	),
        .m1_p_slverr_o	(	 s1_apb_slverr_o	),
        .s_p_sel_o		(	   arb_apb_sel_w	),
        .s_p_enable_o	(	arb_apb_enable_w	),
        .s_p_addr_o		(	  arb_apb_addr_w	),
        .s_p_write_o	(	 arb_apb_write_w	),
        .s_p_strb_o		(	  arb_apb_strb_w	),
        .s_p_wdata_o	(	 arb_apb_wdata_w	),
        .s_p_rdata_i	(	 arb_apb_rdata_w	),
        .s_p_ready_i	(	 arb_apb_ready_w	),
        .s_p_slverr_i	(	arb_apb_slverr_w	)
    )																			;


	apb2strobe_if  
	#(	
		.MEM_DATA_WIDTH	(	 DWID),
		.MEM_ADDR_WIDTH	(APB_AWID),
		.MEM_BMASK_WIDTH(APB_MWID)
	) 
	i_apb2strobe_if 
    (
        		.clk_i(			  clk_i	),
        	.reset_n_i(			 nrst_i	),
        	.apb_sel_i(	  arb_apb_sel_w	),
         .apb_enable_i(arb_apb_enable_w	),
          .apb_write_i(	arb_apb_write_w	),
           .apb_strb_i(	 arb_apb_strb_w ),
          .apb_ready_o(	arb_apb_ready_w	),
         .apb_slverr_o(arb_apb_slverr_w	),
           .apb_addr_i(	 arb_apb_addr_w ),
          .apb_rdata_o(	arb_apb_rdata_w ),
          .apb_wdata_i(	arb_apb_wdata_w ),
           .mem_busy_i(		 apb_busy_r	),
          .mem_rd_en_o(		apb_rd_en_w	),
          .mem_wr_en_o(		apb_wr_en_w	),
        .mem_rd_data_i(		apb_rdata_r	),
        .mem_wr_data_o(		apb_wdata_w	),
           .mem_addr_o(		 apb_addr_w	),
          .mem_bmask_o(		apb_bmask_w )
    )																			;

endmodule

