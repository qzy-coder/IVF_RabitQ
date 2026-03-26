`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:11:04 12/04/2015 
// Design Name: 
// Module Name:    Mux_4I1O_64b_dly 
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
module Mux_4I1O_64b_dly(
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

    input  [63:0] in_0_i;
	input  [63:0] in_1_i;
	input  [63:0] in_2_i;
	input  [63:0] in_3_i;
	input  [1:0]  sel_i;
	 
	output [63:0] out_o;	 

    wire   [63:0] out;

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
Mux_4I1O_1b_no_dly mux_32 (
    .in_0_i(in_0_i[32]), 
    .in_1_i(in_1_i[32]), 
    .in_2_i(in_2_i[32]), 
    .in_3_i(in_3_i[32]), 
    .sel_i(sel_i), 
    .out_o(out[32])
    );

// Instantiate the module
Mux_4I1O_1b_no_dly mux_33 (
    .in_0_i(in_0_i[33]), 
    .in_1_i(in_1_i[33]), 
    .in_2_i(in_2_i[33]), 
    .in_3_i(in_3_i[33]), 
    .sel_i(sel_i), 
    .out_o(out[33])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_34 (
    .in_0_i(in_0_i[34]), 
    .in_1_i(in_1_i[34]), 
    .in_2_i(in_2_i[34]), 
    .in_3_i(in_3_i[34]), 
    .sel_i(sel_i), 
    .out_o(out[34])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_35 (
    .in_0_i(in_0_i[35]), 
    .in_1_i(in_1_i[35]), 
    .in_2_i(in_2_i[35]), 
    .in_3_i(in_3_i[35]),
    .sel_i(sel_i), 
    .out_o(out[35])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_36 (
    .in_0_i(in_0_i[36]), 
    .in_1_i(in_1_i[36]), 
    .in_2_i(in_2_i[36]), 
    .in_3_i(in_3_i[36]), 
    .sel_i(sel_i), 
    .out_o(out[36])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_37 (
    .in_0_i(in_0_i[37]), 
    .in_1_i(in_1_i[37]), 
    .in_2_i(in_2_i[37]), 
    .in_3_i(in_3_i[37]), 
    .sel_i(sel_i),
    .out_o(out[37])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_38 (
    .in_0_i(in_0_i[38]), 
    .in_1_i(in_1_i[38]), 
    .in_2_i(in_2_i[38]), 
    .in_3_i(in_3_i[38]), 
    .sel_i(sel_i), 
    .out_o(out[38])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_39 (
    .in_0_i(in_0_i[39]), 
    .in_1_i(in_1_i[39]), 
    .in_2_i(in_2_i[39]), 
    .in_3_i(in_3_i[39]), 
    .sel_i(sel_i), 
    .out_o(out[39])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_40 (
    .in_0_i(in_0_i[40]), 
    .in_1_i(in_1_i[40]), 
    .in_2_i(in_2_i[40]), 
    .in_3_i(in_3_i[40]), 
    .sel_i(sel_i), 
    .out_o(out[40])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_41 (
    .in_0_i(in_0_i[41]), 
    .in_1_i(in_1_i[41]), 
    .in_2_i(in_2_i[41]), 
    .in_3_i(in_3_i[41]), 
    .sel_i(sel_i), 
    .out_o(out[41])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_42 (
    .in_0_i(in_0_i[42]), 
    .in_1_i(in_1_i[42]), 
    .in_2_i(in_2_i[42]), 
    .in_3_i(in_3_i[42]), 
    .sel_i(sel_i), 
    .out_o(out[42])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_43 (
    .in_0_i(in_0_i[43]), 
    .in_1_i(in_1_i[43]), 
    .in_2_i(in_2_i[43]), 
    .in_3_i(in_3_i[43]), 
    .sel_i(sel_i), 
    .out_o(out[43])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_44 (
    .in_0_i(in_0_i[44]), 
    .in_1_i(in_1_i[44]), 
    .in_2_i(in_2_i[44]), 
    .in_3_i(in_3_i[44]), 
    .sel_i(sel_i), 
    .out_o(out[44])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_45 (
    .in_0_i(in_0_i[45]), 
    .in_1_i(in_1_i[45]), 
    .in_2_i(in_2_i[45]), 
    .in_3_i(in_3_i[45]), 
    .sel_i(sel_i), 
    .out_o(out[45])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_46 (
    .in_0_i(in_0_i[46]), 
    .in_1_i(in_1_i[46]), 
    .in_2_i(in_2_i[46]), 
    .in_3_i(in_3_i[46]), 
    .sel_i(sel_i), 
    .out_o(out[46])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_47 (
    .in_0_i(in_0_i[47]), 
    .in_1_i(in_1_i[47]), 
    .in_2_i(in_2_i[47]), 
    .in_3_i(in_3_i[47]), 
    .sel_i(sel_i), 
    .out_o(out[47])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_48 (
    .in_0_i(in_0_i[48]), 
    .in_1_i(in_1_i[48]), 
    .in_2_i(in_2_i[48]), 
    .in_3_i(in_3_i[48]), 
    .sel_i(sel_i), 
    .out_o(out[48])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_49 (
    .in_0_i(in_0_i[49]), 
    .in_1_i(in_1_i[49]), 
    .in_2_i(in_2_i[49]), 
    .in_3_i(in_3_i[49]), 
    .sel_i(sel_i), 
    .out_o(out[49])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_50 (
    .in_0_i(in_0_i[50]), 
    .in_1_i(in_1_i[50]), 
    .in_2_i(in_2_i[50]), 
    .in_3_i(in_3_i[50]), 
    .sel_i(sel_i), 
    .out_o(out[50])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_51 (
    .in_0_i(in_0_i[51]), 
    .in_1_i(in_1_i[51]), 
    .in_2_i(in_2_i[51]), 
    .in_3_i(in_3_i[51]), 
    .sel_i(sel_i), 
    .out_o(out[51])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_52 (
    .in_0_i(in_0_i[52]), 
    .in_1_i(in_1_i[52]), 
    .in_2_i(in_2_i[52]), 
    .in_3_i(in_3_i[52]), 
    .sel_i(sel_i), 
    .out_o(out[52])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_53 (
    .in_0_i(in_0_i[53]), 
    .in_1_i(in_1_i[53]), 
    .in_2_i(in_2_i[53]), 
    .in_3_i(in_3_i[53]), 
    .sel_i(sel_i), 
    .out_o(out[53])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_54 (
    .in_0_i(in_0_i[54]), 
    .in_1_i(in_1_i[54]), 
    .in_2_i(in_2_i[54]), 
    .in_3_i(in_3_i[54]), 
    .sel_i(sel_i), 
    .out_o(out[54])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_55 (
    .in_0_i(in_0_i[55]), 
    .in_1_i(in_1_i[55]), 
    .in_2_i(in_2_i[55]), 
    .in_3_i(in_3_i[55]), 
    .sel_i(sel_i), 
    .out_o(out[55])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_56 (
    .in_0_i(in_0_i[56]), 
    .in_1_i(in_1_i[56]), 
    .in_2_i(in_2_i[56]), 
    .in_3_i(in_3_i[56]), 
    .sel_i(sel_i), 
    .out_o(out[56])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_57 (
    .in_0_i(in_0_i[57]), 
    .in_1_i(in_1_i[57]),
    .in_2_i(in_2_i[57]), 
    .in_3_i(in_3_i[57]), 
    .sel_i(sel_i), 
    .out_o(out[57])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_58 (
    .in_0_i(in_0_i[58]), 
    .in_1_i(in_1_i[58]), 
    .in_2_i(in_2_i[58]), 
    .in_3_i(in_3_i[58]), 
    .sel_i(sel_i), 
    .out_o(out[58])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_59 (
    .in_0_i(in_0_i[59]), 
    .in_1_i(in_1_i[59]), 
    .in_2_i(in_2_i[59]), 
    .in_3_i(in_3_i[59]), 
    .sel_i(sel_i), 
    .out_o(out[59])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_60 (
    .in_0_i(in_0_i[60]), 
    .in_1_i(in_1_i[60]), 
    .in_2_i(in_2_i[60]), 
    .in_3_i(in_3_i[60]), 
    .sel_i(sel_i), 
    .out_o(out[60])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_61 (
    .in_0_i(in_0_i[61]), 
    .in_1_i(in_1_i[61]), 
    .in_2_i(in_2_i[61]), 
    .in_3_i(in_3_i[61]),
    .sel_i(sel_i), 
    .out_o(out[61])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_62 (
    .in_0_i(in_0_i[62]), 
    .in_1_i(in_1_i[62]), 
    .in_2_i(in_2_i[62]),
    .in_3_i(in_3_i[62]), 
    .sel_i(sel_i), 
    .out_o(out[62])
    );
// Instantiate the module
Mux_4I1O_1b_no_dly mux_63 (
    .in_0_i(in_0_i[63]), 
    .in_1_i(in_1_i[63]), 
    .in_2_i(in_2_i[63]), 
    .in_3_i(in_3_i[63]), 
    .sel_i(sel_i), 
    .out_o(out[63])
    );
// Instantiate the module
DLY_1_32b inst_dout0(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(out[31:0]),	 
	.out_o(out_o[31:0])
    );

// Instantiate the module
DLY_1_32b inst_dout1(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(out[63:32]),	 
	.out_o(out_o[63:32])
    );
	
endmodule
