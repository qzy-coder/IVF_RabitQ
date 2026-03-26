`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 14:59:57
// Design Name: 
// Module Name: Distance_Calc_Element
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module Distance_Calc_Element(
    clk_i,
	
	sub_a_i,
	sub_b_i,
	
	mul_coef_i,
    mul_data_sel_i,
	
	sub_res_o,
	mul_res_o
    );

    input  clk_i;
	
	input  [31:0] sub_a_i;
	input  [31:0] sub_b_i;
	
	input  [31:0] mul_coef_i;
    input  [1:0]  mul_data_sel_i;
	
	output [31:0] sub_res_o;
	output [31:0] mul_res_o;

	wire   [31:0] mul_coef_dly_2;
    wire   [1:0]  mul_data_sel_dly_2;

    wire   [31:0] sub_res;

    wire   [31:0] mul_data_b;

DLY_12_32b inst_mul_coef_dly_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(mul_coef_i),
	.out_o(mul_coef_dly_2)
    );

DLY_12_2b inst_mul_data_sel_dly_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(mul_data_sel_i),
	.out_o(mul_data_sel_dly_2)
    );
	
Floating_Sub inst_Floating_Sub (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(sub_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(sub_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(sub_res)    // output wire [31 : 0] m_axis_result_tdata
    );

Mux_4I1O_32b_no_dly inst_mul_data_b (
	.in_0_i(sub_res),
	.in_1_i(32'h3f80_0000),
	.in_2_i(mul_coef_dly_2),
	.in_3_i(mul_coef_dly_2),
	.sel_i(mul_data_sel_dly_2),
	.out_o(mul_data_b)	 
    );

	assign sub_res_o = sub_res;

Floating_Mul inst_Floating_Mul (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(mul_data_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(mul_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );
	
endmodule
