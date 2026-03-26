`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:10:16 09/11/2014 
// Design Name: 
// Module Name:    Mux_32I1O_32b_dly 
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
module Mux_32I1O_32b_dly(
    clk_i,
	ce_i,
	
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

    input  clk_i;
	input  ce_i;

	input  [31:0] din_0_i;
	input  [31:0] din_1_i;
	input  [31:0] din_2_i;
	input  [31:0] din_3_i;	
	input  [31:0] din_4_i;
	input  [31:0] din_5_i;
	input  [31:0] din_6_i;
	input  [31:0] din_7_i;	 
	input  [31:0] din_8_i;
	input  [31:0] din_9_i;
	input  [31:0] din_10_i;
	input  [31:0] din_11_i;	
	input  [31:0] din_12_i;
	input  [31:0] din_13_i;
	input  [31:0] din_14_i;
	input  [31:0] din_15_i;	 	 

	input  [31:0] din_16_i;
	input  [31:0] din_17_i;
	input  [31:0] din_18_i;
	input  [31:0] din_19_i;	
	input  [31:0] din_20_i;
	input  [31:0] din_21_i;
	input  [31:0] din_22_i;
	input  [31:0] din_23_i;	 
	input  [31:0] din_24_i;
	input  [31:0] din_25_i;
	input  [31:0] din_26_i;
	input  [31:0] din_27_i;	
	input  [31:0] din_28_i;
	input  [31:0] din_29_i;
	input  [31:0] din_30_i;
	input  [31:0] din_31_i;	

    input  [4:0]  sel_i;
	 
    output [31:0] dout_o;

    wire   [31:0] dout;

// Instantiate the module
Mux_32I1O_8b_no_dly inst_dout_b7_to_b0 (
	.din_0_i(din_0_i[7:0]),
	.din_1_i(din_1_i[7:0]),
	.din_2_i(din_2_i[7:0]),
	.din_3_i(din_3_i[7:0]),	
	.din_4_i(din_4_i[7:0]),
	.din_5_i(din_5_i[7:0]),
	.din_6_i(din_6_i[7:0]),
	.din_7_i(din_7_i[7:0]),	 
	.din_8_i(din_8_i[7:0]),
	.din_9_i(din_9_i[7:0]),
	.din_10_i(din_10_i[7:0]),
	.din_11_i(din_11_i[7:0]),	
	.din_12_i(din_12_i[7:0]),
	.din_13_i(din_13_i[7:0]),
	.din_14_i(din_14_i[7:0]),
	.din_15_i(din_15_i[7:0]),	
	.din_16_i(din_16_i[7:0]),
	.din_17_i(din_17_i[7:0]),
	.din_18_i(din_18_i[7:0]),
	.din_19_i(din_19_i[7:0]),	
	.din_20_i(din_20_i[7:0]),
	.din_21_i(din_21_i[7:0]),
	.din_22_i(din_22_i[7:0]),
	.din_23_i(din_23_i[7:0]),	 
	.din_24_i(din_24_i[7:0]),
	.din_25_i(din_25_i[7:0]),
	.din_26_i(din_26_i[7:0]),
	.din_27_i(din_27_i[7:0]),	
	.din_28_i(din_28_i[7:0]),
	.din_29_i(din_29_i[7:0]),
	.din_30_i(din_30_i[7:0]),
	.din_31_i(din_31_i[7:0]),		
    .sel_i(sel_i),	 
    .dout_o(dout[7:0])
    );

// Instantiate the module
Mux_32I1O_8b_no_dly inst_dout_b15_to_b8 (
	.din_0_i(din_0_i[15:8]),
	.din_1_i(din_1_i[15:8]),
	.din_2_i(din_2_i[15:8]),
	.din_3_i(din_3_i[15:8]),	
	.din_4_i(din_4_i[15:8]),
	.din_5_i(din_5_i[15:8]),
	.din_6_i(din_6_i[15:8]),
	.din_7_i(din_7_i[15:8]),	 
	.din_8_i(din_8_i[15:8]),
	.din_9_i(din_9_i[15:8]),
	.din_10_i(din_10_i[15:8]),
	.din_11_i(din_11_i[15:8]),	
	.din_12_i(din_12_i[15:8]),
	.din_13_i(din_13_i[15:8]),
	.din_14_i(din_14_i[15:8]),
	.din_15_i(din_15_i[15:8]),	
	.din_16_i(din_16_i[15:8]),
	.din_17_i(din_17_i[15:8]),
	.din_18_i(din_18_i[15:8]),
	.din_19_i(din_19_i[15:8]),	
	.din_20_i(din_20_i[15:8]),
	.din_21_i(din_21_i[15:8]),
	.din_22_i(din_22_i[15:8]),
	.din_23_i(din_23_i[15:8]),	 
	.din_24_i(din_24_i[15:8]),
	.din_25_i(din_25_i[15:8]),
	.din_26_i(din_26_i[15:8]),
	.din_27_i(din_27_i[15:8]),	
	.din_28_i(din_28_i[15:8]),
	.din_29_i(din_29_i[15:8]),
	.din_30_i(din_30_i[15:8]),
	.din_31_i(din_31_i[15:8]),		
    .sel_i(sel_i),	 
    .dout_o(dout[15:8])
    );

// Instantiate the module
Mux_32I1O_8b_no_dly inst_dout_b23_to_b16 (
	.din_0_i(din_0_i[23:16]),
	.din_1_i(din_1_i[23:16]),
	.din_2_i(din_2_i[23:16]),
	.din_3_i(din_3_i[23:16]),	
	.din_4_i(din_4_i[23:16]),
	.din_5_i(din_5_i[23:16]),
	.din_6_i(din_6_i[23:16]),
	.din_7_i(din_7_i[23:16]),	 
	.din_8_i(din_8_i[23:16]),
	.din_9_i(din_9_i[23:16]),
	.din_10_i(din_10_i[23:16]),
	.din_11_i(din_11_i[23:16]),	
	.din_12_i(din_12_i[23:16]),
	.din_13_i(din_13_i[23:16]),
	.din_14_i(din_14_i[23:16]),
	.din_15_i(din_15_i[23:16]),	
	.din_16_i(din_16_i[23:16]),
	.din_17_i(din_17_i[23:16]),
	.din_18_i(din_18_i[23:16]),
	.din_19_i(din_19_i[23:16]),	
	.din_20_i(din_20_i[23:16]),
	.din_21_i(din_21_i[23:16]),
	.din_22_i(din_22_i[23:16]),
	.din_23_i(din_23_i[23:16]),	 
	.din_24_i(din_24_i[23:16]),
	.din_25_i(din_25_i[23:16]),
	.din_26_i(din_26_i[23:16]),
	.din_27_i(din_27_i[23:16]),	
	.din_28_i(din_28_i[23:16]),
	.din_29_i(din_29_i[23:16]),
	.din_30_i(din_30_i[23:16]),
	.din_31_i(din_31_i[23:16]),		
    .sel_i(sel_i),	 
    .dout_o(dout[23:16])
    );

// Instantiate the module
Mux_32I1O_8b_no_dly inst_dout_b31_to_b24 (
	.din_0_i(din_0_i[31:24]),
	.din_1_i(din_1_i[31:24]),
	.din_2_i(din_2_i[31:24]),
	.din_3_i(din_3_i[31:24]),	
	.din_4_i(din_4_i[31:24]),
	.din_5_i(din_5_i[31:24]),
	.din_6_i(din_6_i[31:24]),
	.din_7_i(din_7_i[31:24]),	 
	.din_8_i(din_8_i[31:24]),
	.din_9_i(din_9_i[31:24]),
	.din_10_i(din_10_i[31:24]),
	.din_11_i(din_11_i[31:24]),	
	.din_12_i(din_12_i[31:24]),
	.din_13_i(din_13_i[31:24]),
	.din_14_i(din_14_i[31:24]),
	.din_15_i(din_15_i[31:24]),	
	.din_16_i(din_16_i[31:24]),
	.din_17_i(din_17_i[31:24]),
	.din_18_i(din_18_i[31:24]),
	.din_19_i(din_19_i[31:24]),	
	.din_20_i(din_20_i[31:24]),
	.din_21_i(din_21_i[31:24]),
	.din_22_i(din_22_i[31:24]),
	.din_23_i(din_23_i[31:24]),	 
	.din_24_i(din_24_i[31:24]),
	.din_25_i(din_25_i[31:24]),
	.din_26_i(din_26_i[31:24]),
	.din_27_i(din_27_i[31:24]),	
	.din_28_i(din_28_i[31:24]),
	.din_29_i(din_29_i[31:24]),
	.din_30_i(din_30_i[31:24]),
	.din_31_i(din_31_i[31:24]),		
    .sel_i(sel_i),	 
    .dout_o(dout[31:24])
    );

// Instantiate the module
DLY_1_32b inst_dout(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(dout),	 
	.out_o(dout_o)
    );

endmodule
