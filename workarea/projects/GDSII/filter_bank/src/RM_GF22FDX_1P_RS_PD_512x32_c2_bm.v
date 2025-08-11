
//-------------------------------------------------------------------------------
// Company           :  TUD                      
// Author            :  yaniv.nana            
// E-Mail            :  yaniv.nana@tu-dresden.de
//                              
// Filename          :  RM_GF22FDX_1P_RS_PD_512x32_c2_bm.v                
// Project Name      :  FBFE
// Subproject Name   :  mem_top
// Description       :  emulator for single port single cycle SRAM macro.
//                      this emulator takes single port 512 x 32bit SRAM operates with clock
//						rate F and provides dual port synchronous SRAM with clock rate F/2.
// Macro interface	 :
//						        ________________________________________
//			                   |                                        |
//			                -->|A_DW_I[31:0]				A_DR_O[31:0]|-->
//			                -->|A_BM_I[31:0]                            |
//			                -->|A_ADDR_I[8:0]                           |
//			                -->|A_RE_I                                  |
//			                -->|A_WE_I                                  |
//			                -->|A_CLK_I                                 |
//			                   |                                        |
//			                -->|A_DLY[2:0]                              |
//			                -->|A_DLV                                   |
//			                -->|A_AE                                    |
//			                -->|A_PDRET[1:0]                            |
//			                   |________________________________________|
//
//
// Create Date       :  Wed Jan 27 10:40:17 2022 
// Last Change       :  $Date$
// by                :  $Author$      or$                       
//-------------------------------------------------------------------------------

module  RM_GF22FDX_1P_RS_PD_512x32_c2_bm
( 
	//input ports
	  A_ADDR_I	,
		A_DW_I	,
		A_BM_I	,
		A_WE_I	,
		A_RE_I	,
	   A_CLK_I	,
		 A_DLY	,
		 A_DLV	,
		  A_AE	,
	   A_PDRET	,

	//outputs ports 
		A_DR_O
)																				;

//-------------------------------------------------------------------------------
// LocalPparams
//-------------------------------------------------------------------------------
	localparam	DLY_WID		 = 3												;
	localparam	DLV_WID		 = 1												;
	localparam	AEN_WID		 = 1												;
	localparam	PDRET_WID	 = 2												;
	localparam	MEM_SIZ		 = 512												;
	localparam	AWID		 = $clog2(MEM_SIZ)									;
	localparam	DWID		 = 32												;
	
	//input ports
	input							   A_CLK_I									;
	input								A_WE_I									;
	input								A_RE_I									;
	input	[AWID		-1:0]		  A_ADDR_I									;
	input	[DWID		-1:0]		    A_DW_I									;
	input	[DWID		-1:0]		    A_BM_I									;
	input	[DLY_WID  	-1:0]			 A_DLY									;
	input	[DLV_WID  	-1:0]	  		 A_DLV									;
	input	[AEN_WID  	-1:0]	 		  A_AE									;
	input	[PDRET_WID	-1:0]		   A_PDRET									;

	//outputs ports 
	output	[DWID		-1:0]		   	A_DR_O									;
    

//-------------------------------------------------------------------------------
// Registers/Wires
//-------------------------------------------------------------------------------
	reg  	[DWID		-1:0]	  		 mem_r[0:MEM_SIZ-1]						;
	reg 	[DWID		-1:0]	   data_mask_r									;
	reg		[DWID		-1:0]	  sram_rdata_r									;


//-------------------------------------------------------------------------------
// continous assignment
//-------------------------------------------------------------------------------

	/* mask bit to byte */
	assign 	A_DR_O = sram_rdata_r												;


//-------------------------------------------------------------------------------
// process
//-------------------------------------------------------------------------------

	// data_mask_r
	always@(posedge A_CLK_I)
	begin
		data_mask_r <= A_BM_I													;
	end

	// mem_r, sram_rdata_r
	always@(posedge A_CLK_I)
	begin
		case({A_WE_I, A_RE_I})
		2'b00:
		begin
		end
		2'b01:
		begin
			sram_rdata_r 	<= mem_r[A_ADDR_I]									;
		end
		2'b10:
		begin
			mem_r[A_ADDR_I] <= (A_DW_I & A_BM_I)								;
		end
		2'b11:
		begin
			sram_rdata_r	<= (A_DW_I & A_BM_I)								;
			mem_r[A_ADDR_I] <= (A_DW_I & A_BM_I)								;
		end
		endcase
	end
	
	initial begin
		sram_rdata_r = {DWID{1'b0}}												;
	end
//-------------------------------------------------------------------------------
// Submodules
//-------------------------------------------------------------------------------


endmodule



