/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: rf_fb_gc
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module rf_fb_gc (
        apb_clk_i,
        apb_resetn_i,
        apb_sel_i,
        apb_enable_i,
        apb_write_i,
        apb_strb_i,
        apb_ready_o,
        apb_slverr_o,
        apb_prot_i,
        apb_addr_i,
        apb_rdata_o,
        apb_wdata_i,
        apb_prot_en_i,
        acc_ready_i,
        ctrl_th1_ready_i,
        ctrl_th2_ready_i,
        ctrl_th3_ready_i,
        module_idx1_i,
        th1_pc_i,
        module_idx2_i,
        th2_pc_i,
        module_idx3_i,
        th3_pc_i,
        log_op_ready_i,
        transforms_ready_i,
        rnn_ready_i,
        mult_ready_i,
        melfb_ready_i,
        rf_cmd_start_addr1_o,
        rf_cmd_start_addr2_o,
        rf_cmd_start_addr3_o,
        rf_log_cmd_len_o,
        rf_tf_cmd_len_o,
        rf_conv_cmd_len_o,
        rf_rnn_cmd_len_o,
        rf_mult_cmd_len_o,
        rf_melfb_cmd_len_o,
        rf_cfg_log_addr_o,
        rf_cfg_tf_addr_o,
        rf_cfg_conv_addr_o,
        rf_cfg_rnn_addr_o,
        rf_cfg_mult_addr_o,
        rf_cfg_melfb_addr_o,
        rf_threads_en_o,
        rf_soft_reset_o,
        rf_cfg_done_o,
        rf_stop_o,
        rf_start_o
    );

    /* icglue keep begin preparameters *//* icglue keep end */
    parameter MEM_ADDR_WIDTH = 16;
    parameter P_ADDR_WIDTH   = 32;
    parameter CMD1_LEN_WIDTH = 3;
    parameter CMD2_LEN_WIDTH = 5;
    parameter CMD3_LEN_WIDTH = 5;
    /* icglue keep begin parameters *//* icglue keep end */

    input                       apb_clk_i;
    input                       apb_resetn_i;
    input                       apb_sel_i;
    input                       apb_enable_i;
    input                       apb_write_i;
    input                 [3:0] apb_strb_i;
    output                      apb_ready_o;
    output                      apb_slverr_o;
    input                 [2:0] apb_prot_i;
    input                 [5:0] apb_addr_i;
    output               [31:0] apb_rdata_o;
    input                [31:0] apb_wdata_i;
    input                       apb_prot_en_i;
    input                       acc_ready_i;
    input                       ctrl_th1_ready_i;
    input                       ctrl_th2_ready_i;
    input                       ctrl_th3_ready_i;
    input                 [2:0] module_idx1_i;
    input                [15:0] th1_pc_i;
    input                 [2:0] module_idx2_i;
    input                [15:0] th2_pc_i;
    input                 [2:0] module_idx3_i;
    input                [15:0] th3_pc_i;
    input                       log_op_ready_i;
    input                       transforms_ready_i;
    input                       rnn_ready_i;
    input                       mult_ready_i;
    input                       melfb_ready_i;
    output [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr1_o;
    output [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr2_o;
    output [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr3_o;
    output [CMD1_LEN_WIDTH-1:0] rf_log_cmd_len_o;
    output [CMD1_LEN_WIDTH-1:0] rf_tf_cmd_len_o;
    output [CMD2_LEN_WIDTH-1:0] rf_conv_cmd_len_o;
    output [CMD3_LEN_WIDTH-1:0] rf_rnn_cmd_len_o;
    output [CMD1_LEN_WIDTH-1:0] rf_mult_cmd_len_o;
    output [CMD1_LEN_WIDTH-1:0] rf_melfb_cmd_len_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_log_addr_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_tf_addr_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_conv_addr_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_rnn_addr_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_mult_addr_o;
    output   [P_ADDR_WIDTH-1:0] rf_cfg_melfb_addr_o;
    output                [2:0] rf_threads_en_o;
    output                      rf_soft_reset_o;
    output                      rf_cfg_done_o;
    output                      rf_stop_o;
    output                      rf_start_o;
    /* icglue keep begin declarations *//* icglue keep end */
    /*************************************************************************/
    /* Regfile ADDRESS definition                                            */
    /*************************************************************************/
    localparam RA_CMD_TH1_ADDR                  = 6'h00;
    localparam RA_CMD_TH2_ADDR                  = 6'h04;
    localparam RA_CMD_TH3_ADDR                  = 6'h08;
    localparam RA_CMD_LENGTH_AND_THREAD_EN_CONF = 6'h0C;
    localparam RA_LOG_CONF_ADDR                 = 6'h10;
    localparam RA_TF_CONF_ADDR                  = 6'h14;
    localparam RA_CONV_CONF_ADDR                = 6'h18;
    localparam RA_RNN_CONF_ADDR                 = 6'h1C;
    localparam RA_MULT_CONF_ADDR                = 6'h20;
    localparam RA_MELFB_CONF_ADDR               = 6'h24;
    localparam RA_CTRL_STATUS_RF                = 6'h28;
    localparam RA_TH1_PROGRAM_ADDR              = 6'h2C;
    localparam RA_TH2_PROGRAM_ADDR              = 6'h30;
    localparam RA_TH3_PROGRAM_ADDR              = 6'h34;
    /* icglue keep begin regfile-fb_gc-addresses *//* icglue keep end */

    /*************************************************************************/
    /* regfile signal definition                                             */
    /*************************************************************************/
    reg   [31:0] apb_rf_r_data;
    reg          apb_ready;
    reg          apb_slverr;
    wire         rf_w_sel;
    wire         rf_r_sel;
    wire         rf_apb_prot_ok;
    reg          rf_write_permitted;
    reg          rf_next_write_permitted;
    reg          rf_read_permitted;
    reg          rf_next_read_permitted;

    assign rf_apb_prot_ok = apb_prot_i[0] | ~apb_prot_en_i;



    // regfile registers / wires
    wire  [31:0] val_cmd_th1_addr;
    reg   [15:0] reg_cmd_th1_addr_rf_cmd_start_addr1;

    wire  [31:0] val_cmd_th2_addr;
    reg   [15:0] reg_cmd_th2_addr_rf_cmd_start_addr2;

    wire  [31:0] val_cmd_th3_addr;
    reg   [15:0] reg_cmd_th3_addr_rf_cmd_start_addr3;

    wire  [31:0] val_cmd_length_and_thread_en_conf;
    reg    [2:0] reg_cmd_length_and_thread_en_conf_rf_log_cmd_len;
    reg    [2:0] reg_cmd_length_and_thread_en_conf_rf_tf_cmd_len;
    reg    [2:0] reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len;
    reg    [2:0] reg_cmd_length_and_thread_en_conf_rf_melfb_cmd_len;
    reg    [4:0] reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len;
    reg    [4:0] reg_cmd_length_and_thread_en_conf_rf_rnn_cmd_len;
    reg    [2:0] reg_cmd_length_and_thread_en_conf_rf_threads_en;

    wire  [31:0] val_log_conf_addr;
    reg   [31:0] reg_log_conf_addr_rf_cfg_log_addr;

    wire  [31:0] val_tf_conf_addr;
    reg   [31:0] reg_tf_conf_addr_rf_cfg_tf_addr;

    wire  [31:0] val_conv_conf_addr;
    reg   [31:0] reg_conv_conf_addr_rf_cfg_conv_addr;

    wire  [31:0] val_rnn_conf_addr;
    reg   [31:0] reg_rnn_conf_addr_rf_cfg_rnn_addr;

    wire  [31:0] val_mult_conf_addr;
    reg   [31:0] reg_mult_conf_addr_rf_cfg_mult_addr;

    wire  [31:0] val_melfb_conf_addr;
    reg   [31:0] reg_melfb_conf_addr_rf_cfg_melfb_addr;

    wire  [31:0] val_ctrl_status_rf;
    reg          reg_ctrl_status_rf_rf_start;
    reg          reg_ctrl_status_rf_rf_stop;
    reg          reg_ctrl_status_rf_rf_cfg_done;
    reg          reg_ctrl_status_rf_rf_soft_reset;

    wire  [31:0] val_th1_program_addr;

    wire  [31:0] val_th2_program_addr;

    wire  [31:0] val_th3_program_addr;

    /* icglue keep begin regfile-fb_gc-declaration *//* icglue keep end */


    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code *//* icglue keep end */




    /*************************************************************************/
    /* Regfile - registers (write-logic & read value assignmment)            */
    /*************************************************************************/

    assign rf_r_sel = ~apb_write_i & apb_sel_i;
    assign rf_w_sel =  apb_write_i & apb_sel_i;
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            rf_write_permitted <= 1'b0;
            rf_read_permitted  <= 1'b0;
        end else begin
            if (rf_r_sel == 1'b1) begin
                rf_read_permitted  <= rf_next_read_permitted;
            end
            if (rf_w_sel == 1'b1) begin
                rf_write_permitted <= rf_next_write_permitted;
            end
        end
    end

    // cmd_th1_addr @ 0x0000
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cmd_th1_addr_rf_cmd_start_addr1 <= 16'h0404;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CMD_TH1_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cmd_th1_addr_rf_cmd_start_addr1[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cmd_th1_addr_rf_cmd_start_addr1[15: 8] <= apb_wdata_i[15: 8];
                    end
                end
            end
        end
    end
    assign rf_cmd_start_addr1_o        = reg_cmd_th1_addr_rf_cmd_start_addr1;

    assign val_cmd_th1_addr[15: 0] = reg_cmd_th1_addr_rf_cmd_start_addr1;
    assign val_cmd_th1_addr[31:16] = 16'b0;

    // cmd_th2_addr @ 0x0004
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cmd_th2_addr_rf_cmd_start_addr2 <= 16'h0444;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CMD_TH2_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cmd_th2_addr_rf_cmd_start_addr2[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cmd_th2_addr_rf_cmd_start_addr2[15: 8] <= apb_wdata_i[15: 8];
                    end
                end
            end
        end
    end
    assign rf_cmd_start_addr2_o        = reg_cmd_th2_addr_rf_cmd_start_addr2;

    assign val_cmd_th2_addr[15: 0] = reg_cmd_th2_addr_rf_cmd_start_addr2;
    assign val_cmd_th2_addr[31:16] = 16'b0;

    // cmd_th3_addr @ 0x0008
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cmd_th3_addr_rf_cmd_start_addr3 <= 16'h0484;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CMD_TH3_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cmd_th3_addr_rf_cmd_start_addr3[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cmd_th3_addr_rf_cmd_start_addr3[15: 8] <= apb_wdata_i[15: 8];
                    end
                end
            end
        end
    end
    assign rf_cmd_start_addr3_o        = reg_cmd_th3_addr_rf_cmd_start_addr3;

    assign val_cmd_th3_addr[15: 0] = reg_cmd_th3_addr_rf_cmd_start_addr3;
    assign val_cmd_th3_addr[31:16] = 16'b0;

    // cmd_length_and_thread_en_conf @ 0x000C
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cmd_length_and_thread_en_conf_rf_log_cmd_len   <= 1;
            reg_cmd_length_and_thread_en_conf_rf_tf_cmd_len    <= 2;
            reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len  <= 2;
            reg_cmd_length_and_thread_en_conf_rf_melfb_cmd_len <= 2;
            reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len  <= 3;
            reg_cmd_length_and_thread_en_conf_rf_rnn_cmd_len   <= 2;
            reg_cmd_length_and_thread_en_conf_rf_threads_en    <= 3'b111;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CMD_LENGTH_AND_THREAD_EN_CONF) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cmd_length_and_thread_en_conf_rf_log_cmd_len  [ 2: 0] <= apb_wdata_i[ 2: 0];
                        reg_cmd_length_and_thread_en_conf_rf_tf_cmd_len   [ 2: 0] <= apb_wdata_i[ 5: 3];
                        reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len [ 1: 0] <= apb_wdata_i[ 7: 6];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len [    2] <= apb_wdata_i[    8];
                        reg_cmd_length_and_thread_en_conf_rf_melfb_cmd_len[ 2: 0] <= apb_wdata_i[11: 9];
                        reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len [ 3: 0] <= apb_wdata_i[15:12];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len [    4] <= apb_wdata_i[   16];
                        reg_cmd_length_and_thread_en_conf_rf_rnn_cmd_len  [ 4: 0] <= apb_wdata_i[21:17];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_cmd_length_and_thread_en_conf_rf_threads_en   [ 2: 0] <= apb_wdata_i[31:29];
                    end
                end
            end
        end
    end
    assign rf_log_cmd_len_o          = reg_cmd_length_and_thread_en_conf_rf_log_cmd_len;
    assign rf_tf_cmd_len_o           = reg_cmd_length_and_thread_en_conf_rf_tf_cmd_len;
    assign rf_mult_cmd_len_o         = reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len;
    assign rf_melfb_cmd_len_o        = reg_cmd_length_and_thread_en_conf_rf_melfb_cmd_len;
    assign rf_conv_cmd_len_o         = reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len;
    assign rf_rnn_cmd_len_o          = reg_cmd_length_and_thread_en_conf_rf_rnn_cmd_len;
    assign rf_threads_en_o           = reg_cmd_length_and_thread_en_conf_rf_threads_en;

    assign val_cmd_length_and_thread_en_conf[ 2: 0] = reg_cmd_length_and_thread_en_conf_rf_log_cmd_len;
    assign val_cmd_length_and_thread_en_conf[ 5: 3] = reg_cmd_length_and_thread_en_conf_rf_tf_cmd_len;
    assign val_cmd_length_and_thread_en_conf[ 8: 6] = reg_cmd_length_and_thread_en_conf_rf_mult_cmd_len;
    assign val_cmd_length_and_thread_en_conf[11: 9] = reg_cmd_length_and_thread_en_conf_rf_melfb_cmd_len;
    assign val_cmd_length_and_thread_en_conf[16:12] = reg_cmd_length_and_thread_en_conf_rf_conv_cmd_len;
    assign val_cmd_length_and_thread_en_conf[21:17] = reg_cmd_length_and_thread_en_conf_rf_rnn_cmd_len;
    assign val_cmd_length_and_thread_en_conf[28:22] = 7'b0;
    assign val_cmd_length_and_thread_en_conf[31:29] = reg_cmd_length_and_thread_en_conf_rf_threads_en;

    // log_conf_addr @ 0x0010
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_log_conf_addr_rf_cfg_log_addr <= 32'h1a;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_LOG_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_log_conf_addr_rf_cfg_log_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_log_conf_addr_rf_cfg_log_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_log_conf_addr_rf_cfg_log_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_log_conf_addr_rf_cfg_log_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_log_addr_o        = reg_log_conf_addr_rf_cfg_log_addr;

    assign val_log_conf_addr[31: 0] = reg_log_conf_addr_rf_cfg_log_addr;

    // tf_conf_addr @ 0x0014
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_tf_conf_addr_rf_cfg_tf_addr <= 32'h0b;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_TF_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_tf_conf_addr_rf_cfg_tf_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_tf_conf_addr_rf_cfg_tf_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_tf_conf_addr_rf_cfg_tf_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_tf_conf_addr_rf_cfg_tf_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_tf_addr_o        = reg_tf_conf_addr_rf_cfg_tf_addr;

    assign val_tf_conf_addr[31: 0] = reg_tf_conf_addr_rf_cfg_tf_addr;

    // conv_conf_addr @ 0x0018
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_conv_conf_addr_rf_cfg_conv_addr <= 32'h15;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CONV_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_conv_conf_addr_rf_cfg_conv_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_conv_conf_addr_rf_cfg_conv_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_conv_conf_addr_rf_cfg_conv_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_conv_conf_addr_rf_cfg_conv_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_conv_addr_o        = reg_conv_conf_addr_rf_cfg_conv_addr;

    assign val_conv_conf_addr[31: 0] = reg_conv_conf_addr_rf_cfg_conv_addr;

    // rnn_conf_addr @ 0x001C
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_rnn_conf_addr_rf_cfg_rnn_addr <= 32'h06;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_RNN_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_rnn_conf_addr_rf_cfg_rnn_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_rnn_conf_addr_rf_cfg_rnn_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_rnn_conf_addr_rf_cfg_rnn_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_rnn_conf_addr_rf_cfg_rnn_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_rnn_addr_o        = reg_rnn_conf_addr_rf_cfg_rnn_addr;

    assign val_rnn_conf_addr[31: 0] = reg_rnn_conf_addr_rf_cfg_rnn_addr;

    // mult_conf_addr @ 0x0020
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_mult_conf_addr_rf_cfg_mult_addr <= 32'h26;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_MULT_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_mult_conf_addr_rf_cfg_mult_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_mult_conf_addr_rf_cfg_mult_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_mult_conf_addr_rf_cfg_mult_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_mult_conf_addr_rf_cfg_mult_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_mult_addr_o        = reg_mult_conf_addr_rf_cfg_mult_addr;

    assign val_mult_conf_addr[31: 0] = reg_mult_conf_addr_rf_cfg_mult_addr;

    // melfb_conf_addr @ 0x0024
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_melfb_conf_addr_rf_cfg_melfb_addr <= 32'h36;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_MELFB_CONF_ADDR) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_melfb_conf_addr_rf_cfg_melfb_addr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_melfb_conf_addr_rf_cfg_melfb_addr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_melfb_conf_addr_rf_cfg_melfb_addr[23:16] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_melfb_conf_addr_rf_cfg_melfb_addr[31:24] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign rf_cfg_melfb_addr_o        = reg_melfb_conf_addr_rf_cfg_melfb_addr;

    assign val_melfb_conf_addr[31: 0] = reg_melfb_conf_addr_rf_cfg_melfb_addr;

    // ctrl_status_rf @ 0x0028
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_ctrl_status_rf_rf_start         <= 0;
            reg_ctrl_status_rf_rf_stop          <= 0;
            reg_ctrl_status_rf_rf_cfg_done      <= 0;
            reg_ctrl_status_rf_rf_soft_reset    <= 0;
        end else begin
            reg_ctrl_status_rf_rf_start         <= 0;
            reg_ctrl_status_rf_rf_stop          <= 0;
            reg_ctrl_status_rf_rf_cfg_done      <= 0;
            reg_ctrl_status_rf_rf_soft_reset    <= 0;
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CTRL_STATUS_RF) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_ctrl_status_rf_rf_start                <= apb_wdata_i[    0];
                        reg_ctrl_status_rf_rf_stop                 <= apb_wdata_i[    1];
                        reg_ctrl_status_rf_rf_cfg_done             <= apb_wdata_i[    2];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_ctrl_status_rf_rf_soft_reset           <= apb_wdata_i[   31];
                    end
                end
            end
        end
    end
    assign rf_start_o                = reg_ctrl_status_rf_rf_start;
    assign rf_stop_o                 = reg_ctrl_status_rf_rf_stop;
    assign rf_cfg_done_o             = reg_ctrl_status_rf_rf_cfg_done;
    assign rf_soft_reset_o           = reg_ctrl_status_rf_rf_soft_reset;

    assign val_ctrl_status_rf[    0] = reg_ctrl_status_rf_rf_start;
    assign val_ctrl_status_rf[    1] = reg_ctrl_status_rf_rf_stop;
    assign val_ctrl_status_rf[    2] = reg_ctrl_status_rf_rf_cfg_done;
    assign val_ctrl_status_rf[21: 3] = 19'b0;
    assign val_ctrl_status_rf[   22] = rnn_ready_i;
    assign val_ctrl_status_rf[   23] = melfb_ready_i;
    assign val_ctrl_status_rf[   24] = mult_ready_i;
    assign val_ctrl_status_rf[   25] = log_op_ready_i;
    assign val_ctrl_status_rf[   26] = transforms_ready_i;
    assign val_ctrl_status_rf[   27] = ctrl_th3_ready_i;
    assign val_ctrl_status_rf[   28] = ctrl_th2_ready_i;
    assign val_ctrl_status_rf[   29] = ctrl_th1_ready_i;
    assign val_ctrl_status_rf[   30] = acc_ready_i;
    assign val_ctrl_status_rf[   31] = reg_ctrl_status_rf_rf_soft_reset;

    // th1_program_addr @ 0x002C

    assign val_th1_program_addr[15: 0] = th1_pc_i;
    assign val_th1_program_addr[28:16] = 13'b0;
    assign val_th1_program_addr[31:29] = module_idx1_i;

    // th2_program_addr @ 0x0030

    assign val_th2_program_addr[15: 0] = th2_pc_i;
    assign val_th2_program_addr[28:16] = 13'b0;
    assign val_th2_program_addr[31:29] = module_idx2_i;

    // th3_program_addr @ 0x0034

    assign val_th3_program_addr[15: 0] = th3_pc_i;
    assign val_th3_program_addr[28:16] = 13'b0;
    assign val_th3_program_addr[31:29] = module_idx3_i;

    /*************************************************************************/
    /* apb ready/error generate                                              */
    /*************************************************************************/

    always @(*) begin
        apb_ready = 1'b1;
        apb_slverr = 1'b0;
        if (rf_w_sel && apb_enable_i) begin
            apb_slverr = ~rf_write_permitted;
        end
        if (rf_r_sel && apb_enable_i) begin
            apb_slverr = ~rf_read_permitted;
        end
        /* icglue keep begin generate-apb-ready-error *//* icglue keep end */
    end
    assign apb_ready_o = apb_ready;
    assign apb_slverr_o = apb_slverr;

    /* icglue keep begin regfile-fb_gc-code *//* icglue keep end */

    /*************************************************************************/
    /* Regfile registers (read-logic)                                        */
    /*************************************************************************/
    always @(*) begin
        rf_next_write_permitted = 0;
        rf_next_read_permitted = 1;
        case (apb_addr_i)
            RA_CMD_TH1_ADDR: begin
                apb_rf_r_data = val_cmd_th1_addr;
                rf_next_write_permitted = 1;
            end
            RA_CMD_TH2_ADDR: begin
                apb_rf_r_data = val_cmd_th2_addr;
                rf_next_write_permitted = 1;
            end
            RA_CMD_TH3_ADDR: begin
                apb_rf_r_data = val_cmd_th3_addr;
                rf_next_write_permitted = 1;
            end
            RA_CMD_LENGTH_AND_THREAD_EN_CONF: begin
                apb_rf_r_data = val_cmd_length_and_thread_en_conf;
                rf_next_write_permitted = 1;
            end
            RA_LOG_CONF_ADDR: begin
                apb_rf_r_data = val_log_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_TF_CONF_ADDR: begin
                apb_rf_r_data = val_tf_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_CONV_CONF_ADDR: begin
                apb_rf_r_data = val_conv_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_RNN_CONF_ADDR: begin
                apb_rf_r_data = val_rnn_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_MULT_CONF_ADDR: begin
                apb_rf_r_data = val_mult_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_MELFB_CONF_ADDR: begin
                apb_rf_r_data = val_melfb_conf_addr;
                rf_next_write_permitted = 1;
            end
            RA_CTRL_STATUS_RF: begin
                apb_rf_r_data = val_ctrl_status_rf;
                rf_next_write_permitted = 1;
            end
            RA_TH1_PROGRAM_ADDR: begin
                apb_rf_r_data = val_th1_program_addr;
            end
            RA_TH2_PROGRAM_ADDR: begin
                apb_rf_r_data = val_th2_program_addr;
            end
            RA_TH3_PROGRAM_ADDR: begin
                apb_rf_r_data = val_th3_program_addr;
            end
            /* icglue keep begin regfile-fb_gc-outputmux *//* icglue keep end */
            default: begin
                apb_rf_r_data = 32'h00000000;
                rf_next_read_permitted = 0;
            end
        endcase
    end
    assign apb_rdata_o = apb_rf_r_data;
    /* icglue keep begin regfile-fb_gc-outputcode *//* icglue keep end */

endmodule
