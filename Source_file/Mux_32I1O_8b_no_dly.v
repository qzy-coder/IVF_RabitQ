`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:10:16 09/11/2014 
// Design Name: 
// Module Name:    Mux_32I1O_8b_no_dly 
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
module Mux_32I1O_8b_no_dly(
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

	input  [7:0] din_0_i;
	input  [7:0] din_1_i;
	input  [7:0] din_2_i;
	input  [7:0] din_3_i;	
	input  [7:0] din_4_i;
	input  [7:0] din_5_i;
	input  [7:0] din_6_i;
	input  [7:0] din_7_i;	 
	input  [7:0] din_8_i;
	input  [7:0] din_9_i;
	input  [7:0] din_10_i;
	input  [7:0] din_11_i;	
	input  [7:0] din_12_i;
	input  [7:0] din_13_i;
	input  [7:0] din_14_i;
	input  [7:0] din_15_i;	 	 

	input  [7:0] din_16_i;
	input  [7:0] din_17_i;
	input  [7:0] din_18_i;
	input  [7:0] din_19_i;	
	input  [7:0] din_20_i;
	input  [7:0] din_21_i;
	input  [7:0] din_22_i;
	input  [7:0] din_23_i;	 
	input  [7:0] din_24_i;
	input  [7:0] din_25_i;
	input  [7:0] din_26_i;
	input  [7:0] din_27_i;	
	input  [7:0] din_28_i;
	input  [7:0] din_29_i;
	input  [7:0] din_30_i;
	input  [7:0] din_31_i;	

    input  [4:0]  sel_i;
	 
    output [7:0]  dout_o;

// Instantiate the module
Mux_32I1O_2b_no_dly inst_dout_b1_to_b0 (
	.din_0_i(din_0_i[1:0]),
	.din_1_i(din_1_i[1:0]),
	.din_2_i(din_2_i[1:0]),
	.din_3_i(din_3_i[1:0]),	
	.din_4_i(din_4_i[1:0]),
	.din_5_i(din_5_i[1:0]),
	.din_6_i(din_6_i[1:0]),
	.din_7_i(din_7_i[1:0]),	 
	.din_8_i(din_8_i[1:0]),
	.din_9_i(din_9_i[1:0]),
	.din_10_i(din_10_i[1:0]),
	.din_11_i(din_11_i[1:0]),	
	.din_12_i(din_12_i[1:0]),
	.din_13_i(din_13_i[1:0]),
	.din_14_i(din_14_i[1:0]),
	.din_15_i(din_15_i[1:0]),	
	.din_16_i(din_16_i[1:0]),
	.din_17_i(din_17_i[1:0]),
	.din_18_i(din_18_i[1:0]),
	.din_19_i(din_19_i[1:0]),	
	.din_20_i(din_20_i[1:0]),
	.din_21_i(din_21_i[1:0]),
	.din_22_i(din_22_i[1:0]),
	.din_23_i(din_23_i[1:0]),	 
	.din_24_i(din_24_i[1:0]),
	.din_25_i(din_25_i[1:0]),
	.din_26_i(din_26_i[1:0]),
	.din_27_i(din_27_i[1:0]),	
	.din_28_i(din_28_i[1:0]),
	.din_29_i(din_29_i[1:0]),
	.din_30_i(din_30_i[1:0]),
	.din_31_i(din_31_i[1:0]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[1:0])
    );

// Instantiate the module
Mux_32I1O_2b_no_dly inst_dout_b3_to_b2 (
	.din_0_i(din_0_i[3:2]),
	.din_1_i(din_1_i[3:2]),
	.din_2_i(din_2_i[3:2]),
	.din_3_i(din_3_i[3:2]),	
	.din_4_i(din_4_i[3:2]),
	.din_5_i(din_5_i[3:2]),
	.din_6_i(din_6_i[3:2]),
	.din_7_i(din_7_i[3:2]),	 
	.din_8_i(din_8_i[3:2]),
	.din_9_i(din_9_i[3:2]),
	.din_10_i(din_10_i[3:2]),
	.din_11_i(din_11_i[3:2]),	
	.din_12_i(din_12_i[3:2]),
	.din_13_i(din_13_i[3:2]),
	.din_14_i(din_14_i[3:2]),
	.din_15_i(din_15_i[3:2]),	
	.din_16_i(din_16_i[3:2]),
	.din_17_i(din_17_i[3:2]),
	.din_18_i(din_18_i[3:2]),
	.din_19_i(din_19_i[3:2]),	
	.din_20_i(din_20_i[3:2]),
	.din_21_i(din_21_i[3:2]),
	.din_22_i(din_22_i[3:2]),
	.din_23_i(din_23_i[3:2]),	 
	.din_24_i(din_24_i[3:2]),
	.din_25_i(din_25_i[3:2]),
	.din_26_i(din_26_i[3:2]),
	.din_27_i(din_27_i[3:2]),	
	.din_28_i(din_28_i[3:2]),
	.din_29_i(din_29_i[3:2]),
	.din_30_i(din_30_i[3:2]),
	.din_31_i(din_31_i[3:2]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[3:2])
    );

// Instantiate the module
Mux_32I1O_2b_no_dly inst_dout_b5_to_b4 (
	.din_0_i(din_0_i[5:4]),
	.din_1_i(din_1_i[5:4]),
	.din_2_i(din_2_i[5:4]),
	.din_3_i(din_3_i[5:4]),	
	.din_4_i(din_4_i[5:4]),
	.din_5_i(din_5_i[5:4]),
	.din_6_i(din_6_i[5:4]),
	.din_7_i(din_7_i[5:4]),	 
	.din_8_i(din_8_i[5:4]),
	.din_9_i(din_9_i[5:4]),
	.din_10_i(din_10_i[5:4]),
	.din_11_i(din_11_i[5:4]),	
	.din_12_i(din_12_i[5:4]),
	.din_13_i(din_13_i[5:4]),
	.din_14_i(din_14_i[5:4]),
	.din_15_i(din_15_i[5:4]),	
	.din_16_i(din_16_i[5:4]),
	.din_17_i(din_17_i[5:4]),
	.din_18_i(din_18_i[5:4]),
	.din_19_i(din_19_i[5:4]),	
	.din_20_i(din_20_i[5:4]),
	.din_21_i(din_21_i[5:4]),
	.din_22_i(din_22_i[5:4]),
	.din_23_i(din_23_i[5:4]),	 
	.din_24_i(din_24_i[5:4]),
	.din_25_i(din_25_i[5:4]),
	.din_26_i(din_26_i[5:4]),
	.din_27_i(din_27_i[5:4]),	
	.din_28_i(din_28_i[5:4]),
	.din_29_i(din_29_i[5:4]),
	.din_30_i(din_30_i[5:4]),
	.din_31_i(din_31_i[5:4]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[5:4])
    );

// Instantiate the module
Mux_32I1O_2b_no_dly inst_dout_b7_to_b6 (
	.din_0_i(din_0_i[7:6]),
	.din_1_i(din_1_i[7:6]),
	.din_2_i(din_2_i[7:6]),
	.din_3_i(din_3_i[7:6]),	
	.din_4_i(din_4_i[7:6]),
	.din_5_i(din_5_i[7:6]),
	.din_6_i(din_6_i[7:6]),
	.din_7_i(din_7_i[7:6]),	 
	.din_8_i(din_8_i[7:6]),
	.din_9_i(din_9_i[7:6]),
	.din_10_i(din_10_i[7:6]),
	.din_11_i(din_11_i[7:6]),	
	.din_12_i(din_12_i[7:6]),
	.din_13_i(din_13_i[7:6]),
	.din_14_i(din_14_i[7:6]),
	.din_15_i(din_15_i[7:6]),	
	.din_16_i(din_16_i[7:6]),
	.din_17_i(din_17_i[7:6]),
	.din_18_i(din_18_i[7:6]),
	.din_19_i(din_19_i[7:6]),	
	.din_20_i(din_20_i[7:6]),
	.din_21_i(din_21_i[7:6]),
	.din_22_i(din_22_i[7:6]),
	.din_23_i(din_23_i[7:6]),	 
	.din_24_i(din_24_i[7:6]),
	.din_25_i(din_25_i[7:6]),
	.din_26_i(din_26_i[7:6]),
	.din_27_i(din_27_i[7:6]),	
	.din_28_i(din_28_i[7:6]),
	.din_29_i(din_29_i[7:6]),
	.din_30_i(din_30_i[7:6]),
	.din_31_i(din_31_i[7:6]),		
    .sel_i(sel_i),	 
    .dout_o(dout_o[7:6])
    );

endmodule
