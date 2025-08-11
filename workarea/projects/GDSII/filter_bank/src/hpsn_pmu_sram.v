/* ICGLUE GENERATED FILE - manual changes out of prepared *icglue keep begin/end* blocks will be overwritten */
/* icglue keep begin head */
/*
 * Module: hpsn_pmu_sram
 * Author:
 * E-Mail:
 */
/* icglue keep end */
`timescale 1ns/1ps
module hpsn_pmu_sram (
        clk_i,
        resetn_i,
        ctrl_force_sram_ret_i,
        ctrl_sram_wait_precharge_i,
        ctrl_sram_stay_ret_i,
        ctrl_sram_enable_i,
        pmgmt_sram_ret_o
    );
    /* icglue keep begin parameters *//* icglue keep end */

    input        clk_i;
    input        resetn_i;
    input  [2:0] ctrl_force_sram_ret_i;
    input  [7:0] ctrl_sram_wait_precharge_i;
    input        ctrl_sram_stay_ret_i;
    input        ctrl_sram_enable_i;
    output [1:0] pmgmt_sram_ret_o;
    /* icglue keep begin declarations */
    reg    [7:0] pmu_count_seq;
    reg          pmu_count_rst;
    reg          pmu_count_ena;
    
    reg    [1:0] pmu_state;
    reg    [1:0] pmu_next_state;
    
    wire         pmu_timeout_precharge;

    reg    [1:0] pmgmt_sram_ret_r;
    /* icglue keep end */

    /* icglue keep begin instances *//* icglue keep end */
    /* icglue keep begin code */
    localparam S_PMU_OFF        = 2'h0;
    localparam S_PMU_RETENTION  = 2'h1;
    localparam S_PMU_PRECHARGE  = 2'h3;
    localparam S_PMU_ON         = 2'h2;

    assign pmu_timeout_precharge  = (pmu_count_seq == ctrl_sram_wait_precharge_i);

    always@(posedge clk_i or negedge resetn_i) begin
    	if (resetn_i == 1'b0) begin
        	pmu_count_seq <= 8'h00;
        end else if (pmu_count_rst) begin
        	pmu_count_seq <= 8'h00;
        end else if (pmu_count_ena) begin
        	pmu_count_seq <= pmu_count_seq + 8'h01;
        end
    end
    
    always@(posedge clk_i or negedge resetn_i) begin
    	if (resetn_i == 1'b0) begin
        	pmu_state <= S_PMU_OFF;
        end else begin
        	pmu_state <= pmu_next_state;
        end
    end
    
    always@(pmu_state or pmu_timeout_precharge or ctrl_sram_enable_i or ctrl_sram_stay_ret_i) begin
    	pmu_next_state = S_PMU_OFF;
        pmu_count_rst = 1'b0;
        pmu_count_ena = 1'b1;
        case(pmu_state)
        	S_PMU_OFF : begin
            	pmu_count_ena = 1'b0;
            	if (ctrl_sram_enable_i == 1'b1)
                	pmu_next_state = S_PMU_RETENTION;
            end
        	S_PMU_RETENTION : begin
            	pmu_count_ena = 1'b0;
                if (ctrl_sram_enable_i == 1'b1)
	            	pmu_next_state = S_PMU_PRECHARGE;
                else if (ctrl_sram_enable_i == 1'b0 && ctrl_sram_stay_ret_i == 1'b1)
                	pmu_next_state = S_PMU_RETENTION;
                else
                	pmu_next_state = S_PMU_OFF;
            end
        	S_PMU_PRECHARGE : begin
                if (ctrl_sram_enable_i == 1'b1 && pmu_timeout_precharge == 1'b1) begin
	            	pmu_next_state = S_PMU_ON;
       			    pmu_count_rst  = 1'b1;
                end else if (ctrl_sram_enable_i == 1'b0)
                	pmu_next_state = S_PMU_RETENTION;
	            else
                	pmu_next_state = S_PMU_PRECHARGE;
            end
        	S_PMU_ON : begin
            	pmu_count_ena = 1'b0;
            	if (ctrl_sram_enable_i == 1'b0) begin
                	pmu_next_state = S_PMU_PRECHARGE;
                end else
                	pmu_next_state = S_PMU_ON;
            end
        endcase
    end

    localparam S_SRAM_OFF = 2'b10;
    localparam S_SRAM_ON  = 2'b00;
    localparam S_SRAM_PRE = 2'b01;
    localparam S_SRAM_RET = 2'b11;
    
    always@(posedge clk_i or negedge resetn_i) begin
    	if (resetn_i == 1'b0) begin
        	pmgmt_sram_ret_r <= S_SRAM_OFF;
        end else if (ctrl_sram_enable_i == 1'b1 && pmu_state == S_PMU_OFF) begin
        	pmgmt_sram_ret_r <= S_SRAM_RET;
        end else if (ctrl_sram_enable_i == 1'b1 && pmu_state == S_PMU_RETENTION) begin
        	pmgmt_sram_ret_r <= S_SRAM_PRE;
        end else if (ctrl_sram_enable_i == 1'b1 && pmu_state == S_PMU_PRECHARGE && pmu_timeout_precharge == 1'b1) begin
        	pmgmt_sram_ret_r <= S_SRAM_ON;
        end else if (ctrl_sram_enable_i == 1'b0 && pmu_state == S_PMU_ON) begin
        	pmgmt_sram_ret_r <= S_SRAM_PRE;
        end else if (ctrl_sram_enable_i == 1'b0 && pmu_state == S_PMU_PRECHARGE) begin
        	pmgmt_sram_ret_r <= S_SRAM_RET;
        end else if (ctrl_sram_enable_i == 1'b0 && pmu_state == S_PMU_RETENTION && ctrl_sram_stay_ret_i == 1'b0) begin
        	pmgmt_sram_ret_r <= S_SRAM_OFF;
        end
    end
    
    assign pmgmt_sram_ret_o = ctrl_force_sram_ret_i[2] ? ctrl_force_sram_ret_i[1:0] : pmgmt_sram_ret_r;
    
    /* icglue keep end */

endmodule

