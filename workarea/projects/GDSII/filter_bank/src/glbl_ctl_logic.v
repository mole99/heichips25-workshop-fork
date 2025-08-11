/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: glbl_ctl_logic
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module glbl_ctl_logic (
        clk_i,
        nrst_i,
        apb_prg_sel_o,
        apb_prg_enable_o,
        apb_prg_addr_o,
        apb_prg_wdata_o,
        apb_prg_write_o,
        apb_prg_strb_o,
        apb_prg_prot_o,
        apb_prg_ready_i,
        apb_prg_rdata_i,
        apb_prg_slverr_i,
        acc_ready_o,
        ctrl_th1_ready_o,
        ctrl_th2_ready_o,
        ctrl_th3_ready_o,
        module_idx1_o,
        th1_pc_o,
        module_idx2_o,
        th2_pc_o,
        module_idx3_o,
        th3_pc_o,
        log_op_start_o,
        log_op_ready_i,
        transforms_start_o,
        transforms_ready_i,
        conv1d_fir_start_o,
        conv1d_fir_ready_i,
        rnn_start_o,
        rnn_ready_i,
        mult_start_o,
        mult_ready_i,
        melfb_start_o,
        melfb_ready_i,
        rf_cmd_start_addr1_i,
        rf_cmd_start_addr2_i,
        rf_cmd_start_addr3_i,
        rf_log_cmd_len_i,
        rf_tf_cmd_len_i,
        rf_conv_cmd_len_i,
        rf_rnn_cmd_len_i,
        rf_mult_cmd_len_i,
        rf_melfb_cmd_len_i,
        rf_cfg_log_addr_i,
        rf_cfg_tf_addr_i,
        rf_cfg_conv_addr_i,
        rf_cfg_rnn_addr_i,
        rf_cfg_mult_addr_i,
        rf_cfg_melfb_addr_i,
        rf_threads_en_i,
        rf_soft_reset_i,
        rf_cfg_done_i,
        rf_stop_i,
        rf_start_i,
        mem_stall_i,
        mem_rd_en_o,
        mem_wr_en_o,
        mem_rd_data_i,
        mem_wr_data_o,
        mem_addr_o,
        mem_bmask_o,
        interrupt_o
    );

    /* icglue keep begin preparameters *//* icglue keep end */
    parameter MEM_DATA_WIDTH          = 32;
    parameter MEM_ADDR_WIDTH          = 16;
    parameter IF_BMASK_WIDTH          = 4;
    parameter P_ADDR_WIDTH            = 32;
    parameter P_DATA_WIDTH            = 32;
    parameter P_IMPL_VARIABLE_LATENCY = 1;
    parameter CMD1_LEN_WIDTH          = 3;
    parameter CMD2_LEN_WIDTH          = 5;
    parameter CMD3_LEN_WIDTH          = 5;
    /* icglue keep begin parameters */
	localparam CMD_DEPTH			= 2;
	`ifdef SIMULATION
		parameter IDLE				=	"idle";
		parameter WAIT_CONFIG		=	"wait_config";
		parameter RD_CMD			=	"rd_cmd";
		parameter CMD_DECODE		=	"cmd_decode";
		parameter CMD_BEAT			=	"cmd_beat";
		parameter RD_CONFIG			=	"rd_config";
		parameter CONFIG_IN			=	"config_in";
		parameter WRITE_RF_T1		=	"write_rf_t1";
		parameter WRITE_RF_T2		=	"write_rf_t2";
		parameter WRITE_RF_T3		=	"write_rf_t3";
		parameter ONLY_CFG_BEAT		=	"only_cfg_beat";
		parameter ACC_TRIGGER		=	"acc_trigger";
		parameter WAIT_ACC_DONE		=	"wait_acc_done";
		parameter WAIT_CMD			=	"wait_cmd";
		parameter UNKNOWN			=	"unknown";
		parameter STATE_WIDTH		=	120;
	`else
		parameter IDLE				=	4'd0;
		parameter WAIT_CONFIG		=	4'd1;
		parameter RD_CMD			=	4'd2;
		parameter CMD_DECODE		=	4'd3;
		parameter CMD_BEAT			=	4'd4;
		parameter RD_CONFIG			=	4'd5;
		parameter CONFIG_IN			=	4'd6;
		parameter WRITE_RF_T1		=	4'd7;
		parameter WRITE_RF_T2		=	4'd8;
		parameter WRITE_RF_T3		=	4'd9;
		parameter ONLY_CFG_BEAT		=	4'd10;
		parameter ACC_TRIGGER		=	4'd11;
		parameter WAIT_ACC_DONE		=	4'd12;
		parameter WAIT_CMD			=	4'd13;
		parameter UNKNOWN			=	4'd14;
		parameter STATE_WIDTH		=	4;
	`endif

	//===================================
	//| th1=>log,tf.	low priority	|
	//| th2=>conv.		middle priority	|
	//| th3=>rnn.		high priority	|
	//===================================

	/* icglue keep end */

    input                       clk_i;
    input                       nrst_i;
    output                      apb_prg_sel_o;
    output                      apb_prg_enable_o;
    output   [P_ADDR_WIDTH-1:0] apb_prg_addr_o;
    output   [P_DATA_WIDTH-1:0] apb_prg_wdata_o;
    output                      apb_prg_write_o;
    output                [3:0] apb_prg_strb_o;
    output                [2:0] apb_prg_prot_o;
    input                       apb_prg_ready_i;
    input    [P_DATA_WIDTH-1:0] apb_prg_rdata_i;
    input                       apb_prg_slverr_i;
    output                      acc_ready_o;
    output                      ctrl_th1_ready_o;
    output                      ctrl_th2_ready_o;
    output                      ctrl_th3_ready_o;
    output                [2:0] module_idx1_o;
    output               [15:0] th1_pc_o;
    output                [2:0] module_idx2_o;
    output               [15:0] th2_pc_o;
    output                [2:0] module_idx3_o;
    output               [15:0] th3_pc_o;
    output                      log_op_start_o;
    input                       log_op_ready_i;
    output                      transforms_start_o;
    input                       transforms_ready_i;
    output                      conv1d_fir_start_o;
    input                       conv1d_fir_ready_i;
    output                      rnn_start_o;
    input                       rnn_ready_i;
    output                      mult_start_o;
    input                       mult_ready_i;
    output                      melfb_start_o;
    input                       melfb_ready_i;
    input  [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr1_i;
    input  [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr2_i;
    input  [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr3_i;
    input  [CMD1_LEN_WIDTH-1:0] rf_log_cmd_len_i;
    input  [CMD1_LEN_WIDTH-1:0] rf_tf_cmd_len_i;
    input  [CMD2_LEN_WIDTH-1:0] rf_conv_cmd_len_i;
    input  [CMD3_LEN_WIDTH-1:0] rf_rnn_cmd_len_i;
    input  [CMD1_LEN_WIDTH-1:0] rf_mult_cmd_len_i;
    input  [CMD1_LEN_WIDTH-1:0] rf_melfb_cmd_len_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_log_addr_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_tf_addr_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_conv_addr_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_rnn_addr_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_mult_addr_i;
    input    [P_ADDR_WIDTH-1:0] rf_cfg_melfb_addr_i;
    input                 [2:0] rf_threads_en_i;
    input                       rf_soft_reset_i;
    input                       rf_cfg_done_i;
    input                       rf_stop_i;
    input                       rf_start_i;
    input                       mem_stall_i;
    output                      mem_rd_en_o;
    output                      mem_wr_en_o;
    input  [MEM_DATA_WIDTH-1:0] mem_rd_data_i;
    output [MEM_DATA_WIDTH-1:0] mem_wr_data_o;
    output [MEM_ADDR_WIDTH-1:0] mem_addr_o;
    output [IF_BMASK_WIDTH-1:0] mem_bmask_o;
    output                [8:0] interrupt_o;
    /* icglue keep begin declarations */
    reg								log_op_start_o;
    reg								mult_start_o;
    reg								melfb_start_o;
    reg								transforms_start_o;
    reg								conv1d_fir_start_o;
    reg								rnn_start_o;

    reg								ctrl_th1_ready_o;
    reg								ctrl_th2_ready_o;
    reg								ctrl_th3_ready_o;

	reg								psel_o;
	reg								penable_o;
	reg		[P_ADDR_WIDTH-1:0]		paddr_o;
	reg		[P_DATA_WIDTH-1:0]		pwdata_o;
	reg								pwrite_o;

	reg		[STATE_WIDTH-1:0]		state1_r;
	reg		[STATE_WIDTH-1:0]		nxt_state1_r;
	reg		[STATE_WIDTH-1:0]		state2_r;
	reg		[STATE_WIDTH-1:0]		nxt_state2_r;
	reg		[STATE_WIDTH-1:0]		state3_r;
	reg		[STATE_WIDTH-1:0]		nxt_state3_r;

	reg		[MEM_DATA_WIDTH-1:0]	th1_cmd_r[0:CMD_DEPTH-1];
	reg		[MEM_DATA_WIDTH-1:0]	th2_cmd_r[0:CMD_DEPTH-1];
	reg		[MEM_DATA_WIDTH-1:0]	th3_cmd_r[0:CMD_DEPTH-1];
	reg								th1_cmd_en_r;
	reg								th2_cmd_en_r;
	reg								th3_cmd_en_r;

	reg		[CMD1_LEN_WIDTH-1:0]	th1_cmd_cnt_r;
	reg								th1_cnt_en_cmd_r;
	reg								th1_cnt_en_cmd1_r;
	reg		[CMD2_LEN_WIDTH-1:0]	conv_cmd_cnt_r;
	reg		[CMD3_LEN_WIDTH-1:0]	rnn_cmd_cnt_r;
	reg								log_op_cnt_en_r;
	reg								transforms_cnt_en_r;
	reg								mult_cnt_en_r;
	reg								melfb_cnt_en_r;
	reg								conv1d_fir_cnt_en_r;
	reg								conv1d_fir_cnt_en_cmd_r;
	reg								conv1d_fir_cnt_en_cmd1_r;
	reg								rnn_cnt_en_r;
	reg								rnn_cnt_en_cmd_r;
	reg								rnn_cnt_en_cmd1_r;

    reg								th1_psel_r;
    reg								th1_penable_r;
    reg		[P_ADDR_WIDTH-1:0]		th1_paddr_r;
    reg		[P_DATA_WIDTH-1:0]		th1_pwdata_r;
    reg								th1_pwrite_r;
	reg								th1_active_r;
	reg								th1_apb_req_r;

    reg								th2_psel_r;
    reg								th2_penable_r;
    reg		[P_ADDR_WIDTH-1:0]		th2_paddr_r;
    reg		[P_DATA_WIDTH-1:0]		th2_pwdata_r;
    reg								th2_pwrite_r;
	reg								th2_active_r;
	reg								th2_apb_req_r;

    reg								th3_psel_r;
    reg								th3_penable_r;
    reg		[P_ADDR_WIDTH-1:0]		th3_paddr_r;
    reg		[P_DATA_WIDTH-1:0]		th3_pwdata_r;
    reg								th3_pwrite_r;
	reg								th3_active_r;
	reg								th3_apb_req_r;

	reg		[MEM_ADDR_WIDTH-1:0]	thread1_addr_r;
	reg								thread1_rden_r;
	reg								thread1_rd_addr_en_r;
	reg								thread1_addr_ret_r;
	reg		[MEM_ADDR_WIDTH-1:0]	thread2_addr_r;
	reg								thread2_rden_r;
	reg								thread2_rd_addr_en_r;
	reg								thread2_addr_ret_r;
	reg		[MEM_ADDR_WIDTH-1:0]	thread3_addr_r;
	reg								thread3_rden_r;
	reg								thread3_rd_addr_en_r;
	reg								thread3_addr_ret_r;
	reg		[P_ADDR_WIDTH-1:0]		cfg_th1_addr_r;
	reg								cfg_th1_addr_cmd_r;
	reg								cfg_th1_wren_r;
	reg								cfg_log_addr_set_r;
	reg								cfg_tf_addr_set_r;
	reg								cfg_mult_addr_set_r;
	reg								cfg_melfb_addr_set_r;
	reg		[P_ADDR_WIDTH-1:0]		cfg_conv_addr_r;
	reg								cfg_conv_wren_r;
	reg								cfg_conv_addr_ret_r;
	reg								cfg_conv_addr_cmd_r;
	reg		[P_ADDR_WIDTH-1:0]		cfg_rnn_addr_r;
	reg								cfg_rnn_wren_r;
	reg								cfg_rnn_addr_ret_r;
	reg								cfg_rnn_addr_cmd_r;

	reg								th1_done_r;
	reg								th2_done_r;
	reg								th3_done_r;

    reg					[2:0]		module_idx1_o;
    reg					[2:0]		module_idx2_o;
    reg					[2:0]		module_idx3_o;
    reg					[15:0]		th1_pc_o;
    reg					[15:0]		th2_pc_o;
    reg					[15:0]		th3_pc_o;

    wire                [8:0]       ready_vec_s;
    reg                 [8:0]       ready_vec_r;
	/* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code */
	//============================
	// threads and cfg addr
	//============================
	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				thread1_addr_r		<= {MEM_ADDR_WIDTH{1'b0}};
				thread2_addr_r		<= {MEM_ADDR_WIDTH{1'b0}};
				thread3_addr_r		<= {MEM_ADDR_WIDTH{1'b0}};
				cfg_th1_addr_r		<= {P_ADDR_WIDTH{1'b0}};
				cfg_conv_addr_r		<= {P_ADDR_WIDTH{1'b0}};
				cfg_rnn_addr_r		<= {P_ADDR_WIDTH{1'b0}};
				th1_pc_o			<= 'h0;
				th2_pc_o			<= 'h0;
				th3_pc_o			<= 'h0;
			end
			else if (rf_cfg_done_i) begin
				thread1_addr_r		<= rf_cmd_start_addr1_i;
				thread2_addr_r		<= rf_cmd_start_addr2_i;
				thread3_addr_r		<= rf_cmd_start_addr3_i;
				cfg_th1_addr_r		<= rf_cfg_mult_addr_i;
				cfg_conv_addr_r		<= rf_cfg_conv_addr_i;
				cfg_rnn_addr_r		<= rf_cfg_rnn_addr_i;
			end
			else begin
				if (thread1_addr_ret_r)
					thread1_addr_r <= rf_cmd_start_addr1_i;
				else if (thread1_rd_addr_en_r) begin
					thread1_addr_r <= thread1_addr_r + 4;
					th1_pc_o <= thread1_addr_r;
				end

				if (thread2_addr_ret_r)
					thread2_addr_r <= rf_cmd_start_addr2_i;
				else if (thread2_rd_addr_en_r) begin
					thread2_addr_r <= thread2_addr_r + 4;
					th2_pc_o <= thread2_addr_r;
				end

				if (thread3_addr_ret_r)
					thread3_addr_r <= rf_cmd_start_addr3_i;
				else if (thread3_rd_addr_en_r) begin
					thread3_addr_r <= thread3_addr_r + 4;
					th3_pc_o <= thread3_addr_r;
				end

				if (cfg_log_addr_set_r)
					cfg_th1_addr_r <= rf_cfg_log_addr_i;
				else if (cfg_tf_addr_set_r)
					cfg_th1_addr_r <= rf_cfg_tf_addr_i;
				else if (cfg_mult_addr_set_r)
					cfg_th1_addr_r <= rf_cfg_mult_addr_i;
				else if (cfg_melfb_addr_set_r)
					cfg_th1_addr_r <= rf_cfg_melfb_addr_i;
				else if (cfg_th1_addr_cmd_r)
					cfg_th1_addr_r <= mem_rd_data_i[23:0];
				else if (cfg_th1_wren_r)
					cfg_th1_addr_r <= cfg_th1_addr_r + 4;

				if (cfg_conv_addr_ret_r)
					cfg_conv_addr_r <= rf_cfg_conv_addr_i;
				else if (cfg_conv_addr_cmd_r)
					cfg_conv_addr_r <= mem_rd_data_i[23:0];
				else if (cfg_conv_wren_r)
					cfg_conv_addr_r <= cfg_conv_addr_r + 4;

				if (cfg_rnn_addr_ret_r)
					cfg_rnn_addr_r <= rf_cfg_rnn_addr_i;
				else if (cfg_rnn_addr_cmd_r)
					cfg_rnn_addr_r <= mem_rd_data_i[23:0];
				else if (cfg_rnn_wren_r)
					cfg_rnn_addr_r <= cfg_rnn_addr_r + 4;

			end
		end

	//============================
	// FSM
	//============================
	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				state1_r	<=	IDLE;
				state2_r	<=	IDLE;
				state3_r	<=	IDLE;
			end
			else if (rf_stop_i || rf_soft_reset_i) begin
				state1_r	<=	IDLE;
				state2_r	<=	IDLE;
				state3_r	<=	IDLE;
			end
			else begin
				state1_r	<=	nxt_state1_r;
				state2_r	<=	nxt_state2_r;
				state3_r	<=	nxt_state3_r;
			end
		end

	// th1
	always @ (*)
		begin
		nxt_state1_r = state1_r;
		case (state1_r)
		IDLE:			begin
							if (rf_threads_en_i[0]) begin
								if (rf_start_i)
									nxt_state1_r = WAIT_CONFIG;
								else
									nxt_state1_r = IDLE;
							end
							else
								nxt_state1_r = IDLE;
						end
		WAIT_CONFIG:	begin
							if (rf_cfg_done_i)
								nxt_state1_r = RD_CMD;
							else
								nxt_state1_r = WAIT_CONFIG;
						end
		RD_CMD:			begin
							if ((!mem_stall_i)&&(!thread2_rden_r)&&(!thread3_rden_r))
								nxt_state1_r = CMD_DECODE;
							else
								nxt_state1_r = RD_CMD;
						end
		CMD_DECODE:		begin
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd7)
									nxt_state1_r = WAIT_CMD;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd1)
									nxt_state1_r = WRITE_RF_T1;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd2)
									nxt_state1_r = WRITE_RF_T1;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd3)
									nxt_state1_r = WRITE_RF_T1;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd6)
									nxt_state1_r = WRITE_RF_T1;
								else
									nxt_state1_r = UNKNOWN;
							end
							else begin	// option-1
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd1)
									nxt_state1_r = CMD_BEAT;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd2)
									nxt_state1_r = CMD_BEAT;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd3)
									nxt_state1_r = CMD_BEAT;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd6)
									nxt_state1_r = CMD_BEAT;
								else
									nxt_state1_r = UNKNOWN;
							end
						end
		CMD_BEAT:		nxt_state1_r = RD_CONFIG;
		RD_CONFIG:		begin
							if ((!mem_stall_i)&&(!thread2_rden_r)&&(!thread3_rden_r))
								nxt_state1_r = CONFIG_IN;
							else
								nxt_state1_r = RD_CONFIG;
						end
		CONFIG_IN:		begin
							if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1)
								nxt_state1_r = WRITE_RF_T1;
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2)
								nxt_state1_r = WRITE_RF_T1;
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3)
								nxt_state1_r = WRITE_RF_T1;
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6)
								nxt_state1_r = WRITE_RF_T1;
							else
								nxt_state1_r = UNKNOWN;
						end
		WRITE_RF_T1:	begin
							if ((!th2_apb_req_r) && (!th3_apb_req_r) && (!th2_active_r) && (!th3_active_r))
								nxt_state1_r = WRITE_RF_T2;
							else
								nxt_state1_r = WRITE_RF_T1;
						end
		WRITE_RF_T2:	begin
							if (apb_prg_ready_i)
								nxt_state1_r = WRITE_RF_T3;
							else
								nxt_state1_r = WRITE_RF_T2;
						end
		WRITE_RF_T3:	begin
							if (!th1_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
									if (th1_cmd_cnt_r==rf_log_cmd_len_i-1)
										nxt_state1_r = ACC_TRIGGER;
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
									if (th1_cmd_cnt_r==rf_tf_cmd_len_i-1)
										nxt_state1_r = ACC_TRIGGER;
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
									if (th1_cmd_cnt_r==rf_mult_cmd_len_i-1)
										nxt_state1_r = ACC_TRIGGER;
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
									if (th1_cmd_cnt_r==rf_melfb_cmd_len_i-1)
										nxt_state1_r = ACC_TRIGGER;
									else
										nxt_state1_r = RD_CONFIG;
								end
								else
									nxt_state1_r = UNKNOWN;
							end
							else begin
								if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
									if (th1_cmd_cnt_r==(th1_cmd_r[0][27-:3])) begin
										if (th1_cmd_r[0][24])
											nxt_state1_r = ACC_TRIGGER;
										else
											nxt_state1_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
									if (th1_cmd_cnt_r==(th1_cmd_r[0][27-:3])) begin
										if (th1_cmd_r[0][24])
											nxt_state1_r = ACC_TRIGGER;
										else
											nxt_state1_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
									if (th1_cmd_cnt_r==(th1_cmd_r[0][27-:3])) begin
										if (th1_cmd_r[0][24])
											nxt_state1_r = ACC_TRIGGER;
										else
											nxt_state1_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state1_r = RD_CONFIG;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
									if (th1_cmd_cnt_r==(th1_cmd_r[0][27-:3])) begin
										if (th1_cmd_r[0][24])
											nxt_state1_r = ACC_TRIGGER;
										else
											nxt_state1_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state1_r = RD_CONFIG;
								end
								else
									nxt_state1_r = UNKNOWN;
							end
						end
		ONLY_CFG_BEAT:	begin
							nxt_state1_r = RD_CMD;
						end
		ACC_TRIGGER:	begin
							if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
								if (log_op_ready_i)
									nxt_state1_r = WAIT_ACC_DONE;
								else
									nxt_state1_r = ACC_TRIGGER;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
								if (transforms_ready_i)
									nxt_state1_r = WAIT_ACC_DONE;
								else
									nxt_state1_r = ACC_TRIGGER;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
								if (mult_ready_i)
									nxt_state1_r = WAIT_ACC_DONE;
								else
									nxt_state1_r = ACC_TRIGGER;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
								if (melfb_ready_i)
									nxt_state1_r = WAIT_ACC_DONE;
								else
									nxt_state1_r = ACC_TRIGGER;
							end
							else
								nxt_state1_r = UNKNOWN;
						end
		WAIT_ACC_DONE:	begin
							if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
								if (log_op_ready_i)
									nxt_state1_r = RD_CMD;
								else
									nxt_state1_r = WAIT_ACC_DONE;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
								if (transforms_ready_i)
									nxt_state1_r = RD_CMD;
								else
									nxt_state1_r = WAIT_ACC_DONE;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
								if (mult_ready_i)
									nxt_state1_r = RD_CMD;
								else
									nxt_state1_r = WAIT_ACC_DONE;
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
								if (melfb_ready_i)
									nxt_state1_r = RD_CMD;
								else
									nxt_state1_r = WAIT_ACC_DONE;
							end
							else
								nxt_state1_r = UNKNOWN;
						end
		UNKNOWN:		nxt_state1_r = IDLE;
		WAIT_CMD:		begin
							if (th2_done_r && th3_done_r)
								nxt_state1_r = IDLE;
							else
								nxt_state1_r = WAIT_CMD;
						end
		default:		nxt_state1_r = IDLE;
		endcase
		end

	// th2
	always @ (*)
		begin
		nxt_state2_r = state2_r;
		case (state2_r)
		IDLE:			begin
							if (rf_threads_en_i[1]) begin
								if (rf_start_i)
									nxt_state2_r = WAIT_CONFIG;
								else
									nxt_state2_r = IDLE;
							end
							else
								nxt_state2_r = IDLE;
						end
		WAIT_CONFIG:	begin
							if (rf_cfg_done_i)
								nxt_state2_r = RD_CMD;
							else
								nxt_state2_r = WAIT_CONFIG;
						end
		RD_CMD:			begin
							if ((!mem_stall_i)&&(!thread3_rden_r))
								nxt_state2_r = CMD_DECODE;
							else
								nxt_state2_r = RD_CMD;
						end
		CMD_DECODE:		begin
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd7)
									nxt_state2_r = WAIT_CMD;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd5)
									nxt_state2_r = WRITE_RF_T1;
								else
									nxt_state2_r = UNKNOWN;
							end
							else begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd5)
									nxt_state2_r = CMD_BEAT;
								else
									nxt_state2_r = UNKNOWN;
							end
						end
		CMD_BEAT:		nxt_state2_r = RD_CONFIG;
		RD_CONFIG:		begin
							if ((!mem_stall_i)&&(!thread3_rden_r))
								nxt_state2_r = CONFIG_IN;
							else
								nxt_state2_r = RD_CONFIG;
						end
		CONFIG_IN:		begin
							if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5)
								nxt_state2_r = WRITE_RF_T1;
							else
								nxt_state2_r = UNKNOWN;
						end
		WRITE_RF_T1:	begin
							if ((!th3_apb_req_r) && (!th3_active_r) && (!th1_active_r))
								nxt_state2_r = WRITE_RF_T2;
							else
								nxt_state2_r = WRITE_RF_T1;
						end
		WRITE_RF_T2:	begin
							if (apb_prg_ready_i)
								nxt_state2_r = WRITE_RF_T3;
							else
								nxt_state2_r = WRITE_RF_T2;
						end
		WRITE_RF_T3:	begin
							if (!th2_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									if (conv_cmd_cnt_r==rf_conv_cmd_len_i-1)
										nxt_state2_r = ACC_TRIGGER;
									else
										nxt_state2_r = RD_CONFIG;
								end
								else
									nxt_state2_r = UNKNOWN;
							end
							else begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									if (conv_cmd_cnt_r==(th2_cmd_r[0][27-:3])) begin
										if (th2_cmd_r[0][24])
											nxt_state2_r = ACC_TRIGGER;
										else
											nxt_state2_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state2_r = RD_CONFIG;
								end
								else
									nxt_state2_r = UNKNOWN;
							end
						end
		ONLY_CFG_BEAT:	begin
							nxt_state2_r = RD_CMD;
						end
		ACC_TRIGGER:	begin
							if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
								if (conv1d_fir_ready_i)
									nxt_state2_r = WAIT_ACC_DONE;
								else
									nxt_state2_r = ACC_TRIGGER;
							end
							else
								nxt_state2_r = UNKNOWN;
						end
		WAIT_ACC_DONE:	begin
							if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
								if (conv1d_fir_ready_i)
									nxt_state2_r = RD_CMD;
								else
									nxt_state2_r = WAIT_ACC_DONE;
							end
							else
								nxt_state2_r = UNKNOWN;
						end
		WAIT_CMD:		begin
							if (th1_done_r && th3_done_r)
								nxt_state2_r = IDLE;
							else
								nxt_state2_r = WAIT_CMD;
						end
		UNKNOWN:		nxt_state2_r = IDLE;
		default:		nxt_state2_r = IDLE;
		endcase
		end

	// th3
	always @ (*)
		begin
		nxt_state3_r = state3_r;
		case (state3_r)
		IDLE:			begin
							if (rf_threads_en_i[2]) begin
								if (rf_start_i)
									nxt_state3_r = WAIT_CONFIG;
								else
									nxt_state3_r = IDLE;
							end
							else
								nxt_state3_r = IDLE;
						end
		WAIT_CONFIG:	begin
							if (rf_cfg_done_i)
								nxt_state3_r = RD_CMD;
							else
								nxt_state3_r = WAIT_CONFIG;
						end
		RD_CMD:			begin
							if (!mem_stall_i)
								nxt_state3_r = CMD_DECODE;
							else
								nxt_state3_r = RD_CMD;
						end
		CMD_DECODE:		begin
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd7)
									nxt_state3_r = WAIT_CMD;
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd4)
									nxt_state3_r = WRITE_RF_T1;
								else
									nxt_state3_r = UNKNOWN;
							end
							else begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd4)
									nxt_state3_r = CMD_BEAT;
								else
									nxt_state3_r = UNKNOWN;
							end
						end
		CMD_BEAT:		nxt_state3_r = RD_CONFIG;
		RD_CONFIG:		begin
							if (!mem_stall_i)
								nxt_state3_r = CONFIG_IN;
							else
								nxt_state3_r = RD_CONFIG;
						end
		CONFIG_IN:		begin
							if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4)
								nxt_state3_r = WRITE_RF_T1;
							else
								nxt_state3_r = UNKNOWN;
						end
		WRITE_RF_T1:	begin
							if ((!th2_active_r) && (!th1_active_r))
								nxt_state3_r = WRITE_RF_T2;
							else
								nxt_state3_r = WRITE_RF_T1;
						end
		WRITE_RF_T2:	begin
							if (apb_prg_ready_i)
								nxt_state3_r = WRITE_RF_T3;
							else
								nxt_state3_r = WRITE_RF_T2;
						end
		WRITE_RF_T3:	begin
							if (!th3_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									if (rnn_cmd_cnt_r==rf_rnn_cmd_len_i-1)
										nxt_state3_r = ACC_TRIGGER;
									else
										nxt_state3_r = RD_CONFIG;
								end
								else
									nxt_state3_r = UNKNOWN;
							end
							else begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									if (rnn_cmd_cnt_r==(th3_cmd_r[0][27-:3])) begin
										if (th3_cmd_r[0][24])
											nxt_state3_r = ACC_TRIGGER;
										else
											nxt_state3_r = ONLY_CFG_BEAT;
									end
									else
										nxt_state3_r = RD_CONFIG;
								end
								else
									nxt_state3_r = UNKNOWN;
							end
						end
		ONLY_CFG_BEAT:	begin
							nxt_state3_r = RD_CMD;
						end
		ACC_TRIGGER:	begin
							if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
								if (rnn_ready_i)
									nxt_state3_r = WAIT_ACC_DONE;
								else
									nxt_state3_r = ACC_TRIGGER;
							end
							else
								nxt_state3_r = UNKNOWN;
						end
		WAIT_ACC_DONE:	begin
							if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
								if (rnn_ready_i)
									nxt_state3_r = RD_CMD;
								else
									nxt_state3_r = WAIT_ACC_DONE;
							end
							else
								nxt_state3_r = UNKNOWN;
						end
		WAIT_CMD:		begin
							if (th1_done_r && th2_done_r)
								nxt_state3_r = IDLE;
							else
								nxt_state3_r = WAIT_CMD;
						end
		UNKNOWN:		nxt_state3_r = IDLE;
		default:		nxt_state3_r = IDLE;
		endcase
		end

	//============================
	// control signals
	//============================
	assign apb_prg_prot_o = 3'h0;
	assign apb_prg_strb_o = 4'hf;

	// th1: priority-L
	always @ (*)
		begin
		th1_cnt_en_cmd_r			= 1'b0;
		th1_cnt_en_cmd1_r			= 1'b0;
		log_op_cnt_en_r				= 1'b0;
		transforms_cnt_en_r			= 1'b0;
		mult_cnt_en_r				= 1'b0;
		melfb_cnt_en_r				= 1'b0;
		log_op_start_o				= 1'b0;
		transforms_start_o			= 1'b0;
		mult_start_o				= 1'b0;
		melfb_start_o				= 1'b0;
		thread1_rden_r				= 1'b0;
		thread1_rd_addr_en_r		= 1'b0;
		thread1_addr_ret_r			= 1'b0;
		th1_cmd_en_r				= 1'b0;
		cfg_th1_addr_cmd_r			= 1'b0;
		cfg_th1_wren_r				= 1'b0;
		cfg_log_addr_set_r			= 1'b0;
		cfg_tf_addr_set_r			= 1'b0;
		cfg_mult_addr_set_r			= 1'b0;
		cfg_melfb_addr_set_r		= 1'b0;
		th1_active_r				= 1'b0;
		th1_apb_req_r				= 1'b0;
		th1_psel_r					= 1'b0;
    	th1_penable_r				= 1'b0;
    	th1_paddr_r					= {P_ADDR_WIDTH{1'b0}};
    	th1_pwdata_r				= {P_DATA_WIDTH{1'b0}};
    	th1_pwrite_r				= 1'b0;
		th1_done_r					= 1'b0;
		ctrl_th1_ready_o			= 1'b0;
		case(state1_r)
		IDLE:			begin
							ctrl_th1_ready_o = 1'b1;
							if (!rf_threads_en_i[0])
								th1_done_r = 1'b1;
						end
		RD_CMD:			begin
							thread1_rden_r = 1'b1;
							if ((!mem_stall_i)&&(!thread2_rden_r)&&(!thread3_rden_r))
								thread1_rd_addr_en_r = 1'b1;
						end
		CMD_DECODE:		begin
							th1_cmd_en_r = 1'b1;
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
									cfg_log_addr_set_r = 1'b1;
								end
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
									cfg_tf_addr_set_r = 1'b1;
								end
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
									cfg_mult_addr_set_r = 1'b1;
								end
								else if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
									cfg_melfb_addr_set_r = 1'b1;
								end
							end
							else begin
								cfg_th1_addr_cmd_r = 1'b1;
								th1_cnt_en_cmd1_r = 1'b1;
							end
						end
		RD_CONFIG:		begin
							thread1_rden_r = 1'b1;
							if ((!mem_stall_i)&&(!thread2_rden_r)&&(!thread3_rden_r))
								thread1_rd_addr_en_r = 1'b1;
						end
		CONFIG_IN:		begin
							th1_cmd_en_r = 1'b1;
						end
		WRITE_RF_T1:	begin
							th1_psel_r	 = 1'b1;
    						th1_pwrite_r = 1'b1;
    						th1_paddr_r	 = cfg_th1_addr_r;
							if (!th1_cmd_r[0][MEM_DATA_WIDTH-1]) begin
    							th1_pwdata_r = th1_cmd_r[|th1_cmd_cnt_r];
							end
							else begin
    							th1_pwdata_r = th1_cmd_r[1];
							end

							th1_apb_req_r = 1'b1;
						end
		WRITE_RF_T2:	begin
							th1_psel_r    = 1'b1;
    						th1_pwrite_r  = 1'b1;
							th1_penable_r = 1'b1;
							th1_active_r  = 1'b1;
    						th1_paddr_r	 = cfg_th1_addr_r;
							if (!th1_cmd_r[0][MEM_DATA_WIDTH-1]) begin
    							th1_pwdata_r = th1_cmd_r[|th1_cmd_cnt_r];
							end
							else begin
    							th1_pwdata_r = th1_cmd_r[1];
							end
						end
		WRITE_RF_T3:	begin
							th1_active_r = 1'b1;
							cfg_th1_wren_r = 1'b1;
							if (!th1_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
									log_op_cnt_en_r = 1'b1;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
									transforms_cnt_en_r = 1'b1;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
									mult_cnt_en_r = 1'b1;
								end
								else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
									melfb_cnt_en_r = 1'b1;
								end
							end
							else begin
								th1_cnt_en_cmd_r = 1'b1;
							end
						end
		ACC_TRIGGER:	begin
							if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd1) begin
								if (log_op_ready_i) begin
									log_op_start_o = 1'b1;
								end
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd2) begin
								if (transforms_ready_i) begin
									transforms_start_o = 1'b1;
								end
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd3) begin
								if (mult_ready_i) begin
									mult_start_o = 1'b1;
								end
							end
							else if (th1_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd6) begin
								if (melfb_ready_i) begin
									melfb_start_o = 1'b1;
								end
							end
						end
		WAIT_CMD:		begin
							ctrl_th1_ready_o = 1'b1;
							th1_done_r = 1'b1;
						end
		endcase
		end

	// th2: priority-M
	always @ (*)
		begin
		conv1d_fir_cnt_en_r			= 1'b0;
		conv1d_fir_cnt_en_cmd_r		= 1'b0;
		conv1d_fir_cnt_en_cmd1_r	= 1'b0;
		conv1d_fir_start_o			= 1'b0;
		thread2_rden_r				= 1'b0;
		thread2_rd_addr_en_r		= 1'b0;
		thread2_addr_ret_r			= 1'b0;
		th2_cmd_en_r				= 1'b0;
		cfg_conv_addr_ret_r			= 1'b0;
		cfg_conv_addr_cmd_r			= 1'b0;
		cfg_conv_wren_r				= 1'b0;
		th2_active_r				= 1'b0;
		th2_apb_req_r				= 1'b0;
		th2_psel_r					= 1'b0;
    	th2_penable_r				= 1'b0;
    	th2_paddr_r					= {P_ADDR_WIDTH{1'b0}};
    	th2_pwdata_r				= {P_DATA_WIDTH{1'b0}};
    	th2_pwrite_r				= 1'b0;
		th2_done_r					= 1'b0;
		ctrl_th2_ready_o			= 1'b0;
		case(state2_r)
		IDLE:			begin
							ctrl_th2_ready_o = 1'b1;
							if (!rf_threads_en_i[1])
								th2_done_r = 1'b1;
						end
		RD_CMD:			begin
							thread2_rden_r = 1'b1;
							if ((!mem_stall_i)&&(!thread3_rden_r))
								thread2_rd_addr_en_r = 1'b1;
						end
		CMD_DECODE:		begin
							th2_cmd_en_r = 1'b1;
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									cfg_conv_addr_ret_r = 1'b1;
								end
							end
							else begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									conv1d_fir_cnt_en_cmd1_r = 1'b1;
									cfg_conv_addr_cmd_r = 1'b1;
								end
							end
						end
		RD_CONFIG:		begin
							thread2_rden_r = 1'b1;
							if ((!mem_stall_i)&&(!thread3_rden_r))
								thread2_rd_addr_en_r = 1'b1;
						end
		CONFIG_IN:		begin
							th2_cmd_en_r = 1'b1;
						end
		WRITE_RF_T1:	begin
							th2_psel_r	 = 1'b1;
    						th2_pwrite_r = 1'b1;
							if (!th2_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
    								th2_paddr_r	 = cfg_conv_addr_r;
    								th2_pwdata_r = th2_cmd_r[|conv_cmd_cnt_r];
								end
							end
							else begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
    								th2_paddr_r	 = cfg_conv_addr_r;
    								th2_pwdata_r = th2_cmd_r[1];
								end
							end

							th2_apb_req_r = 1'b1;
						end
		WRITE_RF_T2:	begin
							th2_psel_r    = 1'b1;
    						th2_pwrite_r  = 1'b1;
							th2_penable_r = 1'b1;
							th2_active_r  = 1'b1;
							if (!th2_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
    								th2_paddr_r	 = cfg_conv_addr_r;
    								th2_pwdata_r = th2_cmd_r[|conv_cmd_cnt_r];
								end
							end
							else begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
    								th2_paddr_r	 = cfg_conv_addr_r;
    								th2_pwdata_r = th2_cmd_r[1];
								end
							end
						end
		WRITE_RF_T3:	begin
							th2_active_r = 1'b1;
							if (!th2_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									cfg_conv_wren_r = 1'b1;
									conv1d_fir_cnt_en_r = 1'b1;
								end
							end
							else begin
								if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
									cfg_conv_wren_r = 1'b1;
									conv1d_fir_cnt_en_cmd_r = 1'b1;
								end
							end
						end
		ACC_TRIGGER:	begin
							if (th2_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd5) begin
								if (conv1d_fir_ready_i) begin
									conv1d_fir_start_o = 1'b1;
								end
							end
						end
		WAIT_CMD:		begin
							ctrl_th2_ready_o = 1'b1;
							th2_done_r = 1'b1;
						end
		endcase
		end

	// th3: priority-H
	always @ (*)
		begin
		rnn_cnt_en_r			= 1'b0;
		rnn_cnt_en_cmd_r		= 1'b0;
		rnn_cnt_en_cmd1_r		= 1'b0;
		rnn_start_o				= 1'b0;
		thread3_rden_r			= 1'b0;
		thread3_rd_addr_en_r	= 1'b0;
		thread3_addr_ret_r		= 1'b0;
		th3_cmd_en_r			= 1'b0;
		cfg_rnn_addr_ret_r		= 1'b0;
		cfg_rnn_addr_cmd_r		= 1'b0;
		cfg_rnn_wren_r			= 1'b0;
		th3_active_r			= 1'b0;
		th3_apb_req_r			= 1'b0;
		th3_psel_r				= 1'b0;
    	th3_penable_r			= 1'b0;
    	th3_paddr_r				= {P_ADDR_WIDTH{1'b0}};
    	th3_pwdata_r			= {P_DATA_WIDTH{1'b0}};
    	th3_pwrite_r			= 1'b0;
		th3_done_r				= 1'b0;
		ctrl_th3_ready_o		= 1'b0;
		case(state3_r)
		IDLE:			begin
							ctrl_th3_ready_o = 1'b1;
							if (!rf_threads_en_i[2])
								th3_done_r = 1'b1;
						end
		RD_CMD:			begin
							thread3_rden_r = 1'b1;
							if (!mem_stall_i)
								thread3_rd_addr_en_r = 1'b1;
						end
		CMD_DECODE:		begin
							th3_cmd_en_r = 1'b1;
							if (!mem_rd_data_i[MEM_DATA_WIDTH-1]) begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									cfg_rnn_addr_ret_r = 1'b1;
								end
							end
							else begin
								if (mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									rnn_cnt_en_cmd1_r = 1'b1;
									cfg_rnn_addr_cmd_r = 1'b1;
								end
							end
						end
		RD_CONFIG:		begin
							thread3_rden_r = 1'b1;
							if (!mem_stall_i)
								thread3_rd_addr_en_r = 1'b1;
						end
		CONFIG_IN:		begin
							th3_cmd_en_r = 1'b1;
						end
		WRITE_RF_T1:	begin
							th3_psel_r	 = 1'b1;
    						th3_pwrite_r = 1'b1;
							if (!th3_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
    								th3_paddr_r	 = cfg_rnn_addr_r;
    								th3_pwdata_r = th3_cmd_r[|rnn_cmd_cnt_r];
								end
							end
							else begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
    								th3_paddr_r	 = cfg_rnn_addr_r;
    								th3_pwdata_r = th3_cmd_r[1];
								end
							end

							th3_apb_req_r = 1'b1;
						end
		WRITE_RF_T2:	begin
							th3_psel_r    = 1'b1;
    						th3_pwrite_r  = 1'b1;
							th3_penable_r = 1'b1;
							th3_active_r  = 1'b1;
							if (!th3_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
    								th3_paddr_r	 = cfg_rnn_addr_r;
    								th3_pwdata_r = th3_cmd_r[|rnn_cmd_cnt_r];
								end
							end
							else begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
    								th3_paddr_r	 = cfg_rnn_addr_r;
    								th3_pwdata_r = th3_cmd_r[1];
								end
							end
						end
		WRITE_RF_T3:	begin
							th3_active_r = 1'b1;
							if (!th3_cmd_r[0][MEM_DATA_WIDTH-1]) begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									cfg_rnn_wren_r = 1'b1;
									rnn_cnt_en_r = 1'b1;
								end
							end
							else begin
								if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
									cfg_rnn_wren_r = 1'b1;
									rnn_cnt_en_cmd_r = 1'b1;
								end
							end
						end
		ACC_TRIGGER:	begin
							if (th3_cmd_r[0][MEM_DATA_WIDTH-2 -: 3]==3'd4) begin
								if (rnn_ready_i) begin
									rnn_start_o = 1'b1;
								end
							end
						end
		WAIT_CMD:		begin
							ctrl_th3_ready_o = 1'b1;
							th3_done_r = 1'b1;
						end
		endcase
		end

	// store the cmd read from the TCM
	integer depth_index;
	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				for (depth_index=0; depth_index<CMD_DEPTH; depth_index=depth_index+1) begin
					th1_cmd_r[depth_index] <= 'h0;
					th2_cmd_r[depth_index] <= 'h0;
					th3_cmd_r[depth_index] <= 'h0;
				end
			end
			else begin
				if (th1_cmd_en_r) begin
					th1_cmd_r[|th1_cmd_cnt_r] <= mem_rd_data_i;
				end

				if (th2_cmd_en_r) begin
					th2_cmd_r[|conv_cmd_cnt_r] <= mem_rd_data_i;
				end

				if (th3_cmd_en_r) begin
					th3_cmd_r[|rnn_cmd_cnt_r] <= mem_rd_data_i;
				end
			end
		end

	//============================
	// cmd_len and config_len cnt
	//============================
	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
				conv_cmd_cnt_r	<= {CMD2_LEN_WIDTH{1'b0}};
				rnn_cmd_cnt_r	<= {CMD3_LEN_WIDTH{1'b0}};
			end
			else begin
				if (log_op_cnt_en_r) begin
					if (th1_cmd_cnt_r==rf_log_cmd_len_i-1)
						th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
					else
						th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end
				else if (transforms_cnt_en_r) begin
					if (th1_cmd_cnt_r==rf_tf_cmd_len_i-1)
						th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
					else
						th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end
				else if (mult_cnt_en_r) begin
					if (th1_cmd_cnt_r==rf_mult_cmd_len_i-1)
						th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
					else
						th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end
				else if (melfb_cnt_en_r) begin
					if (th1_cmd_cnt_r==rf_melfb_cmd_len_i-1)
						th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
					else
						th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end
				else if (th1_cnt_en_cmd_r) begin
					if (th1_cmd_cnt_r==(th1_cmd_r[0][27-:3]))
						th1_cmd_cnt_r	<= {CMD1_LEN_WIDTH{1'b0}};
					else
						th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end
				else if (th1_cnt_en_cmd1_r) begin
					th1_cmd_cnt_r	<= th1_cmd_cnt_r + 1;
				end

				if (conv1d_fir_cnt_en_r) begin
					if (conv_cmd_cnt_r==rf_conv_cmd_len_i-1)
						conv_cmd_cnt_r	<= {CMD2_LEN_WIDTH{1'b0}};
					else
						conv_cmd_cnt_r	<= conv_cmd_cnt_r + 1;
				end
				else if (conv1d_fir_cnt_en_cmd_r) begin
					if (conv_cmd_cnt_r==(th2_cmd_r[0][27-:3]))
						conv_cmd_cnt_r	<= {CMD2_LEN_WIDTH{1'b0}};
					else
						conv_cmd_cnt_r	<= conv_cmd_cnt_r + 1;
				end
				else if (conv1d_fir_cnt_en_cmd1_r) begin
					conv_cmd_cnt_r	<= conv_cmd_cnt_r + 1;
				end

				if (rnn_cnt_en_r) begin
					if (rnn_cmd_cnt_r==rf_rnn_cmd_len_i-1)
						rnn_cmd_cnt_r	<= {CMD3_LEN_WIDTH{1'b0}};
					else
						rnn_cmd_cnt_r	<= rnn_cmd_cnt_r + 1;
				end
				else if (rnn_cnt_en_cmd_r) begin
					if (rnn_cmd_cnt_r==(th3_cmd_r[0][27-:3]))
						rnn_cmd_cnt_r	<= {CMD3_LEN_WIDTH{1'b0}};
					else
						rnn_cmd_cnt_r	<= rnn_cmd_cnt_r + 1;
				end
				else if (rnn_cnt_en_cmd1_r) begin
					rnn_cmd_cnt_r	<= rnn_cmd_cnt_r + 1;
				end
			end
		end

	assign mem_wr_data_o = {MEM_DATA_WIDTH{1'b0}};
	assign mem_bmask_o   = {IF_BMASK_WIDTH{1'b1}};
	assign mem_wr_en_o   = 1'b0;
	assign mem_addr_o    = thread3_rden_r ? thread3_addr_r : (thread2_rden_r ? thread2_addr_r : (thread1_rden_r ? thread1_addr_r : 'h0));
	assign mem_rd_en_o   = thread3_rden_r | thread2_rden_r | thread1_rden_r;

	always @ (*)
		begin
			if (th3_active_r) begin
				psel_o		= th3_psel_r;
				penable_o	= th3_penable_r;
				paddr_o		= th3_paddr_r;
				pwdata_o	= th3_pwdata_r;
				pwrite_o	= th3_pwrite_r;
			end
			else if (th2_active_r) begin
				psel_o		= th2_psel_r;
				penable_o	= th2_penable_r;
				paddr_o		= th2_paddr_r;
				pwdata_o	= th2_pwdata_r;
				pwrite_o	= th2_pwrite_r;
			end
			else if (th1_active_r) begin
				psel_o		= th1_psel_r;
				penable_o	= th1_penable_r;
				paddr_o		= th1_paddr_r;
				pwdata_o	= th1_pwdata_r;
				pwrite_o	= th1_pwrite_r;
			end
			else if (th3_apb_req_r) begin
				psel_o		= th3_psel_r;
				penable_o	= th3_penable_r;
				paddr_o		= th3_paddr_r;
				pwdata_o	= th3_pwdata_r;
				pwrite_o	= th3_pwrite_r;
			end
			else if (th2_apb_req_r) begin
				psel_o		= th2_psel_r;
				penable_o	= th2_penable_r;
				paddr_o		= th2_paddr_r;
				pwdata_o	= th2_pwdata_r;
				pwrite_o	= th2_pwrite_r;
			end
			else if (th1_apb_req_r) begin
				psel_o		= th1_psel_r;
				penable_o	= th1_penable_r;
				paddr_o		= th1_paddr_r;
				pwdata_o	= th1_pwdata_r;
				pwrite_o	= th1_pwrite_r;
			end
			else begin
				psel_o		= 1'b0;
				penable_o	= 1'b0;
				paddr_o		= {P_ADDR_WIDTH{1'b0}};
				pwdata_o	= {P_DATA_WIDTH{1'b0}};
				pwrite_o	= 1'b0;
			end
		end

	assign acc_ready_o = (state1_r==IDLE) & (state2_r==IDLE) & (state3_r==IDLE);

	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				module_idx1_o <= 'h0;
				module_idx2_o <= 'h0;
				module_idx3_o <= 'h0;
			end
			else begin
				if (state1_r == CMD_DECODE)
					module_idx1_o <= mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3];
				if (state2_r == CMD_DECODE)
					module_idx2_o <= mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3];
				if (state3_r == CMD_DECODE)
					module_idx3_o <= mem_rd_data_i[MEM_DATA_WIDTH-2 -: 3];
			end
		end


	//============================
	// Interrupts for finished operations and last finished module info
	//============================

    assign ready_vec_s = {acc_ready_o,ctrl_th1_ready_o,ctrl_th2_ready_o,ctrl_th3_ready_o,transforms_ready_i,log_op_ready_i,mult_ready_i,melfb_ready_i,rnn_ready_i};

	always @ (posedge clk_i or negedge nrst_i)
		begin
			if (!nrst_i) begin
				ready_vec_r <= 9'h1ff;
			end
			else begin
                ready_vec_r <= ready_vec_s;
			end
		end

	assign interrupt_o = ready_vec_s & (~ready_vec_r);
	
	/* icglue keep end */

endmodule
