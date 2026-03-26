`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:10:16 09/11/2014 
// Design Name: 
// Module Name:    Mux_32I1O_1b_no_dly 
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
module Mux_32I1O_1b_no_dly(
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

	input  din_0_i;
	input  din_1_i;
	input  din_2_i;
	input  din_3_i;	
	input  din_4_i;
	input  din_5_i;
	input  din_6_i;
	input  din_7_i;	 
	input  din_8_i;
	input  din_9_i;
	input  din_10_i;
	input  din_11_i;	
	input  din_12_i;
	input  din_13_i;
	input  din_14_i;
	input  din_15_i;	 	 

	input  din_16_i;
	input  din_17_i;
	input  din_18_i;
	input  din_19_i;	
	input  din_20_i;
	input  din_21_i;
	input  din_22_i;
	input  din_23_i;	 
	input  din_24_i;
	input  din_25_i;
	input  din_26_i;
	input  din_27_i;	
	input  din_28_i;
	input  din_29_i;
	input  din_30_i;
	input  din_31_i;	

    input  [4:0]  sel_i;
	 
    output dout_o;

    wire   dout_0;
	wire   dout_1;

// Instantiate the module
Mux_16I1O_1b_no_dly inst_dout_0 (
	.din_0_i(din_0_i),
	.din_1_i(din_1_i),
	.din_2_i(din_2_i),
	.din_3_i(din_3_i),	
	.din_4_i(din_4_i),
	.din_5_i(din_5_i),
	.din_6_i(din_6_i),
	.din_7_i(din_7_i),	 
	.din_8_i(din_8_i),
	.din_9_i(din_9_i),
	.din_10_i(din_10_i),
	.din_11_i(din_11_i),	
	.din_12_i(din_12_i),
	.din_13_i(din_13_i),
	.din_14_i(din_14_i),
	.din_15_i(din_15_i),	 	 
    .sel_i(sel_i[3:0]),	 
    .dout_o(dout_0)
    );

// Instantiate the module
Mux_16I1O_1b_no_dly inst_dout_1 (
	.din_0_i(din_16_i),
	.din_1_i(din_17_i),
	.din_2_i(din_18_i),
	.din_3_i(din_19_i),	
	.din_4_i(din_20_i),
	.din_5_i(din_21_i),
	.din_6_i(din_22_i),
	.din_7_i(din_23_i),	 
	.din_8_i(din_24_i),
	.din_9_i(din_25_i),
	.din_10_i(din_26_i),
	.din_11_i(din_27_i),	
	.din_12_i(din_28_i),
	.din_13_i(din_29_i),
	.din_14_i(din_30_i),
	.din_15_i(din_31_i),	 	 
    .sel_i(sel_i[3:0]),	 
    .dout_o(dout_1)
    );

    assign dout_o = sel_i[4] ? dout_1 : dout_0;

endmodule
