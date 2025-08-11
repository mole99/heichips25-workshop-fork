/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: fb_glbl_ctl
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module fb_glbl_ctl (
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
        apb_rf_sel_i,
        apb_rf_enable_i,
        apb_rf_write_i,
        apb_rf_strb_i,
        apb_rf_ready_o,
        apb_rf_slverr_o,
        apb_rf_prot_i,
        apb_rf_addr_i,
        apb_rf_rdata_o,
        apb_rf_wdata_i,
        apb_rf_prot_en_i,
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
        ctrl_mem_stall_i,
        ctrl_mem_rd_en_o,
        ctrl_mem_wr_en_o,
        ctrl_mem_rd_data_i,
        ctrl_mem_wr_data_o,
        ctrl_mem_addr_o,
        ctrl_mem_bmask_o,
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
    /* icglue keep begin parameters *//* icglue keep end */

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
    input                       apb_rf_sel_i;
    input                       apb_rf_enable_i;
    input                       apb_rf_write_i;
    input                 [3:0] apb_rf_strb_i;
    output                      apb_rf_ready_o;
    output                      apb_rf_slverr_o;
    input                 [2:0] apb_rf_prot_i;
    input                 [5:0] apb_rf_addr_i;
    output               [31:0] apb_rf_rdata_o;
    input                [31:0] apb_rf_wdata_i;
    input                       apb_rf_prot_en_i;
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
    input                       ctrl_mem_stall_i;
    output                      ctrl_mem_rd_en_o;
    output                      ctrl_mem_wr_en_o;
    input  [MEM_DATA_WIDTH-1:0] ctrl_mem_rd_data_i;
    output [MEM_DATA_WIDTH-1:0] ctrl_mem_wr_data_o;
    output [MEM_ADDR_WIDTH-1:0] ctrl_mem_addr_o;
    output [IF_BMASK_WIDTH-1:0] ctrl_mem_bmask_o;
    output                [8:0] interrupt_o;


    wire                      acc_ready_s;
    wire                      ctrl_th1_ready_s;
    wire                      ctrl_th2_ready_s;
    wire                      ctrl_th3_ready_s;
    wire                [2:0] module_idx1_s;
    wire               [15:0] th1_pc_s;
    wire                [2:0] module_idx2_s;
    wire               [15:0] th2_pc_s;
    wire                [2:0] module_idx3_s;
    wire               [15:0] th3_pc_s;
    wire [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr1_s;
    wire [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr2_s;
    wire [MEM_ADDR_WIDTH-1:0] rf_cmd_start_addr3_s;
    wire [CMD1_LEN_WIDTH-1:0] rf_log_cmd_len_s;
    wire [CMD1_LEN_WIDTH-1:0] rf_tf_cmd_len_s;
    wire [CMD2_LEN_WIDTH-1:0] rf_conv_cmd_len_s;
    wire [CMD3_LEN_WIDTH-1:0] rf_rnn_cmd_len_s;
    wire [CMD1_LEN_WIDTH-1:0] rf_mult_cmd_len_s;
    wire [CMD1_LEN_WIDTH-1:0] rf_melfb_cmd_len_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_log_addr_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_tf_addr_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_conv_addr_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_rnn_addr_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_mult_addr_s;
    wire   [P_ADDR_WIDTH-1:0] rf_cfg_melfb_addr_s;
    wire                [2:0] rf_threads_en_s;
    wire                      rf_soft_reset_s;
    wire                      rf_cfg_done_s;
    wire                      rf_stop_s;
    wire                      rf_start_s;
    /* icglue keep begin declarations *//* icglue keep end */

    glbl_ctl_logic #(
        .MEM_DATA_WIDTH          (MEM_DATA_WIDTH),
        .MEM_ADDR_WIDTH          (MEM_ADDR_WIDTH),
        .IF_BMASK_WIDTH          (IF_BMASK_WIDTH),
        .P_ADDR_WIDTH            (P_ADDR_WIDTH),
        .P_DATA_WIDTH            (P_DATA_WIDTH),
        .P_IMPL_VARIABLE_LATENCY (P_IMPL_VARIABLE_LATENCY),
        .CMD1_LEN_WIDTH          (CMD1_LEN_WIDTH),
        .CMD2_LEN_WIDTH          (CMD2_LEN_WIDTH),
        .CMD3_LEN_WIDTH          (CMD3_LEN_WIDTH)
    ) i_glbl_ctl_logic (
        .clk_i                (clk_i),
        .nrst_i               (nrst_i),
        .apb_prg_sel_o        (apb_prg_sel_o),
        .apb_prg_enable_o     (apb_prg_enable_o),
        .apb_prg_addr_o       (apb_prg_addr_o),
        .apb_prg_wdata_o      (apb_prg_wdata_o),
        .apb_prg_write_o      (apb_prg_write_o),
        .apb_prg_strb_o       (apb_prg_strb_o),
        .apb_prg_prot_o       (apb_prg_prot_o),
        .apb_prg_ready_i      (apb_prg_ready_i),
        .apb_prg_rdata_i      (apb_prg_rdata_i),
        .apb_prg_slverr_i     (apb_prg_slverr_i),
        .acc_ready_o          (acc_ready_s),
        .ctrl_th1_ready_o     (ctrl_th1_ready_s),
        .ctrl_th2_ready_o     (ctrl_th2_ready_s),
        .ctrl_th3_ready_o     (ctrl_th3_ready_s),
        .module_idx1_o        (module_idx1_s),
        .th1_pc_o             (th1_pc_s),
        .module_idx2_o        (module_idx2_s),
        .th2_pc_o             (th2_pc_s),
        .module_idx3_o        (module_idx3_s),
        .th3_pc_o             (th3_pc_s),
        .log_op_start_o       (log_op_start_o),
        .log_op_ready_i       (log_op_ready_i),
        .transforms_start_o   (transforms_start_o),
        .transforms_ready_i   (transforms_ready_i),
        .conv1d_fir_start_o   (conv1d_fir_start_o),
        .conv1d_fir_ready_i   (conv1d_fir_ready_i),
        .rnn_start_o          (rnn_start_o),
        .rnn_ready_i          (rnn_ready_i),
        .mult_start_o         (mult_start_o),
        .mult_ready_i         (mult_ready_i),
        .melfb_start_o        (melfb_start_o),
        .melfb_ready_i        (melfb_ready_i),
        .rf_cmd_start_addr1_i (rf_cmd_start_addr1_s),
        .rf_cmd_start_addr2_i (rf_cmd_start_addr2_s),
        .rf_cmd_start_addr3_i (rf_cmd_start_addr3_s),
        .rf_log_cmd_len_i     (rf_log_cmd_len_s),
        .rf_tf_cmd_len_i      (rf_tf_cmd_len_s),
        .rf_conv_cmd_len_i    (rf_conv_cmd_len_s),
        .rf_rnn_cmd_len_i     (rf_rnn_cmd_len_s),
        .rf_mult_cmd_len_i    (rf_mult_cmd_len_s),
        .rf_melfb_cmd_len_i   (rf_melfb_cmd_len_s),
        .rf_cfg_log_addr_i    (rf_cfg_log_addr_s),
        .rf_cfg_tf_addr_i     (rf_cfg_tf_addr_s),
        .rf_cfg_conv_addr_i   (rf_cfg_conv_addr_s),
        .rf_cfg_rnn_addr_i    (rf_cfg_rnn_addr_s),
        .rf_cfg_mult_addr_i   (rf_cfg_mult_addr_s),
        .rf_cfg_melfb_addr_i  (rf_cfg_melfb_addr_s),
        .rf_threads_en_i      (rf_threads_en_s),
        .rf_soft_reset_i      (rf_soft_reset_s),
        .rf_cfg_done_i        (rf_cfg_done_s),
        .rf_stop_i            (rf_stop_s),
        .rf_start_i           (rf_start_s),
        .mem_stall_i          (ctrl_mem_stall_i),
        .mem_rd_en_o          (ctrl_mem_rd_en_o),
        .mem_wr_en_o          (ctrl_mem_wr_en_o),
        .mem_rd_data_i        (ctrl_mem_rd_data_i),
        .mem_wr_data_o        (ctrl_mem_wr_data_o),
        .mem_addr_o           (ctrl_mem_addr_o),
        .mem_bmask_o          (ctrl_mem_bmask_o),
        .interrupt_o          (interrupt_o)
    );

    rf_fb_gc #(
        .MEM_ADDR_WIDTH (MEM_ADDR_WIDTH),
        .P_ADDR_WIDTH   (P_ADDR_WIDTH),
        .CMD1_LEN_WIDTH (CMD1_LEN_WIDTH),
        .CMD2_LEN_WIDTH (CMD2_LEN_WIDTH),
        .CMD3_LEN_WIDTH (CMD3_LEN_WIDTH)
    ) i_rf_fb_gc (
        .apb_clk_i            (clk_i),
        .apb_resetn_i         (nrst_i),
        .apb_sel_i            (apb_rf_sel_i),
        .apb_enable_i         (apb_rf_enable_i),
        .apb_write_i          (apb_rf_write_i),
        .apb_strb_i           (apb_rf_strb_i),
        .apb_ready_o          (apb_rf_ready_o),
        .apb_slverr_o         (apb_rf_slverr_o),
        .apb_prot_i           (apb_rf_prot_i),
        .apb_addr_i           (apb_rf_addr_i),
        .apb_rdata_o          (apb_rf_rdata_o),
        .apb_wdata_i          (apb_rf_wdata_i),
        .apb_prot_en_i        (apb_rf_prot_en_i),
        .acc_ready_i          (acc_ready_s),
        .ctrl_th1_ready_i     (ctrl_th1_ready_s),
        .ctrl_th2_ready_i     (ctrl_th2_ready_s),
        .ctrl_th3_ready_i     (ctrl_th3_ready_s),
        .module_idx1_i        (module_idx1_s),
        .th1_pc_i             (th1_pc_s),
        .module_idx2_i        (module_idx2_s),
        .th2_pc_i             (th2_pc_s),
        .module_idx3_i        (module_idx3_s),
        .th3_pc_i             (th3_pc_s),
        .log_op_ready_i       (log_op_ready_i),
        .transforms_ready_i   (transforms_ready_i),
        .rnn_ready_i          (rnn_ready_i),
        .mult_ready_i         (mult_ready_i),
        .melfb_ready_i        (melfb_ready_i),
        .rf_cmd_start_addr1_o (rf_cmd_start_addr1_s),
        .rf_cmd_start_addr2_o (rf_cmd_start_addr2_s),
        .rf_cmd_start_addr3_o (rf_cmd_start_addr3_s),
        .rf_log_cmd_len_o     (rf_log_cmd_len_s),
        .rf_tf_cmd_len_o      (rf_tf_cmd_len_s),
        .rf_conv_cmd_len_o    (rf_conv_cmd_len_s),
        .rf_rnn_cmd_len_o     (rf_rnn_cmd_len_s),
        .rf_mult_cmd_len_o    (rf_mult_cmd_len_s),
        .rf_melfb_cmd_len_o   (rf_melfb_cmd_len_s),
        .rf_cfg_log_addr_o    (rf_cfg_log_addr_s),
        .rf_cfg_tf_addr_o     (rf_cfg_tf_addr_s),
        .rf_cfg_conv_addr_o   (rf_cfg_conv_addr_s),
        .rf_cfg_rnn_addr_o    (rf_cfg_rnn_addr_s),
        .rf_cfg_mult_addr_o   (rf_cfg_mult_addr_s),
        .rf_cfg_melfb_addr_o  (rf_cfg_melfb_addr_s),
        .rf_threads_en_o      (rf_threads_en_s),
        .rf_soft_reset_o      (rf_soft_reset_s),
        .rf_cfg_done_o        (rf_cfg_done_s),
        .rf_stop_o            (rf_stop_s),
        .rf_start_o           (rf_start_s)
    );


    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code *//* icglue keep end */

endmodule
