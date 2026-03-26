`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:11:04 12/04/2015 
// Design Name: 
// Module Name:    Mux_4I1O_8b_no_dly 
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
module Mux_4I1O_8b_no_dly(
	in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	sel_i,
	 
	out_o	 
    );

    input  [7:0] in_0_i;
	input  [7:0] in_1_i;
	input  [7:0] in_2_i;
	input  [7:0] in_3_i;
	input  [1:0] sel_i;
	 
	output [7:0] out_o;	 	

    wire   [7:0] out;

    assign out_o = out;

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

endmodule
