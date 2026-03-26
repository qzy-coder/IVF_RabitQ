`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_20_64b 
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
module DLY_20_64b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [63:0] in_i;
	 
	output [63:0] out_o;
   
DLY_20_8b inst_out_b7_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[7:0]),
	.out_o(out_o[7:0])
    );
DLY_20_8b inst_out_b15_to_b8 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[15:8]),
	.out_o(out_o[15:8])
    );   
DLY_20_8b inst_out_b23_to_b16 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[23:16]),
	.out_o(out_o[23:16])
    );
DLY_20_8b inst_out_b31_to_b24 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[31:24]),
	.out_o(out_o[31:24])
    );  
DLY_20_8b inst_out_b39_to_b32 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[39:32]),
	.out_o(out_o[39:32])
    );
DLY_20_8b inst_out_b47_to_b40 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[47:40]),
	.out_o(out_o[47:40])
    );   
DLY_20_8b inst_out_b55_to_b48 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[55:48]),
	.out_o(out_o[55:48])
    );
DLY_20_8b inst_out_b63_to_b56 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[63:56]),
	.out_o(out_o[63:56])
    );  
	
endmodule

