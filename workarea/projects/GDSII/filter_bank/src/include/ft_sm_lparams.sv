//-------------------------------------------------------------------------------
//	Company				:   TUD
//	Author				:   yaniv.nana
//	E-Mail				:	yaniv.nana@tu-dresden.de
//
//	Filename			:	ft_sm_lparams.sv
//	Project Name		:	S4E
//	Subproject Name		:   FT
//	Description			:
//
//	Create Date			:   Tue July 19 09:57:00 2022	suppotrs CC/iCC
//	Last Change			:	Wen Aug	 30 10:00:00 2023	suppotrs CC/iCC/RC/CT
//	Last Change			:	???					 2023	suppotrs CC/iCC/RC/CT/iCR/iCT
//														
//	by					:	$Author$      or$
//-------------------------------------------------------------------------------



//-------------------------------------------------------------------------------
// Localparams
//-------------------------------------------------------------------------------


// sizes of fields in the Register File.
localparam		FT_SM_MAIN_NOB			= 				3					;
//localparam	FT_SM_INTR_NOB			= 				4 					;


// main SM handling the 
localparam 		[FT_SM_MAIN_NOB-1:0]		// 
				SM_MAIN_IDLE			= 'h0		,
				SM_MAIN_COMP_CC			= 'h1		,
				SM_MAIN_COMP_RC        	= 'h2      	,
				SM_MAIN_COMP_CT			= 'h3      	,
				SM_MAIN_SGNL_READY		= 'h4      	,
				SM_MAIN_WAIT			= 'h5		,
				NUM_OF_STATES_SM_MAIN   = 'd6								;

				/*SM_MAIN_WAIT_COMPLETE	= 'h5      	,*/

