`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:01:42 03/27/2015 
// Design Name: 
// Module Name:    DLY_45_32b 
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
module DLY_45_32b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [31:0] in_i;
	 
	output [31:0] out_o;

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
DLY_45_1b inst_out_b8 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[8]),	 
	.out_o(out_o[8])
    );
DLY_45_1b inst_out_b9 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[9]),	 
	.out_o(out_o[9])
    );
DLY_45_1b inst_out_b10 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[10]),	 
	.out_o(out_o[10])
    );
DLY_45_1b inst_out_b11 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[11]),	 
	.out_o(out_o[11])
    );
DLY_45_1b inst_out_b12 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[12]),	 
	.out_o(out_o[12])
    );
DLY_45_1b inst_out_b13 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[13]),	 
	.out_o(out_o[13])
    );
DLY_45_1b inst_out_b14 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[14]),	 
	.out_o(out_o[14])
    );
DLY_45_1b inst_out_b15 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[15]),	 
	.out_o(out_o[15])
    );	
DLY_45_1b inst_out_b16 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[16]),	 
	.out_o(out_o[16])
    );
DLY_45_1b inst_out_b17 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[17]),	 
	.out_o(out_o[17])
    );	
DLY_45_1b inst_out_b18 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[18]),	 
	.out_o(out_o[18])
    );
DLY_45_1b inst_out_b19 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[19]),	 
	.out_o(out_o[19])
    );
DLY_45_1b inst_out_b20 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[20]),	 
	.out_o(out_o[20])
    );
DLY_45_1b inst_out_b21 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[21]),	 
	.out_o(out_o[21])
    );
DLY_45_1b inst_out_b22 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[22]),	 
	.out_o(out_o[22])
    );
DLY_45_1b inst_out_b23 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[23]),	 
	.out_o(out_o[23])
    );
DLY_45_1b inst_out_b24 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[24]),	 
	.out_o(out_o[24])
    );
DLY_45_1b inst_out_b25 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[25]),	 
	.out_o(out_o[25])
    );
DLY_45_1b inst_out_b26 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[26]),	 
	.out_o(out_o[26])
    );
DLY_45_1b inst_out_b27 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[27]),	 
	.out_o(out_o[27])
    );	
DLY_45_1b inst_out_b28 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[28]),	 
	.out_o(out_o[28])
    );
DLY_45_1b inst_out_b29 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[29]),	 
	.out_o(out_o[29])
    );
DLY_45_1b inst_out_b30 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[30]),	 
	.out_o(out_o[30])
    );
DLY_45_1b inst_out_b31 (
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(in_i[31]),	 
	.out_o(out_o[31])
    );
	
endmodule


