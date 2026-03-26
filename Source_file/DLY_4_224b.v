`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_4_224b 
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
module DLY_4_224b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [223:0] in_i;
	 
	output [223:0] out_o;
   
DLY_4_64b inst_out_b63_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[63:0]),
	.out_o(out_o[63:0])
    );
DLY_4_64b inst_out_b127_to_b64 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[127:64]),
	.out_o(out_o[127:64])
    );   
DLY_4_64b inst_out_b191_to_b128 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[191:128]),
	.out_o(out_o[191:128])
    );  
DLY_4_32b inst_out_b223_to_b192 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[223:192]),
	.out_o(out_o[223:192])
    ); 
	
endmodule

