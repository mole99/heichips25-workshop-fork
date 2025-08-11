
//-------------------------------------------------------------------------------
// Company      	:   TUD			      	
// Author       	:   yaniv.nana
// E-Mail   		:   yaniv.nana@tu-dresden.de				
//
// Filename         :	fft_defs.vh
// Project Name   	:   S4E
// Subproject Name 	:   CCFT
// Description    	:   constants and definitions for fft machine
//
// Create Date   	:   Sat Aug 20 10:40:17 2021
// Last Change   	:   $Date$
// by            	:   $Author$      or$
//-------------------------------------------------------------------------------



//-------------------------------------------------------------------------------
// constants
//-------------------------------------------------------------------------------
localparam		MAX_RE_FFT_SIZ			=			2048						;
localparam		MAX_CPX_FFT_SIZ			=			1024						;
localparam		MAX_DCT_SIZ				=			 512						;


localparam		MAX_DATA_WIDTH			=			  16						;
localparam		MAX_CPX_DATA_WIDTH		=			( 2 * MAX_DATA_WIDTH	)	;
localparam		NUM_OF_BANKS			=									2	;
localparam		BNK_DATA_WIDTH			=			MAX_CPX_DATA_WIDTH			;
localparam		BNK_ADDR_WIDTH			=			$clog2(MAX_CPX_FFT_SIZ/NUM_OF_BANKS);
localparam		MAX_SSTG				=			$clog2(MAX_CPX_FFT_SIZ  )	;


localparam		MAX_TF_RCFT				=			 MAX_RE_FFT_SIZ				;
localparam		MAX_TF_CCFT				=			(MAX_CPX_FFT_SIZ/NUM_OF_BANKS);
localparam		MAX_TF_WIDTH			=			  16						;
localparam		MAX_TF_ADR				=			$clog2(MAX_TF_CCFT)			;

localparam		RE_DATA_WIDTH			=		  	  16						;
localparam		CPX_DATA_WIDTH			=			( 2 * RE_DATA_WIDTH		)	;
localparam		RE_TF_WIDTH				=			  13						;
localparam		CPX_TF_WIDTH			=			( 2 * RE_TF_WIDTH		)	;




