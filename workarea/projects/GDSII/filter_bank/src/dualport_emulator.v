
//	-------------------------------------------------------------------------------
//	Company				:	TU Dresden
//	Author				:	partzsch
//	E-Mail				:	johannes.partzsch@tu-dresden.de
//
//	Filename			:	dualport_emulator.v
//	Project Name		:	p_hpsn
//	Subproject Name		:	s_s4e
//	Description			:	2-to-1 mem. interface multiplexer with periodic switching
//							between the two interfaces and buffer registers for read
//							data meant to be used in a setting, where the two interfaces
//							run at half the frequency of the memory, and clocks are
//							synchronous, i.e. the logic of the two interfaces is clock
//							gated every second clock cycle.
//							No busy/stall signal supported due to causality: IF1 will only
//							be activated one clock later, but busy would need to be output
//							immediatly.
//
//	nrst_i		🭶🭶🭶🭶🭶🭶🭶|_____|🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶
//
//	clk_i		____|🭶🭶🭶|_____|🭶🭶🭶|_____|🭶🭶🭶|_____|🭶🭶🭶|_____|🭶🭶🭶|_____|🭶🭶🭶|_____|🭶🭶🭶
//				____________________________
//
//	sp_sel_i	_____________
//
//				_________________
//	curr_if			x			 ╳___________|🭶🭶🭶🭶🭶🭶🭶|___________|🭶🭶🭶🭶🭶🭶|___________|🭶🭶🭶
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_addr_o		x			 ╳ if0_addr_i╳ if1_addr_i ╳if0_addr_i ╳ if1_addr_i╳if0_addr_i ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_we_o		x			 ╳ if0_we_i  ╳   if1_we_i ╳  if0_we_i ╳  if1_we_i ╳			  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_re_o		x			 ╳ if0_re_i  ╳   if1_re_i ╳  if0_re_i ╳  if1_re_i ╳			  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_wdata_o	x			 ╳if0_wdata_i╳if1_wdata_i ╳if0_wdata_i╳if1_wdata_i╳			  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_bmask_o	x			 ╳if0_bmask_i╳if1_bmask_i ╳if0_bmask_i╳if1_bmask_i╳ 		  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ ___________ ___________ _____
//	sram_re_r			x			 ╳	 1'b0	 ╳   if0_re_i ╳  if1_re_i ╳  if0_re_i ╳ if0_re_i  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ________________________ _______________________ _________________
//	rdata0_r		x			 ╳	 32'h0	 			  ╳  sram_rdata_i		  ╳  sram_rdata_i
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶
//				_________________ ___________ ________________________ _______________________ _____
//	rdata1_r		x			 ╳	 32'h0	 ╳	sram_rdata_i		  ╳  sram_rdata_i		  ╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ____________ ___________ _______________________ _____
//	if0_rdata_o		x			 ╳	 32'h0	 ╳sram_rdat_i ╳sram_rdat_i╳sram_rdat_i╳sram_rdat_i╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//				_________________ ___________ ________________________ _______________________ _____
//	if1_rdata_o		x			 ╳	 32'h0	 ╳sram_rdat_i ╳sram_rdat_i╳sram_rdat_i╳sram_rdat_i╳
//				🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶  🭶🭶🭶🭶🭶🭶    🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶🭶   🭶🭶🭶
//
//	Create Date		:	Tue Jun  9 11:21:45 2020
//	Last Change		:	$Date: 2020-10-27 17:08:38 +0100 (Tue, 27 Oct 2020) $
//	by				:	$Author: partzsch$
//	Last Change		:	$Date: 2023-07-20 10:35:00$ support for single port (APB transaction)
//	by				:	$Author: Yaniv Nana$
//	-------------------------------------------------------------------------------

