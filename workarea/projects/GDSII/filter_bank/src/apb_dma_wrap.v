/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*-------------------------------------------------------------------------------
 * Company           :  TUD                      
 * Author            :  yaniv.nana           
 * E-Mail            :  yaniv.nana@tu-dresden.de
 *                              
 * Filename          :  apb_dma_wrap.v                
 * Project Name      :  PhD Chip
 * Subproject Name   :  FBFE
 * Description       :  generates two-memory spaces dma transactions over APB.
 *                      Based on Andreas Dixius's single-memory spaces apb_dma.
 *						
 *
 * Create Date       :  Thu März 09 16:27:00 2022 
 * Last Change       :  $Date$
 * by                :  $Author$      or$                       
 *-------------------------------------------------------------------------------
 */
/* icglue keep end */
`timescale 1ns/1ps
module apb_dma_wrap (
        clk_i,
        nrst_i,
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
        dma_done_irq_o,
        dma_done_irq_ack_i
    );

    /* icglue keep begin preparameters *//* icglue keep end */    /* icglue keep begin parameters *//* icglue keep end */

    input         clk_i;
    input         nrst_i;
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
    output        dma_done_irq_o;
    input         dma_done_irq_ack_i;


    wire        apb_ms_sel_s;
    wire        apb_ms_enable_s;
    wire [31:0] apb_ms_addr_s;
    wire        apb_ms_write_s;
    wire  [3:0] apb_ms_strb_s;
    wire [31:0] apb_ms_wdata_s;
    wire [31:0] apb_ms_rdata_s;
    wire        apb_ms_ready_s;
    wire        apb_ms_slverr_s;
    wire        apb_md_sel_s;
    wire        apb_md_enable_s;
    wire [31:0] apb_md_addr_s;
    wire        apb_md_write_s;
    wire  [3:0] apb_md_strb_s;
    wire [31:0] apb_md_wdata_s;
    wire [31:0] apb_md_rdata_s;
    wire        apb_md_ready_s;
    wire        apb_md_slverr_s;
    wire        dma_reverse_s;
    /* icglue keep begin declarations */
    /* icglue keep end */

    apb_dma i_apb_dma (
        .clk_i              (clk_i),
        .reset_n_i          (nrst_i),
        .apb_rf_sel_i       (apb_rf_sel_i),
        .apb_rf_enable_i    (apb_rf_enable_i),
        .apb_rf_addr_i      (apb_rf_addr_i),
        .apb_rf_write_i     (apb_rf_write_i),
        .apb_rf_strb_i      (apb_rf_strb_i),
        .apb_rf_wdata_i     (apb_rf_wdata_i),
        .apb_rf_rdata_o     (apb_rf_rdata_o),
        .apb_rf_ready_o     (apb_rf_ready_o),
        .apb_rf_slverr_o    (apb_rf_slverr_o),
        .apb_ms_sel_o       (apb_ms_sel_s),
        .apb_ms_enable_o    (apb_ms_enable_s),
        .apb_ms_addr_o      (apb_ms_addr_s),
        .apb_ms_write_o     (apb_ms_write_s),
        .apb_ms_strb_o      (apb_ms_strb_s),
        .apb_ms_wdata_o     (apb_ms_wdata_s),
        .apb_ms_rdata_i     (apb_ms_rdata_s),
        .apb_ms_ready_i     (apb_ms_ready_s),
        .apb_ms_slverr_i    (apb_ms_slverr_s),
        .apb_md_sel_o       (apb_md_sel_s),
        .apb_md_enable_o    (apb_md_enable_s),
        .apb_md_addr_o      (apb_md_addr_s),
        .apb_md_write_o     (apb_md_write_s),
        .apb_md_strb_o      (apb_md_strb_s),
        .apb_md_wdata_o     (apb_md_wdata_s),
        .apb_md_rdata_i     (apb_md_rdata_s),
        .apb_md_ready_i     (apb_md_ready_s),
        .apb_md_slverr_i    (apb_md_slverr_s),
        .dma_reverse_o      (dma_reverse_s),
        .dma_done_irq_o     (dma_done_irq_o),
        .dma_done_irq_ack_i (dma_done_irq_ack_i)
    );


    /* icglue keep begin instances */
    /* icglue keep end */

    assign     apb_ms_sel_o    	= (dma_reverse_s) ?      apb_md_sel_s : 		apb_ms_sel_s;
    assign  apb_ms_enable_o    	= (dma_reverse_s) ?   apb_md_enable_s : 	 apb_ms_enable_s;
    assign    apb_ms_addr_o    	= (dma_reverse_s) ?     apb_md_addr_s : 	   apb_ms_addr_s;
    assign   apb_ms_write_o    	= (dma_reverse_s) ?    apb_md_write_s : 	  apb_ms_write_s;
    assign    apb_ms_strb_o    	= (dma_reverse_s) ?     apb_md_strb_s : 	   apb_ms_strb_s;
    assign   apb_ms_wdata_o    	= (dma_reverse_s) ?    apb_md_wdata_s : 	  apb_ms_wdata_s;

    assign   apb_ms_rdata_s    	= (dma_reverse_s) ?    apb_md_rdata_i : 	  apb_ms_rdata_i;
    assign	 apb_ms_ready_s	  	= (dma_reverse_s) ?    apb_md_ready_i : 	  apb_ms_ready_i;
    assign  apb_ms_slverr_s    	= (dma_reverse_s) ?   apb_md_slverr_i : 	 apb_ms_slverr_i;

    assign     apb_md_sel_o    	= (dma_reverse_s) ?      apb_ms_sel_s : 		apb_md_sel_s;
    assign  apb_md_enable_o    	= (dma_reverse_s) ?   apb_ms_enable_s : 	 apb_md_enable_s;
    assign    apb_md_addr_o    	= (dma_reverse_s) ?     apb_ms_addr_s : 	   apb_md_addr_s;
    assign   apb_md_write_o    	= (dma_reverse_s) ?    apb_ms_write_s : 	  apb_md_write_s;
    assign    apb_md_strb_o    	= (dma_reverse_s) ?     apb_ms_strb_s : 	   apb_md_strb_s;
    assign   apb_md_wdata_o    	= (dma_reverse_s) ?    apb_ms_wdata_s : 	  apb_md_wdata_s;

    assign   apb_md_rdata_s    	= (dma_reverse_s) ?    apb_ms_rdata_i : 	  apb_md_rdata_i;
    assign	 apb_md_ready_s	  	= (dma_reverse_s) ?    apb_ms_ready_i : 	  apb_md_ready_i;
    assign  apb_md_slverr_s    	= (dma_reverse_s) ?   apb_ms_slverr_i : 	 apb_md_slverr_i;


    /* icglue keep begin code *//* icglue keep end */

endmodule
