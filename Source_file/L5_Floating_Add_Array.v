`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 22:59:39
// Design Name: 
// Module Name: L5_Floating_Add_Array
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
module L5_Floating_Add_Array(
    clk_i,
	
	add_0_a_i,
	add_0_b_i,
	add_1_a_i,
	add_1_b_i,
	add_2_a_i,
	add_2_b_i,
	add_3_a_i,
	add_3_b_i,
	
	add_0_res_o,
	add_1_res_o,
	add_2_res_o,
	add_3_res_o
    );

    input  clk_i;
	
	input  [31:0] add_0_a_i;
	input  [31:0] add_0_b_i;
	input  [31:0] add_1_a_i;
	input  [31:0] add_1_b_i;
	input  [31:0] add_2_a_i;
	input  [31:0] add_2_b_i;
	input  [31:0] add_3_a_i;
	input  [31:0] add_3_b_i;
	
	output [31:0] add_0_res_o;
	output [31:0] add_1_res_o;
	output [31:0] add_2_res_o;
	output [31:0] add_3_res_o;
	
Floating_Add inst_Floating_Add_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_0_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_0_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_0_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_1_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_1_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_1_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_2_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_2_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_2_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_3_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_3_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_3_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

endmodule
