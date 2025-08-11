
//-------------------------------------------------------------------------------
// Company           :  TUD                      
// Author            :  yaniv.nana            
// E-Mail            :  yaniv.nana@tu-dresden.de
//                              
// Filename          :  dpram_wrap.v                
// Project Name      :  FBFE
// Subproject Name   :  mem_top
// Description       :  warper for single port single cycle SRAM macro.
//                      this wrapper takes single port 512 x 32bit SRAM operates with clock
//						rate F and provides dual port synchronous SRAM with clock rate F/2.
// Macro interface	 :
//						        ________________________________________
//			                   |                                        |
//			                ---|A_DW[31:0]                  A_DR_O[31:0]|---
//			                ---|A_BM_I[31:0]                            |
//			                ---|A_ADDR_I[8:0]                           |
//			                ---|A_RE_I                                  |
//			                ---|A_WE_I                                  |
//			                ---|A_CLK_I                                 |
//			                   |                                        |
//			                ---|A_DLY[2:0]                              |
//			                ---|A_DLV                                   |
//			                ---|A_AE                                    |
//			                ---|A_PDRET[1:0]                            |
//			                   |________________________________________|
//
// Macros signals	 :
//		Signal              Sensitivity        Signal Level        Logic               Direction   
//		------              -----------        -----               ------------        ---------   
//		A_ADDR_I[8:0]       Positive Edge      VDD                 Positive            Input       
//		A_DW_I[31:0]        Positive Edge      VDD                 Positive            Input       
//		A_BM_I[31:0]        Positive Edge      VDD                 Positive            Input       
//		A_WE_I              Positive Edge      VDD                 Positive            Input       
//		A_RE_I              Positive Edge      VDD                 Positive            Input       
//		A_CLK_I             Clock              VDD                 Positive            Input       
//		A_DOUT[31:0]        Positive Edge      VDD                 Positive            Output      
//		A_DLY[2:0]          Level              VDD                 Positive            Input       
//		A_DLV               Level              VDD                 Positive            Input       
//		A_AE                Level              VDD                 Positive            Input       
//		A_PDRET[1:0]        Level              VDD                 Positive            Input       
//
// Signal Description:
//		Signal       		Description 
//		------       		----------- 
//		A_ADDR_I[8:0]		9 address bits 
//		A_DW_I[31:0] 		32 data bits 
//		A_BM_I[31:0] 		32 bit mask bits 
//		A_WE_I       		Write enable
//		A_RE_I       		Read enable
//		A_CLK_I      		Clock pin
//		A_DOUT[31:0] 		32 data bits, registered output, no high impedance function 
//		A_DLY[2:0]   		Delay setting, adjustment of memory internal timings); recommended setting: Tie to [011]  
//		A_DLV        		Additional delay setting for memory internal timings); recommended setting: Tie to [1] 
//		A_AE         		Assist enable pin for NBL write assist; recommended setting: Tie to [1] (active assist) 
//		A_PDRET[1:0] 		Power-down and retention mode select; see section "Retention Bus Information";
//							Possible states: [00] : Standby (default), SRAM is fully operable
//							                 [10] : Power-Down, all content information is lost - for minimum static power draw
//							                 [11] : Retention, deep sleep mode - content information is preserved
//							                 [01] : Precharge, for wake-up procedure only
// Macro area		 :  0.005085 [mm^2]
//
// Create Date       :  Wed Jan 27 10:40:17 2022 
// Last Change       :  $Date$
// by                :  $Author$      or$                       
//-------------------------------------------------------------------------------

module  dpram_wrap
#( 
	parameter	DWID	 =  32 ,
	parameter	AWID	 =   9 ,
	parameter	APB_MWID =	 4
)
( 
	//input ports
	    	clk_i	,
    	   nrst_i	,
		   srst_i	,

		 data_0_i	,
		 data_1_i	,

    	  adr_0_i	,
    	  adr_1_i	,
    	  wen_0_i	,
    	  wen_1_i	, 
    	  oen_0_i	,
    	  oen_1_i	,
		bmask_0_i	,
		bmask_1_i	,
		 sp_sel_i	,

	  macro_dly_i	,
	  macro_dlv_i	,
	  macro_aen_i	,
	macro_pdret_i	,

	//outputs ports 
    	 data_0_o	,
    	 data_1_o	,
      p0_active_o	)															;

