`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:01:42 03/27/2015 
// Design Name: 
// Module Name:    DLY_45_8b 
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
module DLY_45_8b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [7:0] in_i;
	 
	output [7:0] out_o;

DLY_45_1b inst_out_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[0]),	 
	.out_o(out_o[0])
    );
DLY_45_1b inst_out_b1 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[1]),	 
	.out_o(out_o[1])
    );
DLY_45_1b inst_out_b2 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[2]),	 
	.out_o(out_o[2])
    );
DLY_45_1b inst_out_b3 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[3]),	 
	.out_o(out_o[3])
    );
DLY_45_1b inst_out_b4 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[4]),	 
	.out_o(out_o[4])
    );
DLY_45_1b inst_out_b5 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[5]),	 
	.out_o(out_o[5])
    );
DLY_45_1b inst_out_b6 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[6]),	 
	.out_o(out_o[6])
    );
DLY_45_1b inst_out_b7 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[7]),	 
	.out_o(out_o[7])
    );	
	
endmodule


