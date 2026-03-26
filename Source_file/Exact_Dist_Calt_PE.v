`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/19 23:30:30
// Design Name: 
// Module Name: Exact_Dist_Calt_PE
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
module Exact_Dist_Calt_PE(
    clk_i,
	rst_i,
	
	vec_factor_2_i,
	vec_factor_3_i,
	
	coef_2_i,
	coef_3_i,
	coef_4_i,
	
	short_code_dot_prod_i,
	long_code_dot_prod_i,
	
	exact_dist_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [31:0] vec_factor_2_i;
	// ||o_d - c||^2
	
	input  [31:0] vec_factor_3_i;
    // -ex_xip_norm
	
	input  [31:0] coef_2_i;
	// ||q_d - c||^2
	
	input  [31:0] coef_3_i;
	// ||q_d - c|| * 8191 / max(|q_d - c|)
	
	input  [31:0] coef_4_i;
    // (0.5 - (2^(B-1))) * sum(q_d - c)
	
	input  [31:0] short_code_dot_prod_i;
	input  [31:0] long_code_dot_prod_i;
	
	output [31:0] exact_dist_o;

    wire   [31:0] vec_factor_2_add_coef_2;
	wire   [31:0] vec_factor_2_add_coef_2_dly_21;
    wire   [31:0] short_code_dot_prod_add_coef_4;
    wire   [31:0] long_code_dot_prod_mul_coef_3;
    wire   [31:0] long_code_dot_prod_mul_coef_3_dly_3;
	wire   [31:0] short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3;
	wire   [31:0] short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3_mul_vec_factor_3;
	
Floating_Add inst_floating_add_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(vec_factor_2_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(coef_2_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(vec_factor_2_add_coef_2)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_21_32b inst_vec_factor_2_add_coef_2_dly_21 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(vec_factor_2_add_coef_2),
	.out_o(vec_factor_2_add_coef_2_dly_21)
    );

Floating_Add inst_floating_add_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(coef_4_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(short_code_dot_prod_add_coef_4)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Mul inst_floating_mul_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(coef_3_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(long_code_dot_prod_mul_coef_3)    // output wire [31 : 0] m_axis_result_tdata
    );
	
DLY_3_32b inst_long_code_dot_prod_mul_coef_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_code_dot_prod_mul_coef_3),
	.out_o(long_code_dot_prod_mul_coef_3_dly_3)
    );

Floating_Add inst_floating_add_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_add_coef_4),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(long_code_dot_prod_mul_coef_3_dly_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Mul inst_floating_mul_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(vec_factor_3_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3_mul_vec_factor_3)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_floating_add_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(vec_factor_2_add_coef_2_dly_21),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(short_code_dot_prod_add_coef_4_add_long_code_dot_prod_mul_coef_3_dly_3_mul_vec_factor_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(exact_dist_o)    // output wire [31 : 0] m_axis_result_tdata
    );
	
endmodule
