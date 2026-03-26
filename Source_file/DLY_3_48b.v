`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:04:04 08/07/2015 
// Design Name: 
// Module Name:    DLY_3_48b 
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
module DLY_3_48b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [47:0] in_i;
	 
	output [47:0] out_o;

DLY_3_24b inst_in_b23_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[23:0]),
	.out_o(out_o[23:0])
    );
	
DLY_3_24b inst_in_b47_to_b24 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_i[47:24]),
	.out_o(out_o[47:24])
    );	

endmodule