//-------------------------------------------------------------------------------
// LocalPparams
//-------------------------------------------------------------------------------
	localparam 	BIT_WID_MASK = DWID/APB_MWID									;
	localparam	DLY_WID		 = 3												;
	localparam	DLV_WID		 = 1												;
	localparam	AEN_WID		 = 1												;
	localparam	PDRET_WID	 = 2												;


	//input ports
	input						    	clk_i									;
    input							   nrst_i									;
    input							   srst_i									;

	input	[DWID		-1:0]		 data_0_i									;
	input	[DWID		-1:0]		 data_1_i									;

    input	[AWID		-1:0]		  adr_0_i									;
    input	[AWID		-1:0]		  adr_1_i									;
    input							  wen_0_i									;
    input							  wen_1_i									;
    input							  oen_0_i									;
    input							  oen_1_i									;
    input	[APB_MWID	-1:0]		bmask_0_i									;
    input	[APB_MWID	-1:0]		bmask_1_i									;
	input							 sp_sel_i									;

    input	[DLY_WID  	-1:0]	  macro_dly_i									;
    input	[DLV_WID  	-1:0]	  macro_dlv_i									;
    input	[AEN_WID  	-1:0]	  macro_aen_i									;
    input	[PDRET_WID	-1:0]	macro_pdret_i									;

	//outputs ports 
    output	[DWID		-1:0]		 data_0_o									;
    output	[DWID		-1:0]		 data_1_o									;
    output						  p0_active_o									;

//-------------------------------------------------------------------------------
// Registers/Wires
//-------------------------------------------------------------------------------
//	reg  	[DWID	-1:0]	  		 mem_r[0:MEM_SIZ-1]							;

	wire	[AWID		-1:0]	   sram_addr_s									;
    wire						  	 sram_we_s									;
    wire						  	 sram_re_s									;
    wire	[DWID	 	-1:0]	  sram_wdata_s									;
    wire	[APB_MWID	-1:0]	  sram_bmask_s									;
    wire	[DWID		-1:0]	  sram_rdata_i									;
	wire	[DWID		-1:0]	  mcro_bmask_s									;
	wire	[DWID		-1:0]	  sram_rdata_s									;

//-------------------------------------------------------------------------------
// continous assignment
//-------------------------------------------------------------------------------

	/* mask bit to byte */
/*	assign mcro_bmask_s = {	{BIT_WID_MASK{sram_bmask_s[3]}}, 
							{BIT_WID_MASK{sram_bmask_s[2]}},
							{BIT_WID_MASK{sram_bmask_s[1]}}, 
							{BIT_WID_MASK{sram_bmask_s[0]}} }					;
*/
	assign mcro_bmask_s = 32'hFFFF_FFFF											;


//-------------------------------------------------------------------------------
// Process
//-------------------------------------------------------------------------------

//-------------------------------------------------------------------------------
// Submodules
//-------------------------------------------------------------------------------

	dualport_emulator
	#(
		.MEM_DATA_WIDTH( DWID		),
		.MEM_ADDR_WIDTH( AWID		),
		.IF_BMASK_WIDTH( APB_MWID	)
	)
	i_dualport_emulator
	(
			 .clk_i	(	     clk_i	),
		 	.nrst_i	(	    nrst_i	),
		 	.srst_i	(		srst_i	),
		  .sp_sel_i	(	  sp_sel_i	),
		.if0_addr_i	( 	   adr_0_i	),
		  .if0_we_i	(	   wen_0_i	),
		  .if0_re_i	(	   oen_0_i	),
	   .if0_wdata_i	(	  data_0_i	),
	   .if0_bmask_i	(    bmask_0_i	),
	   .if0_rdata_o	(	  data_0_o	),
	  .if0_active_o	(  p0_active_o 	), 			/* can be used as driving signal for clock gate */ 
	    .if1_addr_i	( 	   adr_1_i	),
		  .if1_we_i	( 	   wen_1_i	),
		  .if1_re_i	(	   oen_1_i	),
	   .if1_wdata_i	(	  data_1_i	),
	   .if1_bmask_i	(    bmask_1_i	),
	   .if1_rdata_o	(	  data_1_o	),
	   .sram_addr_o	(  sram_addr_s	),
		 .sram_we_o	(    sram_we_s	),
		 .sram_re_o	(    sram_re_s	),
	  .sram_wdata_o	( sram_wdata_s	),
	  .sram_bmask_o	( sram_bmask_s	),
	  .sram_rdata_i	( sram_rdata_s	)
	)																			;


