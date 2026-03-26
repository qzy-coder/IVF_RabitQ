`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:11:04 12/04/2015 
// Design Name: 
// Module Name:    Mux_4I1O_32b_dly 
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
module Mux_4I1O_32b_dly(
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

    input  [31:0] in_0_i;
	input  [31:0] in_1_i;
	input  [31:0] in_2_i;
	input  [31:0] in_3_i;
	input  [1:0]  sel_i;
	 
	output [31:0] out_o;	 	

    wire   [31:0] out;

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
Mux_4I1O_1b_no_dly mux_16 (
    .in_0_i(in_0_i[16]), 
    .in_1_i(in_1_i[16]), 
    .in_2_i(in_2_i[16]), 
    .in_3_i(in_3_i[16]), 
    .sel_i(sel_i), 
    .out_o(out[16])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_17 (
    .in_0_i(in_0_i[17]), 
    .in_1_i(in_1_i[17]), 
    .in_2_i(in_2_i[17]), 
    .in_3_i(in_3_i[17]), 
    .sel_i(sel_i), 
    .out_o(out[17])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_18 (
    .in_0_i(in_0_i[18]), 
    .in_1_i(in_1_i[18]), 
    .in_2_i(in_2_i[18]), 
    .in_3_i(in_3_i[18]), 
    .sel_i(sel_i), 
    .out_o(out[18])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_19 (
    .in_0_i(in_0_i[19]), 
    .in_1_i(in_1_i[19]), 
    .in_2_i(in_2_i[19]), 
    .in_3_i(in_3_i[19]), 
    .sel_i(sel_i), 
    .out_o(out[19])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_20 (
    .in_0_i(in_0_i[20]), 
    .in_1_i(in_1_i[20]), 
    .in_2_i(in_2_i[20]), 
    .in_3_i(in_3_i[20]), 
    .sel_i(sel_i), 
    .out_o(out[20])
    );	 
// Instantiate the module
Mux_4I1O_1b_no_dly mux_21 (
    .in_0_i(in_0_i[21]), 
    .in_1_i(in_1_i[21]), 
    .in_2_i(in_2_i[21]), 
    .in_3_i(in_3_i[21]), 
    .sel_i(sel_i), 
    .out_o(out[21])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_22 (
    .in_0_i(in_0_i[22]), 
    .in_1_i(in_1_i[22]), 
    .in_2_i(in_2_i[22]), 
    .in_3_i(in_3_i[22]), 
    .sel_i(sel_i), 
    .out_o(out[22])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_23 (
    .in_0_i(in_0_i[23]), 
    .in_1_i(in_1_i[23]), 
    .in_2_i(in_2_i[23]), 
    .in_3_i(in_3_i[23]), 
    .sel_i(sel_i), 
    .out_o(out[23])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_24 (
    .in_0_i(in_0_i[24]), 
    .in_1_i(in_1_i[24]), 
    .in_2_i(in_2_i[24]), 
    .in_3_i(in_3_i[24]), 
    .sel_i(sel_i), 
    .out_o(out[24])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_25 (
    .in_0_i(in_0_i[25]), 
    .in_1_i(in_1_i[25]), 
    .in_2_i(in_2_i[25]), 
    .in_3_i(in_3_i[25]), 
    .sel_i(sel_i), 
    .out_o(out[25])
    );	 
// Instantiate the module
Mux_4I1O_1b_no_dly mux_26 (
    .in_0_i(in_0_i[26]), 
    .in_1_i(in_1_i[26]), 
    .in_2_i(in_2_i[26]), 
    .in_3_i(in_3_i[26]), 
    .sel_i(sel_i), 
    .out_o(out[26])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_27 (
    .in_0_i(in_0_i[27]), 
    .in_1_i(in_1_i[27]), 
    .in_2_i(in_2_i[27]), 
    .in_3_i(in_3_i[27]), 
    .sel_i(sel_i), 
    .out_o(out[27])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_28 (
    .in_0_i(in_0_i[28]), 
    .in_1_i(in_1_i[28]), 
    .in_2_i(in_2_i[28]), 
    .in_3_i(in_3_i[28]), 
    .sel_i(sel_i), 
    .out_o(out[28])
    );	
// Instantiate the module
Mux_4I1O_1b_no_dly mux_29 (
    .in_0_i(in_0_i[29]), 
    .in_1_i(in_1_i[29]), 
    .in_2_i(in_2_i[29]), 
    .in_3_i(in_3_i[29]), 
    .sel_i(sel_i), 
    .out_o(out[29])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_30 (
    .in_0_i(in_0_i[30]), 
    .in_1_i(in_1_i[30]), 
    .in_2_i(in_2_i[30]), 
    .in_3_i(in_3_i[30]), 
    .sel_i(sel_i), 
    .out_o(out[30])
    );	
// Instantiate the module
Mux_4I1O_1b_no_dly mux_31 (
    .in_0_i(in_0_i[31]), 
    .in_1_i(in_1_i[31]), 
    .in_2_i(in_2_i[31]), 
    .in_3_i(in_3_i[31]), 
    .sel_i(sel_i), 
    .out_o(out[31])
    );

// Instantiate the module
DLY_1_32b inst_dout(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(out),	 
	.out_o(out_o)
    );
	
endmodule
