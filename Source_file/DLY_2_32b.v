`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_2_32b 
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
module DLY_2_32b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [31:0] in_i;
	 
	output [31:0] out_o;
    
    wire   [31:0] out;

DLY_1_32b inst_in_dly_1 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i),
	.out_o(out)
    );

DLY_1_32b inst_out (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(out),
	.out_o(out_o)
    );

endmodule

