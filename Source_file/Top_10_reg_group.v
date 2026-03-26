`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/11 15:06:05
// Design Name: 
// Module Name: Top_10_reg_group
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
module Top_10_reg_group(
    clk_i,
	init_i,	
	ce_i,
	
    din_0_i,
    din_1_i,
    din_2_i,
    din_3_i,
    din_4_i,
    din_5_i,
    din_6_i,
    din_7_i,
    din_8_i,
    din_9_i,
	
	min_din_0_i,
	min_din_1_i,
	min_din_2_i,
	min_din_3_i,
	min_din_4_i,
	min_din_5_i,
	min_din_6_i,
	min_din_7_i,
	min_din_8_i,
	min_din_9_i,	
	
	dout_0_o,
	dout_1_o,	
	dout_2_o,
	dout_3_o,	
	dout_4_o,
	dout_5_o,	
	dout_6_o,
	dout_7_o,	
	dout_8_o,
	dout_9_o		
    );

    input  clk_i;
	input  [1:0] init_i;	
	input  ce_i;
	
    input  [63:0] din_0_i;
    input  [63:0] din_1_i;
    input  [63:0] din_2_i;
    input  [63:0] din_3_i;
    input  [63:0] din_4_i;
    input  [63:0] din_5_i;
    input  [63:0] din_6_i;
    input  [63:0] din_7_i;
    input  [63:0] din_8_i;
    input  [63:0] din_9_i;

	input  [63:0] min_din_0_i;
	input  [63:0] min_din_1_i;
	input  [63:0] min_din_2_i;
	input  [63:0] min_din_3_i;
	input  [63:0] min_din_4_i;
	input  [63:0] min_din_5_i;
	input  [63:0] min_din_6_i;
	input  [63:0] min_din_7_i;
	input  [63:0] min_din_8_i;
	input  [63:0] min_din_9_i;	
	
	output [63:0] dout_0_o;
	output [63:0] dout_1_o;	
	output [63:0] dout_2_o;
	output [63:0] dout_3_o;	
	output [63:0] dout_4_o;
	output [63:0] dout_5_o;	
	output [63:0] dout_6_o;
	output [63:0] dout_7_o;	
	output [63:0] dout_8_o;
	output [63:0] dout_9_o;		

// Cluster ID: 0
// INFINITY: 0x7F800000
	
    wire   [63:0] reg_0_in;
    wire   [63:0] reg_1_in;
    wire   [63:0] reg_2_in;
    wire   [63:0] reg_3_in;
    wire   [63:0] reg_4_in;
    wire   [63:0] reg_5_in;
    wire   [63:0] reg_6_in;
    wire   [63:0] reg_7_in;
    wire   [63:0] reg_8_in;
    wire   [63:0] reg_9_in;

Mux_4I1O_64b_no_dly inst_reg_0_in (
	.in_0_i(din_0_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_0_i),
	.in_3_i(din_0_i),	
	.out_o(reg_0_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_1_in (
	.in_0_i(din_1_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_1_i),
	.in_3_i(din_1_i),		
	.out_o(reg_1_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_2_in (
	.in_0_i(din_2_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_2_i),
	.in_3_i(din_2_i),		
	.out_o(reg_2_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_3_in (
	.in_0_i(din_3_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_3_i),
	.in_3_i(din_3_i),		
	.out_o(reg_3_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_4_in (
	.in_0_i(din_4_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_4_i),
	.in_3_i(din_4_i),		
	.out_o(reg_4_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_5_in (
	.in_0_i(din_5_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_5_i),
	.in_3_i(din_5_i),		
	.out_o(reg_5_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_6_in (
	.in_0_i(din_6_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_6_i),
	.in_3_i(din_6_i),		
	.out_o(reg_6_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_7_in (
	.in_0_i(din_7_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_7_i),
	.in_3_i(din_7_i),		
	.out_o(reg_7_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_8_in (
	.in_0_i(din_8_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_8_i),
	.in_3_i(din_8_i),		
	.out_o(reg_8_in),
	.sel_i(init_i)
    );
Mux_4I1O_64b_no_dly inst_reg_9_in (
	.in_0_i(din_9_i),
	.in_1_i({32'h0000_0000,32'h7f80_0000}),
	.in_2_i(min_din_9_i),
	.in_3_i(din_9_i),		
	.out_o(reg_9_in),
	.sel_i(init_i)
    );
	
DLY_1_64b inst_reg_0 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_0_in),
	.out_o(dout_0_o)
    );	
DLY_1_64b inst_reg_1 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_1_in),
	.out_o(dout_1_o)
    );	
DLY_1_64b inst_reg_2 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_2_in),
	.out_o(dout_2_o)
    );	
DLY_1_64b inst_reg_3 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_3_in),
	.out_o(dout_3_o)
    );	
DLY_1_64b inst_reg_4 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_4_in),
	.out_o(dout_4_o)
    );	
DLY_1_64b inst_reg_5 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_5_in),
	.out_o(dout_5_o)
    );	
DLY_1_64b inst_reg_6 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_6_in),
	.out_o(dout_6_o)
    );	
DLY_1_64b inst_reg_7 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_7_in),
	.out_o(dout_7_o)
    );	
DLY_1_64b inst_reg_8 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_8_in),
	.out_o(dout_8_o)
    );	
DLY_1_64b inst_reg_9 (
    .clk_i(clk_i),
	.ce_i(init_i[0] | init_i[1] | ce_i),
	.in_i(reg_9_in),
	.out_o(dout_9_o)
    );	
	
endmodule
