`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:01:42 03/27/2015 
// Design Name: 
// Module Name:    DLY_121_1b 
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
module DLY_121_1b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  in_i;
	 
	output out_o;

    wire   in_dly_33;
	wire   in_dly_66;
	wire   in_dly_99;

DLY_33_1b inst_in_dly_33 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i),	 
	.out_o(in_dly_33)
    );
DLY_33_1b inst_in_dly_66 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_dly_33),	 
	.out_o(in_dly_66)
    );
DLY_33_1b inst_in_dly_99 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_dly_66),	 
	.out_o(in_dly_99)
    );
DLY_22_1b inst_out (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_dly_99),	 
	.out_o(out_o)
    );
	
endmodule


