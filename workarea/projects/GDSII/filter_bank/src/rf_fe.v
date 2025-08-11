/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: rf_fe
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module rf_fe (
        apb_sel_i,
        apb_enable_i,
        apb_write_i,
        apb_strb_i,
        apb_addr_i,
        apb_wdata_i,
        apb_rdata_o,
        apb_ready_o,
        apb_slverr_o,
        apb_prot_en_i,
        apb_prot_i,
        apb_clk_i,
        apb_resetn_i
    );

    /* icglue keep begin preparameters */
   	`include "fe_top_lparams.sv"
	/* icglue keep end */    /* icglue keep begin parameters */
	/* icglue keep end */

    input         apb_sel_i;
    input         apb_enable_i;
    input         apb_write_i;
    input   [3:0] apb_strb_i;
    input   [4:0] apb_addr_i;
    input  [31:0] apb_wdata_i;
    output [31:0] apb_rdata_o;
    output        apb_ready_o;
    output        apb_slverr_o;
    input         apb_prot_en_i;
    input   [2:0] apb_prot_i;
    input         apb_clk_i;
    input         apb_resetn_i;


    wire     [RP_CNFG_END_NOB-1:0] reg_cnfg_fld_end_s;
    wire    [RP_CNFG_BSCH_NOB-1:0] reg_cnfg_fld_bsch_s;
    wire    [RP_CNFG_N_CH_NOB-1:0] reg_cnfg_fld_n_ch_s;
    wire    [RP_CNFG_ALGO_NOB-1:0] reg_cnfg_fld_algo_s;
    wire [RP_CNFG_FB_MODE_NOB-1:0] reg_cnfg_fld_fb_mode_s;
    wire   [RP_CNFG_RESOL_NOB-1:0] reg_cnfg_fld_reso_s;
    wire    [RP_CNFG_ASAP_NOB-1:0] reg_cnfg_fld_asap_s;
    /* icglue keep begin declarations *//* icglue keep end */
    /*************************************************************************/
    /* Regfile ADDRESS definition                                            */
    /*************************************************************************/
    localparam RA_CNFG_WRD = 5'h00;
    /* icglue keep begin regfile-fe-addresses *//* icglue keep end */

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
    wire  [31:0] val_cnfg_wrd;
    reg          reg_cnfg_wrd_asap;
    reg          reg_cnfg_wrd_mm_resol;
    reg    [1:0] reg_cnfg_wrd_fb_mode;
    reg    [1:0] reg_cnfg_wrd_algorithm;
    reg    [3:0] reg_cnfg_wrd_num_of_chnl;
    reg   [11:0] reg_cnfg_wrd_base_cfg_adr;
    reg    [9:0] reg_cnfg_wrd_end_cfg_adr;

    /* icglue keep begin regfile-fe-declaration *//* icglue keep end */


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

    // cnfg_wrd @ 0x00000
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_cnfg_wrd_asap         <= 0;
            reg_cnfg_wrd_mm_resol     <= 0;
            reg_cnfg_wrd_fb_mode      <= 0;
            reg_cnfg_wrd_algorithm    <= 0;
            reg_cnfg_wrd_num_of_chnl  <= 0;
            reg_cnfg_wrd_base_cfg_adr <= 0;
            reg_cnfg_wrd_end_cfg_adr  <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CNFG_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cnfg_wrd_asap                <= apb_wdata_i[    0];
                        reg_cnfg_wrd_mm_resol            <= apb_wdata_i[    1];
                        reg_cnfg_wrd_fb_mode     [ 1: 0] <= apb_wdata_i[ 3: 2];
                        reg_cnfg_wrd_algorithm   [ 1: 0] <= apb_wdata_i[ 5: 4];
                        reg_cnfg_wrd_num_of_chnl [ 1: 0] <= apb_wdata_i[ 7: 6];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cnfg_wrd_num_of_chnl [ 3: 2] <= apb_wdata_i[ 9: 8];
                        reg_cnfg_wrd_base_cfg_adr[ 5: 0] <= apb_wdata_i[15:10];
                    end
                    if (apb_strb_i[2] == 1'b1) begin
                        reg_cnfg_wrd_base_cfg_adr[11: 6] <= apb_wdata_i[21:16];
                        reg_cnfg_wrd_end_cfg_adr [ 1: 0] <= apb_wdata_i[23:22];
                    end
                    if (apb_strb_i[3] == 1'b1) begin
                        reg_cnfg_wrd_end_cfg_adr [ 9: 2] <= apb_wdata_i[31:24];
                    end
                end
            end
        end
    end
    assign reg_cnfg_fld_asap_s           = reg_cnfg_wrd_asap;
    assign reg_cnfg_fld_reso_s           = reg_cnfg_wrd_mm_resol;
    assign reg_cnfg_fld_fb_mode_s        = reg_cnfg_wrd_fb_mode;
    assign reg_cnfg_fld_algo_s           = reg_cnfg_wrd_algorithm;
    assign reg_cnfg_fld_n_ch_s           = reg_cnfg_wrd_num_of_chnl;
    assign reg_cnfg_fld_bsch_s           = reg_cnfg_wrd_base_cfg_adr;
    assign reg_cnfg_fld_end_s            = reg_cnfg_wrd_end_cfg_adr;

    assign val_cnfg_wrd[    0] = reg_cnfg_wrd_asap;
    assign val_cnfg_wrd[    1] = reg_cnfg_wrd_mm_resol;
    assign val_cnfg_wrd[ 3: 2] = reg_cnfg_wrd_fb_mode;
    assign val_cnfg_wrd[ 5: 4] = reg_cnfg_wrd_algorithm;
    assign val_cnfg_wrd[ 9: 6] = reg_cnfg_wrd_num_of_chnl;
    assign val_cnfg_wrd[21:10] = reg_cnfg_wrd_base_cfg_adr;
    assign val_cnfg_wrd[31:22] = reg_cnfg_wrd_end_cfg_adr;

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

    /* icglue keep begin regfile-fe-code *//* icglue keep end */

    /*************************************************************************/
    /* Regfile registers (read-logic)                                        */
    /*************************************************************************/
    always @(*) begin
        rf_next_write_permitted = 0;
        rf_next_read_permitted = 1;
        case (apb_addr_i)
            RA_CNFG_WRD: begin
                apb_rf_r_data = val_cnfg_wrd;
                rf_next_write_permitted = 1;
            end
            /* icglue keep begin regfile-fe-outputmux *//* icglue keep end */
            default: begin
                apb_rf_r_data = 32'h00000000;
                rf_next_read_permitted = 0;
            end
        endcase
    end
    assign apb_rdata_o = apb_rf_r_data;
    /* icglue keep begin regfile-fe-outputcode *//* icglue keep end */

endmodule