module dualport_emulator (
		// inputs
				clk_i,
			   nrst_i,
			   srst_i,
			 sp_sel_i,

		// interface0
		   if0_addr_i,
			 if0_we_i,
			 if0_re_i,
		  if0_wdata_i,
		  if0_bmask_i,
		  if0_rdata_o,
		 if0_active_o, /* can be used as driving signal for clock gate */

		// interface1
		   if1_addr_i,
			 if1_we_i,
			 if1_re_i,
		  if1_wdata_i,
		  if1_bmask_i,
		  if1_rdata_o,

		// mem-interface
		  sram_addr_o,
			sram_we_o,
			sram_re_o,
		 sram_wdata_o,
		 sram_bmask_o,
		 sram_rdata_i
)																				;

	localparam	DATA_ZRO 		= {32{1'b0}}									; 

	parameter MEM_DATA_WIDTH	= 32											;
	parameter MEM_ADDR_WIDTH	= 10											;
	parameter IF_BMASK_WIDTH	= 4												;

	// inputs
	input									 clk_i								;
	input									nrst_i								;
	input									srst_i								;
	input								  sp_sel_i								;

	// interface0
	input		[MEM_ADDR_WIDTH-1:0]	if0_addr_i								;
	input								  if0_we_i								;
	input								  if0_re_i								;
	input		[MEM_DATA_WIDTH-1:0]   if0_wdata_i								;
	input		[IF_BMASK_WIDTH-1:0]   if0_bmask_i								;
	output wire	[MEM_DATA_WIDTH-1:0]   if0_rdata_o								;
	output wire						  if0_active_o								;

	// interface1
	input		[MEM_ADDR_WIDTH-1:0]	if1_addr_i								;
	input								  if1_we_i								;
	input								  if1_re_i								;
	input		[MEM_DATA_WIDTH-1:0]   if1_wdata_i								;
	input		[IF_BMASK_WIDTH-1:0]   if1_bmask_i								;
	output wire	[MEM_DATA_WIDTH-1:0]   if1_rdata_o								;

	// mem-interface
	output wire	[MEM_ADDR_WIDTH-1:0]   sram_addr_o								;
	output wire							 sram_we_o								;
	output wire							 sram_re_o								;
	output wire	[MEM_DATA_WIDTH-1:0]  sram_wdata_o								;
	output wire	[IF_BMASK_WIDTH-1:0]  sram_bmask_o								;
	input		[MEM_DATA_WIDTH-1:0]  sram_rdata_i								;

//-------------------------------------------------------------------------------
// wires, registers
//-------------------------------------------------------------------------------
	reg									 curr_if_r								;
	reg									  sp_sel_r								;

	reg			[MEM_DATA_WIDTH-1:0]	  rdata0_r								;
	reg			[MEM_DATA_WIDTH-1:0]	  rdata1_r, if1_rdata_r					;
	reg									 sram_re_r								;

	wire 								  rd_if0_w, rd_if1_w					;

//-------------------------------------------------------------------------------
// Assignment
//-------------------------------------------------------------------------------

	assign	  sram_addr_o = (sp_sel_r) ? if0_addr_i :
							(curr_if_r == 1'b1) ? ( if1_addr_i) : ( if0_addr_i)	;
	assign		sram_we_o = (sp_sel_r) ? if0_we_i :
							(curr_if_r == 1'b1) ? (	  if1_we_i) : (   if0_we_i)	;
	assign		sram_re_o = (sp_sel_r) ? if0_re_i :
							(curr_if_r == 1'b1) ? (   if1_re_i) : (   if0_re_i)	;
	assign	 sram_wdata_o = (sp_sel_r) ? if0_wdata_i :
							(curr_if_r == 1'b1) ? (if1_wdata_i) : (if0_wdata_i)	;
	assign	 sram_bmask_o = (sp_sel_r) ? if0_bmask_i :
							(curr_if_r == 1'b1) ? (if1_bmask_i) : (if0_bmask_i)	;

	assign	  if0_rdata_o = (sp_sel_r) ?  sram_rdata_i :
							(rd_if0_w) ?  sram_rdata_i : rdata0_r				;
	assign	  if1_rdata_o = if1_rdata_r											;

	assign		 rd_if0_w = (curr_if_r == 1'b1) && (sram_re_r == 1'b1)			;
	assign		 rd_if1_w = (curr_if_r == 1'b0) && (sram_re_r == 1'b1)			;

	assign	 if0_active_o = (~curr_if_r) 										;

//-------------------------------------------------------------------------------
// Process
//-------------------------------------------------------------------------------
	always @(posedge clk_i or negedge nrst_i) begin
		if (nrst_i == 1'b0) begin
			 sp_sel_r	<= 1'b1													;
			curr_if_r	<= 1'b0													;
			sram_re_r	<= 1'b0													;
			 rdata0_r	<= 'h0													;
			 rdata1_r	<= 'h0													;
		end
		else if( srst_i ) begin
			 sp_sel_r	<= 1'b1													;
			curr_if_r	<= 1'b0													;
			sram_re_r	<= 1'b0													;
			 rdata0_r	<= 'h0													;
			 rdata1_r	<= 'h0													;
		end
		else begin

			// sp_sel_r, curr_if_r
			case( {sp_sel_r, sp_sel_i, curr_if_r} )
			3'b100, 3'b010:	// single to dual or dual to single
			begin
				sp_sel_r	<= sp_sel_i											;
			end
			default:
			begin
				sp_sel_r	<= sp_sel_r											;
			end
			endcase // case( {sp_sel_r, sp_sel_i, curr_if_r} )

			
			curr_if_r	 <= (sp_sel_r) ? 0: ~curr_if_r							;
			sram_re_r	 <= (sp_sel_r) ? 0: sram_re_o							;

			if ((curr_if_r == 1'b1) && (sram_re_r == 1'b1)) begin
				rdata0_r <= (sp_sel_r) ? 0: sram_rdata_i						;
			end

			if ((curr_if_r == 1'b0) && (sram_re_r == 1'b1)) begin
				rdata1_r <= (sp_sel_r) ? 0: sram_rdata_i						;
			end

			if1_rdata_r	 <= (sp_sel_r) ?  DATA_ZRO	   :
							(rd_if1_w) ?  sram_rdata_i : rdata1_r				;

		end
	end


//-------------------------------------------------------------------------------
// Submodules
//-------------------------------------------------------------------------------

endmodule

