`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:04:04 08/07/2015 
// Design Name: 
// Module Name:    DLY_3_64b 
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
module DLY_3_64b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [63:0] in_i;
	 
	output [63:0] out_o;

    wire   [63:0] dly_2_out;
    wire   [63:0] dly_1_out;	 

DLY_3_32b inst_in_b32_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[31:0]),
	.out_o(out_o[31:0])
    );
	
DLY_3_32b inst_in_b63_to_b33 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[63:32]),
	.out_o(out_o[63:32])
    );		

endmodule


