/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*-------------------------------------------------------------------------------
 * Company           :  TUD                      
 * Author            :  andreas.dixius            
 * E-Mail            :  andreas.dixius@tu-dresden.de
 *                              
 * Filename          :  apb_dma.v                
 * Project Name      :  S4E
 * Subproject Name   :  PE sub system
 * Description       :  generates uni directional dma transactions over APB.
 *                      
 *						
 *
 * Create Date       :  Thu März 09 16:27:00 2022 
 * Last Change       :  $Date$
 * by                :  $Author$      or$                       
 *-------------------------------------------------------------------------------
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_dma (
        clk_i,
        reset_n_i,
        apb_rf_sel_i,
        apb_rf_enable_i,
        apb_rf_addr_i,
        apb_rf_write_i,
        apb_rf_strb_i,
        apb_rf_wdata_i,
        apb_rf_rdata_o,
        apb_rf_ready_o,
        apb_rf_slverr_o,
        apb_ms_sel_o,
        apb_ms_enable_o,
        apb_ms_addr_o,
        apb_ms_write_o,
        apb_ms_strb_o,
        apb_ms_wdata_o,
        apb_ms_rdata_i,
        apb_ms_ready_i,
        apb_ms_slverr_i,
        apb_md_sel_o,
        apb_md_enable_o,
        apb_md_addr_o,
        apb_md_write_o,
        apb_md_strb_o,
        apb_md_wdata_o,
        apb_md_rdata_i,
        apb_md_ready_i,
        apb_md_slverr_i,
        dma_reverse_o,
        dma_done_irq_o,
        dma_done_irq_ack_i
    );

    /* icglue keep begin preparameters *//* icglue keep end */    /* icglue keep begin parameters *//* icglue keep end */

    input         clk_i;
    input         reset_n_i;
    input         apb_rf_sel_i;
    input         apb_rf_enable_i;
    input   [4:0] apb_rf_addr_i;
    input         apb_rf_write_i;
    input   [3:0] apb_rf_strb_i;
    input  [31:0] apb_rf_wdata_i;
    output [31:0] apb_rf_rdata_o;
    output        apb_rf_ready_o;
    output        apb_rf_slverr_o;
    output        apb_ms_sel_o;
    output        apb_ms_enable_o;
    output [31:0] apb_ms_addr_o;
    output        apb_ms_write_o;
    output  [3:0] apb_ms_strb_o;
    output [31:0] apb_ms_wdata_o;
    input  [31:0] apb_ms_rdata_i;
    input         apb_ms_ready_i;
    input         apb_ms_slverr_i;
    output        apb_md_sel_o;
    output        apb_md_enable_o;
    output [31:0] apb_md_addr_o;
    output        apb_md_write_o;
    output  [3:0] apb_md_strb_o;
    output [31:0] apb_md_wdata_o;
    input  [31:0] apb_md_rdata_i;
    input         apb_md_ready_i;
    input         apb_md_slverr_i;
    output        dma_reverse_o;
    output        dma_done_irq_o;
    input         dma_done_irq_ack_i;


    wire        apb_rf_prot_en_s;
    wire  [2:0] apb_rf_prot_s;
    wire        dma_enable_s;
    wire        dma_start_s;
    wire        dma_busy_s;
    wire [29:0] src_word_base_s;
    wire [15:0] src_word_end_s;
    wire [15:0] src_word_idx_s;
    wire  [1:0] src_increment_s;
    wire [29:0] dst_word_base_s;
    wire [15:0] dst_word_end_s;
    wire [15:0] dst_word_idx_s;
    wire  [1:0] dst_increment_s;
    wire [15:0] req_word_size_s;
    wire        dma_done_irq_ack_rf_s;
    /* icglue keep begin declarations *//* icglue keep end */

    apb_dma_rf i_apb_dma_rf (
        .apb_clk_i             (clk_i),
        .apb_resetn_i          (reset_n_i),
        .apb_sel_i             (apb_rf_sel_i),
        .apb_enable_i          (apb_rf_enable_i),
        .apb_addr_i            (apb_rf_addr_i),
        .apb_write_i           (apb_rf_write_i),
        .apb_strb_i            (apb_rf_strb_i),
        .apb_wdata_i           (apb_rf_wdata_i),
        .apb_rdata_o           (apb_rf_rdata_o),
        .apb_ready_o           (apb_rf_ready_o),
        .apb_slverr_o          (apb_rf_slverr_o),
        .apb_prot_en_i         (apb_rf_prot_en_s),
        .apb_prot_i            (apb_rf_prot_s),
        .dma_enable_o          (dma_enable_s),
        .dma_reverse_o         (dma_reverse_o),
        .dma_start_o           (dma_start_s),
        .dma_busy_i            (dma_busy_s),
        .src_word_base_o       (src_word_base_s),
        .src_word_end_o        (src_word_end_s),
        .src_word_idx_o        (src_word_idx_s),
        .src_increment_o       (src_increment_s),
        .dst_word_base_o       (dst_word_base_s),
        .dst_word_end_o        (dst_word_end_s),
        .dst_word_idx_o        (dst_word_idx_s),
        .dst_increment_o       (dst_increment_s),
        .req_word_size_o       (req_word_size_s),
        .dma_done_irq_ack_rf_o (dma_done_irq_ack_rf_s)
    );

    apb_dma_ctrl i_apb_dma_ctrl (
        .clk_i                 (clk_i),
        .reset_n_i             (reset_n_i),
        .apb_src_sel_o         (apb_ms_sel_o),
        .apb_src_enable_o      (apb_ms_enable_o),
        .apb_src_addr_o        (apb_ms_addr_o),
        .apb_src_write_o       (apb_ms_write_o),
        .apb_src_strb_o        (apb_ms_strb_o),
        .apb_src_wdata_o       (apb_ms_wdata_o),
        .apb_src_rdata_i       (apb_ms_rdata_i),
        .apb_src_ready_i       (apb_ms_ready_i),
        .apb_src_slverr_i      (apb_ms_slverr_i),
        .apb_dst_sel_o         (apb_md_sel_o),
        .apb_dst_enable_o      (apb_md_enable_o),
        .apb_dst_addr_o        (apb_md_addr_o),
        .apb_dst_write_o       (apb_md_write_o),
        .apb_dst_strb_o        (apb_md_strb_o),
        .apb_dst_wdata_o       (apb_md_wdata_o),
        .apb_dst_rdata_i       (apb_md_rdata_i),
        .apb_dst_ready_i       (apb_md_ready_i),
        .apb_dst_slverr_i      (apb_md_slverr_i),
        .dma_enable_i          (dma_enable_s),
        .dma_start_i           (dma_start_s),
        .dma_busy_o            (dma_busy_s),
        .src_word_base_i       (src_word_base_s),
        .src_word_end_i        (src_word_end_s),
        .src_word_idx_i        (src_word_idx_s),
        .src_increment_i       (src_increment_s),
        .dst_word_base_i       (dst_word_base_s),
        .dst_word_end_i        (dst_word_end_s),
        .dst_word_idx_i        (dst_word_idx_s),
        .dst_increment_i       (dst_increment_s),
        .req_word_size_i       (req_word_size_s),
        .dma_done_irq_o        (dma_done_irq_o),
        .dma_done_irq_ack_i    (dma_done_irq_ack_i),
        .dma_done_irq_ack_rf_i (dma_done_irq_ack_rf_s)
    );


    /* icglue keep begin instances *//* icglue keep end */

    assign apb_rf_prot_en_s = 1'b0;
    assign apb_rf_prot_s = 3'h0;

    /* icglue keep begin code *//* icglue keep end */

endmodule
