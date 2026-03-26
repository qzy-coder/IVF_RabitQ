`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:37:02 04/24/2010 
// Design Name: 
// Module Name:    DLY_1_128b 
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
module DLY_1_128b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [127:0] in_i;
	 
	output [127:0] out_o;

DLY_1_32b inst_out_b31_to_b0 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(in_i[31:0]), 
	.out_o(out_o[31:0])
    );
DLY_1_32b inst_out_b63_to_b32 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(in_i[63:32]), 
	.out_o(out_o[63:32])
    );
DLY_1_32b inst_out_b95_to_b64 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(in_i[95:64]), 
	.out_o(out_o[95:64])
    );
DLY_1_32b inst_out_b127_to_b96 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(in_i[127:96]), 
	.out_o(out_o[127:96])
    );	

endmodule

