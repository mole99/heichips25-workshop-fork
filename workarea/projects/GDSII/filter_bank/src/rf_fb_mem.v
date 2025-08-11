/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: rf_fb_mem
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module rf_fb_mem (
        reg_cnfg_mem_fld_uh_o,
        reg_cnfg_mem_fld_ul_o,
        reg_eng_fld_enable_o,
        reg_status_fld_err_acss_i,
        reg_status_fld_ready_i,
        apb_clk_i,
        apb_resetn_i,
        apb_enable_i,
        apb_write_i,
        apb_strb_i,
        apb_addr_i,
        apb_wdata_i,
        apb_prot_i,
        apb_prot_en_i,
        apb_sel_i,
        apb_rdata_o,
        apb_ready_o,
        apb_slverr_o
    );

    /* icglue keep begin preparameters */
    `include	"fft_defs.vh"
    `include	"fb_mem_lparams.sv"
    /* icglue keep end */
    parameter DWID     = CPX_DATA_WIDTH;
    parameter APB_MWID = 4;
    parameter APB_PWID = 3;
    /* icglue keep begin parameters *//* icglue keep end */

    output        [RP_CNFG_UH_ADR_NOB-1:0] reg_cnfg_mem_fld_uh_o;
    output        [RP_CNFG_UL_ADR_NOB-1:0] reg_cnfg_mem_fld_ul_o;
    output [RP_ENGUAGE_FLD_ENABLE_NOB-1:0] reg_eng_fld_enable_o;
    input   [RP_STATUS_ERR_ACCESS_NOB-1:0] reg_status_fld_err_acss_i;
    input        [RP_STATUS_READY_NOB-1:0] reg_status_fld_ready_i;
    input                                  apb_clk_i;
    input                                  apb_resetn_i;
    input                                  apb_enable_i;
    input                                  apb_write_i;
    input                            [3:0] apb_strb_i;
    input                            [3:0] apb_addr_i;
    input                           [31:0] apb_wdata_i;
    input                   [APB_PWID-1:0] apb_prot_i;
    input                                  apb_prot_en_i;
    input                                  apb_sel_i;
    output                          [31:0] apb_rdata_o;
    output                                 apb_ready_o;
    output                                 apb_slverr_o;
    /* icglue keep begin declarations *//* icglue keep end */
    /*************************************************************************/
    /* Regfile ADDRESS definition                                            */
    /*************************************************************************/
    localparam RA_CNFG_WRD    = 4'h0;
    localparam RA_ENGUAGE_WRD = 4'h4;
    localparam RA_STATUS_WRD  = 4'h8;
    /* icglue keep begin regfile-fb_mem-addresses *//* icglue keep end */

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
    reg    [4:0] reg_cnfg_wrd_usage_low_adr;
    reg    [4:0] reg_cnfg_wrd_usage_high_adr;

    wire  [31:0] val_enguage_wrd;
    reg          reg_enguage_wrd_enable;

    wire  [31:0] val_status_wrd;

    /* icglue keep begin regfile-fb_mem-declaration *//* icglue keep end */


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
            reg_cnfg_wrd_usage_low_adr  <= 0;
            reg_cnfg_wrd_usage_high_adr <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_CNFG_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_cnfg_wrd_usage_low_adr [ 4: 0] <= apb_wdata_i[ 4: 0];
                        reg_cnfg_wrd_usage_high_adr[ 2: 0] <= apb_wdata_i[ 7: 5];
                    end
                    if (apb_strb_i[1] == 1'b1) begin
                        reg_cnfg_wrd_usage_high_adr[ 4: 3] <= apb_wdata_i[ 9: 8];
                    end
                end
            end
        end
    end
    assign reg_cnfg_mem_fld_ul_o        = reg_cnfg_wrd_usage_low_adr;
    assign reg_cnfg_mem_fld_uh_o        = reg_cnfg_wrd_usage_high_adr;

    assign val_cnfg_wrd[ 4: 0] = reg_cnfg_wrd_usage_low_adr;
    assign val_cnfg_wrd[ 9: 5] = reg_cnfg_wrd_usage_high_adr;
    assign val_cnfg_wrd[31:10] = 22'b0;

    // enguage_wrd @ 0x00004
    always @(posedge apb_clk_i or negedge apb_resetn_i) begin
        if (apb_resetn_i == 1'b0) begin
            reg_enguage_wrd_enable <= 0;
        end else begin
            if (rf_w_sel && apb_enable_i) begin
                if (apb_addr_i == RA_ENGUAGE_WRD) begin
                    if (apb_strb_i[0] == 1'b1) begin
                        reg_enguage_wrd_enable        <= apb_wdata_i[    4];
                    end
                end
            end
        end
    end
    assign reg_eng_fld_enable_o        = reg_enguage_wrd_enable;

    assign val_enguage_wrd[ 3: 0] = 4'b0;
    assign val_enguage_wrd[    4] = reg_enguage_wrd_enable;
    assign val_enguage_wrd[31: 5] = 27'b0;

    // status_wrd @ 0x00008

    assign val_status_wrd[    0] = reg_status_fld_ready_i;
    assign val_status_wrd[ 4: 1] = reg_status_fld_err_acss_i;
    assign val_status_wrd[31: 5] = 27'b0;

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

    /* icglue keep begin regfile-fb_mem-code *//* icglue keep end */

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
            RA_ENGUAGE_WRD: begin
                apb_rf_r_data = val_enguage_wrd;
                rf_next_write_permitted = 1;
            end
            RA_STATUS_WRD: begin
                apb_rf_r_data = val_status_wrd;
            end
            /* icglue keep begin regfile-fb_mem-outputmux *//* icglue keep end */
            default: begin
                apb_rf_r_data = 32'h00000000;
                rf_next_read_permitted = 0;
            end
        endcase
    end
    assign apb_rdata_o = apb_rf_r_data;
    /* icglue keep begin regfile-fb_mem-outputcode *//* icglue keep end */

endmodule
