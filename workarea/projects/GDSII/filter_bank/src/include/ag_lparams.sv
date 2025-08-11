
//-------------------------------------------------------------------------------
// Company      	:   TUD			      	
// Author       	:   yaniv.nana
// E-Mail   		:   yaniv.nana@tu-dresden.de				
//
// Filename         :	ag_lparams.sv
// Project Name   	:   SPINNEDGE
// Subproject Name 	:   CC/iCC/RC/iCR/CT/iCT
// Description    	:   
//
// Create Date   	:   Sat Mai 28 15:13:00 2022
// Last Change   	:   $Date$
// by            	:   $Author$      or$
//-------------------------------------------------------------------------------



//-------------------------------------------------------------------------------
// Localparams
//-------------------------------------------------------------------------------

	localparam		AG_SBDI_CTL				= 4								;
    localparam 		AG_STATES_NOB			= 5								;
    localparam 		AG_MODES_NOB			= 2								;

    localparam 		[AG_MODES_NOB -1:0] // MODE_ENUM
                	AG_MODE_NULL			= 2'h0      ,
                	AG_MODE_CC	            = 2'h1      ,
                	AG_MODE_RC				= 2'h2		,
                	AG_MODE_CT				= 2'h3							;

    localparam 		[AG_STATES_NOB-1:0] // states
                	S_AG_IDLE				= SEC_IDLE	,	/* 'd0' */
                	S_AG_SEC1				= SEC_1     ,	/* 'd4' */
                	S_AG_SEC2				= SEC_2		,	/* 'd8' */
                	S_AG_SEC1_LS_PO			= 'd24     	,
                	S_AG_SEC2_TH			= 'd15		,
                	S_AG_SEC2_THp1			= 'd16		,
                	S_AG_SEC2_THp2			= 'd17		,
                	S_AG_SEC2_TL_SGL		= 'd18		,
                	S_AG_SEC2_TL_DBL0		= 'd29		,
                	S_AG_SEC2_TL_DBL1		= 'd20		,
                	NUM_OF_AG_STATES		= 'hA							;




