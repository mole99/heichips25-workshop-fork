/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*-------------------------------------------------------------------------------
 * Company           :  TUD                      
 * Author            :  yaniv.nana            
 * E-Mail            :  yaniv.nana@tu-dresden.de
 *                              
 * Filename          :  fb_top.v                
 * Project Name      :  FBFE
 * Subproject Name   :  fb_top
 * Description       :  top heirarchy of the Filter-Bank Feature Extractor.
 *                      
 *						
 *
 * Create Date       :  Thu März 09 16:27:00 2023 
 * Last Change       :  $Date$
 * by                :  $Author$      or$                       
 *-------------------------------------------------------------------------------
 */
/* icglue keep end */
`timescale 1ns/1ps
module fb_top (
        clk_i,
        nrst_i,
        apb_rf_sel_i,
        apb_rf_enable_i,
        apb_rf_addr_i,
        apb_rf_write_i,
        apb_rf_strb_i,
        apb_rf_wdata_i,
        apb_rf_prot_i,
        apb_rf_prot_en_i,
        apb_rf_rdata_o,
        apb_rf_ready_o,
        apb_rf_slverr_o,
        apb_m0_sel_o,
        apb_m0_enable_o,
        apb_m0_addr_o,
        apb_m0_write_o,
        apb_m0_strb_o,
        apb_m0_wdata_o,
        apb_m0_rdata_i,
        apb_m0_ready_i,
        apb_m0_slverr_i,
        apb_m1_sel_o,
        apb_m1_enable_o,
        apb_m1_addr_o,
        apb_m1_write_o,
        apb_m1_strb_o,
        apb_m1_wdata_o,
        apb_m1_rdata_i,
        apb_m1_ready_i,
        apb_m1_slverr_i,
        scan_enable_i
    );

    /* icglue keep begin preparameters */
    `include "fft_defs.vh"
    `include "fb_mem_lparams.sv"
    `include "fb_top_lparams.sv"
    /* icglue keep end */
    parameter DWID     = 32;
    parameter APB_MWID = 4;
    parameter APB_PWID = 3;
    parameter APB_AWID = 32;
    /* icglue keep begin parameters */
    parameter AWID     = BNK_ADDR_WIDTH											;
    //parameter DWID     = CPX_DATA_WIDTH											;
    /* icglue keep end */

    input                 clk_i;
    input                 nrst_i;
    input                 apb_rf_sel_i;
    input                 apb_rf_enable_i;
    input  [APB_AWID-1:0] apb_rf_addr_i;
    input                 apb_rf_write_i;
    input  [APB_MWID-1:0] apb_rf_strb_i;
    input      [DWID-1:0] apb_rf_wdata_i;
    input  [APB_PWID-1:0] apb_rf_prot_i;
    input                 apb_rf_prot_en_i;
    output     [DWID-1:0] apb_rf_rdata_o;
    output                apb_rf_ready_o;
    output                apb_rf_slverr_o;
    output                apb_m0_sel_o;
    output                apb_m0_enable_o;
    output [APB_AWID-1:0] apb_m0_addr_o;
    output                apb_m0_write_o;
    output [APB_MWID-1:0] apb_m0_strb_o;
    output     [DWID-1:0] apb_m0_wdata_o;
    input      [DWID-1:0] apb_m0_rdata_i;
    input                 apb_m0_ready_i;
    input                 apb_m0_slverr_i;
    output                apb_m1_sel_o;
    output                apb_m1_enable_o;
    output         [31:0] apb_m1_addr_o;
    output                apb_m1_write_o;
    output [APB_MWID-1:0] apb_m1_strb_o;
    output     [DWID-1:0] apb_m1_wdata_o;
    input      [DWID-1:0] apb_m1_rdata_i;
    input                 apb_m1_ready_i;
    input                 apb_m1_slverr_i;
    input                 scan_enable_i;


    wire          [RP_CNFG_M1_APB_NOB-1:0] reg_cnfg_fld_m1_apb_s;
    wire          [RP_ENGUAGE_DLY_NOB-1:0] reg_eng_fld_mem_macro_dly_s;
    wire          [RP_ENGUAGE_DLV_NOB-1:0] reg_eng_fld_mem_macro_dlv_s;
    wire          [RP_ENGUAGE_AEN_NOB-1:0] reg_eng_fld_mem_macro_aen_s;
    wire    [RP_ENGUAGE_FORCE_RET_NOB-1:0] reg_eng_fld_force_ret_s;
    wire [RP_ENGUAGE_WAIT_PRECHRG_NOB-1:0] reg_eng_fld_wait_prechrg_s;
    wire     [RP_ENGUAGE_STAY_RET_NOB-1:0] reg_eng_fld_stay_reten_s;
    wire   [RP_ENGUAGE_PMU_ENABLE_NOB-1:0] reg_eng_fld_pmu_enable_s;
    wire  [RP_ENGUAGE_CLK_GATE_EN_NOB-1:0] reg_eng_fld_pmu_clk_gate_s;
    wire                                   clk_d2_s;
    wire                             [4:0] apb_rf_addr_rf_fb_s;
    wire                             [4:0] apb_rf_addr_rf_fe_s;
    wire                             [4:0] apb_rf_addr_rf_dma0_s;
    wire                             [4:0] apb_rf_addr_rf_dma1_s;
    wire                             [4:0] apb_rf_addr_rf_ft_s;
    wire                            [14:0] apb_rf_addr_rf_mm_s;
    wire                             [5:0] apb_rf_addr_rf_gc_s;
    wire                             [3:0] apb_rf_strb_rf_s;
    wire                            [31:0] apb_rf_wdata_rf_s;
    wire                             [2:0] m_p_slavesel_s;
    wire                            [31:0] s0_p_rdata_s;
    wire                                   s0_p_ready_s;
    wire                                   s0_p_slverr_s;
    wire                                   s0_p_sel_s;
    wire                        [DWID-1:0] s1_p_rdata_s;
    wire                                   s1_p_ready_s;
    wire                                   s1_p_slverr_s;
    wire                                   s1_p_sel_s;
    wire                        [DWID-1:0] s2_p_rdata_s;
    wire                                   s2_p_ready_s;
    wire                                   s2_p_slverr_s;
    wire                                   s2_p_sel_s;
    wire                        [DWID-1:0] s6_p_rdata_s;
    wire                                   s6_p_ready_s;
    wire                                   s6_p_slverr_s;
    wire                                   s6_p_sel_s;
    wire                        [DWID-1:0] s3_p_rdata_s;
    wire                                   s3_p_ready_s;
    wire                                   s3_p_slverr_s;
    wire                                   s3_p_sel_s;
    wire                        [DWID-1:0] s5_p_rdata_s;
    wire                                   s5_p_ready_s;
    wire                                   s5_p_slverr_s;
    wire                                   s5_p_sel_s;
    wire                        [DWID-1:0] s4_p_rdata_s;
    wire                                   s4_p_ready_s;
    wire                                   s4_p_slverr_s;
    wire                                   s4_p_sel_s;
    wire                                   apb_ms_fe_sel_s;
    wire                                   apb_ms_fe_enable_s;
    wire                    [APB_AWID-1:0] apb_ms_fe_addr_s;
    wire                                   apb_ms_fe_write_s;
    wire                    [APB_MWID-1:0] apb_ms_fe_strb_s;
    wire                        [DWID-1:0] apb_ms_fe_wdata_s;
    wire                        [DWID-1:0] apb_ms_fe_rdata_s;
    wire                                   apb_ms_fe_ready_s;
    wire                                   apb_ms_fe_slverr_s;
    wire                                   apb_ms_arb_sel_s;
    wire                                   apb_ms_arb_enable_s;
    wire                            [31:0] apb_ms_arb_addr_s;
    wire                                   apb_ms_arb_write_s;
    wire                    [APB_MWID-1:0] apb_ms_arb_strb_s;
    wire                        [DWID-1:0] apb_ms_arb_wdata_s;
    wire                        [DWID-1:0] apb_ms_arb_rdata_s;
    wire                                   apb_ms_arb_ready_s;
    wire                                   apb_ms_arb_slverr_s;
    wire                                   apb_md_mm_sel_s;
    wire                                   apb_md_mm_enable_s;
    wire                            [31:0] apb_md_mm_addr_s;
    wire                            [14:0] apb_md_mm_addr_fb_mm_s;
    wire                                   apb_md_mm_write_s;
    wire                    [APB_MWID-1:0] apb_md_mm_strb_s;
    wire                        [DWID-1:0] apb_md_mm_wdata_s;
    wire                        [DWID-1:0] apb_md_mm_rdata_s;
    wire                                   apb_md_mm_ready_s;
    wire                                   apb_md_mm_slverr_s;
    wire                                   apb_gc_mux_sel_s;
    wire                                   apb_gc_mux_enable_s;
    wire                            [31:0] apb_gc_mux_addr_s;
    wire                                   apb_gc_mux_write_s;
    wire                    [APB_MWID-1:0] apb_gc_mux_strb_s;
    wire                        [DWID-1:0] apb_gc_mux_wdata_s;
    wire                        [DWID-1:0] apb_gc_mux_rdata_s;
    wire                                   apb_gc_mux_ready_s;
    wire                                   apb_gc_mux_slverr_s;
    wire                                   ft_b0_p0_wr_en_s;
    wire                                   ft_b0_p1_wr_en_s;
    wire                                   ft_b0_p0_rd_en_s;
    wire                                   ft_b0_p1_rd_en_s;
    wire                                   ft_b1_p0_wr_en_s;
    wire                                   ft_b1_p1_wr_en_s;
    wire                                   ft_b1_p0_rd_en_s;
    wire                                   ft_b1_p1_rd_en_s;
    wire                        [DWID-1:0] ft_b0_p0_wr_data_s;
    wire                        [DWID-1:0] ft_b0_p1_wr_data_s;
    wire                        [DWID-1:0] ft_b0_p0_rd_data_s;
    wire                        [DWID-1:0] ft_b0_p1_rd_data_s;
    wire                        [DWID-1:0] ft_b1_p0_wr_data_s;
    wire                        [DWID-1:0] ft_b1_p1_wr_data_s;
    wire                        [DWID-1:0] ft_b1_p0_rd_data_s;
    wire                        [DWID-1:0] ft_b1_p1_rd_data_s;
    wire                    [APB_MWID-1:0] ft_b0_p0_bmask_s;
    wire                    [APB_MWID-1:0] ft_b0_p1_bmask_s;
    wire                    [APB_MWID-1:0] ft_b1_p0_bmask_s;
    wire                    [APB_MWID-1:0] ft_b1_p1_bmask_s;
    wire                        [AWID-1:0] ft_b0_p0_addr_s;
    wire                        [AWID-1:0] ft_b0_p1_addr_s;
    wire                        [AWID-1:0] ft_b1_p0_addr_s;
    wire                        [AWID-1:0] ft_b1_p1_addr_s;
    wire                                   fe_b0_p0_wr_en_s;
    wire                                   fe_b0_p1_wr_en_s;
    wire                                   fe_b0_p0_rd_en_s;
    wire                                   fe_b0_p1_rd_en_s;
    wire                                   fe_b1_p0_wr_en_s;
    wire                                   fe_b1_p1_wr_en_s;
    wire                                   fe_b1_p0_rd_en_s;
    wire                                   fe_b1_p1_rd_en_s;
    wire                        [DWID-1:0] fe_b0_p0_wr_data_s;
    wire                        [DWID-1:0] fe_b0_p1_wr_data_s;
    wire                        [DWID-1:0] fe_b0_p0_rd_data_s;
    wire                        [DWID-1:0] fe_b0_p1_rd_data_s;
    wire                        [DWID-1:0] fe_b1_p0_wr_data_s;
    wire                        [DWID-1:0] fe_b1_p1_wr_data_s;
    wire                        [DWID-1:0] fe_b1_p0_rd_data_s;
    wire                        [DWID-1:0] fe_b1_p1_rd_data_s;
    wire                    [APB_MWID-1:0] fe_b0_p0_bmask_s;
    wire                    [APB_MWID-1:0] fe_b0_p1_bmask_s;
    wire                    [APB_MWID-1:0] fe_b1_p0_bmask_s;
    wire                    [APB_MWID-1:0] fe_b1_p1_bmask_s;
    wire                        [AWID-1:0] fe_b0_p0_addr_s;
    wire                        [AWID-1:0] fe_b0_p1_addr_s;
    wire                        [AWID-1:0] fe_b1_p0_addr_s;
    wire                        [AWID-1:0] fe_b1_p1_addr_s;
    wire              [PMU_SRAM_PDRET-1:0] mem_macro_pdret_s;
    wire                                   clk_out_s;
    /* icglue keep begin declarations *//* icglue keep end */

    apb_mux_7 i_apb_mux_7 (
        .m_p_sel_i      (apb_rf_sel_i),
        .m_p_slavesel_i (m_p_slavesel_s),
        .m_p_rdata_o    (apb_rf_rdata_o),
        .m_p_ready_o    (apb_rf_ready_o),
        .m_p_slverr_o   (apb_rf_slverr_o),
        .s0_p_rdata_i   (s0_p_rdata_s),
        .s0_p_ready_i   (s0_p_ready_s),
        .s0_p_slverr_i  (s0_p_slverr_s),
        .s0_p_sel_o     (s0_p_sel_s),
        .s1_p_rdata_i   (s1_p_rdata_s),
        .s1_p_ready_i   (s1_p_ready_s),
        .s1_p_slverr_i  (s1_p_slverr_s),
        .s1_p_sel_o     (s1_p_sel_s),
        .s2_p_rdata_i   (s2_p_rdata_s),
        .s2_p_ready_i   (s2_p_ready_s),
        .s2_p_slverr_i  (s2_p_slverr_s),
        .s2_p_sel_o     (s2_p_sel_s),
        .s6_p_rdata_i   (s6_p_rdata_s),
        .s6_p_ready_i   (s6_p_ready_s),
        .s6_p_slverr_i  (s6_p_slverr_s),
        .s6_p_sel_o     (s6_p_sel_s),
        .s3_p_rdata_i   (s3_p_rdata_s),
        .s3_p_ready_i   (s3_p_ready_s),
        .s3_p_slverr_i  (s3_p_slverr_s),
        .s3_p_sel_o     (s3_p_sel_s),
        .s5_p_rdata_i   (s5_p_rdata_s),
        .s5_p_ready_i   (s5_p_ready_s),
        .s5_p_slverr_i  (s5_p_slverr_s),
        .s5_p_sel_o     (s5_p_sel_s),
        .s4_p_rdata_i   (s4_p_rdata_s),
        .s4_p_ready_i   (s4_p_ready_s),
        .s4_p_slverr_i  (s4_p_slverr_s),
        .s4_p_sel_o     (s4_p_sel_s)
    );

    rf_fb #(
        .DWID     (DWID),
        .APB_MWID (APB_MWID),
        .APB_PWID (APB_PWID)
    ) i_rf_fb (
        .reg_cnfg_fld_m1_apb_o       (reg_cnfg_fld_m1_apb_s),
        .reg_eng_fld_mem_macro_dly_o (reg_eng_fld_mem_macro_dly_s),
        .reg_eng_fld_mem_macro_dlv_o (reg_eng_fld_mem_macro_dlv_s),
        .reg_eng_fld_mem_macro_aen_o (reg_eng_fld_mem_macro_aen_s),
        .reg_eng_fld_force_ret_o     (reg_eng_fld_force_ret_s),
        .reg_eng_fld_wait_prechrg_o  (reg_eng_fld_wait_prechrg_s),
        .reg_eng_fld_stay_reten_o    (reg_eng_fld_stay_reten_s),
        .reg_eng_fld_pmu_enable_o    (reg_eng_fld_pmu_enable_s),
        .reg_eng_fld_pmu_clk_gate_o  (reg_eng_fld_pmu_clk_gate_s),
        .apb_clk_i                   (clk_i),
        .apb_resetn_i                (nrst_i),
        .apb_enable_i                (apb_rf_enable_i),
        .apb_addr_i                  (apb_rf_addr_rf_fb_s),
        .apb_write_i                 (apb_rf_write_i),
        .apb_strb_i                  (apb_rf_strb_rf_s),
        .apb_wdata_i                 (apb_rf_wdata_rf_s),
        .apb_prot_i                  (apb_rf_prot_i),
        .apb_prot_en_i               (apb_rf_prot_en_i),
        .apb_rdata_o                 (s0_p_rdata_s),
        .apb_ready_o                 (s0_p_ready_s),
        .apb_slverr_o                (s0_p_slverr_s),
        .apb_sel_i                   (s0_p_sel_s)
    );

    apb_arbiter_2 i_apb_arbiter_2 (
        .clk_i         (clk_i),
        .reset_n_i     (nrst_i),
        .m0_p_sel_i    (apb_ms_arb_sel_s),
        .m0_p_enable_i (apb_ms_arb_enable_s),
        .m0_p_addr_i   (apb_ms_arb_addr_s),
        .m0_p_write_i  (apb_ms_arb_write_s),
        .m0_p_strb_i   (apb_ms_arb_strb_s),
        .m0_p_wdata_i  (apb_ms_arb_wdata_s),
        .m0_p_rdata_o  (apb_ms_arb_rdata_s),
        .m0_p_ready_o  (apb_ms_arb_ready_s),
        .m0_p_slverr_o (apb_ms_arb_slverr_s),
        .m1_p_sel_i    (apb_gc_mux_sel_s),
        .m1_p_enable_i (apb_gc_mux_enable_s),
        .m1_p_addr_i   (apb_gc_mux_addr_s),
        .m1_p_write_i  (apb_gc_mux_write_s),
        .m1_p_strb_i   (apb_gc_mux_strb_s),
        .m1_p_wdata_i  (apb_gc_mux_wdata_s),
        .m1_p_rdata_o  (apb_gc_mux_rdata_s),
        .m1_p_ready_o  (apb_gc_mux_ready_s),
        .m1_p_slverr_o (apb_gc_mux_slverr_s),
        .s_p_sel_o     (apb_m1_sel_o),
        .s_p_enable_o  (apb_m1_enable_o),
        .s_p_addr_o    (apb_m1_addr_o),
        .s_p_write_o   (apb_m1_write_o),
        .s_p_strb_o    (apb_m1_strb_o),
        .s_p_wdata_o   (apb_m1_wdata_o),
        .s_p_rdata_i   (apb_m1_rdata_i),
        .s_p_ready_i   (apb_m1_ready_i),
        .s_p_slverr_i  (apb_m1_slverr_i)
    );

    apb_dma_wrap i_apb_dma_wrap_0 (
        .clk_i           (clk_i),
        .nrst_i          (nrst_i),
        .apb_rf_enable_i (apb_rf_enable_i),
        .apb_rf_addr_i   (apb_rf_addr_rf_dma0_s),
        .apb_rf_write_i  (apb_rf_write_i),
        .apb_rf_strb_i   (apb_rf_strb_i),
        .apb_rf_wdata_i  (apb_rf_wdata_i),
        .apb_rf_rdata_o  (s1_p_rdata_s),
        .apb_rf_ready_o  (s1_p_ready_s),
        .apb_rf_slverr_o (s1_p_slverr_s),
        .apb_rf_sel_i    (s1_p_sel_s),
        .apb_md_sel_o    (apb_m0_sel_o),
        .apb_md_enable_o (apb_m0_enable_o),
        .apb_md_addr_o   (apb_m0_addr_o),
        .apb_md_write_o  (apb_m0_write_o),
        .apb_md_strb_o   (apb_m0_strb_o),
        .apb_md_wdata_o  (apb_m0_wdata_o),
        .apb_md_rdata_i  (apb_m0_rdata_i),
        .apb_md_ready_i  (apb_m0_ready_i),
        .apb_md_slverr_i (apb_m0_slverr_i),
        .apb_ms_sel_o    (apb_ms_fe_sel_s),
        .apb_ms_enable_o (apb_ms_fe_enable_s),
        .apb_ms_addr_o   (apb_ms_fe_addr_s),
        .apb_ms_write_o  (apb_ms_fe_write_s),
        .apb_ms_strb_o   (apb_ms_fe_strb_s),
        .apb_ms_wdata_o  (apb_ms_fe_wdata_s),
        .apb_ms_rdata_i  (apb_ms_fe_rdata_s),
        .apb_ms_ready_i  (apb_ms_fe_ready_s),
        .apb_ms_slverr_i (apb_ms_fe_slverr_s)
    );

    apb_dma_wrap i_apb_dma_wrap_1 (
        .clk_i           (clk_i),
        .nrst_i          (nrst_i),
        .apb_rf_enable_i (apb_rf_enable_i),
        .apb_rf_addr_i   (apb_rf_addr_rf_dma1_s),
        .apb_rf_write_i  (apb_rf_write_i),
        .apb_rf_strb_i   (apb_rf_strb_i),
        .apb_rf_wdata_i  (apb_rf_wdata_i),
        .apb_rf_rdata_o  (s2_p_rdata_s),
        .apb_rf_ready_o  (s2_p_ready_s),
        .apb_rf_slverr_o (s2_p_slverr_s),
        .apb_rf_sel_i    (s2_p_sel_s),
        .apb_ms_sel_o    (apb_ms_arb_sel_s),
        .apb_ms_enable_o (apb_ms_arb_enable_s),
        .apb_ms_addr_o   (apb_ms_arb_addr_s),
        .apb_ms_write_o  (apb_ms_arb_write_s),
        .apb_ms_strb_o   (apb_ms_arb_strb_s),
        .apb_ms_wdata_o  (apb_ms_arb_wdata_s),
        .apb_ms_rdata_i  (apb_ms_arb_rdata_s),
        .apb_ms_ready_i  (apb_ms_arb_ready_s),
        .apb_ms_slverr_i (apb_ms_arb_slverr_s),
        .apb_md_sel_o    (apb_md_mm_sel_s),
        .apb_md_enable_o (apb_md_mm_enable_s),
        .apb_md_addr_o   (apb_md_mm_addr_s),
        .apb_md_write_o  (apb_md_mm_write_s),
        .apb_md_strb_o   (apb_md_mm_strb_s),
        .apb_md_wdata_o  (apb_md_mm_wdata_s),
        .apb_md_rdata_i  (apb_md_mm_rdata_s),
        .apb_md_ready_i  (apb_md_mm_ready_s),
        .apb_md_slverr_i (apb_md_mm_slverr_s)
    );

    fb_glbl_ctl i_fb_glbl_ctl (
        .clk_i            (clk_i),
        .nrst_i           (nrst_i),
        .apb_rf_enable_i  (apb_rf_enable_i),
        .apb_rf_addr_i    (apb_rf_addr_rf_gc_s),
        .apb_rf_write_i   (apb_rf_write_i),
        .apb_rf_strb_i    (apb_rf_strb_i),
        .apb_rf_wdata_i   (apb_rf_wdata_i),
        .apb_rf_prot_i    (apb_rf_prot_i),
        .apb_rf_prot_en_i (apb_rf_prot_en_i),
        .apb_rf_rdata_o   (s6_p_rdata_s),
        .apb_rf_ready_o   (s6_p_ready_s),
        .apb_rf_slverr_o  (s6_p_slverr_s),
        .apb_rf_sel_i     (s6_p_sel_s),
        .apb_prg_sel_o    (apb_gc_mux_sel_s),
        .apb_prg_enable_o (apb_gc_mux_enable_s),
        .apb_prg_addr_o   (apb_gc_mux_addr_s),
        .apb_prg_write_o  (apb_gc_mux_write_s),
        .apb_prg_strb_o   (apb_gc_mux_strb_s),
        .apb_prg_wdata_o  (apb_gc_mux_wdata_s),
        .apb_prg_rdata_i  (apb_gc_mux_rdata_s),
        .apb_prg_ready_i  (apb_gc_mux_ready_s),
        .apb_prg_slverr_i (apb_gc_mux_slverr_s)
    );

