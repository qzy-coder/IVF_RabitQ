`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:10:16 09/11/2014 
// Design Name: 
// Module Name:    Mux_32I1O_12b_no_dly 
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
module Mux_32I1O_12b_no_dly(
	din_0_i,
	din_1_i,
	din_2_i,
	din_3_i,	
	din_4_i,
	din_5_i,
	din_6_i,
	din_7_i,	 
	din_8_i,
	din_9_i,
	din_10_i,
	din_11_i,	
	din_12_i,
	din_13_i,
	din_14_i,
	din_15_i,
	
	din_16_i,
	din_17_i,
	din_18_i,
	din_19_i,	
	din_20_i,
	din_21_i,
	din_22_i,
	din_23_i,	 
	din_24_i,
	din_25_i,
	din_26_i,
	din_27_i,	
	din_28_i,
	din_29_i,
	din_30_i,
	din_31_i,	
	
    sel_i,
	 
    dout_o
    );

	input  [11:0] din_0_i;
	input  [11:0] din_1_i;
	input  [11:0] din_2_i;
	input  [11:0] din_3_i;	
	input  [11:0] din_4_i;
	input  [11:0] din_5_i;
	input  [11:0] din_6_i;
	input  [11:0] din_7_i;	 
	input  [11:0] din_8_i;
	input  [11:0] din_9_i;
	input  [11:0] din_10_i;
	input  [11:0] din_11_i;	
	input  [11:0] din_12_i;
	input  [11:0] din_13_i;
	input  [11:0] din_14_i;
	input  [11:0] din_15_i;	 	 

	input  [11:0] din_16_i;
	input  [11:0] din_17_i;
	input  [11:0] din_18_i;
	input  [11:0] din_19_i;	
	input  [11:0] din_20_i;
	input  [11:0] din_21_i;
	input  [11:0] din_22_i;
	input  [11:0] din_23_i;	 
	input  [11:0] din_24_i;
	input  [11:0] din_25_i;
	input  [11:0] din_26_i;
	input  [11:0] din_27_i;	
	input  [11:0] din_28_i;
	input  [11:0] din_29_i;
	input  [11:0] din_30_i;
	input  [11:0] din_31_i;	

    input  [4:0]  sel_i;
	 
    output [11:0]  dout_o;

// Instantiate the module
Mux_32I1O_3b_no_dly inst_dout_b2_to_b0 (
	.din_0_i(din_0_i[2:0]),
	.din_1_i(din_1_i[2:0]),
	.din_2_i(din_2_i[2:0]),
	.din_3_i(din_3_i[2:0]),	
	.din_4_i(din_4_i[2:0]),
	.din_5_i(din_5_i[2:0]),
	.din_6_i(din_6_i[2:0]),
	.din_7_i(din_7_i[2:0]),	 
	.din_8_i(din_8_i[2:0]),
	.din_9_i(din_9_i[2:0]),
	.din_10_i(din_10_i[2:0]),
	.din_11_i(din_11_i[2:0]),	
	.din_12_i(din_12_i[2:0]),
	.din_13_i(din_13_i[2:0]),
	.din_14_i(din_14_i[2:0]),
	.din_15_i(din_15_i[2:0]),	
	.din_16_i(din_16_i[2:0]),
	.din_17_i(din_17_i[2:0]),
	.din_18_i(din_18_i[2:0]),
	.din_19_i(din_19_i[2:0]),	
	.din_20_i(din_20_i[2:0]),
	.din_21_i(din_21_i[2:0]),
	.din_22_i(din_22_i[2:0]),
	.din_23_i(din_23_i[2:0]),	 
	.din_24_i(din_24_i[2:0]),
	.din_25_i(din_25_i[2:0]),
	.din_26_i(din_26_i[2:0]),
	.din_27_i(din_27_i[2:0]),	
	.din_28_i(din_28_i[2:0]),
	.din_29_i(din_29_i[2:0]),
	.din_30_i(din_30_i[2:0]),
	.din_31_i(din_31_i[2:0]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[2:0])
    );

// Instantiate the module
Mux_32I1O_3b_no_dly inst_dout_b5_to_b3 (
	.din_0_i(din_0_i[5:3]),
	.din_1_i(din_1_i[5:3]),
	.din_2_i(din_2_i[5:3]),
	.din_3_i(din_3_i[5:3]),	
	.din_4_i(din_4_i[5:3]),
	.din_5_i(din_5_i[5:3]),
	.din_6_i(din_6_i[5:3]),
	.din_7_i(din_7_i[5:3]),	 
	.din_8_i(din_8_i[5:3]),
	.din_9_i(din_9_i[5:3]),
	.din_10_i(din_10_i[5:3]),
	.din_11_i(din_11_i[5:3]),	
	.din_12_i(din_12_i[5:3]),
	.din_13_i(din_13_i[5:3]),
	.din_14_i(din_14_i[5:3]),
	.din_15_i(din_15_i[5:3]),	
	.din_16_i(din_16_i[5:3]),
	.din_17_i(din_17_i[5:3]),
	.din_18_i(din_18_i[5:3]),
	.din_19_i(din_19_i[5:3]),	
	.din_20_i(din_20_i[5:3]),
	.din_21_i(din_21_i[5:3]),
	.din_22_i(din_22_i[5:3]),
	.din_23_i(din_23_i[5:3]),	 
	.din_24_i(din_24_i[5:3]),
	.din_25_i(din_25_i[5:3]),
	.din_26_i(din_26_i[5:3]),
	.din_27_i(din_27_i[5:3]),	
	.din_28_i(din_28_i[5:3]),
	.din_29_i(din_29_i[5:3]),
	.din_30_i(din_30_i[5:3]),
	.din_31_i(din_31_i[5:3]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[5:3])
    );

// Instantiate the module
Mux_32I1O_3b_no_dly inst_dout_b8_to_b6 (
	.din_0_i(din_0_i[8:6]),
	.din_1_i(din_1_i[8:6]),
	.din_2_i(din_2_i[8:6]),
	.din_3_i(din_3_i[8:6]),	
	.din_4_i(din_4_i[8:6]),
	.din_5_i(din_5_i[8:6]),
	.din_6_i(din_6_i[8:6]),
	.din_7_i(din_7_i[8:6]),	 
	.din_8_i(din_8_i[8:6]),
	.din_9_i(din_9_i[8:6]),
	.din_10_i(din_10_i[8:6]),
	.din_11_i(din_11_i[8:6]),	
	.din_12_i(din_12_i[8:6]),
	.din_13_i(din_13_i[8:6]),
	.din_14_i(din_14_i[8:6]),
	.din_15_i(din_15_i[8:6]),	
	.din_16_i(din_16_i[8:6]),
	.din_17_i(din_17_i[8:6]),
	.din_18_i(din_18_i[8:6]),
	.din_19_i(din_19_i[8:6]),	
	.din_20_i(din_20_i[8:6]),
	.din_21_i(din_21_i[8:6]),
	.din_22_i(din_22_i[8:6]),
	.din_23_i(din_23_i[8:6]),	 
	.din_24_i(din_24_i[8:6]),
	.din_25_i(din_25_i[8:6]),
	.din_26_i(din_26_i[8:6]),
	.din_27_i(din_27_i[8:6]),	
	.din_28_i(din_28_i[8:6]),
	.din_29_i(din_29_i[8:6]),
	.din_30_i(din_30_i[8:6]),
	.din_31_i(din_31_i[8:6]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[8:6])
    );

// Instantiate the module
Mux_32I1O_3b_no_dly inst_dout_b11_to_b9 (
	.din_0_i(din_0_i[11:9]),
	.din_1_i(din_1_i[11:9]),
	.din_2_i(din_2_i[11:9]),
	.din_3_i(din_3_i[11:9]),	
	.din_4_i(din_4_i[11:9]),
	.din_5_i(din_5_i[11:9]),
	.din_6_i(din_6_i[11:9]),
	.din_7_i(din_7_i[11:9]),	 
	.din_8_i(din_8_i[11:9]),
	.din_9_i(din_9_i[11:9]),
	.din_10_i(din_10_i[11:9]),
	.din_11_i(din_11_i[11:9]),	
	.din_12_i(din_12_i[11:9]),
	.din_13_i(din_13_i[11:9]),
	.din_14_i(din_14_i[11:9]),
	.din_15_i(din_15_i[11:9]),	
	.din_16_i(din_16_i[11:9]),
	.din_17_i(din_17_i[11:9]),
	.din_18_i(din_18_i[11:9]),
	.din_19_i(din_19_i[11:9]),	
	.din_20_i(din_20_i[11:9]),
	.din_21_i(din_21_i[11:9]),
	.din_22_i(din_22_i[11:9]),
	.din_23_i(din_23_i[11:9]),	 
	.din_24_i(din_24_i[11:9]),
	.din_25_i(din_25_i[11:9]),
	.din_26_i(din_26_i[11:9]),
	.din_27_i(din_27_i[11:9]),	
	.din_28_i(din_28_i[11:9]),
	.din_29_i(din_29_i[11:9]),
	.din_30_i(din_30_i[11:9]),
	.din_31_i(din_31_i[11:9]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[11:9])
    );

endmodule
