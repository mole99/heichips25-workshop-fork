
//-------------------------------------------------------------------------------
// Company           :  TUD                      
// Author            :  yaniv.nana            
// E-Mail            :  yaniv.nana@tu-dresden.de
//                              
// Filename          :  spram_wrap.v                
// Project Name      :  FBFE
// Subproject Name   :  mem_top
// Description       :  warper for single port single cycle SRAM for simulation.
//
// Create Date       :  Wed Jan 27 10:40:17 2022 
// Last Change       :  $Date$
// by                :  $Author$      or$                       
//-------------------------------------------------------------------------------

module  wrap_spram
#( 
	parameter	DWID =  32 ,
	parameter	AWID =   9
)
( 
	//input ports
	    	clk_i	,
    	   nrst_i	,
		  wdata_i	,
			adr_i	,
			wen_i	,
			oen_i	,
		  bmask_i	,

	//outputs ports
		  rdata_o 
)																				;		
	//input ports
    input                   clk_i												;
    input                  nrst_i												;
    input  [DWID-1	  :0] wdata_i												;
    input  [AWID-1	  :0]   adr_i												;
    input                   wen_i												;
    input                   oen_i												;
    input  [DWID-1	  :0] bmask_i												;
	//outputs ports
	output [DWID-1	  :0] rdata_o												;

//-------------------------------------------------------------------------------
// LocalPparams
//-------------------------------------------------------------------------------
	localparam		 MEM_SIZ = 1 << AWID										;

    

//-------------------------------------------------------------------------------
// Registers/Wires
//-------------------------------------------------------------------------------
	reg  	[DWID		-1:0]	  		 mem_r[0:MEM_SIZ-1]						;
	reg 	[DWID		-1:0]	  sram_rdata_r									;

//-------------------------------------------------------------------------------
// continous assignment
//-------------------------------------------------------------------------------

	assign 		rdata_o	= bmask_i & sram_rdata_r								;

//-------------------------------------------------------------------------------
// process
//-------------------------------------------------------------------------------

	// mem_r, sram_rdata_r
	always@( posedge clk_i )
	begin
		case( {wen_i, oen_i} )
		2'b00:	// IDLE
		begin
		end
		2'b01:	// READ
		begin
			sram_rdata_r 	<= mem_r[adr_i] 									;
		end
		2'b10:	// WRITE
		begin
			mem_r[adr_i] 	<= wdata_i & bmask_i								;
		end
		2'b11:	// WRITE/READ (WRITE THROU)
		begin
			sram_rdata_r	<= wdata_i 											;
			mem_r[adr_i] 	<= wdata_i & bmask_i								;
		end
		endcase
	end

//-------------------------------------------------------------------------------
// Submodules
//-------------------------------------------------------------------------------

endmodule



