/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: fb_mem_top
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module fb_mem_top (
        clk_i,
        nrst_i,
        srst_i,
        mem_macro_dly_i,
        mem_macro_dlv_i,
        mem_macro_aen_i,
        mem_macro_pdret_i,
        apb_rf_enable_i,
        apb_rf_sel_i,
        apb_rf_ready_o,
        apb_rf_slverr_o,
        apb_rf_rdata_o,
        apb_rf_write_i,
        apb_rf_strb_i,
        apb_rf_addr_i,
        apb_rf_wdata_i,
        apb_rf_prot_i,
        apb_rf_prot_en_i,
        apb_s1_enable_i,
        apb_s1_sel_i,
        apb_s1_ready_o,
        apb_s1_slverr_o,
        apb_s1_rdata_o,
        apb_s1_write_i,
        apb_s1_strb_i,
        apb_s1_addr_i,
        apb_s1_wdata_i,
        fe_bk0_wdata_p0_i,
        fe_bk0_wdata_p1_i,
        fe_bk0_rdata_p0_o,
        fe_bk0_rdata_p1_o,
        fe_bk0_adr_p0_i,
        fe_bk0_adr_p1_i,
        fe_bk0_wen_p0_i,
        fe_bk0_wen_p1_i,
        fe_bk0_oen_p0_i,
        fe_bk0_oen_p1_i,
        fe_bk0_bmask_p0_i,
        fe_bk0_bmask_p1_i,
        fe_bk1_wdata_p0_i,
        fe_bk1_wdata_p1_i,
        fe_bk1_rdata_p0_o,
        fe_bk1_rdata_p1_o,
        fe_bk1_adr_p0_i,
        fe_bk1_adr_p1_i,
        fe_bk1_wen_p0_i,
        fe_bk1_wen_p1_i,
        fe_bk1_oen_p0_i,
        fe_bk1_oen_p1_i,
        fe_bk1_bmask_p0_i,
        fe_bk1_bmask_p1_i,
        ft_bk0_wdata_p0_i,
        ft_bk0_wdata_p1_i,
        ft_bk0_rdata_p0_o,
        ft_bk0_rdata_p1_o,
        ft_bk0_adr_p0_i,
        ft_bk0_adr_p1_i,
        ft_bk0_wen_p0_i,
        ft_bk0_wen_p1_i,
        ft_bk0_oen_p0_i,
        ft_bk0_oen_p1_i,
        ft_bk0_bmask_p0_i,
        ft_bk0_bmask_p1_i,
        ft_bk1_wdata_p0_i,
        ft_bk1_wdata_p1_i,
        ft_bk1_rdata_p0_o,
        ft_bk1_rdata_p1_o,
        ft_bk1_adr_p0_i,
        ft_bk1_adr_p1_i,
        ft_bk1_wen_p0_i,
        ft_bk1_wen_p1_i,
        ft_bk1_oen_p0_i,
        ft_bk1_oen_p1_i,
        ft_bk1_bmask_p0_i,
        ft_bk1_bmask_p1_i
    );

    /* icglue keep begin preparameters */
    `include	"fft_defs.vh"
    `include	"fb_mem_lparams.sv"
    /* icglue keep end */
    parameter AWID     = BNK_ADDR_WIDTH;
    parameter DWID     = CPX_DATA_WIDTH;
    parameter APB_MWID = 4;
    parameter APB_AWID = 15;
    parameter APB_PWID = 3;
    /* icglue keep begin parameters *//* icglue keep end */

    input                 clk_i;
    input                 nrst_i;
    input                 srst_i;
    input           [2:0] mem_macro_dly_i;
    input                 mem_macro_dlv_i;
    input                 mem_macro_aen_i;
    input           [1:0] mem_macro_pdret_i;
    input                 apb_rf_enable_i;
    input                 apb_rf_sel_i;
    output                apb_rf_ready_o;
    output                apb_rf_slverr_o;
    output     [DWID-1:0] apb_rf_rdata_o;
    input                 apb_rf_write_i;
    input           [3:0] apb_rf_strb_i;
    input  [APB_AWID-1:0] apb_rf_addr_i;
    input      [DWID-1:0] apb_rf_wdata_i;
    input  [APB_PWID-1:0] apb_rf_prot_i;
    input                 apb_rf_prot_en_i;
    input                 apb_s1_enable_i;
    input                 apb_s1_sel_i;
    output                apb_s1_ready_o;
    output                apb_s1_slverr_o;
    output     [DWID-1:0] apb_s1_rdata_o;
    input                 apb_s1_write_i;
    input  [APB_MWID-1:0] apb_s1_strb_i;
    input  [APB_AWID-1:0] apb_s1_addr_i;
    input      [DWID-1:0] apb_s1_wdata_i;
    input      [DWID-1:0] fe_bk0_wdata_p0_i;
    input      [DWID-1:0] fe_bk0_wdata_p1_i;
    output     [DWID-1:0] fe_bk0_rdata_p0_o;
    output     [DWID-1:0] fe_bk0_rdata_p1_o;
    input      [AWID-1:0] fe_bk0_adr_p0_i;
    input      [AWID-1:0] fe_bk0_adr_p1_i;
    input                 fe_bk0_wen_p0_i;
    input                 fe_bk0_wen_p1_i;
    input                 fe_bk0_oen_p0_i;
    input                 fe_bk0_oen_p1_i;
    input  [APB_MWID-1:0] fe_bk0_bmask_p0_i;
    input  [APB_MWID-1:0] fe_bk0_bmask_p1_i;
    input      [DWID-1:0] fe_bk1_wdata_p0_i;
    input      [DWID-1:0] fe_bk1_wdata_p1_i;
    output     [DWID-1:0] fe_bk1_rdata_p0_o;
    output     [DWID-1:0] fe_bk1_rdata_p1_o;
    input      [AWID-1:0] fe_bk1_adr_p0_i;
    input      [AWID-1:0] fe_bk1_adr_p1_i;
    input                 fe_bk1_wen_p0_i;
    input                 fe_bk1_wen_p1_i;
    input                 fe_bk1_oen_p0_i;
    input                 fe_bk1_oen_p1_i;
    input  [APB_MWID-1:0] fe_bk1_bmask_p0_i;
    input  [APB_MWID-1:0] fe_bk1_bmask_p1_i;
    input      [DWID-1:0] ft_bk0_wdata_p0_i;
    input      [DWID-1:0] ft_bk0_wdata_p1_i;
    output     [DWID-1:0] ft_bk0_rdata_p0_o;
    output     [DWID-1:0] ft_bk0_rdata_p1_o;
    input      [AWID-1:0] ft_bk0_adr_p0_i;
    input      [AWID-1:0] ft_bk0_adr_p1_i;
    input                 ft_bk0_wen_p0_i;
    input                 ft_bk0_wen_p1_i;
    input                 ft_bk0_oen_p0_i;
    input                 ft_bk0_oen_p1_i;
    input  [APB_MWID-1:0] ft_bk0_bmask_p0_i;
    input  [APB_MWID-1:0] ft_bk0_bmask_p1_i;
    input      [DWID-1:0] ft_bk1_wdata_p0_i;
    input      [DWID-1:0] ft_bk1_wdata_p1_i;
    output     [DWID-1:0] ft_bk1_rdata_p0_o;
    output     [DWID-1:0] ft_bk1_rdata_p1_o;
    input      [AWID-1:0] ft_bk1_adr_p0_i;
    input      [AWID-1:0] ft_bk1_adr_p1_i;
    input                 ft_bk1_wen_p0_i;
    input                 ft_bk1_wen_p1_i;
    input                 ft_bk1_oen_p0_i;
    input                 ft_bk1_oen_p1_i;
    input  [APB_MWID-1:0] ft_bk1_bmask_p0_i;
    input  [APB_MWID-1:0] ft_bk1_bmask_p1_i;


    wire        [RP_CNFG_UH_ADR_NOB-1:0] reg_cnfg_mem_fld_uh_s;
    wire        [RP_CNFG_UL_ADR_NOB-1:0] reg_cnfg_mem_fld_ul_s;
    wire [RP_ENGUAGE_FLD_ENABLE_NOB-1:0] reg_eng_fld_enable_s;
    wire  [RP_STATUS_ERR_ACCESS_NOB-1:0] reg_status_fld_err_acss_s;
    wire       [RP_STATUS_READY_NOB-1:0] reg_status_fld_ready_s;
    wire                           [3:0] apb_rf_addr_rf_s;
    wire                          [31:0] apb_rf_wdata_s;
    wire                                 s0_p_sel_s;
    wire                          [31:0] s0_p_rdata_s;
    wire                                 s0_p_ready_s;
    wire                                 s0_p_slverr_s;
    wire                                 s1_p_sel_s;
    wire                      [DWID-1:0] s1_p_rdata_s;
    wire                                 s1_p_ready_s;
    wire                                 s1_p_slverr_s;
    wire                                 apb_mux2_sel_s;
    wire                                 m_p_slavesel_s;
    wire                      [DWID-1:0] bk0_l_wdata_p0_s;
    wire                      [DWID-1:0] bk0_l_wdata_p1_s;
    wire                      [DWID-1:0] bk0_l_rdata_p0_s;
    wire                      [DWID-1:0] bk0_l_rdata_p1_s;
    wire                      [AWID-1:0] bk0_l_adr_p0_s;
    wire                      [AWID-1:0] bk0_l_adr_p1_s;
    wire                                 bk0_l_wen_p0_s;
    wire                                 bk0_l_wen_p1_s;
    wire                                 bk0_l_oen_p0_s;
    wire                                 bk0_l_oen_p1_s;
    wire                  [APB_MWID-1:0] bk0_l_bmask_p0_s;
    wire                  [APB_MWID-1:0] bk0_l_bmask_p1_s;
    wire                                 bk0_l_sp_sel_s;
    wire                      [DWID-1:0] bk1_l_wdata_p0_s;
    wire                      [DWID-1:0] bk1_l_wdata_p1_s;
    wire                      [DWID-1:0] bk1_l_rdata_p0_s;
    wire                      [DWID-1:0] bk1_l_rdata_p1_s;
    wire                      [AWID-1:0] bk1_l_adr_p0_s;
    wire                      [AWID-1:0] bk1_l_adr_p1_s;
    wire                                 bk1_l_wen_p0_s;
    wire                                 bk1_l_wen_p1_s;
    wire                                 bk1_l_oen_p0_s;
    wire                                 bk1_l_oen_p1_s;
    wire                  [APB_MWID-1:0] bk1_l_bmask_p0_s;
    wire                  [APB_MWID-1:0] bk1_l_bmask_p1_s;
    wire                                 bk1_l_sp_sel_s;
    wire                      [DWID-1:0] bk0_h_wdata_p0_s;
    wire                      [DWID-1:0] bk0_h_wdata_p1_s;
    wire                      [DWID-1:0] bk0_h_rdata_p0_s;
    wire                      [DWID-1:0] bk0_h_rdata_p1_s;
    wire                      [AWID-1:0] bk0_h_adr_p0_s;
    wire                      [AWID-1:0] bk0_h_adr_p1_s;
    wire                                 bk0_h_wen_p0_s;
    wire                                 bk0_h_wen_p1_s;
    wire                                 bk0_h_oen_p0_s;
    wire                                 bk0_h_oen_p1_s;
    wire                  [APB_MWID-1:0] bk0_h_bmask_p0_s;
    wire                  [APB_MWID-1:0] bk0_h_bmask_p1_s;
    wire                                 bk0_h_sp_sel_s;
    wire                      [DWID-1:0] bk1_h_wdata_p0_s;
    wire                      [DWID-1:0] bk1_h_wdata_p1_s;
    wire                      [DWID-1:0] bk1_h_rdata_p0_s;
    wire                      [DWID-1:0] bk1_h_rdata_p1_s;
    wire                      [AWID-1:0] bk1_h_adr_p0_s;
    wire                      [AWID-1:0] bk1_h_adr_p1_s;
    wire                                 bk1_h_wen_p0_s;
    wire                                 bk1_h_wen_p1_s;
    wire                                 bk1_h_oen_p0_s;
    wire                                 bk1_h_oen_p1_s;
    wire                  [APB_MWID-1:0] bk1_h_bmask_p0_s;
    wire                  [APB_MWID-1:0] bk1_h_bmask_p1_s;
    wire                                 bk1_h_sp_sel_s;
    /* icglue keep begin declarations *//* icglue keep end */

    rf_fb_mem #(
        .DWID     (DWID),
        .APB_MWID (APB_MWID),
        .APB_PWID (APB_PWID)
    ) i_rf_fb_mem (
        .reg_cnfg_mem_fld_uh_o     (reg_cnfg_mem_fld_uh_s),
        .reg_cnfg_mem_fld_ul_o     (reg_cnfg_mem_fld_ul_s),
        .reg_eng_fld_enable_o      (reg_eng_fld_enable_s),
        .reg_status_fld_err_acss_i (reg_status_fld_err_acss_s),
        .reg_status_fld_ready_i    (reg_status_fld_ready_s),
        .apb_clk_i                 (clk_i),
        .apb_resetn_i              (nrst_i),
        .apb_enable_i              (apb_rf_enable_i),
        .apb_write_i               (apb_rf_write_i),
        .apb_strb_i                (apb_rf_strb_i),
        .apb_addr_i                (apb_rf_addr_rf_s),
        .apb_wdata_i               (apb_rf_wdata_s),
        .apb_prot_i                (apb_rf_prot_i),
        .apb_prot_en_i             (apb_rf_prot_en_i),
        .apb_sel_i                 (s0_p_sel_s),
        .apb_rdata_o               (s0_p_rdata_s),
        .apb_ready_o               (s0_p_ready_s),
        .apb_slverr_o              (s0_p_slverr_s)
    );

    mem_ctl #(
        .AWID     (AWID),
        .DWID     (DWID),
        .APB_MWID (APB_MWID),
        .APB_AWID (APB_AWID),
        .APB_PWID (APB_PWID)
    ) i_mem_ctl (
        .reg_cnfg_mem_fld_uh_i     (reg_cnfg_mem_fld_uh_s),
        .reg_cnfg_mem_fld_ul_i     (reg_cnfg_mem_fld_ul_s),
        .reg_eng_fld_enable_i      (reg_eng_fld_enable_s),
        .reg_status_fld_err_acss_o (reg_status_fld_err_acss_s),
        .reg_status_fld_ready_o    (reg_status_fld_ready_s),
        .clk_i                     (clk_i),
        .nrst_i                    (nrst_i),
        .srst_i                    (srst_i),
        .s0_apb_enable_i           (apb_rf_enable_i),
        .s0_apb_write_i            (apb_rf_write_i),
        .s0_apb_strb_i             (apb_rf_strb_i),
        .s0_apb_addr_i             (apb_rf_addr_i),
        .s0_apb_wdata_i            (apb_rf_wdata_i),
        .s1_apb_enable_i           (apb_s1_enable_i),
        .s1_apb_sel_i              (apb_s1_sel_i),
        .s1_apb_ready_o            (apb_s1_ready_o),
        .s1_apb_slverr_o           (apb_s1_slverr_o),
        .s1_apb_rdata_o            (apb_s1_rdata_o),
        .s1_apb_write_i            (apb_s1_write_i),
        .s1_apb_strb_i             (apb_s1_strb_i),
        .s1_apb_addr_i             (apb_s1_addr_i),
        .s1_apb_wdata_i            (apb_s1_wdata_i),
        .s0_apb_sel_i              (s1_p_sel_s),
        .s0_apb_rdata_o            (s1_p_rdata_s),
        .s0_apb_ready_o            (s1_p_ready_s),
        .s0_apb_slverr_o           (s1_p_slverr_s),
        .fe_bk0_wdata_p0_i         (fe_bk0_wdata_p0_i),
        .fe_bk0_wdata_p1_i         (fe_bk0_wdata_p1_i),
        .fe_bk0_rdata_p0_o         (fe_bk0_rdata_p0_o),
        .fe_bk0_rdata_p1_o         (fe_bk0_rdata_p1_o),
        .fe_bk0_adr_p0_i           (fe_bk0_adr_p0_i),
        .fe_bk0_adr_p1_i           (fe_bk0_adr_p1_i),
        .fe_bk0_wen_p0_i           (fe_bk0_wen_p0_i),
        .fe_bk0_wen_p1_i           (fe_bk0_wen_p1_i),
        .fe_bk0_oen_p0_i           (fe_bk0_oen_p0_i),
        .fe_bk0_oen_p1_i           (fe_bk0_oen_p1_i),
        .fe_bk0_bmask_p0_i         (fe_bk0_bmask_p0_i),
        .fe_bk0_bmask_p1_i         (fe_bk0_bmask_p1_i),
        .fe_bk1_wdata_p0_i         (fe_bk1_wdata_p0_i),
        .fe_bk1_wdata_p1_i         (fe_bk1_wdata_p1_i),
        .fe_bk1_rdata_p0_o         (fe_bk1_rdata_p0_o),
        .fe_bk1_rdata_p1_o         (fe_bk1_rdata_p1_o),
        .fe_bk1_adr_p0_i           (fe_bk1_adr_p0_i),
        .fe_bk1_adr_p1_i           (fe_bk1_adr_p1_i),
        .fe_bk1_wen_p0_i           (fe_bk1_wen_p0_i),
        .fe_bk1_wen_p1_i           (fe_bk1_wen_p1_i),
        .fe_bk1_oen_p0_i           (fe_bk1_oen_p0_i),
        .fe_bk1_oen_p1_i           (fe_bk1_oen_p1_i),
        .fe_bk1_bmask_p0_i         (fe_bk1_bmask_p0_i),
        .fe_bk1_bmask_p1_i         (fe_bk1_bmask_p1_i),
        .ft_bk0_wdata_p0_i         (ft_bk0_wdata_p0_i),
        .ft_bk0_wdata_p1_i         (ft_bk0_wdata_p1_i),
        .ft_bk0_rdata_p0_o         (ft_bk0_rdata_p0_o),
        .ft_bk0_rdata_p1_o         (ft_bk0_rdata_p1_o),
        .ft_bk0_adr_p0_i           (ft_bk0_adr_p0_i),
        .ft_bk0_adr_p1_i           (ft_bk0_adr_p1_i),
        .ft_bk0_wen_p0_i           (ft_bk0_wen_p0_i),
        .ft_bk0_wen_p1_i           (ft_bk0_wen_p1_i),
        .ft_bk0_oen_p0_i           (ft_bk0_oen_p0_i),
        .ft_bk0_oen_p1_i           (ft_bk0_oen_p1_i),
        .ft_bk0_bmask_p0_i         (ft_bk0_bmask_p0_i),
        .ft_bk0_bmask_p1_i         (ft_bk0_bmask_p1_i),
        .ft_bk1_wdata_p0_i         (ft_bk1_wdata_p0_i),
        .ft_bk1_wdata_p1_i         (ft_bk1_wdata_p1_i),
        .ft_bk1_rdata_p0_o         (ft_bk1_rdata_p0_o),
        .ft_bk1_rdata_p1_o         (ft_bk1_rdata_p1_o),
        .ft_bk1_adr_p0_i           (ft_bk1_adr_p0_i),
        .ft_bk1_adr_p1_i           (ft_bk1_adr_p1_i),
        .ft_bk1_wen_p0_i           (ft_bk1_wen_p0_i),
        .ft_bk1_wen_p1_i           (ft_bk1_wen_p1_i),
        .ft_bk1_oen_p0_i           (ft_bk1_oen_p0_i),
        .ft_bk1_oen_p1_i           (ft_bk1_oen_p1_i),
        .ft_bk1_bmask_p0_i         (ft_bk1_bmask_p0_i),
        .ft_bk1_bmask_p1_i         (ft_bk1_bmask_p1_i),
        .bk0_l_wdata_p0_o          (bk0_l_wdata_p0_s),
        .bk0_l_wdata_p1_o          (bk0_l_wdata_p1_s),
        .bk0_l_rdata_p0_i          (bk0_l_rdata_p0_s),
        .bk0_l_rdata_p1_i          (bk0_l_rdata_p1_s),
        .bk0_l_adr_p0_o            (bk0_l_adr_p0_s),
        .bk0_l_adr_p1_o            (bk0_l_adr_p1_s),
        .bk0_l_wen_p0_o            (bk0_l_wen_p0_s),
        .bk0_l_wen_p1_o            (bk0_l_wen_p1_s),
        .bk0_l_oen_p0_o            (bk0_l_oen_p0_s),
        .bk0_l_oen_p1_o            (bk0_l_oen_p1_s),
        .bk0_l_bmask_p0_o          (bk0_l_bmask_p0_s),
        .bk0_l_bmask_p1_o          (bk0_l_bmask_p1_s),
        .bk0_l_sp_sel_o            (bk0_l_sp_sel_s),
        .bk1_l_wdata_p0_o          (bk1_l_wdata_p0_s),
        .bk1_l_wdata_p1_o          (bk1_l_wdata_p1_s),
        .bk1_l_rdata_p0_i          (bk1_l_rdata_p0_s),
        .bk1_l_rdata_p1_i          (bk1_l_rdata_p1_s),
        .bk1_l_adr_p0_o            (bk1_l_adr_p0_s),
        .bk1_l_adr_p1_o            (bk1_l_adr_p1_s),
        .bk1_l_wen_p0_o            (bk1_l_wen_p0_s),
        .bk1_l_wen_p1_o            (bk1_l_wen_p1_s),
        .bk1_l_oen_p0_o            (bk1_l_oen_p0_s),
        .bk1_l_oen_p1_o            (bk1_l_oen_p1_s),
        .bk1_l_bmask_p0_o          (bk1_l_bmask_p0_s),
        .bk1_l_bmask_p1_o          (bk1_l_bmask_p1_s),
        .bk1_l_sp_sel_o            (bk1_l_sp_sel_s),
        .bk0_h_wdata_p0_o          (bk0_h_wdata_p0_s),
        .bk0_h_wdata_p1_o          (bk0_h_wdata_p1_s),
        .bk0_h_rdata_p0_i          (bk0_h_rdata_p0_s),
        .bk0_h_rdata_p1_i          (bk0_h_rdata_p1_s),
        .bk0_h_adr_p0_o            (bk0_h_adr_p0_s),
        .bk0_h_adr_p1_o            (bk0_h_adr_p1_s),
        .bk0_h_wen_p0_o            (bk0_h_wen_p0_s),
        .bk0_h_wen_p1_o            (bk0_h_wen_p1_s),
        .bk0_h_oen_p0_o            (bk0_h_oen_p0_s),
        .bk0_h_oen_p1_o            (bk0_h_oen_p1_s),
        .bk0_h_bmask_p0_o          (bk0_h_bmask_p0_s),
        .bk0_h_bmask_p1_o          (bk0_h_bmask_p1_s),
        .bk0_h_sp_sel_o            (bk0_h_sp_sel_s),
        .bk1_h_wdata_p0_o          (bk1_h_wdata_p0_s),
        .bk1_h_wdata_p1_o          (bk1_h_wdata_p1_s),
        .bk1_h_rdata_p0_i          (bk1_h_rdata_p0_s),
        .bk1_h_rdata_p1_i          (bk1_h_rdata_p1_s),
        .bk1_h_adr_p0_o            (bk1_h_adr_p0_s),
        .bk1_h_adr_p1_o            (bk1_h_adr_p1_s),
        .bk1_h_wen_p0_o            (bk1_h_wen_p0_s),
        .bk1_h_wen_p1_o            (bk1_h_wen_p1_s),
        .bk1_h_oen_p0_o            (bk1_h_oen_p0_s),
        .bk1_h_oen_p1_o            (bk1_h_oen_p1_s),
        .bk1_h_bmask_p0_o          (bk1_h_bmask_p0_s),
        .bk1_h_bmask_p1_o          (bk1_h_bmask_p1_s),
        .bk1_h_sp_sel_o            (bk1_h_sp_sel_s)
    );

    dpram_wrap #(
        .AWID     (AWID),
        .DWID     (DWID),
        .APB_MWID (APB_MWID)
    ) i_dpram_wrap_b0 (
        .clk_i         (clk_i),
        .nrst_i        (nrst_i),
        .srst_i        (srst_i),
        .macro_dly_i   (mem_macro_dly_i),
        .macro_dlv_i   (mem_macro_dlv_i),
        .macro_aen_i   (mem_macro_aen_i),
        .macro_pdret_i (mem_macro_pdret_i),
        .data_0_i      (bk0_l_wdata_p0_s),
        .data_1_i      (bk0_l_wdata_p1_s),
        .data_0_o      (bk0_l_rdata_p0_s),
        .data_1_o      (bk0_l_rdata_p1_s),
        .adr_0_i       (bk0_l_adr_p0_s),
        .adr_1_i       (bk0_l_adr_p1_s),
        .wen_0_i       (bk0_l_wen_p0_s),
        .wen_1_i       (bk0_l_wen_p1_s),
        .oen_0_i       (bk0_l_oen_p0_s),
        .oen_1_i       (bk0_l_oen_p1_s),
        .bmask_0_i     (bk0_l_bmask_p0_s),
        .bmask_1_i     (bk0_l_bmask_p1_s),
        .sp_sel_i      (bk0_l_sp_sel_s)
    );

    dpram_wrap #(
        .AWID     (AWID),
        .DWID     (DWID),
        .APB_MWID (APB_MWID)
    ) i_dpram_wrap_b1 (
        .clk_i         (clk_i),
        .nrst_i        (nrst_i),
        .srst_i        (srst_i),
        .macro_dly_i   (mem_macro_dly_i),
        .macro_dlv_i   (mem_macro_dlv_i),
        .macro_aen_i   (mem_macro_aen_i),
        .macro_pdret_i (mem_macro_pdret_i),
        .data_0_i      (bk1_l_wdata_p0_s),
        .data_1_i      (bk1_l_wdata_p1_s),
        .data_0_o      (bk1_l_rdata_p0_s),
        .data_1_o      (bk1_l_rdata_p1_s),
        .adr_0_i       (bk1_l_adr_p0_s),
        .adr_1_i       (bk1_l_adr_p1_s),
        .wen_0_i       (bk1_l_wen_p0_s),
        .wen_1_i       (bk1_l_wen_p1_s),
        .oen_0_i       (bk1_l_oen_p0_s),
        .oen_1_i       (bk1_l_oen_p1_s),
        .bmask_0_i     (bk1_l_bmask_p0_s),
        .bmask_1_i     (bk1_l_bmask_p1_s),
        .sp_sel_i      (bk1_l_sp_sel_s)
    );

    dpram_wrap #(
        .AWID     (AWID),
        .DWID     (DWID),
        .APB_MWID (APB_MWID)
    ) i_dpram_wrap_b2 (
        .clk_i         (clk_i),
        .nrst_i        (nrst_i),
        .srst_i        (srst_i),
        .macro_dly_i   (mem_macro_dly_i),
        .macro_dlv_i   (mem_macro_dlv_i),
        .macro_aen_i   (mem_macro_aen_i),
        .macro_pdret_i (mem_macro_pdret_i),
        .data_0_i      (bk0_h_wdata_p0_s),
        .data_1_i      (bk0_h_wdata_p1_s),
        .data_0_o      (bk0_h_rdata_p0_s),
        .data_1_o      (bk0_h_rdata_p1_s),
        .adr_0_i       (bk0_h_adr_p0_s),
        .adr_1_i       (bk0_h_adr_p1_s),
        .wen_0_i       (bk0_h_wen_p0_s),
        .wen_1_i       (bk0_h_wen_p1_s),
        .oen_0_i       (bk0_h_oen_p0_s),
        .oen_1_i       (bk0_h_oen_p1_s),
        .bmask_0_i     (bk0_h_bmask_p0_s),
        .bmask_1_i     (bk0_h_bmask_p1_s),
        .sp_sel_i      (bk0_h_sp_sel_s)
    );

    dpram_wrap #(
        .AWID     (AWID),
        .DWID     (DWID),
        .APB_MWID (APB_MWID)
    ) i_dpram_wrap_b3 (
        .clk_i         (clk_i),
        .nrst_i        (nrst_i),
        .srst_i        (srst_i),
        .macro_dly_i   (mem_macro_dly_i),
        .macro_dlv_i   (mem_macro_dlv_i),
        .macro_aen_i   (mem_macro_aen_i),
        .macro_pdret_i (mem_macro_pdret_i),
        .data_0_i      (bk1_h_wdata_p0_s),
        .data_1_i      (bk1_h_wdata_p1_s),
        .data_0_o      (bk1_h_rdata_p0_s),
        .data_1_o      (bk1_h_rdata_p1_s),
        .adr_0_i       (bk1_h_adr_p0_s),
        .adr_1_i       (bk1_h_adr_p1_s),
        .wen_0_i       (bk1_h_wen_p0_s),
        .wen_1_i       (bk1_h_wen_p1_s),
        .oen_0_i       (bk1_h_oen_p0_s),
        .oen_1_i       (bk1_h_oen_p1_s),
        .bmask_0_i     (bk1_h_bmask_p0_s),
        .bmask_1_i     (bk1_h_bmask_p1_s),
        .sp_sel_i      (bk1_h_sp_sel_s)
    );

    apb_mux_2 i_apb_mux_2 (
        .m_p_ready_o    (apb_rf_ready_o),
        .m_p_slverr_o   (apb_rf_slverr_o),
        .m_p_rdata_o    (apb_rf_rdata_o),
        .s0_p_sel_o     (s0_p_sel_s),
        .s0_p_rdata_i   (s0_p_rdata_s),
        .s0_p_ready_i   (s0_p_ready_s),
        .s0_p_slverr_i  (s0_p_slverr_s),
        .s1_p_sel_o     (s1_p_sel_s),
        .s1_p_rdata_i   (s1_p_rdata_s),
        .s1_p_ready_i   (s1_p_ready_s),
        .s1_p_slverr_i  (s1_p_slverr_s),
        .m_p_sel_i      (apb_mux2_sel_s),
        .m_p_slavesel_i (m_p_slavesel_s)
    );


    /* icglue keep begin instances *//* icglue keep end */

    assign apb_rf_addr_rf_s = apb_rf_addr_i[3:0]                            ;
    assign apb_rf_wdata_s   = apb_rf_wdata_i[31:0]                          ;
    assign apb_mux2_sel_s   =  apb_rf_sel_i | apb_s1_sel_i                  ;
    wire	mem_ctl_space_w													;
    wire 	rf_addr_space_w													;
    reg		m_p_slavesel_r													;

    assign 	rf_addr_space_w	= (apb_rf_addr_i[7:4] == 4'hA) ? 1 : 0			;
    assign	mem_ctl_space_w	= (apb_rf_addr_i[APB_AWID-1-:3] == 3'h3 ||
    						   apb_rf_addr_i[APB_AWID-1-:3] == 3'h4) ? 1 : 0;
    assign 	m_p_slavesel_s	= m_p_slavesel_r								;

    // selects between APB:s0 (RF) and APB:s0 (CTRL)
    //	m_p_slavesel_r
    always @ ( * )
    begin
    	case( {mem_ctl_space_w, rf_addr_space_w} )
    	{1'b0, 1'b1}:		// RF
    		m_p_slavesel_r	= 1'b0											;
    	{1'b1, 1'b0},
    	{1'b1, 1'b1}:		// CTRL
    		m_p_slavesel_r	= 1'b1											;
    	default:			// none
    		m_p_slavesel_r	= 1'b0											;
    	endcase
    end


    /* icglue keep begin code *//* icglue keep end */

endmodule
