`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:10:16 09/11/2014 
// Design Name: 
// Module Name:    Mux_32I1O_48b_dly 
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
module Mux_32I1O_48b_dly(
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

	input  [47:0] din_0_i;
	input  [47:0] din_1_i;
	input  [47:0] din_2_i;
	input  [47:0] din_3_i;	
	input  [47:0] din_4_i;
	input  [47:0] din_5_i;
	input  [47:0] din_6_i;
	input  [47:0] din_7_i;	 
	input  [47:0] din_8_i;
	input  [47:0] din_9_i;
	input  [47:0] din_10_i;
	input  [47:0] din_11_i;	
	input  [47:0] din_12_i;
	input  [47:0] din_13_i;
	input  [47:0] din_14_i;
	input  [47:0] din_15_i;	 	 

	input  [47:0] din_16_i;
	input  [47:0] din_17_i;
	input  [47:0] din_18_i;
	input  [47:0] din_19_i;	
	input  [47:0] din_20_i;
	input  [47:0] din_21_i;
	input  [47:0] din_22_i;
	input  [47:0] din_23_i;	 
	input  [47:0] din_24_i;
	input  [47:0] din_25_i;
	input  [47:0] din_26_i;
	input  [47:0] din_27_i;	
	input  [47:0] din_28_i;
	input  [47:0] din_29_i;
	input  [47:0] din_30_i;
	input  [47:0] din_31_i;	

    input  [4:0]  sel_i;
	 
    output [47:0] dout_o;

    wire   [47:0] dout;

// Instantiate the module
Mux_32I1O_12b_no_dly inst_dout_b11_to_b0 (
	.din_0_i(din_0_i[11:0]),
	.din_1_i(din_1_i[11:0]),
	.din_2_i(din_2_i[11:0]),
	.din_3_i(din_3_i[11:0]),	
	.din_4_i(din_4_i[11:0]),
	.din_5_i(din_5_i[11:0]),
	.din_6_i(din_6_i[11:0]),
	.din_7_i(din_7_i[11:0]),	 
	.din_8_i(din_8_i[11:0]),
	.din_9_i(din_9_i[11:0]),
	.din_10_i(din_10_i[11:0]),
	.din_11_i(din_11_i[11:0]),	
	.din_12_i(din_12_i[11:0]),
	.din_13_i(din_13_i[11:0]),
	.din_14_i(din_14_i[11:0]),
	.din_15_i(din_15_i[11:0]),	
	.din_16_i(din_16_i[11:0]),
	.din_17_i(din_17_i[11:0]),
	.din_18_i(din_18_i[11:0]),
	.din_19_i(din_19_i[11:0]),	
	.din_20_i(din_20_i[11:0]),
	.din_21_i(din_21_i[11:0]),
	.din_22_i(din_22_i[11:0]),
	.din_23_i(din_23_i[11:0]),	 
	.din_24_i(din_24_i[11:0]),
	.din_25_i(din_25_i[11:0]),
	.din_26_i(din_26_i[11:0]),
	.din_27_i(din_27_i[11:0]),	
	.din_28_i(din_28_i[11:0]),
	.din_29_i(din_29_i[11:0]),
	.din_30_i(din_30_i[11:0]),
	.din_31_i(din_31_i[11:0]),		
    .sel_i(sel_i),	 
    .dout_o(dout[11:0])
    );

// Instantiate the module
Mux_32I1O_12b_no_dly inst_dout_b23_to_b12 (
	.din_0_i(din_0_i[23:12]),
	.din_1_i(din_1_i[23:12]),
	.din_2_i(din_2_i[23:12]),
	.din_3_i(din_3_i[23:12]),	
	.din_4_i(din_4_i[23:12]),
	.din_5_i(din_5_i[23:12]),
	.din_6_i(din_6_i[23:12]),
	.din_7_i(din_7_i[23:12]),	 
	.din_8_i(din_8_i[23:12]),
	.din_9_i(din_9_i[23:12]),
	.din_10_i(din_10_i[23:12]),
	.din_11_i(din_11_i[23:12]),	
	.din_12_i(din_12_i[23:12]),
	.din_13_i(din_13_i[23:12]),
	.din_14_i(din_14_i[23:12]),
	.din_15_i(din_15_i[23:12]),	
	.din_16_i(din_16_i[23:12]),
	.din_17_i(din_17_i[23:12]),
	.din_18_i(din_18_i[23:12]),
	.din_19_i(din_19_i[23:12]),	
	.din_20_i(din_20_i[23:12]),
	.din_21_i(din_21_i[23:12]),
	.din_22_i(din_22_i[23:12]),
	.din_23_i(din_23_i[23:12]),	 
	.din_24_i(din_24_i[23:12]),
	.din_25_i(din_25_i[23:12]),
	.din_26_i(din_26_i[23:12]),
	.din_27_i(din_27_i[23:12]),	
	.din_28_i(din_28_i[23:12]),
	.din_29_i(din_29_i[23:12]),
	.din_30_i(din_30_i[23:12]),
	.din_31_i(din_31_i[23:12]),		
    .sel_i(sel_i),	 
    .dout_o(dout[23:12])
    );

// Instantiate the module
Mux_32I1O_12b_no_dly inst_dout_b35_to_b24 (
	.din_0_i(din_0_i[35:24]),
	.din_1_i(din_1_i[35:24]),
	.din_2_i(din_2_i[35:24]),
	.din_3_i(din_3_i[35:24]),	
	.din_4_i(din_4_i[35:24]),
	.din_5_i(din_5_i[35:24]),
	.din_6_i(din_6_i[35:24]),
	.din_7_i(din_7_i[35:24]),	 
	.din_8_i(din_8_i[35:24]),
	.din_9_i(din_9_i[35:24]),
	.din_10_i(din_10_i[35:24]),
	.din_11_i(din_11_i[35:24]),	
	.din_12_i(din_12_i[35:24]),
	.din_13_i(din_13_i[35:24]),
	.din_14_i(din_14_i[35:24]),
	.din_15_i(din_15_i[35:24]),	
	.din_16_i(din_16_i[35:24]),
	.din_17_i(din_17_i[35:24]),
	.din_18_i(din_18_i[35:24]),
	.din_19_i(din_19_i[35:24]),	
	.din_20_i(din_20_i[35:24]),
	.din_21_i(din_21_i[35:24]),
	.din_22_i(din_22_i[35:24]),
	.din_23_i(din_23_i[35:24]),	 
	.din_24_i(din_24_i[35:24]),
	.din_25_i(din_25_i[35:24]),
	.din_26_i(din_26_i[35:24]),
	.din_27_i(din_27_i[35:24]),	
	.din_28_i(din_28_i[35:24]),
	.din_29_i(din_29_i[35:24]),
	.din_30_i(din_30_i[35:24]),
	.din_31_i(din_31_i[35:24]),		
    .sel_i(sel_i),	 
    .dout_o(dout[35:24])
    );

// Instantiate the module
Mux_32I1O_12b_no_dly inst_dout_b47_to_b36 (
	.din_0_i(din_0_i[47:36]),
	.din_1_i(din_1_i[47:36]),
	.din_2_i(din_2_i[47:36]),
	.din_3_i(din_3_i[47:36]),	
	.din_4_i(din_4_i[47:36]),
	.din_5_i(din_5_i[47:36]),
	.din_6_i(din_6_i[47:36]),
	.din_7_i(din_7_i[47:36]),	 
	.din_8_i(din_8_i[47:36]),
	.din_9_i(din_9_i[47:36]),
	.din_10_i(din_10_i[47:36]),
	.din_11_i(din_11_i[47:36]),	
	.din_12_i(din_12_i[47:36]),
	.din_13_i(din_13_i[47:36]),
	.din_14_i(din_14_i[47:36]),
	.din_15_i(din_15_i[47:36]),	
	.din_16_i(din_16_i[47:36]),
	.din_17_i(din_17_i[47:36]),
	.din_18_i(din_18_i[47:36]),
	.din_19_i(din_19_i[47:36]),	
	.din_20_i(din_20_i[47:36]),
	.din_21_i(din_21_i[47:36]),
	.din_22_i(din_22_i[47:36]),
	.din_23_i(din_23_i[47:36]),	 
	.din_24_i(din_24_i[47:36]),
	.din_25_i(din_25_i[47:36]),
	.din_26_i(din_26_i[47:36]),
	.din_27_i(din_27_i[47:36]),	
	.din_28_i(din_28_i[47:36]),
	.din_29_i(din_29_i[47:36]),
	.din_30_i(din_30_i[47:36]),
	.din_31_i(din_31_i[47:36]),		
    .sel_i(sel_i),	 
    .dout_o(dout[47:36])
    );

// Instantiate the module
DLY_1_48b inst_dout(
    .clk_i(clk_i),
	.ce_i(ce_i),	 
	.in_i(dout),	 
	.out_o(dout_o)
    );

endmodule
