/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: apb2strobe_if
 * Author: jobst
 * E-Mail: matthias.jobst2@tu-dresden.de
 */
/* icglue keep end */
//`timescale 1ns/1ps
module apb2strobe_if (
        clk_i,
        reset_n_i,
        apb_sel_i,
        apb_enable_i,
        apb_write_i,
        apb_strb_i,
        apb_ready_o,
        apb_slverr_o,
        apb_addr_i,
        apb_rdata_o,
        apb_wdata_i,
        mem_busy_i,
        mem_rd_en_o,
        mem_wr_en_o,
        mem_rd_data_i,
        mem_wr_data_o,
        mem_addr_o,
        mem_bmask_o
    );

    parameter MEM_DATA_WIDTH  = 32;
    parameter MEM_ADDR_WIDTH  = 13;
    parameter MEM_BMASK_WIDTH = 4;
    /* icglue keep begin parameters *//* icglue keep end */

    input                        clk_i;
    input                        reset_n_i;
    input                        apb_sel_i;
    input                        apb_enable_i;
    input                        apb_write_i;
    input                  [3:0] apb_strb_i;
    output                       apb_ready_o;
    output                       apb_slverr_o;
    input   [MEM_ADDR_WIDTH-1:0] apb_addr_i;
    output  [MEM_DATA_WIDTH-1:0] apb_rdata_o;
    input   [MEM_DATA_WIDTH-1:0] apb_wdata_i;
    input                        mem_busy_i;
    output                       mem_rd_en_o;
    output                       mem_wr_en_o;
    input   [MEM_DATA_WIDTH-1:0] mem_rd_data_i;
    output  [MEM_DATA_WIDTH-1:0] mem_wr_data_o;
    output  [MEM_ADDR_WIDTH-1:0] mem_addr_o;
    output [MEM_BMASK_WIDTH-1:0] mem_bmask_o;
    /* icglue keep begin declarations */

    reg prev_busy_req_r;

    /* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code */
    always @(posedge clk_i or negedge reset_n_i) begin
        if (!reset_n_i) begin
            prev_busy_req_r <= 1'b0											;
        end else begin
            if (apb_sel_i && !apb_enable_i && mem_busy_i) begin
                prev_busy_req_r <= 1'b1										;
            end else if (prev_busy_req_r && !mem_busy_i) begin
                prev_busy_req_r <= 1'b0										;
            end
        end
    end // always @ (posedge clk_i or negedge reset_n_i)


    assign	 mem_rd_en_o = !apb_write_i && ((apb_sel_i && !apb_enable_i) || prev_busy_req_r);
    assign	 mem_wr_en_o =  apb_write_i && ((apb_sel_i && !apb_enable_i) || prev_busy_req_r);
    assign mem_wr_data_o =  apb_wdata_i										;
    assign	  mem_addr_o =   apb_addr_i										;
    assign	 mem_bmask_o =   apb_strb_i										;

    assign	 apb_ready_o = !prev_busy_req_r									;
    assign	apb_slverr_o = 1'b0 		/* TODO: can there be an error? */	;
    assign	 apb_rdata_o = mem_rd_data_i									;

    /* icglue keep end */

endmodule

