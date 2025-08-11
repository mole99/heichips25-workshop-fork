
//-------------------------------------------------------------------------------
// Company      	:   TUD			      	
// Author       	:   yaniv.nana
// E-Mail   		:   yaniv.nana@tu-dresden.de				
//
// Filename         :	bfy_lparams.sv
// Project Name   	:   
// Subproject Name 	:   
// Description    	:   
//
// Create Date   	:   Wen April 13 09:13:00 2022
// Last Change   	:   $Date$
// by            	:   $Author$      or$
//-------------------------------------------------------------------------------


//-------------------------------------------------------------------------------
// Localparams
//-------------------------------------------------------------------------------

localparam		EXT_BFY_WID				= 				1					;
localparam		EN_ALU_WID				= 				2					;
localparam		BYP_WID 				= 				3					;
localparam		MUL_J_WID 				= 				2					;
localparam		SCL_WID 				= 				2					;
localparam		IN_CONJ_WID				= 				2					;
localparam		OU_CONJ_WID				= 				2					;


localparam 		[MUL_J_WID-1:0]			// PMJ_PM1
		        PMJ_PM1_p1				= 			 'h0		,			
		        PMJ_PM1_m1             	=			 'h1      	,
		        PMJ_PM1_pJ           	=			 'h2      	,
		        PMJ_PM1_mJ				=			 'h3      				;


localparam 		[BYP_WID-1  :0]			// BYPASS
		        BYP_FALSE				= 			 'h0		,			
		        BYP_p1	             	=			 'h1      	,
		        BYP_mJ		           	=			 'h2      	,
		        BYP_SQRT2				=			 'h3      				;




