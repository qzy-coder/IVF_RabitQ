`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:11:04 12/04/2015 
// Design Name: 
// Module Name:    Mux_4I1O_16b_dly 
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
module Mux_4I1O_16b_dly(
    clk_i,
	ce_i,
	
	in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	sel_i,
	 
	out_o	 
    );

    input  clk_i;
	input  ce_i;

    input  [15:0] in_0_i;
	input  [15:0] in_1_i;
	input  [15:0] in_2_i;
	input  [15:0] in_3_i;
	input  [1:0]  sel_i;
	 
	output [15:0] out_o;	 	

    wire   [15:0] out;

// Instantiate the module
Mux_4I1O_1b_no_dly mux_0 (
    .in_0_i(in_0_i[0]), 
    .in_1_i(in_1_i[0]), 
    .in_2_i(in_2_i[0]), 
    .in_3_i(in_3_i[0]), 
    .sel_i(sel_i), 
    .out_o(out[0])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_1 (
    .in_0_i(in_0_i[1]), 
    .in_1_i(in_1_i[1]), 
    .in_2_i(in_2_i[1]), 
    .in_3_i(in_3_i[1]), 
    .sel_i(sel_i), 
    .out_o(out[1])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_2 (
    .in_0_i(in_0_i[2]), 
    .in_1_i(in_1_i[2]), 
    .in_2_i(in_2_i[2]), 
    .in_3_i(in_3_i[2]), 
    .sel_i(sel_i), 
    .out_o(out[2])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_3 (
    .in_0_i(in_0_i[3]), 
    .in_1_i(in_1_i[3]), 
    .in_2_i(in_2_i[3]), 
    .in_3_i(in_3_i[3]), 
    .sel_i(sel_i), 
    .out_o(out[3])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_4 (
    .in_0_i(in_0_i[4]), 
    .in_1_i(in_1_i[4]), 
    .in_2_i(in_2_i[4]), 
    .in_3_i(in_3_i[4]), 
    .sel_i(sel_i), 
    .out_o(out[4])
    );	 
// Instantiate the module
Mux_4I1O_1b_no_dly mux_5 (
    .in_0_i(in_0_i[5]), 
    .in_1_i(in_1_i[5]), 
    .in_2_i(in_2_i[5]), 
    .in_3_i(in_3_i[5]), 
    .sel_i(sel_i), 
    .out_o(out[5])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_6 (
    .in_0_i(in_0_i[6]), 
    .in_1_i(in_1_i[6]), 
    .in_2_i(in_2_i[6]), 
    .in_3_i(in_3_i[6]), 
    .sel_i(sel_i), 
    .out_o(out[6])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_7 (
    .in_0_i(in_0_i[7]), 
    .in_1_i(in_1_i[7]), 
    .in_2_i(in_2_i[7]), 
    .in_3_i(in_3_i[7]), 
    .sel_i(sel_i), 
    .out_o(out[7])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_8 (
    .in_0_i(in_0_i[8]), 
    .in_1_i(in_1_i[8]), 
    .in_2_i(in_2_i[8]), 
    .in_3_i(in_3_i[8]), 
    .sel_i(sel_i), 
    .out_o(out[8])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_9 (
    .in_0_i(in_0_i[9]), 
    .in_1_i(in_1_i[9]), 
    .in_2_i(in_2_i[9]), 
    .in_3_i(in_3_i[9]), 
    .sel_i(sel_i), 
    .out_o(out[9])
    );	 
// Instantiate the module
Mux_4I1O_1b_no_dly mux_10 (
    .in_0_i(in_0_i[10]), 
    .in_1_i(in_1_i[10]), 
    .in_2_i(in_2_i[10]), 
    .in_3_i(in_3_i[10]), 
    .sel_i(sel_i), 
    .out_o(out[10])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_11 (
    .in_0_i(in_0_i[11]), 
    .in_1_i(in_1_i[11]), 
    .in_2_i(in_2_i[11]), 
    .in_3_i(in_3_i[11]), 
    .sel_i(sel_i), 
    .out_o(out[11])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_12 (
    .in_0_i(in_0_i[12]), 
    .in_1_i(in_1_i[12]), 
    .in_2_i(in_2_i[12]), 
    .in_3_i(in_3_i[12]), 
    .sel_i(sel_i), 
    .out_o(out[12])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_13 (
    .in_0_i(in_0_i[13]), 
    .in_1_i(in_1_i[13]), 
    .in_2_i(in_2_i[13]), 
    .in_3_i(in_3_i[13]), 
    .sel_i(sel_i), 
    .out_o(out[13])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_14 (
    .in_0_i(in_0_i[14]), 
    .in_1_i(in_1_i[14]), 
    .in_2_i(in_2_i[14]), 
    .in_3_i(in_3_i[14]), 
    .sel_i(sel_i), 
    .out_o(out[14])
    );	 
// Instantiate the module
Mux_4I1O_1b_no_dly mux_15 (
    .in_0_i(in_0_i[15]), 
    .in_1_i(in_1_i[15]), 
    .in_2_i(in_2_i[15]), 
    .in_3_i(in_3_i[15]), 
    .sel_i(sel_i), 
    .out_o(out[15])
    );

// Instantiate the module
DLY_1_16b inst_dout(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(out),	 
	.out_o(out_o)
    );
	
endmodule
