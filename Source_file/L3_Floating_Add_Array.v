`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 22:59:39
// Design Name: 
// Module Name: L3_Floating_Add_Array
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
module L3_Floating_Add_Array(
    clk_i,
	
	add_0_a_i,
	add_0_b_i,
	add_1_a_i,
	add_1_b_i,
	add_2_a_i,
	add_2_b_i,
	add_3_a_i,
	add_3_b_i,
	add_4_a_i,
	add_4_b_i,
	add_5_a_i,
	add_5_b_i,	
	add_6_a_i,
	add_6_b_i,	
	add_7_a_i,
	add_7_b_i,
	add_8_a_i,
	add_8_b_i,	
	add_9_a_i,
	add_9_b_i,		
	add_10_a_i,
	add_10_b_i,
	add_11_a_i,
	add_11_b_i,
	add_12_a_i,
	add_12_b_i,
	add_13_a_i,
	add_13_b_i,
	add_14_a_i,
	add_14_b_i,
	add_15_a_i,
	add_15_b_i,	
	
	add_0_res_o,
	add_1_res_o,
	add_2_res_o,
	add_3_res_o,
	add_4_res_o,
	add_5_res_o,
	add_6_res_o,
	add_7_res_o,
	add_8_res_o,
	add_9_res_o,	
	add_10_res_o,
	add_11_res_o,
	add_12_res_o,
	add_13_res_o,
	add_14_res_o,
	add_15_res_o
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
	input  [31:0] add_4_a_i;
	input  [31:0] add_4_b_i;
	input  [31:0] add_5_a_i;
	input  [31:0] add_5_b_i;	
	input  [31:0] add_6_a_i;
	input  [31:0] add_6_b_i;	
	input  [31:0] add_7_a_i;
	input  [31:0] add_7_b_i;
	input  [31:0] add_8_a_i;
	input  [31:0] add_8_b_i;	
	input  [31:0] add_9_a_i;
	input  [31:0] add_9_b_i;		
	input  [31:0] add_10_a_i;
	input  [31:0] add_10_b_i;
	input  [31:0] add_11_a_i;
	input  [31:0] add_11_b_i;
	input  [31:0] add_12_a_i;
	input  [31:0] add_12_b_i;
	input  [31:0] add_13_a_i;
	input  [31:0] add_13_b_i;
	input  [31:0] add_14_a_i;
	input  [31:0] add_14_b_i;
	input  [31:0] add_15_a_i;
	input  [31:0] add_15_b_i;	
	
	output [31:0] add_0_res_o;
	output [31:0] add_1_res_o;
	output [31:0] add_2_res_o;
	output [31:0] add_3_res_o;
	output [31:0] add_4_res_o;
	output [31:0] add_5_res_o;
	output [31:0] add_6_res_o;
	output [31:0] add_7_res_o;
	output [31:0] add_8_res_o;
	output [31:0] add_9_res_o;	
	output [31:0] add_10_res_o;
	output [31:0] add_11_res_o;
	output [31:0] add_12_res_o;
	output [31:0] add_13_res_o;
	output [31:0] add_14_res_o;
	output [31:0] add_15_res_o;
	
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

Floating_Add inst_Floating_Add_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_4_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_4_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_4_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_5_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_5_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_5_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_6_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_6_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_6_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_7_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_7_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_7_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_8_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_8_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_8_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_9_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_9_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_9_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_10_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_10_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_10_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_11_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_11_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_11_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_12_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_12_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_12_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_13_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_13_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_13_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_14_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_14_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_14_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_15_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_15_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_15_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

endmodule
