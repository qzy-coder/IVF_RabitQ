`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/19 23:30:30
// Design Name: 
// Module Name: Approx_Dist_Calt_PE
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
module Approx_Dist_Calt_PE(
    clk_i,
	rst_i,
	
	vec_factor_0_i,
	vec_factor_1_i,
	
	coef_0_i,
	coef_1_i,
	
	dot_prod_i,
	
	approx_dist_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [31:0] vec_factor_0_i;
	// ||o_d - c||^2 + ||o_r||^2 - epsilon_r

	input  [31:0] vec_factor_1_i;
    // -5 / sqr(D) * ||o_d - c||
	
	input  [31:0] coef_0_i;
	// ||q_d - c||^2 + ||q_r||^2 - epsilon_d
	
	input  [31:0] coef_1_i;
    // ||q_d - c|| * const_bound - 0.5 * sum(q_d - c)
	
	input  [31:0] dot_prod_i;
	
	output [31:0] approx_dist_o;

    wire   [31:0] vec_factor_0_add_coef_0;
    wire   [31:0] vec_factor_0_add_coef_0_dly_9;

    wire   [31:0] dot_prod_add_coef_1;
	wire   [31:0] dot_prod_add_coef_1_mul_vec_factor_1;

Floating_Add inst_floating_add_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(vec_factor_0_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(coef_0_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(vec_factor_0_add_coef_0)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_9_32b inst_vec_factor_0_add_coef_0_dly_9 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(vec_factor_0_add_coef_0),
	.out_o(vec_factor_0_add_coef_0_dly_9)
    );

Floating_Add inst_floating_add_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(dot_prod_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(coef_1_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(dot_prod_add_coef_1)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_12_32b inst_vec_factor_1_dly_12 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(vec_factor_1_i),
	.out_o(vec_factor_1_dly_12)
    );

Floating_Mul inst_floating_mul_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(dot_prod_add_coef_1),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(vec_factor_1_dly_12),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(dot_prod_add_coef_1_mul_vec_factor_1)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_floating_add_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(vec_factor_0_add_coef_0_dly_9),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(dot_prod_add_coef_1_mul_vec_factor_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(approx_dist_o)    // output wire [31 : 0] m_axis_result_tdata
    );
	
endmodule