/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: rf_fb
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module rf_fb (
        reg_cnfg_fld_m1_apb_o,
        reg_eng_fld_mem_macro_dly_o,
        reg_eng_fld_mem_macro_dlv_o,
        reg_eng_fld_mem_macro_aen_o,
        reg_eng_fld_force_ret_o,
        reg_eng_fld_wait_prechrg_o,
        reg_eng_fld_stay_reten_o,
        reg_eng_fld_pmu_enable_o,
        reg_eng_fld_pmu_clk_gate_o,
        apb_clk_i,
        apb_resetn_i,
        apb_enable_i,
        apb_addr_i,
        apb_write_i,
        apb_strb_i,
        apb_wdata_i,
        apb_prot_i,
        apb_prot_en_i,
        apb_rdata_o,
        apb_ready_o,
        apb_slverr_o,
        apb_sel_i
    );

    /* icglue keep begin preparameters *//* icglue keep end */
    parameter DWID     = 32;
    parameter APB_MWID = 4;
    parameter APB_PWID = 3;
    /* icglue keep begin parameters */
    `include "fb_top_lparams.sv"
    /* icglue keep end */

    output          [RP_CNFG_M1_APB_NOB-1:0] reg_cnfg_fld_m1_apb_o;
    output          [RP_ENGUAGE_DLY_NOB-1:0] reg_eng_fld_mem_macro_dly_o;
    output          [RP_ENGUAGE_DLV_NOB-1:0] reg_eng_fld_mem_macro_dlv_o;
    output          [RP_ENGUAGE_AEN_NOB-1:0] reg_eng_fld_mem_macro_aen_o;
    output    [RP_ENGUAGE_FORCE_RET_NOB-1:0] reg_eng_fld_force_ret_o;
    output [RP_ENGUAGE_WAIT_PRECHRG_NOB-1:0] reg_eng_fld_wait_prechrg_o;
    output     [RP_ENGUAGE_STAY_RET_NOB-1:0] reg_eng_fld_stay_reten_o;
    output   [RP_ENGUAGE_PMU_ENABLE_NOB-1:0] reg_eng_fld_pmu_enable_o;
    output  [RP_ENGUAGE_CLK_GATE_EN_NOB-1:0] reg_eng_fld_pmu_clk_gate_o;
    input                                    apb_clk_i;
    input                                    apb_resetn_i;
    input                                    apb_enable_i;
    input                              [4:0] apb_addr_i;
    input                                    apb_write_i;
    input                              [3:0] apb_strb_i;
    input                             [31:0] apb_wdata_i;
    input                     [APB_PWID-1:0] apb_prot_i;
    input                                    apb_prot_en_i;
    output                            [31:0] apb_rdata_o;
    output                                   apb_ready_o;
    output                                   apb_slverr_o;
    input                                    apb_sel_i;


    wire         [RP_CNFG_NOCH_NOB-1:0] reg_cnfg_fld_noch_s;
    wire         [RP_CNFG_ALGO_NOB-1:0] reg_cnfg_fld_algo_s;
    wire      [RP_CNFG_FB_MODE_NOB-1:0] reg_cnfg_fld_fb_mode_s;
    wire        [RP_CNFG_RESOL_NOB-1:0] reg_cnfg_fld_reso_s;
    wire         [RP_CNFG_ASAP_NOB-1:0] reg_cnfg_fld_asap_s;
    wire          [RP_CNFG_END_NOB-1:0] reg_cnfg_addr_fld_ch_end_s;
    wire         [RP_CNFG_BSCH_NOB-1:0] reg_cnfg_addr_fld_ch_base_s;
    wire [RP_DEBUG_ERR_OVF_EVT_NOB-1:0] reg_debug_fld_ovf_evt_cnt_s;
    wire    [RP_DEBUG_MODE_INT_NOB-1:0] reg_debug_fld_mode_int_s;
    wire    [RP_DEBUG_MODE_DBG_NOB-1:0] reg_debug_fld_mode_dbg_s;
    wire     [RP_ENGUAGE_START_NOB-1:0] reg_eng_fld_start_s;
    wire    [RP_ENGUAGE_ENABLE_NOB-1:0] reg_eng_fld_enable_s;
    wire   [RP_STAT_oWR_PRGRSS_NOB-1:0] reg_status_fld_owr_prgrss_s;
    wire   [RP_STAT_iRD_PRGRSS_NOB-1:0] reg_status_fld_ird_prgrss_s;
    wire      [RP_STAT_ERR_SRC_NOB-1:0] reg_status_fld_err_src_s;
    wire          [RP_STAT_RDY_NOB-1:0] reg_status_fld_rdy_s;
    /* icglue keep begin declarations *//* icglue keep end */
    /*************************************************************************/
    /* Regfile ADDRESS definition                                            */
    /*************************************************************************/
    localparam RA_CNFG_MODE_WRD = 5'h00;
    localparam RA_CNFG_ADDR_WRD = 5'h04;
    localparam RA_DEBUG_WRD     = 5'h08;
    localparam RA_ENGUAGE_WRD   = 5'h0C;
    localparam RA_STATUS_WRD    = 5'h10;
    /* icglue keep begin regfile-fb-addresses *//* icglue keep end */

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
    wire  [31:0] val_cnfg_mode_wrd;
    reg          reg_cnfg_mode_wrd_asap;
    reg          reg_cnfg_mode_wrd_mm_resol;
    reg    [1:0] reg_cnfg_mode_wrd_mode;
    reg    [1:0] reg_cnfg_mode_wrd_algorithm;
    reg    [3:0] reg_cnfg_mode_wrd_noch;
    reg          reg_cnfg_mode_wrd_mux_m1_apb;

    wire  [31:0] val_cnfg_addr_wrd;
    reg   [15:0] reg_cnfg_addr_wrd_cnhl_base_adr;
    reg   [15:0] reg_cnfg_addr_wrd_cnhl_end_adr;

    wire  [31:0] val_debug_wrd;
    reg    [2:0] reg_debug_wrd_mode_dbg;
    reg    [2:0] reg_debug_wrd_mode_int;
    reg    [7:0] reg_debug_wrd_ovf_evt_cnt;

    wire  [31:0] val_enguage_wrd;
    reg          reg_enguage_wrd_en_fb;
    reg          reg_enguage_wrd_start;
    reg          reg_enguage_wrd_pmu_clk_gate;
    reg          reg_enguage_wrd_pmu_en;
    reg          reg_enguage_wrd_mgmt_st_ret;
    reg    [7:0] reg_enguage_wrd_mgmt_w_chrg;
    reg    [2:0] reg_enguage_wrd_mgmt_f_ret;
    reg          reg_enguage_wrd_macro_aen;
    reg          reg_enguage_wrd_macro_dlv;
    reg    [2:0] reg_enguage_wrd_macro_dly;

    wire  [31:0] val_status_wrd;

    /* icglue keep begin regfile-fb-declaration *//* icglue keep end */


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

    // cnfg_mode_wrd @ 0x00000
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cnfg_mode_wrd_asap       <= 0;
            reg_cnfg_mode_wrd_mm_resol   <= 0;
            reg_cnfg_mode_wrd_mode       <= 0;
            reg_cnfg_mode_wrd_algorithm  <= 0;
            reg_cnfg_mode_wrd_noch       <= 0;
            reg_cnfg_mode_wrd_mux_m1_apb <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CNFG_MODE_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cnfg_mode_wrd_asap              <= apb_wdata_i[    0];
                        reg_cnfg_mode_wrd_mm_resol          <= apb_wdata_i[    1];
                        reg_cnfg_mode_wrd_mode      [ 1: 0] <= apb_wdata_i[ 3: 2];
                        reg_cnfg_mode_wrd_algorithm [ 1: 0] <= apb_wdata_i[ 5: 4];
                        reg_cnfg_mode_wrd_noch      [ 1: 0] <= apb_wdata_i[ 7: 6];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cnfg_mode_wrd_noch      [ 3: 2] <= apb_wdata_i[ 9: 8];
                        reg_cnfg_mode_wrd_mux_m1_apb        <= apb_wdata_i[   10];
                    end
                end
            end
        end
    end
    assign reg_cnfg_fld_asap_s           = reg_cnfg_mode_wrd_asap;
    assign reg_cnfg_fld_reso_s           = reg_cnfg_mode_wrd_mm_resol;
    assign reg_cnfg_fld_fb_mode_s        = reg_cnfg_mode_wrd_mode;
    assign reg_cnfg_fld_algo_s           = reg_cnfg_mode_wrd_algorithm;
    assign reg_cnfg_fld_noch_s           = reg_cnfg_mode_wrd_noch;
    assign reg_cnfg_fld_m1_apb_o         = reg_cnfg_mode_wrd_mux_m1_apb;

    assign val_cnfg_mode_wrd[    0] = reg_cnfg_mode_wrd_asap;
    assign val_cnfg_mode_wrd[    1] = reg_cnfg_mode_wrd_mm_resol;
    assign val_cnfg_mode_wrd[ 3: 2] = reg_cnfg_mode_wrd_mode;
    assign val_cnfg_mode_wrd[ 5: 4] = reg_cnfg_mode_wrd_algorithm;
    assign val_cnfg_mode_wrd[ 9: 6] = reg_cnfg_mode_wrd_noch;
    assign val_cnfg_mode_wrd[   10] = reg_cnfg_mode_wrd_mux_m1_apb;
    assign val_cnfg_mode_wrd[31:11] = 21'b0;

    // cnfg_addr_wrd @ 0x00004
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cnfg_addr_wrd_cnhl_base_adr <= 0;
            reg_cnfg_addr_wrd_cnhl_end_adr  <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CNFG_ADDR_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cnfg_addr_wrd_cnhl_base_adr[ 7: 0] <= apb_wdata_i[ 7: 0];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cnfg_addr_wrd_cnhl_base_adr[15: 8] <= apb_wdata_i[15: 8];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_cnfg_addr_wrd_cnhl_end_adr [ 7: 0] <= apb_wdata_i[23:16];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_cnfg_addr_wrd_cnhl_end_adr [15: 8] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign reg_cnfg_addr_fld_ch_base_s        = reg_cnfg_addr_wrd_cnhl_base_adr;
    assign reg_cnfg_addr_fld_ch_end_s         = reg_cnfg_addr_wrd_cnhl_end_adr;

    assign val_cnfg_addr_wrd[15: 0] = reg_cnfg_addr_wrd_cnhl_base_adr;
    assign val_cnfg_addr_wrd[31:16] = reg_cnfg_addr_wrd_cnhl_end_adr;

    // debug_wrd @ 0x00008
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_debug_wrd_mode_dbg    <= 0;
            reg_debug_wrd_mode_int    <= 0;
            reg_debug_wrd_ovf_evt_cnt <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_DEBUG_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_debug_wrd_mode_dbg   [ 2: 0] <= apb_wdata_i[ 2: 0];
                        reg_debug_wrd_mode_int   [ 2: 0] <= apb_wdata_i[ 5: 3];
                        reg_debug_wrd_ovf_evt_cnt[ 1: 0] <= apb_wdata_i[ 7: 6];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_debug_wrd_ovf_evt_cnt[ 7: 2] <= apb_wdata_i[13: 8];
                    end
                end
            end
        end
    end
    assign reg_debug_fld_mode_dbg_s           = reg_debug_wrd_mode_dbg;
    assign reg_debug_fld_mode_int_s           = reg_debug_wrd_mode_int;
    assign reg_debug_fld_ovf_evt_cnt_s        = reg_debug_wrd_ovf_evt_cnt;

    assign val_debug_wrd[ 2: 0] = reg_debug_wrd_mode_dbg;
    assign val_debug_wrd[ 5: 3] = reg_debug_wrd_mode_int;
    assign val_debug_wrd[13: 6] = reg_debug_wrd_ovf_evt_cnt;
    assign val_debug_wrd[31:14] = 18'b0;

    // enguage_wrd @ 0x0000C
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_enguage_wrd_en_fb        <= 0;
            reg_enguage_wrd_start        <= 0;
            reg_enguage_wrd_pmu_clk_gate <= 0;
            reg_enguage_wrd_pmu_en       <= 0;
            reg_enguage_wrd_mgmt_st_ret  <= 0;
            reg_enguage_wrd_mgmt_w_chrg  <= 0;
            reg_enguage_wrd_mgmt_f_ret   <= 0;
            reg_enguage_wrd_macro_aen    <= 1;
            reg_enguage_wrd_macro_dlv    <= 1;
            reg_enguage_wrd_macro_dly    <= 3;
        end else begin
            reg_enguage_wrd_start        <= 0;
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_ENGUAGE_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_enguage_wrd_en_fb               <= apb_wdata_i[    0];
                        reg_enguage_wrd_start               <= apb_wdata_i[    4];
                        reg_enguage_wrd_pmu_clk_gate        <= apb_wdata_i[    7];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_enguage_wrd_pmu_en              <= apb_wdata_i[    8];
                        reg_enguage_wrd_mgmt_st_ret         <= apb_wdata_i[    9];
                        reg_enguage_wrd_mgmt_w_chrg [ 5: 0] <= apb_wdata_i[15:10];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_enguage_wrd_mgmt_w_chrg [ 7: 6] <= apb_wdata_i[17:16];
                        reg_enguage_wrd_mgmt_f_ret  [ 2: 0] <= apb_wdata_i[20:18];
                        reg_enguage_wrd_macro_aen           <= apb_wdata_i[   21];
                        reg_enguage_wrd_macro_dlv           <= apb_wdata_i[   22];
                        reg_enguage_wrd_macro_dly   [    0] <= apb_wdata_i[   23];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_enguage_wrd_macro_dly   [ 2: 1] <= apb_wdata_i[25:24];
                    end
                end
            end
        end
    end
    assign reg_eng_fld_enable_s               = reg_enguage_wrd_en_fb;
    assign reg_eng_fld_start_s                = reg_enguage_wrd_start;
    assign reg_eng_fld_pmu_clk_gate_o         = reg_enguage_wrd_pmu_clk_gate;
    assign reg_eng_fld_pmu_enable_o           = reg_enguage_wrd_pmu_en;
    assign reg_eng_fld_stay_reten_o           = reg_enguage_wrd_mgmt_st_ret;
    assign reg_eng_fld_wait_prechrg_o         = reg_enguage_wrd_mgmt_w_chrg;
    assign reg_eng_fld_force_ret_o            = reg_enguage_wrd_mgmt_f_ret;
    assign reg_eng_fld_mem_macro_aen_o        = reg_enguage_wrd_macro_aen;
    assign reg_eng_fld_mem_macro_dlv_o        = reg_enguage_wrd_macro_dlv;
    assign reg_eng_fld_mem_macro_dly_o        = reg_enguage_wrd_macro_dly;

    assign val_enguage_wrd[    0] = reg_enguage_wrd_en_fb;
    assign val_enguage_wrd[ 3: 1] = 3'b0;
    assign val_enguage_wrd[    4] = reg_enguage_wrd_start;
    assign val_enguage_wrd[ 6: 5] = 2'b0;
    assign val_enguage_wrd[    7] = reg_enguage_wrd_pmu_clk_gate;
    assign val_enguage_wrd[    8] = reg_enguage_wrd_pmu_en;
    assign val_enguage_wrd[    9] = reg_enguage_wrd_mgmt_st_ret;
    assign val_enguage_wrd[17:10] = reg_enguage_wrd_mgmt_w_chrg;
    assign val_enguage_wrd[20:18] = reg_enguage_wrd_mgmt_f_ret;
    assign val_enguage_wrd[   21] = reg_enguage_wrd_macro_aen;
    assign val_enguage_wrd[   22] = reg_enguage_wrd_macro_dlv;
    assign val_enguage_wrd[25:23] = reg_enguage_wrd_macro_dly;
    assign val_enguage_wrd[31:26] = 6'b0;

    // status_wrd @ 0x00010

    assign val_status_wrd[    0] = reg_status_fld_rdy_s;
    assign val_status_wrd[ 4: 1] = reg_status_fld_err_src_s;
    assign val_status_wrd[ 9: 5] = reg_status_fld_ird_prgrss_s;
    assign val_status_wrd[13:10] = reg_status_fld_owr_prgrss_s;
    assign val_status_wrd[31:14] = 18'b0;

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

    /* icglue keep begin regfile-fb-code *//* icglue keep end */

    /*************************************************************************/
    /* Regfile registers (read-logic)                                        */
    /*************************************************************************/
    always @(*) begin
        rf_next_write_permitted = 0;
        rf_next_read_permitted = 1;
        case (apb_addr_i)
            RA_CNFG_MODE_WRD: begin
                apb_rf_r_data = val_cnfg_mode_wrd;
                rf_next_write_permitted = 1;
            end
            RA_CNFG_ADDR_WRD: begin
                apb_rf_r_data = val_cnfg_addr_wrd;
                rf_next_write_permitted = 1;
            end
            RA_DEBUG_WRD: begin
                apb_rf_r_data = val_debug_wrd;
                rf_next_write_permitted = 1;
            end
            RA_ENGUAGE_WRD: begin
                apb_rf_r_data = val_enguage_wrd;
                rf_next_write_permitted = 1;
            end
            RA_STATUS_WRD: begin
                apb_rf_r_data = val_status_wrd;
            end
            /* icglue keep begin regfile-fb-outputmux *//* icglue keep end */
            default: begin
                apb_rf_r_data = 32'h00000000;
                rf_next_read_permitted = 0;
            end
        endcase
    end
    assign apb_rdata_o = apb_rf_r_data;
    /* icglue keep begin regfile-fb-outputcode *//* icglue keep end */

endmodule
