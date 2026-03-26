`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:02:48 05/05/2016 
// Design Name: 
// Module Name:    Mux_8I1O_96b_dly 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Mux_8I1O_96b_dly(
    clk_i,
	ce_i,
	in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	in_4_i,
	in_5_i,
	in_6_i,
	in_7_i,	 
	sel_i,
	 
	out_o	 
    );

    input  clk_i;
	input  ce_i;

    input  [95:0] in_0_i;
	input  [95:0] in_1_i;
	input  [95:0] in_2_i;
	input  [95:0] in_3_i;
    input  [95:0] in_4_i;
	input  [95:0] in_5_i;
	input  [95:0] in_6_i;
	input  [95:0] in_7_i;
	 
	input  [2:0]  sel_i;
	 
	output [95:0] out_o;	 	

Mux_8I1O_32b_dly inst_Mux_0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(in_0_i[31:0]),
	.in_1_i(in_1_i[31:0]),
	.in_2_i(in_2_i[31:0]),
	.in_3_i(in_3_i[31:0]),
	.in_4_i(in_4_i[31:0]),
	.in_5_i(in_5_i[31:0]),
	.in_6_i(in_6_i[31:0]),
	.in_7_i(in_7_i[31:0]),	 
	.sel_i(sel_i),
	.out_o(out_o[31:0])	 
    );
Mux_8I1O_32b_dly inst_Mux_1 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(in_0_i[63:32]),
	.in_1_i(in_1_i[63:32]),
	.in_2_i(in_2_i[63:32]),
	.in_3_i(in_3_i[63:32]),
	.in_4_i(in_4_i[63:32]),
	.in_5_i(in_5_i[63:32]),
	.in_6_i(in_6_i[63:32]),
	.in_7_i(in_7_i[63:32]),	 
	.sel_i(sel_i),
	.out_o(out_o[63:32])	 
    );
Mux_8I1O_32b_dly inst_Mux_2 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(in_0_i[95:64]),
	.in_1_i(in_1_i[95:64]),
	.in_2_i(in_2_i[95:64]),
	.in_3_i(in_3_i[95:64]),
	.in_4_i(in_4_i[95:64]),
	.in_5_i(in_5_i[95:64]),
	.in_6_i(in_6_i[95:64]),
	.in_7_i(in_7_i[95:64]),	 
	.sel_i(sel_i),
	.out_o(out_o[95:64])	 
    );
	
endmodule


