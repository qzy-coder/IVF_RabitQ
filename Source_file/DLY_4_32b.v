`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_4_32b 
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
module DLY_4_32b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [31:0] in_i;
	 
	output [31:0] out_o;
    
DLY_4_8b inst_out_b7_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[7:0]),
	.out_o(out_o[7:0])
    );
DLY_4_8b inst_out_b15_to_b8 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[15:8]),
	.out_o(out_o[15:8])
    );   
DLY_4_8b inst_out_b23_to_b16 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[23:16]),
	.out_o(out_o[23:16])
    );
DLY_4_8b inst_out_b31_to_b24 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[31:24]),
	.out_o(out_o[31:24])
    );  

endmodule

