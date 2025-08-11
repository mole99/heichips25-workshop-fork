
//-------------------------------------------------------------------------------
// Company      	:   TUD			      	
// Author       	:   yaniv.nana
// E-Mail   		:   yaniv.nana@tu-dresden.de				
//
// Filename         :	fb_top_lparams.sv
// Project Name   	:   
// Subproject Name 	:   
// Description    	:   main file for FBFE constant parameters
//
// Create Date   	:   Tue Feb 21 14:49:00 2023
// Last Change   	:   $Date$
// by            	:   $Author$      or$
//-------------------------------------------------------------------------------



//-------------------------------------------------------------------------------
// Localparams
//-------------------------------------------------------------------------------



localparam		PMU_SRAM_PDRET					=		2						;


// sizes of fields in the Register File.
localparam		FB_CNFG_SIZE_NOB				=		4						;
localparam		FB_CNFG_DECIM_NOB				=		3						;
localparam		FB_CNFG_ADDR_NOB				=		12						;
localparam		FB_CNFG_SCALE_NOB				=		12						;
localparam		RP_CNFG_N_CH_NOB				= 		4						;



/*	RW		cnfg_mode_wrd	@0x00000
 *
 *	{mux_m1_apb	}	0:DMA1->m1, 1:GLBL_CTL->m1
 *	{num_of_chnl}	number of output channels (oCH)
 *	{algorithm	}	0:SIMO (iCH=1), 1:TBD		   , 2:TBD		    , 3:TBD
 *	{fb_mode	}	0:fbfe		  , 1:fb   		   , 2:TBD  		, 3:TBD
 *	{mm_resol	}	0:Byte Addr	  , 1:Word Addr
 *	{asap		}	0:Wait for Start(start_i=1), 1: Auto-continue
 */
localparam		RP_CNFG_M1_APB_NOB				=		1						;
localparam		RP_CNFG_NOCH_NOB				=		4						;
localparam		RP_CNFG_ALGO_NOB				=		2						;
localparam		RP_CNFG_FB_MODE_NOB				=		2						;
localparam		RP_CNFG_RESOL_NOB				=		1						;
localparam		RP_CNFG_ASAP_NOB				=		1						;

// word0.size
localparam	[FB_CNFG_SIZE_NOB-1:0]	// available sizes
		        FB_SIZE_4				= 'h4      	,
		        FB_SIZE_5				= 'h5      	,
		        FB_SIZE_6				= 'h6      	,
		        FB_SIZE_7				= 'h7		,
		        FB_SIZE_8				= 'h8		,
		        FB_SIZE_9				= 'h9		,
		        FB_SIZE_10				= 'hA		,
		        NUM_OF_FB_SIZES			= 'd8									;

// word0.decim
localparam	[FB_CNFG_DECIM_NOB-1:0]	// available decimations
		        FB_DECIM_1				= 'h0		,
		        FB_DECIM_2				= 'h1      	,
		        FB_DECIM_4				= 'h2      	,
		        FB_DECIM_8				= 'h3      	,
		        FB_DECIM_16				= 'h4		,
		        NUM_OF_FB_DECIMS		= 'd5									;


/*	RW		cnfg_addr_wrd	@0x00004
 *
 *	cnhl_end_adr	start address of channels configurations
 *	cnhl_base_adr 	end	  address of channels configurations
 *
 *	each address with following format: 
 * 		word0 = {12:scl_wrd_ft	, 12:scl_wrd_ift, 4:size, 3:decim	},
 * 		word1 = {16:chnl_base	, 16:chnl_end   					},
 * 		word2 = {12:input_base	, 16:input_end						},
 * 		word3 = {12:output_base	, 16:output_end						},
 *
 *	corresponding to general channel-matix:
 *
 *		^		ch_i[    0]_o[	  0],	..., ch_i[iCH-1]_o[	   0],
 *		|		ch_i[    0]_o[	  1],  	..., ch_i[iCH-1]_o[	   1],
 *		oCH		..
 *		|		..
 *		v		ch_i[	 0]_o[oCH-1], 	..., ch_i[iCH-1]_o[oCH-1].
 *				<--------------------- iCH --------------------->
 *				SIMO						MIMO
 */
localparam		RP_CNFG_END_NOB					=		16						;
localparam		RP_CNFG_BSCH_NOB				=		16						;