/*    ft_top i_ft_top (
        .clk_i    	   (clk_d2_s),	
        .clk_x2_i      (clk_i),		
        .nrst_i        (nrst_i),
        .apb_enable_i  (apb_rf_enable_i),
        .apb_addr_i    (apb_rf_addr_rf_ft_s),
        .apb_write_i   (apb_rf_write_i),
        .apb_strb_i    (apb_rf_strb_i),
        .apb_wdata_i   (apb_rf_wdata_i),
        .apb_prot_i    (apb_rf_prot_i),
        .apb_prot_en_i (apb_rf_prot_en_i),
        .apb_rdata_o   (s3_p_rdata_s),
        .apb_ready_o   (s3_p_ready_s),
        .apb_slverr_o  (s3_p_slverr_s),
        .apb_sel_i     (s3_p_sel_s),
        .start_i       (1'b0),
        .int_o         (),
        .b0_p0_wr_en_o (ft_b0_p0_wr_en_s),
        .b0_p1_wr_en_o (ft_b0_p1_wr_en_s),
        .b0_p0_rd_en_o (ft_b0_p0_rd_en_s),
        .b0_p1_rd_en_o (ft_b0_p1_rd_en_s),
        .b1_p0_wr_en_o (ft_b1_p0_wr_en_s),
        .b1_p1_wr_en_o (ft_b1_p1_wr_en_s),
        .b1_p0_rd_en_o (ft_b1_p0_rd_en_s),
        .b1_p1_rd_en_o (ft_b1_p1_rd_en_s),
        .b0_p0_wdata_o (ft_b0_p0_wr_data_s),
        .b0_p1_wdata_o (ft_b0_p1_wr_data_s),
        .b0_p0_rd_data_i (ft_b0_p0_rd_data_s),
        .b0_p1_rd_data_i (ft_b0_p1_rd_data_s),
        .b1_p0_wdata_o (ft_b1_p0_wr_data_s),
        .b1_p1_wdata_o (ft_b1_p1_wr_data_s),
        .b1_p0_rd_data_i (ft_b1_p0_rd_data_s),	
        .b1_p1_rd_data_i (ft_b1_p1_rd_data_s),	
        .b0_p0_bmask_o (ft_b0_p0_bmask_s),
        .b0_p1_bmask_o (ft_b0_p1_bmask_s),
        .b1_p0_bmask_o (ft_b1_p0_bmask_s),
        .b1_p1_bmask_o (ft_b1_p1_bmask_s),
        .b0_p0_addr_o  (ft_b0_p0_addr_s),
        .b0_p1_addr_o  (ft_b0_p1_addr_s),
        .b1_p0_addr_o  (ft_b1_p0_addr_s),
        .b1_p1_addr_o  (ft_b1_p1_addr_s)
    );
*/
    fe_top i_fe_top (
        .clk_d2_i           (clk_d2_s),
        .apb_clk_i          (clk_i),
        .nrst_i             (nrst_i),
        .apb_rf_enable_i    (apb_rf_enable_i),
        .apb_rf_addr_i      (apb_rf_addr_rf_fe_s),
        .apb_rf_write_i     (apb_rf_write_i),
        .apb_rf_strb_i      (apb_rf_strb_i),
        .apb_rf_wdata_i     (apb_rf_wdata_i),
        .apb_rf_prot_i      (apb_rf_prot_i),
        .apb_rf_prot_en_i   (apb_rf_prot_en_i),
        .apb_rf_rdata_o     (s4_p_rdata_s),
        .apb_rf_ready_o     (s4_p_ready_s),
        .apb_rf_slverr_o    (s4_p_slverr_s),
        .apb_rf_sel_i       (s4_p_sel_s),
        .apb_ms_fe_sel_i    (apb_ms_fe_sel_s),
        .apb_ms_fe_enable_i (apb_ms_fe_enable_s),
        .apb_ms_fe_addr_i   (apb_ms_fe_addr_s),
        .apb_ms_fe_write_i  (apb_ms_fe_write_s),
        .apb_ms_fe_strb_i   (apb_ms_fe_strb_s),
        .apb_ms_fe_wdata_i  (apb_ms_fe_wdata_s),
        .apb_ms_fe_rdata_o  (apb_ms_fe_rdata_s),
        .apb_ms_fe_ready_o  (apb_ms_fe_ready_s),
        .apb_ms_fe_slverr_o (apb_ms_fe_slverr_s),
        .b0_p0_wr_en_o      (fe_b0_p0_wr_en_s),
        .b0_p1_wr_en_o      (fe_b0_p1_wr_en_s),
        .b0_p0_rd_en_o      (fe_b0_p0_rd_en_s),
        .b0_p1_rd_en_o      (fe_b0_p1_rd_en_s),
        .b1_p0_wr_en_o      (fe_b1_p0_wr_en_s),
        .b1_p1_wr_en_o      (fe_b1_p1_wr_en_s),
        .b1_p0_rd_en_o      (fe_b1_p0_rd_en_s),
        .b1_p1_rd_en_o      (fe_b1_p1_rd_en_s),
        .b0_p0_wr_data_o    (fe_b0_p0_wr_data_s),
        .b0_p1_wr_data_o    (fe_b0_p1_wr_data_s),
        .b0_p0_rd_data_i    (fe_b0_p0_rd_data_s),
        .b0_p1_rd_data_i    (fe_b0_p1_rd_data_s),
        .b1_p0_wr_data_o    (fe_b1_p0_wr_data_s),
        .b1_p1_wr_data_o    (fe_b1_p1_wr_data_s),
        .b1_p0_rd_data_i    (fe_b1_p0_rd_data_s),
        .b1_p1_rd_data_i    (fe_b1_p1_rd_data_s),
        .b0_p0_bmask_o      (fe_b0_p0_bmask_s),
        .b0_p1_bmask_o      (fe_b0_p1_bmask_s),
        .b1_p0_bmask_o      (fe_b1_p0_bmask_s),
        .b1_p1_bmask_o      (fe_b1_p1_bmask_s),
        .b0_p0_addr_o       (fe_b0_p0_addr_s),
        .b0_p1_addr_o       (fe_b0_p1_addr_s),
        .b1_p0_addr_o       (fe_b1_p0_addr_s),
        .b1_p1_addr_o       (fe_b1_p1_addr_s)
    );

    fb_mem_top i_fb_mem_top (
        .mem_macro_dly_i   (reg_eng_fld_mem_macro_dly_s),
        .mem_macro_dlv_i   (reg_eng_fld_mem_macro_dlv_s),
        .mem_macro_aen_i   (reg_eng_fld_mem_macro_aen_s),
        .nrst_i            (nrst_i),
        .apb_rf_enable_i   (apb_rf_enable_i),
        .apb_rf_addr_i     (apb_rf_addr_rf_mm_s),
        .apb_rf_write_i    (apb_rf_write_i),
        .apb_rf_strb_i     (apb_rf_strb_i),
        .apb_rf_wdata_i    (apb_rf_wdata_i),
        .apb_rf_prot_i     (apb_rf_prot_i),
        .apb_rf_prot_en_i  (apb_rf_prot_en_i),
        .apb_rf_rdata_o    (s5_p_rdata_s),
        .apb_rf_ready_o    (s5_p_ready_s),
        .apb_rf_slverr_o   (s5_p_slverr_s),
        .apb_rf_sel_i      (s5_p_sel_s),
        .apb_s1_sel_i      (apb_md_mm_sel_s),
        .apb_s1_enable_i   (apb_md_mm_enable_s),
        .apb_s1_addr_i     (apb_md_mm_addr_fb_mm_s),
        .apb_s1_write_i    (apb_md_mm_write_s),
        .apb_s1_strb_i     (apb_md_mm_strb_s),
        .apb_s1_wdata_i    (apb_md_mm_wdata_s),
        .apb_s1_rdata_o    (apb_md_mm_rdata_s),
        .apb_s1_ready_o    (apb_md_mm_ready_s),
        .apb_s1_slverr_o   (apb_md_mm_slverr_s),
        .ft_bk0_wen_p0_i   (ft_b0_p0_wr_en_s),
        .ft_bk0_wen_p1_i   (ft_b0_p1_wr_en_s),
        .ft_bk0_oen_p0_i   (ft_b0_p0_rd_en_s),
        .ft_bk0_oen_p1_i   (ft_b0_p1_rd_en_s),
        .ft_bk1_wen_p0_i   (ft_b1_p0_wr_en_s),
        .ft_bk1_wen_p1_i   (ft_b1_p1_wr_en_s),
        .ft_bk1_oen_p0_i   (ft_b1_p0_rd_en_s),
        .ft_bk1_oen_p1_i   (ft_b1_p1_rd_en_s),
        .ft_bk0_wdata_p0_i (ft_b0_p0_wr_data_s),
        .ft_bk0_wdata_p1_i (ft_b0_p1_wr_data_s),
        .ft_bk0_rdata_p0_o (ft_b0_p0_rd_data_s),
        .ft_bk0_rdata_p1_o (ft_b0_p1_rd_data_s),
        .ft_bk1_wdata_p0_i (ft_b1_p0_wr_data_s),
        .ft_bk1_wdata_p1_i (ft_b1_p1_wr_data_s),
        .ft_bk1_rdata_p0_o (ft_b1_p0_rd_data_s),
        .ft_bk1_rdata_p1_o (ft_b1_p1_rd_data_s),
        .ft_bk0_bmask_p0_i (ft_b0_p0_bmask_s),
        .ft_bk0_bmask_p1_i (ft_b0_p1_bmask_s),
        .ft_bk1_bmask_p0_i (ft_b1_p0_bmask_s),
        .ft_bk1_bmask_p1_i (ft_b1_p1_bmask_s),
        .ft_bk0_adr_p0_i   (ft_b0_p0_addr_s),
        .ft_bk0_adr_p1_i   (ft_b0_p1_addr_s),
        .ft_bk1_adr_p0_i   (ft_b1_p0_addr_s),
        .ft_bk1_adr_p1_i   (ft_b1_p1_addr_s),
        .fe_bk0_wen_p0_i   (fe_b0_p0_wr_en_s),
        .fe_bk0_wen_p1_i   (fe_b0_p1_wr_en_s),
        .fe_bk0_oen_p0_i   (fe_b0_p0_rd_en_s),
        .fe_bk0_oen_p1_i   (fe_b0_p1_rd_en_s),
        .fe_bk1_wen_p0_i   (fe_b1_p0_wr_en_s),
        .fe_bk1_wen_p1_i   (fe_b1_p1_wr_en_s),
        .fe_bk1_oen_p0_i   (fe_b1_p0_rd_en_s),
        .fe_bk1_oen_p1_i   (fe_b1_p1_rd_en_s),
        .fe_bk0_wdata_p0_i (fe_b0_p0_wr_data_s),
        .fe_bk0_wdata_p1_i (fe_b0_p1_wr_data_s),
        .fe_bk0_rdata_p0_o (fe_b0_p0_rd_data_s),
        .fe_bk0_rdata_p1_o (fe_b0_p1_rd_data_s),
        .fe_bk1_wdata_p0_i (fe_b1_p0_wr_data_s),
        .fe_bk1_wdata_p1_i (fe_b1_p1_wr_data_s),
        .fe_bk1_rdata_p0_o (fe_b1_p0_rd_data_s),
        .fe_bk1_rdata_p1_o (fe_b1_p1_rd_data_s),
        .fe_bk0_bmask_p0_i (fe_b0_p0_bmask_s),
        .fe_bk0_bmask_p1_i (fe_b0_p1_bmask_s),
        .fe_bk1_bmask_p0_i (fe_b1_p0_bmask_s),
        .fe_bk1_bmask_p1_i (fe_b1_p1_bmask_s),
        .fe_bk0_adr_p0_i   (fe_b0_p0_addr_s),
        .fe_bk0_adr_p1_i   (fe_b0_p1_addr_s),
        .fe_bk1_adr_p0_i   (fe_b1_p0_addr_s),
        .fe_bk1_adr_p1_i   (fe_b1_p1_addr_s),
        .srst_i            (1'b0),
        .mem_macro_pdret_i (mem_macro_pdret_s),
        .clk_i             (clk_out_s)
    );

    hpsn_pmu_sram i_hpsn_pmu_sram (
        .ctrl_force_sram_ret_i      (reg_eng_fld_force_ret_s),
        .ctrl_sram_wait_precharge_i (reg_eng_fld_wait_prechrg_s),
        .ctrl_sram_stay_ret_i       (reg_eng_fld_stay_reten_s),
        .ctrl_sram_enable_i         (reg_eng_fld_pmu_enable_s),
        .clk_i                      (clk_i),
        .resetn_i                   (nrst_i),
        .pmgmt_sram_ret_o           (mem_macro_pdret_s)
    );


`ifdef PLATFORM_SKY130HD

	prim_clock_gating i_prim_cg(
		.clk_i						(					  clk_i),
		.en_i						(reg_eng_fld_pmu_clk_gate_s),
		.test_en_i					(			  scan_enable_i),
		.clk_o						(				  clk_out_s)
	)																			;

`elsif PLATFORM_ASAP7
	
	prim_clock_gating i_prim_cg(
		.clk_i						(					  clk_i),
		.en_i						(reg_eng_fld_pmu_clk_gate_s),
		.test_en_i					(			  scan_enable_i),
		.clk_o						(				  clk_out_s)
	)																			;

`elsif PLATFORM_iHP_SG13G2
	
	prim_clock_gating i_prim_cg(
		.clk_i						(					  clk_i),
		.en_i						(reg_eng_fld_pmu_clk_gate_s),
		.test_en_i					(			  scan_enable_i),
		.clk_o						(				  clk_out_s)
	)																			;

`else 	/* PLATFORM_RM_GF22FDX */

    common_clkgate i_common_clkgate (
        .EN   						(reg_eng_fld_pmu_clk_gate_s),
        .CP   						(					  clk_i),
        .TE   						(			  scan_enable_i),
        .CPEN 						(				  clk_out_s)
    )																			;

`endif


    /* icglue keep begin instances */
	reg					hpsn_sram_enable_r										;
	reg 	[2:0]		m_p_slavesel_r											;
    /* icglue keep end */

    assign apb_rf_addr_rf_fb_s = apb_rf_addr_i[ 4:0];
    assign apb_rf_addr_rf_fe_s = apb_rf_addr_i[ 4:0];
    assign apb_rf_addr_rf_dma0_s = apb_rf_addr_i[ 4:0];
    assign apb_rf_addr_rf_dma1_s = apb_rf_addr_i[ 4:0];
    assign apb_rf_addr_rf_ft_s = apb_rf_addr_i[ 4:0];
    assign apb_rf_addr_rf_mm_s = apb_rf_addr_i[14:0];
    assign apb_rf_addr_rf_gc_s = apb_rf_addr_i[ 6:0];
    assign apb_rf_strb_rf_s = apb_rf_strb_i[ 3:0];
    assign apb_rf_wdata_rf_s = apb_rf_wdata_i[31:0];
    reg		clk_d2_r															;
    assign	clk_d2_s 					= clk_d2_r								;
    assign 	apb_rf_addr_rf_fb_s = apb_rf_addr_i[4:0]								;

    always @ (posedge clk_i or negedge nrst_i)
    if( !nrst_i )
    	clk_d2_r <= 1'b0														;
    else
    	clk_d2_r <= ~clk_d2_r													;


    /* icglue keep begin code */
    


   /*
	*	REGISTER-FILE SLAVE SELECT
	*/
	assign m_p_slavesel_s = m_p_slavesel_r											;

	//	m_p_slavesel_r
	always @ (*)
	begin
		m_p_slavesel_r	= 0															;

		if( apb_rf_addr_i[31:8] == 24'h0013_00 )
		begin
			case( apb_rf_addr_i[7:2] )
			6'b0000_00, 6'b0000_01, 6'b0000_10, 6'b0000_11, 6'b0001_00:
				m_p_slavesel_r = 3'd0		/* rf_fb 				*/				;
			6'b0010_00, 6'b0010_01, 6'b0010_10, 6'b0010_11, 6'b0011_00,
			6'b0011_01, 6'b0011_10:
				m_p_slavesel_r = 3'd1		/* apb_dma_wrap<0> 		*/				;
			6'b0100_00, 6'b0100_01, 6'b0100_10, 6'b0100_11, 6'b0101_00,
			6'b0101_01, 6'b0101_10:
				m_p_slavesel_r = 3'd2		/* apb_dma_wrap<1> 		*/				;
			6'b0110_00, 6'b0110_01, 6'b0110_10, 6'b0110_11, 6'b0111_00,
			6'b0111_01, 6'b0111_10:
				m_p_slavesel_r = 3'd3		/* ft_top		 		*/				;
			6'b1000_00, 6'b1000_01, 6'b1000_10, 6'b1000_11, 6'b1001_00:
				m_p_slavesel_r = 3'd4		/* fe_top				*/				;
			6'b1010_00, 6'b1010_01, 6'b1010_10:
				m_p_slavesel_r = 3'd5		/* fb_mem_top			*/				;
			6'b1100_00, 6'b1100_01, 6'b1100_10, 6'b1100_11, 6'b1101_00,
			6'b1101_01, 6'b1101_10, 6'b1101_11, 6'b1110_00, 6'b1110_01,
			6'b1110_10, 6'b1110_11, 6'b1111_00, 6'b1111_01, 6'b1111_10:
				m_p_slavesel_r = 3'd6		/* fb_glbl_ctl			*/				;
			default:
				m_p_slavesel_r = 3'd7		/* unknown				*/				;
			endcase
		end // if
		else 
			if( apb_rf_addr_i[31:8] >= 24'h0013_10 &&
				apb_rf_addr_i[31:8] <  24'h0013_50 )
				m_p_slavesel_r = 6'd5		/* fb_mem_top			*/				;
	end

    /* icglue keep end */

endmodule
