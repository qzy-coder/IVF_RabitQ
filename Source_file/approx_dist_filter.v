`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/07 23:36:19
// Design Name: 
// Module Name: approx_dist_filter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module approx_dist_filter(
    clk_i,
	ce_i,
	
	in_vld_i,
	
	in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	in_4_i,
	in_5_i,
	in_6_i,
	in_7_i,
	in_8_i,
	in_9_i,
	in_10_i,
	in_11_i,
	in_12_i,
	in_13_i,
	in_14_i,
	in_15_i,
	in_16_i,
	in_17_i,
	in_18_i,
	in_19_i,
	in_20_i,
	in_21_i,
	in_22_i,
	in_23_i,
	in_24_i,
	in_25_i,
	in_26_i,
	in_27_i,
	in_28_i,
	in_29_i,
	in_30_i,
	in_31_i,
	in_32_i,
	in_33_i,
	in_34_i,
	in_35_i,
	in_36_i,
	in_37_i,
	in_38_i,
	in_39_i,
	in_40_i,
	in_41_i,
	in_42_i,
	in_43_i,
	in_44_i,
	in_45_i,
	in_46_i,
	in_47_i,
	in_48_i,
	in_49_i,
	in_50_i,
	in_51_i,
	in_52_i,
	in_53_i,
	in_54_i,
	in_55_i,
	in_56_i,
	in_57_i,
	in_58_i,
	in_59_i,
	in_60_i,
	in_61_i,
	in_62_i,
	in_63_i,

    // ID + FACTOR + SHORT_CODE_DOT_PROD + COEF
	
	in_0_info_i,
	in_1_info_i,
	in_2_info_i,
	in_3_info_i,
	in_4_info_i,
	in_5_info_i,
	in_6_info_i,
	in_7_info_i,
	in_8_info_i,
	in_9_info_i,
	in_10_info_i,
	in_11_info_i,
	in_12_info_i,
	in_13_info_i,
	in_14_info_i,
	in_15_info_i,
	in_16_info_i,
	in_17_info_i,
	in_18_info_i,
	in_19_info_i,
	in_20_info_i,
	in_21_info_i,
	in_22_info_i,
	in_23_info_i,
	in_24_info_i,
	in_25_info_i,
	in_26_info_i,
	in_27_info_i,
	in_28_info_i,
	in_29_info_i,
	in_30_info_i,
	in_31_info_i,
	in_32_info_i,
	in_33_info_i,
	in_34_info_i,
	in_35_info_i,
	in_36_info_i,
	in_37_info_i,
	in_38_info_i,
	in_39_info_i,
	in_40_info_i,
	in_41_info_i,
	in_42_info_i,
	in_43_info_i,
	in_44_info_i,
	in_45_info_i,
	in_46_info_i,
	in_47_info_i,
	in_48_info_i,
	in_49_info_i,
	in_50_info_i,
	in_51_info_i,
	in_52_info_i,
	in_53_info_i,
	in_54_info_i,
	in_55_info_i,
	in_56_info_i,
	in_57_info_i,
	in_58_info_i,
	in_59_info_i,
	in_60_info_i,
	in_61_info_i,
	in_62_info_i,
	in_63_info_i,
	
	top_10_in_i,

    out_vld_o,

	out_0_info_o,
	out_1_info_o,
	out_2_info_o,
	out_3_info_o,
	out_4_info_o,
	out_5_info_o,
	out_6_info_o,
	out_7_info_o,
	out_8_info_o,
	out_9_info_o,
	out_10_info_o,
	out_11_info_o,
	out_12_info_o,
	out_13_info_o,
	out_14_info_o,
	out_15_info_o,
	out_16_info_o,
	out_17_info_o,
	out_18_info_o,
	out_19_info_o,
	out_20_info_o,
	out_21_info_o,
	out_22_info_o,
	out_23_info_o,
	out_24_info_o,
	out_25_info_o,
	out_26_info_o,
	out_27_info_o,
	out_28_info_o,
	out_29_info_o,
	out_30_info_o,
	out_31_info_o,
	out_32_info_o,
	out_33_info_o,
	out_34_info_o,
	out_35_info_o,
	out_36_info_o,
	out_37_info_o,
	out_38_info_o,
	out_39_info_o,
	out_40_info_o,
	out_41_info_o,
	out_42_info_o,
	out_43_info_o,
	out_44_info_o,
	out_45_info_o,
	out_46_info_o,
	out_47_info_o,
	out_48_info_o,
	out_49_info_o,
	out_50_info_o,
	out_51_info_o,
	out_52_info_o,
	out_53_info_o,
	out_54_info_o,
	out_55_info_o,
	out_56_info_o,
	out_57_info_o,
	out_58_info_o,
	out_59_info_o,
	out_60_info_o,
	out_61_info_o,
	out_62_info_o,
	out_63_info_o	
    );
	
    input  clk_i;
	input  ce_i;
	
	input  in_vld_i;
	
	input  [31:0] in_0_i;
	input  [31:0] in_1_i;
	input  [31:0] in_2_i;
	input  [31:0] in_3_i;
	input  [31:0] in_4_i;
	input  [31:0] in_5_i;
	input  [31:0] in_6_i;
	input  [31:0] in_7_i;
	input  [31:0] in_8_i;
	input  [31:0] in_9_i;
	input  [31:0] in_10_i;
	input  [31:0] in_11_i;
	input  [31:0] in_12_i;
	input  [31:0] in_13_i;
	input  [31:0] in_14_i;
	input  [31:0] in_15_i;
	input  [31:0] in_16_i;
	input  [31:0] in_17_i;
	input  [31:0] in_18_i;
	input  [31:0] in_19_i;
	input  [31:0] in_20_i;
	input  [31:0] in_21_i;
	input  [31:0] in_22_i;
	input  [31:0] in_23_i;
	input  [31:0] in_24_i;
	input  [31:0] in_25_i;
	input  [31:0] in_26_i;
	input  [31:0] in_27_i;
	input  [31:0] in_28_i;
	input  [31:0] in_29_i;
	input  [31:0] in_30_i;
	input  [31:0] in_31_i;
	input  [31:0] in_32_i;
	input  [31:0] in_33_i;
	input  [31:0] in_34_i;
	input  [31:0] in_35_i;
	input  [31:0] in_36_i;
	input  [31:0] in_37_i;
	input  [31:0] in_38_i;
	input  [31:0] in_39_i;
	input  [31:0] in_40_i;
	input  [31:0] in_41_i;
	input  [31:0] in_42_i;
	input  [31:0] in_43_i;
	input  [31:0] in_44_i;
	input  [31:0] in_45_i;
	input  [31:0] in_46_i;
	input  [31:0] in_47_i;
	input  [31:0] in_48_i;
	input  [31:0] in_49_i;
	input  [31:0] in_50_i;
	input  [31:0] in_51_i;
	input  [31:0] in_52_i;
	input  [31:0] in_53_i;
	input  [31:0] in_54_i;
	input  [31:0] in_55_i;
	input  [31:0] in_56_i;
	input  [31:0] in_57_i;
	input  [31:0] in_58_i;
	input  [31:0] in_59_i;
	input  [31:0] in_60_i;
	input  [31:0] in_61_i;
	input  [31:0] in_62_i;
	input  [31:0] in_63_i;

	input  [223:0] in_0_info_i;
	input  [223:0] in_1_info_i;
	input  [223:0] in_2_info_i;
	input  [223:0] in_3_info_i;
	input  [223:0] in_4_info_i;
	input  [223:0] in_5_info_i;
	input  [223:0] in_6_info_i;
	input  [223:0] in_7_info_i;
	input  [223:0] in_8_info_i;
	input  [223:0] in_9_info_i;
	input  [223:0] in_10_info_i;
	input  [223:0] in_11_info_i;
	input  [223:0] in_12_info_i;
	input  [223:0] in_13_info_i;
	input  [223:0] in_14_info_i;
	input  [223:0] in_15_info_i;
	input  [223:0] in_16_info_i;
	input  [223:0] in_17_info_i;
	input  [223:0] in_18_info_i;
	input  [223:0] in_19_info_i;
	input  [223:0] in_20_info_i;
	input  [223:0] in_21_info_i;
	input  [223:0] in_22_info_i;
	input  [223:0] in_23_info_i;
	input  [223:0] in_24_info_i;
	input  [223:0] in_25_info_i;
	input  [223:0] in_26_info_i;
	input  [223:0] in_27_info_i;
	input  [223:0] in_28_info_i;
	input  [223:0] in_29_info_i;
	input  [223:0] in_30_info_i;
	input  [223:0] in_31_info_i;
	input  [223:0] in_32_info_i;
	input  [223:0] in_33_info_i;
	input  [223:0] in_34_info_i;
	input  [223:0] in_35_info_i;
	input  [223:0] in_36_info_i;
	input  [223:0] in_37_info_i;
	input  [223:0] in_38_info_i;
	input  [223:0] in_39_info_i;
	input  [223:0] in_40_info_i;
	input  [223:0] in_41_info_i;
	input  [223:0] in_42_info_i;
	input  [223:0] in_43_info_i;
	input  [223:0] in_44_info_i;
	input  [223:0] in_45_info_i;
	input  [223:0] in_46_info_i;
	input  [223:0] in_47_info_i;
	input  [223:0] in_48_info_i;
	input  [223:0] in_49_info_i;
	input  [223:0] in_50_info_i;
	input  [223:0] in_51_info_i;
	input  [223:0] in_52_info_i;
	input  [223:0] in_53_info_i;
	input  [223:0] in_54_info_i;
	input  [223:0] in_55_info_i;
	input  [223:0] in_56_info_i;
	input  [223:0] in_57_info_i;
	input  [223:0] in_58_info_i;
	input  [223:0] in_59_info_i;
	input  [223:0] in_60_info_i;
	input  [223:0] in_61_info_i;
	input  [223:0] in_62_info_i;
	input  [223:0] in_63_info_i;
	
	input  [31:0] top_10_in_i;

    output [63:0] out_vld_o;

	output [223:0] out_0_info_o;
	output [223:0] out_1_info_o;
	output [223:0] out_2_info_o;
	output [223:0] out_3_info_o;
	output [223:0] out_4_info_o;
	output [223:0] out_5_info_o;
	output [223:0] out_6_info_o;
	output [223:0] out_7_info_o;
	output [223:0] out_8_info_o;
	output [223:0] out_9_info_o;
	output [223:0] out_10_info_o;
	output [223:0] out_11_info_o;
	output [223:0] out_12_info_o;
	output [223:0] out_13_info_o;
	output [223:0] out_14_info_o;
	output [223:0] out_15_info_o;
	output [223:0] out_16_info_o;
	output [223:0] out_17_info_o;
	output [223:0] out_18_info_o;
	output [223:0] out_19_info_o;
	output [223:0] out_20_info_o;
	output [223:0] out_21_info_o;
	output [223:0] out_22_info_o;
	output [223:0] out_23_info_o;
	output [223:0] out_24_info_o;
	output [223:0] out_25_info_o;
	output [223:0] out_26_info_o;
	output [223:0] out_27_info_o;
	output [223:0] out_28_info_o;
	output [223:0] out_29_info_o;
	output [223:0] out_30_info_o;
	output [223:0] out_31_info_o;
	output [223:0] out_32_info_o;
	output [223:0] out_33_info_o;
	output [223:0] out_34_info_o;
	output [223:0] out_35_info_o;
	output [223:0] out_36_info_o;
	output [223:0] out_37_info_o;
	output [223:0] out_38_info_o;
	output [223:0] out_39_info_o;
	output [223:0] out_40_info_o;
	output [223:0] out_41_info_o;
	output [223:0] out_42_info_o;
	output [223:0] out_43_info_o;
	output [223:0] out_44_info_o;
	output [223:0] out_45_info_o;
	output [223:0] out_46_info_o;
	output [223:0] out_47_info_o;
	output [223:0] out_48_info_o;
	output [223:0] out_49_info_o;
	output [223:0] out_50_info_o;
	output [223:0] out_51_info_o;
	output [223:0] out_52_info_o;
	output [223:0] out_53_info_o;
	output [223:0] out_54_info_o;
	output [223:0] out_55_info_o;
	output [223:0] out_56_info_o;
	output [223:0] out_57_info_o;
	output [223:0] out_58_info_o;
	output [223:0] out_59_info_o;
	output [223:0] out_60_info_o;
	output [223:0] out_61_info_o;
	output [223:0] out_62_info_o;
	output [223:0] out_63_info_o;	

    wire   [7:0]  Cmp_0_res;
    wire   [7:0]  Cmp_1_res;
    wire   [7:0]  Cmp_2_res;
    wire   [7:0]  Cmp_3_res;
    wire   [7:0]  Cmp_4_res;
    wire   [7:0]  Cmp_5_res;
    wire   [7:0]  Cmp_6_res;
    wire   [7:0]  Cmp_7_res;
    wire   [7:0]  Cmp_8_res;
    wire   [7:0]  Cmp_9_res;
    wire   [7:0]  Cmp_10_res;
    wire   [7:0]  Cmp_11_res;
    wire   [7:0]  Cmp_12_res;
    wire   [7:0]  Cmp_13_res;
    wire   [7:0]  Cmp_14_res;
    wire   [7:0]  Cmp_15_res;
    wire   [7:0]  Cmp_16_res;
    wire   [7:0]  Cmp_17_res;
    wire   [7:0]  Cmp_18_res;
    wire   [7:0]  Cmp_19_res;
    wire   [7:0]  Cmp_20_res;
    wire   [7:0]  Cmp_21_res;
    wire   [7:0]  Cmp_22_res;
    wire   [7:0]  Cmp_23_res;
    wire   [7:0]  Cmp_24_res;
    wire   [7:0]  Cmp_25_res;
    wire   [7:0]  Cmp_26_res;
    wire   [7:0]  Cmp_27_res;
    wire   [7:0]  Cmp_28_res;
    wire   [7:0]  Cmp_29_res;
    wire   [7:0]  Cmp_30_res;
    wire   [7:0]  Cmp_31_res;
    wire   [7:0]  Cmp_32_res;
    wire   [7:0]  Cmp_33_res;
    wire   [7:0]  Cmp_34_res;
    wire   [7:0]  Cmp_35_res;
    wire   [7:0]  Cmp_36_res;
    wire   [7:0]  Cmp_37_res;
    wire   [7:0]  Cmp_38_res;
    wire   [7:0]  Cmp_39_res;
    wire   [7:0]  Cmp_40_res;
    wire   [7:0]  Cmp_41_res;
    wire   [7:0]  Cmp_42_res;
    wire   [7:0]  Cmp_43_res;
    wire   [7:0]  Cmp_44_res;
    wire   [7:0]  Cmp_45_res;
    wire   [7:0]  Cmp_46_res;
    wire   [7:0]  Cmp_47_res;
    wire   [7:0]  Cmp_48_res;
    wire   [7:0]  Cmp_49_res;
    wire   [7:0]  Cmp_50_res;
    wire   [7:0]  Cmp_51_res;
    wire   [7:0]  Cmp_52_res;
    wire   [7:0]  Cmp_53_res;
    wire   [7:0]  Cmp_54_res;
    wire   [7:0]  Cmp_55_res;
    wire   [7:0]  Cmp_56_res;
    wire   [7:0]  Cmp_57_res;
    wire   [7:0]  Cmp_58_res;
    wire   [7:0]  Cmp_59_res;
    wire   [7:0]  Cmp_60_res;
    wire   [7:0]  Cmp_61_res;
    wire   [7:0]  Cmp_62_res;
    wire   [7:0]  Cmp_63_res;

    wire   in_vld_dly_3;

DLY_3_1b inst_in_vld_dly_3 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_vld_i),
	.out_o(in_vld_dly_3)
    );

    // Latency = 3
	
Floating_Cmp inst_Floating_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_0_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_1_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_2_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_3_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_4_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_4_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_5_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_5_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_6_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_6_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_7_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_7_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_8_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_8_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_9_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_9_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_10_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_10_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_11_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_11_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_12_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_12_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_13_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_13_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_14_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_14_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_15_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_15_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_16_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_16_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_17_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_17_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_18_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_18_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_19_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_19_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_20_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_20_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_21_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_21_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_22_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_22_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_23_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_23_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_24_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_24_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_25_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_25_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_26_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_26_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_27_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_27_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_28_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_28_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_29_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_29_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_30_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_30_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_31_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_31_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_32_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_32_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_33_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_33_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_34_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_34_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_35_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_35_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_36_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_36_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_37_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_37_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_38_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_38_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_39_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_39_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_40_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_40_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_41_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_41_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_42_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_42_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_43_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_43_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_44_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_44_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_45_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_45_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_46_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_46_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_47_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_47_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_48_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_48_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_49_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_49_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_50_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_50_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_51_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_51_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_52_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_52_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_53_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_53_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_54_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_54_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_55_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_55_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_56_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_56_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_57_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_57_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_58_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_58_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_59_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_59_res)    // output wire [7 : 0] m_axis_result_tdata
    );	
Floating_Cmp inst_Floating_Cmp_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_60_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_60_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_61_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_61_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_62_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_62_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(in_63_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(top_10_in_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_63_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_1_64b inst_out_vld (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i({64{in_vld_dly_3}} & {Cmp_63_res[0],Cmp_62_res[0],Cmp_61_res[0],Cmp_60_res[0],Cmp_59_res[0],Cmp_58_res[0],Cmp_57_res[0],Cmp_56_res[0],
	                            Cmp_55_res[0],Cmp_54_res[0],Cmp_53_res[0],Cmp_52_res[0],Cmp_51_res[0],Cmp_50_res[0],Cmp_49_res[0],Cmp_48_res[0],
						        Cmp_47_res[0],Cmp_46_res[0],Cmp_45_res[0],Cmp_44_res[0],Cmp_43_res[0],Cmp_42_res[0],Cmp_41_res[0],Cmp_40_res[0],
						        Cmp_39_res[0],Cmp_38_res[0],Cmp_37_res[0],Cmp_36_res[0],Cmp_35_res[0],Cmp_34_res[0],Cmp_33_res[0],Cmp_32_res[0],
						        Cmp_31_res[0],Cmp_30_res[0],Cmp_29_res[0],Cmp_28_res[0],Cmp_27_res[0],Cmp_26_res[0],Cmp_25_res[0],Cmp_24_res[0],
						        Cmp_23_res[0],Cmp_22_res[0],Cmp_21_res[0],Cmp_20_res[0],Cmp_19_res[0],Cmp_18_res[0],Cmp_17_res[0],Cmp_16_res[0],
						        Cmp_15_res[0],Cmp_14_res[0],Cmp_13_res[0],Cmp_12_res[0],Cmp_11_res[0],Cmp_10_res[0],Cmp_9_res[0], Cmp_8_res[0],
						        Cmp_7_res[0], Cmp_6_res[0], Cmp_5_res[0], Cmp_4_res[0], Cmp_3_res[0], Cmp_2_res[0], Cmp_1_res[0], Cmp_0_res[0]}),
	.out_o(out_vld_o)
    );

DLY_4_224b inst_out_0(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_0_info_i),
	.out_o(out_0_info_o)
    );
DLY_4_224b inst_out_1(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_1_info_i),
	.out_o(out_1_info_o)
    );
DLY_4_224b inst_out_2(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_2_info_i),
	.out_o(out_2_info_o)
    );
DLY_4_224b inst_out_3(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_3_info_i),
	.out_o(out_3_info_o)
    );
DLY_4_224b inst_out_4(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_4_info_i),
	.out_o(out_4_info_o)
    );
DLY_4_224b inst_out_5(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_5_info_i),
	.out_o(out_5_info_o)
    );
DLY_4_224b inst_out_6(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_6_info_i),
	.out_o(out_6_info_o)
    );
DLY_4_224b inst_out_7(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_7_info_i),
	.out_o(out_7_info_o)
    );
DLY_4_224b inst_out_8(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_8_info_i),
	.out_o(out_8_info_o)
    );
DLY_4_224b inst_out_9(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_9_info_i),
	.out_o(out_9_info_o)
    );
DLY_4_224b inst_out_10(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_10_info_i),
	.out_o(out_10_info_o)
    );
DLY_4_224b inst_out_11(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_11_info_i),
	.out_o(out_11_info_o)
    );
DLY_4_224b inst_out_12(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_12_info_i),
	.out_o(out_12_info_o)
    );
DLY_4_224b inst_out_13(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_13_info_i),
	.out_o(out_13_info_o)
    );
DLY_4_224b inst_out_14(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_14_info_i),
	.out_o(out_14_info_o)
    );
DLY_4_224b inst_out_15(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_15_info_i),
	.out_o(out_15_info_o)
    );
DLY_4_224b inst_out_16(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_16_info_i),
	.out_o(out_16_info_o)
    );
DLY_4_224b inst_out_17(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_17_info_i),
	.out_o(out_17_info_o)
    );
DLY_4_224b inst_out_18(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_18_info_i),
	.out_o(out_18_info_o)
    );
DLY_4_224b inst_out_19(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_19_info_i),
	.out_o(out_19_info_o)
    );
DLY_4_224b inst_out_20(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_20_info_i),
	.out_o(out_20_info_o)
    );
DLY_4_224b inst_out_21(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_21_info_i),
	.out_o(out_21_info_o)
    );
DLY_4_224b inst_out_22(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_22_info_i),
	.out_o(out_22_info_o)
    );
DLY_4_224b inst_out_23(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_23_info_i),
	.out_o(out_23_info_o)
    );
DLY_4_224b inst_out_24(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_24_info_i),
	.out_o(out_24_info_o)
    );
DLY_4_224b inst_out_25(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_25_info_i),
	.out_o(out_25_info_o)
    );
DLY_4_224b inst_out_26(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_26_info_i),
	.out_o(out_26_info_o)
    );
DLY_4_224b inst_out_27(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_27_info_i),
	.out_o(out_27_info_o)
    );
DLY_4_224b inst_out_28(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_28_info_i),
	.out_o(out_28_info_o)
    );
DLY_4_224b inst_out_29(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_29_info_i),
	.out_o(out_29_info_o)
    );
DLY_4_224b inst_out_30(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_30_info_i),
	.out_o(out_30_info_o)
    );
DLY_4_224b inst_out_31(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_31_info_i),
	.out_o(out_31_info_o)
    );
DLY_4_224b inst_out_32(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_32_info_i),
	.out_o(out_32_info_o)
    );
DLY_4_224b inst_out_33(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_33_info_i),
	.out_o(out_33_info_o)
    );
DLY_4_224b inst_out_34(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_34_info_i),
	.out_o(out_34_info_o)
    );
DLY_4_224b inst_out_35(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_35_info_i),
	.out_o(out_35_info_o)
    );
DLY_4_224b inst_out_36(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_36_info_i),
	.out_o(out_36_info_o)
    );
DLY_4_224b inst_out_37(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_37_info_i),
	.out_o(out_37_info_o)
    );
DLY_4_224b inst_out_38(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_38_info_i),
	.out_o(out_38_info_o)
    );
DLY_4_224b inst_out_39(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_39_info_i),
	.out_o(out_39_info_o)
    );
DLY_4_224b inst_out_40(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_40_info_i),
	.out_o(out_40_info_o)
    );
DLY_4_224b inst_out_41(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_41_info_i),
	.out_o(out_41_info_o)
    );
DLY_4_224b inst_out_42(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_42_info_i),
	.out_o(out_42_info_o)
    );
DLY_4_224b inst_out_43(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_43_info_i),
	.out_o(out_43_info_o)
    );
DLY_4_224b inst_out_44(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_44_info_i),
	.out_o(out_44_info_o)
    );
DLY_4_224b inst_out_45(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_45_info_i),
	.out_o(out_45_info_o)
    );
DLY_4_224b inst_out_46(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_46_info_i),
	.out_o(out_46_info_o)
    );
DLY_4_224b inst_out_47(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_47_info_i),
	.out_o(out_47_info_o)
    );
DLY_4_224b inst_out_48(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_48_info_i),
	.out_o(out_48_info_o)
    );
DLY_4_224b inst_out_49(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_49_info_i),
	.out_o(out_49_info_o)
    );
DLY_4_224b inst_out_50(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_50_info_i),
	.out_o(out_50_info_o)
    );
DLY_4_224b inst_out_51(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_51_info_i),
	.out_o(out_51_info_o)
    );
DLY_4_224b inst_out_52(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_52_info_i),
	.out_o(out_52_info_o)
    );
DLY_4_224b inst_out_53(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_53_info_i),
	.out_o(out_53_info_o)
    );
DLY_4_224b inst_out_54(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_54_info_i),
	.out_o(out_54_info_o)
    );
DLY_4_224b inst_out_55(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_55_info_i),
	.out_o(out_55_info_o)
    );
DLY_4_224b inst_out_56(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_56_info_i),
	.out_o(out_56_info_o)
    );
DLY_4_224b inst_out_57(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_57_info_i),
	.out_o(out_57_info_o)
    );
DLY_4_224b inst_out_58(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_58_info_i),
	.out_o(out_58_info_o)
    );
DLY_4_224b inst_out_59(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_59_info_i),
	.out_o(out_59_info_o)
    );
DLY_4_224b inst_out_60(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_60_info_i),
	.out_o(out_60_info_o)
    );
DLY_4_224b inst_out_61(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_61_info_i),
	.out_o(out_61_info_o)
    );
DLY_4_224b inst_out_62(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_62_info_i),
	.out_o(out_62_info_o)
    );
DLY_4_224b inst_out_63(
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(in_63_info_i),
	.out_o(out_63_info_o)
    );	
endmodule
