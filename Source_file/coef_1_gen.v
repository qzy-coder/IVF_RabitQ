`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/23 23:40:41
// Design Name: 
// Module Name: coef_1_gen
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
module coef_1_gen(
    clk_i,
	ce_i,
	
	din_a_i,
	din_b_i,
	
	dout_o
    );

    input  clk_i;
	input  ce_i;
	
	input  [31:0] din_a_i;
	input  [31:0] din_b_i;
	
	output [31:0] dout_o;

    wire   [31:0] mul_0_res;
	wire   [31:0] mul_1_res;

    wire   [31:0] mul_0_res_sub_mul_1_res;

Floating_Mul inst_Floating_Mul_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(din_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(32'h3F28_7AE0),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(mul_0_res)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Mul inst_Floating_Mul_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(din_b_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(32'h3F00_0000),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(mul_1_res)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Sub inst_Floating_Sub (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(mul_0_res),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(mul_1_res),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(mul_0_res_sub_mul_1_res)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_1_32b inst_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(mul_0_res_sub_mul_1_res),	 
	.out_o(dout_o)
    );
	
endmodule