`ifdef PLATFORM_SKY130HD

	RM_GF22FDX_1P_RS_PD_512x32_c2_bm
	i_sram_512x32
	(
	  .A_ADDR_I		(   sram_addr_s ),
		.A_DW_I		(  sram_wdata_s ),
		.A_BM_I		(  mcro_bmask_s ),
		.A_WE_I		(	  sram_we_s ),
		.A_RE_I		(	  sram_re_s ),
	   .A_CLK_I		(		  clk_i ),
		.A_DR_O		(  sram_rdata_s ),
		 .A_DLY		(	macro_dly_i ),
		 .A_DLV		(	macro_dlv_i ),
		  .A_AE		(	macro_aen_i	),
	   .A_PDRET		( macro_pdret_i	)
	)																			;

`elsif PLATFORM_ASAP7

    fakeram7_512x32
    i_sram_512x32
    (
       .rd_out      (  sram_rdata_s ),
      .addr_in      (   sram_addr_s ),
        .we_in      (     sram_we_s & ~sram_re_s ),
        .wd_in      (      32'h0000 ),
          .clk      (         clk_i ),
        .ce_in      (     sram_we_s |  sram_re_s  )
    )                                                                           ;

`elsif PLATFORM_iHP_SG13G2

	(* keep *) RM_IHPSG13_1P_512x32_c2_bm_bist
	i_RM_IHPSG13_1P_512x32_c2_bm_bist
	(
    .A_CLK          (         clk_i ),
    .A_MEN          ( sram_we_s & sram_re_s ),
    .A_WEN          (     sram_we_s ),
    .A_REN          (     sram_re_s ),
    .A_ADDR         (   sram_addr_s ),
    .A_DIN          (  sram_wdata_s ),
    .A_DLY          (          1'b1 ),
    .A_DOUT         (  sram_rdata_s ),
    .A_BM           (  mcro_bmask_s ),
    .A_BIST_CLK     (    1'b0       ),
    .A_BIST_EN      (    1'b0       ),
    .A_BIST_MEN     (    1'b0       ),
    .A_BIST_WEN     (    1'b0       ),
    .A_BIST_REN     (    1'b0       ),
    .A_BIST_ADDR    (    1'b0       ),
    .A_BIST_DIN     (    1'b0       ),
    .A_BIST_BM      (    1'b0       )
    )                                                                           ;

`else 	/* PLATFORM_RM_GF22FDX */

	RM_GF22FDX_1P_RS_PD_512x32_c2_bm
	i_sram_512x32
	(
	  .A_ADDR_I		(   sram_addr_s ),
		.A_DW_I		(  sram_wdata_s ),
		.A_BM_I		(  mcro_bmask_s ),
		.A_WE_I		(	  sram_we_s ),
		.A_RE_I		(	  sram_re_s ),
	   .A_CLK_I		(		  clk_i ),
		.A_DR_O		(  sram_rdata_s ),
		 .A_DLY		(	macro_dly_i ),
		 .A_DLV		(	macro_dlv_i ),
		  .A_AE		(	macro_aen_i	),
	   .A_PDRET		( macro_pdret_i	)
	)																			;

`endif

endmodule



