`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/11 15:06:05
// Design Name: 
// Module Name: Top_32_reg_group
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
module Top_32_reg_group(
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
    din_10_i,
    din_11_i,
    din_12_i,
    din_13_i,
    din_14_i,
    din_15_i,
    din_16_i,
    din_17_i,
    din_18_i,
    din_19_i,
    din_20_i,
    din_21_i,
    din_22_i,
    din_23_i,
    din_24_i,
    din_25_i,
    din_26_i,
    din_27_i,
    din_28_i,
    din_29_i,
    din_30_i,
    din_31_i,
	
	dout_0_o,
	dout_1_o,	
	dout_2_o,
	dout_3_o,	
	dout_4_o,
	dout_5_o,	
	dout_6_o,
	dout_7_o,	
	dout_8_o,
	dout_9_o,		
	dout_10_o,
	dout_11_o,	
	dout_12_o,
	dout_13_o,	
	dout_14_o,
	dout_15_o,	
	dout_16_o,
	dout_17_o,	
	dout_18_o,
	dout_19_o,	
	dout_20_o,
	dout_21_o,	
	dout_22_o,
	dout_23_o,	
	dout_24_o,
	dout_25_o,	
	dout_26_o,
	dout_27_o,	
	dout_28_o,
	dout_29_o,	
	dout_30_o,
	dout_31_o	
    );

    input  clk_i;
	input  init_i;	
	input  ce_i;
	
    input  [47:0] din_0_i;
    input  [47:0] din_1_i;
    input  [47:0] din_2_i;
    input  [47:0] din_3_i;
    input  [47:0] din_4_i;
    input  [47:0] din_5_i;
    input  [47:0] din_6_i;
    input  [47:0] din_7_i;
    input  [47:0] din_8_i;
    input  [47:0] din_9_i;
    input  [47:0] din_10_i;
    input  [47:0] din_11_i;
    input  [47:0] din_12_i;
    input  [47:0] din_13_i;
    input  [47:0] din_14_i;
    input  [47:0] din_15_i;
    input  [47:0] din_16_i;
    input  [47:0] din_17_i;
    input  [47:0] din_18_i;
    input  [47:0] din_19_i;
    input  [47:0] din_20_i;
    input  [47:0] din_21_i;
    input  [47:0] din_22_i;
    input  [47:0] din_23_i;
    input  [47:0] din_24_i;
    input  [47:0] din_25_i;
    input  [47:0] din_26_i;
    input  [47:0] din_27_i;
    input  [47:0] din_28_i;
    input  [47:0] din_29_i;
    input  [47:0] din_30_i;
    input  [47:0] din_31_i;
	
	output [47:0] dout_0_o;
	output [47:0] dout_1_o;	
	output [47:0] dout_2_o;
	output [47:0] dout_3_o;	
	output [47:0] dout_4_o;
	output [47:0] dout_5_o;	
	output [47:0] dout_6_o;
	output [47:0] dout_7_o;	
	output [47:0] dout_8_o;
	output [47:0] dout_9_o;		
	output [47:0] dout_10_o;
	output [47:0] dout_11_o;	
	output [47:0] dout_12_o;
	output [47:0] dout_13_o;	
	output [47:0] dout_14_o;
	output [47:0] dout_15_o;	
	output [47:0] dout_16_o;
	output [47:0] dout_17_o;	
	output [47:0] dout_18_o;
	output [47:0] dout_19_o;	
	output [47:0] dout_20_o;
	output [47:0] dout_21_o;	
	output [47:0] dout_22_o;
	output [47:0] dout_23_o;	
	output [47:0] dout_24_o;
	output [47:0] dout_25_o;	
	output [47:0] dout_26_o;
	output [47:0] dout_27_o;	
	output [47:0] dout_28_o;
	output [47:0] dout_29_o;	
	output [47:0] dout_30_o;
	output [47:0] dout_31_o;	

// Cluster ID: 0
// INFINITY: 0x7F800000
	
    wire   [47:0] reg_0_in;
    wire   [47:0] reg_1_in;
    wire   [47:0] reg_2_in;
    wire   [47:0] reg_3_in;
    wire   [47:0] reg_4_in;
    wire   [47:0] reg_5_in;
    wire   [47:0] reg_6_in;
    wire   [47:0] reg_7_in;
    wire   [47:0] reg_8_in;
    wire   [47:0] reg_9_in;
    wire   [47:0] reg_10_in;
    wire   [47:0] reg_11_in;
    wire   [47:0] reg_12_in;
    wire   [47:0] reg_13_in;
    wire   [47:0] reg_14_in;
    wire   [47:0] reg_15_in;
    wire   [47:0] reg_16_in;
    wire   [47:0] reg_17_in;
    wire   [47:0] reg_18_in;
    wire   [47:0] reg_19_in;
    wire   [47:0] reg_20_in;
    wire   [47:0] reg_21_in;
    wire   [47:0] reg_22_in;
    wire   [47:0] reg_23_in;
    wire   [47:0] reg_24_in;
    wire   [47:0] reg_25_in;
    wire   [47:0] reg_26_in;
    wire   [47:0] reg_27_in;
    wire   [47:0] reg_28_in;
    wire   [47:0] reg_29_in;
    wire   [47:0] reg_30_in;
    wire   [47:0] reg_31_in;

Mux_2I1O_48b_no_dly inst_reg_0_in (
	.in_0_i(din_0_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_0_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_1_in (
	.in_0_i(din_1_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_1_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_2_in (
	.in_0_i(din_2_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_2_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_3_in (
	.in_0_i(din_3_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_3_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_4_in (
	.in_0_i(din_4_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_4_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_5_in (
	.in_0_i(din_5_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_5_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_6_in (
	.in_0_i(din_6_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_6_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_7_in (
	.in_0_i(din_7_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_7_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_8_in (
	.in_0_i(din_8_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_8_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_9_in (
	.in_0_i(din_9_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_9_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_10_in (
	.in_0_i(din_10_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_10_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_11_in (
	.in_0_i(din_11_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_11_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_12_in (
	.in_0_i(din_12_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_12_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_13_in (
	.in_0_i(din_13_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_13_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_14_in (
	.in_0_i(din_14_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_14_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_15_in (
	.in_0_i(din_15_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_15_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_16_in (
	.in_0_i(din_16_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_16_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_17_in (
	.in_0_i(din_17_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_17_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_18_in (
	.in_0_i(din_18_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_18_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_19_in (
	.in_0_i(din_19_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_19_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_20_in (
	.in_0_i(din_20_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_20_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_21_in (
	.in_0_i(din_21_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_21_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_22_in (
	.in_0_i(din_22_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_22_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_23_in (
	.in_0_i(din_23_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_23_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_24_in (
	.in_0_i(din_24_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_24_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_25_in (
	.in_0_i(din_25_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_25_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_26_in (
	.in_0_i(din_26_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_26_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_27_in (
	.in_0_i(din_27_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_27_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_28_in (
	.in_0_i(din_28_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_28_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_29_in (
	.in_0_i(din_29_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_29_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_30_in (
	.in_0_i(din_30_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_30_in),
	.sel_i(init_i)
    );
Mux_2I1O_48b_no_dly inst_reg_31_in (
	.in_0_i(din_31_i),
	.in_1_i({16'h0000,32'h7f80_0000}),
	.out_o(reg_31_in),
	.sel_i(init_i)
    );
	
DLY_1_48b inst_reg_0 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_0_in),
	.out_o(dout_0_o)
    );	
DLY_1_48b inst_reg_1 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_1_in),
	.out_o(dout_1_o)
    );	
DLY_1_48b inst_reg_2 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_2_in),
	.out_o(dout_2_o)
    );	
DLY_1_48b inst_reg_3 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_3_in),
	.out_o(dout_3_o)
    );	
DLY_1_48b inst_reg_4 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_4_in),
	.out_o(dout_4_o)
    );	
DLY_1_48b inst_reg_5 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_5_in),
	.out_o(dout_5_o)
    );	
DLY_1_48b inst_reg_6 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_6_in),
	.out_o(dout_6_o)
    );	
DLY_1_48b inst_reg_7 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_7_in),
	.out_o(dout_7_o)
    );	
DLY_1_48b inst_reg_8 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_8_in),
	.out_o(dout_8_o)
    );	
DLY_1_48b inst_reg_9 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_9_in),
	.out_o(dout_9_o)
    );	
DLY_1_48b inst_reg_10 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_10_in),
	.out_o(dout_10_o)
    );	
DLY_1_48b inst_reg_11 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_11_in),
	.out_o(dout_11_o)
    );	
DLY_1_48b inst_reg_12 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_12_in),
	.out_o(dout_12_o)
    );	
DLY_1_48b inst_reg_13 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_13_in),
	.out_o(dout_13_o)
    );	
DLY_1_48b inst_reg_14 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_14_in),
	.out_o(dout_14_o)
    );	
DLY_1_48b inst_reg_15 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_15_in),
	.out_o(dout_15_o)
    );	
DLY_1_48b inst_reg_16 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_16_in),
	.out_o(dout_16_o)
    );	
DLY_1_48b inst_reg_17 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_17_in),
	.out_o(dout_17_o)
    );	
DLY_1_48b inst_reg_18 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_18_in),
	.out_o(dout_18_o)
    );	
DLY_1_48b inst_reg_19 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_19_in),
	.out_o(dout_19_o)
    );	
DLY_1_48b inst_reg_20 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_20_in),
	.out_o(dout_20_o)
    );	
DLY_1_48b inst_reg_21 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_21_in),
	.out_o(dout_21_o)
    );	
DLY_1_48b inst_reg_22 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_22_in),
	.out_o(dout_22_o)
    );	
DLY_1_48b inst_reg_23 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_23_in),
	.out_o(dout_23_o)
    );	
DLY_1_48b inst_reg_24 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_24_in),
	.out_o(dout_24_o)
    );	
DLY_1_48b inst_reg_25 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_25_in),
	.out_o(dout_25_o)
    );	
DLY_1_48b inst_reg_26 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_26_in),
	.out_o(dout_26_o)
    );	
DLY_1_48b inst_reg_27 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_27_in),
	.out_o(dout_27_o)
    );	
DLY_1_48b inst_reg_28 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_28_in),
	.out_o(dout_28_o)
    );	
DLY_1_48b inst_reg_29 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_29_in),
	.out_o(dout_29_o)
    );	
DLY_1_48b inst_reg_30 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_30_in),
	.out_o(dout_30_o)
    );	
DLY_1_48b inst_reg_31 (
    .clk_i(clk_i),
	.ce_i(init_i | ce_i),
	.in_i(reg_31_in),
	.out_o(dout_31_o)
    );
	
endmodule
