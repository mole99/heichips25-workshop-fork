
//-------------------------------------------------------------------------------
// Company      	:   TUD			      	
// Author       	:   yaniv.nana
// E-Mail   		:   yaniv.nana@tu-dresden.de				
//
// Filename         :	mem_top_lparams.sv
// Project Name   	:   
// Subproject Name 	:   
// Description    	:   main file for MEM_CORE constant parameters
//
// Create Date   	:   Tue Feb 21 14:49:00 2023
// Last Change   	:   $Date$
// by            	:   $Author$      or$
//-------------------------------------------------------------------------------



//-------------------------------------------------------------------------------
// Localparams
//-------------------------------------------------------------------------------

// sizes of fields in the Register File.
//localparam			FB_CNFG_SIZE_NOB				=		4					;
//localparam			FB_CNFG_DECIM_NOB				=		3					;
//localparam			FB_CNFG_ADDR_NOB				=		12					;
//localparam			FB_CNFG_SCALE_NOB				=		12					;
//



/*	RW cnfg_mem_wrd 	@0x00000
 *
 *	{usage_high_adr}	1-hot-encoding for high mem teil (address 512-1023)
 *	{usage_low_adr }	1-hot-encoding for low  mem teil (address 0	 -511 )
 */
localparam		RP_CNFG_UH_ADR_NOB				=		5					;
localparam		RP_CNFG_UL_ADR_NOB				=		5					;

localparam		[RP_CNFG_UH_ADR_NOB-1:0] // use_hi_adr
				USE_HI_ADR_IDLE					= 5'h0		,
		        USE_HI_ADR_APB					= 5'h1		,
		        USE_HI_ADR_FT			    	= 5'h2      ,
		        USE_HI_ADR_iFT					= 5'h4      ,	/* <YN> consider changing */
		        USE_HI_ADR_FF			    	= 5'h8		,
		        USE_HI_ADR_FE			    	= 5'h10						;

localparam		[RP_CNFG_UL_ADR_NOB-1:0] // use_lo_adr
				USE_LO_ADR_IDLE					= 5'h0		,
		        USE_LO_ADR_APB					= 5'h1		,
		        USE_LO_ADR_FT			    	= 5'h2     	,
		        USE_LO_ADR_iFT					= 5'h4     	,	/* <YN> consider changing */
		        USE_LO_ADR_FF			    	= 5'h8		,
		        USE_LO_ADR_FE			    	= 5'h10						;



/*	RW mem_enguage_wrd 	@0x00004
 *
 *	{start			}	start memory core module
 *	{enable			}	enable memory core module
 */
localparam		RP_ENGUAGE_FLD_START_NOB		=		1					;
localparam		RP_ENGUAGE_FLD_ENABLE_NOB		=		1					;



/*	RW mem_status_wrd 	@0x00008
 *
 *	{err_access		}	1-hot-encoding error in memory access
 *	{ready			}	ready to next transaction access
 */
localparam		RP_STATUS_ERR_ACCESS_NOB		= 		4					;
localparam		RP_STATUS_READY_NOB				= 		1					;


localparam		[RP_STATUS_ERR_ACCESS_NOB-1:0]	// avail errors
					ERR_ACCESS_ALL_OK		= 'h0      	,
					ERR_ACCESS_APB_S0		= 'h1      	,
					ERR_ACCESS_FE			= 'h2      	,
					ERR_ACCESS_FT			= 'h4		,
					ERR_ACCESS_CFG			= 'h8							;