/*	RW			debug_wrd 	@0x00008
 *
 *	{ovf_evt_cnt}	initiate interupt/report above event count.
 *	{mode_int	}	cause by which interupt is initiated 1-hot-enc.
 *	{mode_dbg	}	configuration of error flagging causes 1-hot-enc.
 */
localparam		RP_DEBUG_ERR_OVF_EVT_NOB		=		8						;
localparam		RP_DEBUG_MODE_INT_NOB			=		3						;
localparam		RP_DEBUG_MODE_DBG_NOB			=		3						;



// 		debug_wrd.mode_dbg
localparam	[RP_DEBUG_MODE_DBG_NOB-1:0]	// debug modes
		        MODE_DBG_OFF					= 'h0		,
		        MODE_DBG_ON_DEC_OVF				= 'h1      	,
		        MODE_DBG_ON_FT_OVF				= 'h2      	,
		        MODE_DBG_ON_CFG_ERR				= 'h4							;


// 		debug_wrd.mode_int
localparam	[RP_DEBUG_MODE_INT_NOB-1:0]	// interrupt modes
		        MODE_INT_OFF					= 'h0		,
		        MODE_INT_ON_START				= 'h1      	,
		        MODE_INT_ON_READY				= 'h2      	,
		        MODE_INT_ON_ERROR				= 'h4							;



/*	RW 		enguage_wrd 	@0x0000C
 *
 *	{macro_dly	}	A_DLY pin in RM_GF22FDX_1P_RS_PD_512x32_c2_bm
 *	{macro_dlv	}	A_DLV pin in RM_GF22FDX_1P_RS_PD_512x32_c2_bm
 *	{macro_aen	}	A_AE  pin in RM_GF22FDX_1P_RS_PD_512x32_c2_bm
 *	{mgmt_f_ret	}	ctrl_force_sram_ret_i 		line to hpsn_pmu_sram
 *	{mgmt_w_chrg}	ctrl_sram_wait_precharge_i	line to hpsn_pmu_sram
 *	{mgmt_st_ret}	ctrl_sram_stay_ret_i		line to hpsn_pmu_sram
 *	{mgmt_ram_en}	ctrl_sram_enable_i			line to hpsn_pmu_sram
 *	{clk_gate_en}		
 *
 *	{start		}	0: wait to start, 1:start FBFE.
 *	{enable		}	0: finish calc & wait en, 1:enable FBFE.
 */

localparam		RP_ENGUAGE_DLY_NOB				=		3						;
localparam		RP_ENGUAGE_DLV_NOB				=		1						;
localparam		RP_ENGUAGE_AEN_NOB				=		1						;
localparam		RP_ENGUAGE_FORCE_RET_NOB		=		3						;
localparam		RP_ENGUAGE_WAIT_PRECHRG_NOB		=		8						;
localparam		RP_ENGUAGE_STAY_RET_NOB			=		1						;
//localparam		RP_ENGUAGE_RAM_ENABLE_NOB		=		1						;
localparam		RP_ENGUAGE_PMU_ENABLE_NOB		=		1						;
localparam		RP_ENGUAGE_CLK_GATE_EN_NOB		=		1						;
localparam		RP_ENGUAGE_START_NOB			=		1						;
localparam		RP_ENGUAGE_ENABLE_NOB			=		1						;




/*	RW 		status_wrd		@0x00010
 *
 *	{o_wr_prgrss}	w.r.t word3, 4bit write progress, 0/25/50/100%.
 *	{i_rd_prgrss}	w.r.t word2, 4bit read  progress, 0/25/50/100%.
 *	{error_src	}	1-hot-enc OK/FT_OVF/DEC_OVF/FT_CFG/TBD.
 *	{ready		}	1:FT machine ready, 0: FT processing past requests.
 */
localparam		RP_STAT_oWR_PRGRSS_NOB			=		4						;
localparam		RP_STAT_iRD_PRGRSS_NOB			=		4						;
localparam		RP_STAT_ERR_SRC_NOB				=		4						;
localparam		RP_STAT_RDY_NOB					=		1						;


// 		status_wrd.error_src
localparam	[RP_STAT_ERR_SRC_NOB-1:0]		// error codes
				ERR_SRC_ALL_OK					= 'h0		,
		        ERR_SRC_FT_OVF					= 'h1		,
		        ERR_SRC_DEC_OVF			    	= 'h2      	,
		        ERR_SRC_FT_CFG					= 'h4      	,
		        ERR_SRC_TBD				    	= 'h8							;





