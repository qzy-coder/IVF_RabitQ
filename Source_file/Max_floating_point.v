`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/24 16:45:58
// Design Name: 
// Module Name: Max_floating_point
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
module Max_floating_point(
    clk_i,
	rst_i,
	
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
	din_32_i,
	din_33_i,
	din_34_i,
	din_35_i,
	din_36_i,
	din_37_i,
	din_38_i,
	din_39_i,
	din_40_i,
	din_41_i,
	din_42_i,
	din_43_i,
	din_44_i,
	din_45_i,
	din_46_i,
	din_47_i,
	din_48_i,
	din_49_i,
	din_50_i,
	din_51_i,
	din_52_i,
	din_53_i,
	din_54_i,
	din_55_i,
	din_56_i,
	din_57_i,
	din_58_i,
	din_59_i,
	din_60_i,
	din_61_i,
	din_62_i,
	din_63_i,
	din_64_i,
	din_65_i,
	din_66_i,
	din_67_i,
	din_68_i,
	din_69_i,
	din_70_i,
	din_71_i,
	din_72_i,
	din_73_i,
	din_74_i,
	din_75_i,
	din_76_i,
	din_77_i,
	din_78_i,
	din_79_i,
	din_80_i,
	din_81_i,
	din_82_i,
	din_83_i,
	din_84_i,
	din_85_i,
	din_86_i,
	din_87_i,
	din_88_i,
	din_89_i,
	din_90_i,
	din_91_i,
	din_92_i,
	din_93_i,
	din_94_i,
	din_95_i,
	din_96_i,
	din_97_i,
	din_98_i,
	din_99_i,
	din_100_i,
	din_101_i,
	din_102_i,
	din_103_i,
	din_104_i,
	din_105_i,
	din_106_i,
	din_107_i,
	din_108_i,
	din_109_i,
	din_110_i,
	din_111_i,
	din_112_i,
	din_113_i,
	din_114_i,
	din_115_i,
	din_116_i,
	din_117_i,
	din_118_i,
	din_119_i,
	din_120_i,
	din_121_i,
	din_122_i,
	din_123_i,
	din_124_i,
	din_125_i,
	din_126_i,
	din_127_i,

    din_vld_i,
    din_sof_i,
	din_eof_i,
	
	find_max_o,
	
    dout_o,
    dout_vld_o	
    );

    input  clk_i;
	input  rst_i;
	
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
	input  [31:0] din_32_i;
	input  [31:0] din_33_i;
	input  [31:0] din_34_i;
	input  [31:0] din_35_i;
	input  [31:0] din_36_i;
	input  [31:0] din_37_i;
	input  [31:0] din_38_i;
	input  [31:0] din_39_i;
	input  [31:0] din_40_i;
	input  [31:0] din_41_i;
	input  [31:0] din_42_i;
	input  [31:0] din_43_i;
	input  [31:0] din_44_i;
	input  [31:0] din_45_i;
	input  [31:0] din_46_i;
	input  [31:0] din_47_i;
	input  [31:0] din_48_i;
	input  [31:0] din_49_i;
	input  [31:0] din_50_i;
	input  [31:0] din_51_i;
	input  [31:0] din_52_i;
	input  [31:0] din_53_i;
	input  [31:0] din_54_i;
	input  [31:0] din_55_i;
	input  [31:0] din_56_i;
	input  [31:0] din_57_i;
	input  [31:0] din_58_i;
	input  [31:0] din_59_i;
	input  [31:0] din_60_i;
	input  [31:0] din_61_i;
	input  [31:0] din_62_i;
	input  [31:0] din_63_i;
	input  [31:0] din_64_i;
	input  [31:0] din_65_i;
	input  [31:0] din_66_i;
	input  [31:0] din_67_i;
	input  [31:0] din_68_i;
	input  [31:0] din_69_i;
	input  [31:0] din_70_i;
	input  [31:0] din_71_i;
	input  [31:0] din_72_i;
	input  [31:0] din_73_i;
	input  [31:0] din_74_i;
	input  [31:0] din_75_i;
	input  [31:0] din_76_i;
	input  [31:0] din_77_i;
	input  [31:0] din_78_i;
	input  [31:0] din_79_i;
	input  [31:0] din_80_i;
	input  [31:0] din_81_i;
	input  [31:0] din_82_i;
	input  [31:0] din_83_i;
	input  [31:0] din_84_i;
	input  [31:0] din_85_i;
	input  [31:0] din_86_i;
	input  [31:0] din_87_i;
	input  [31:0] din_88_i;
	input  [31:0] din_89_i;
	input  [31:0] din_90_i;
	input  [31:0] din_91_i;
	input  [31:0] din_92_i;
	input  [31:0] din_93_i;
	input  [31:0] din_94_i;
	input  [31:0] din_95_i;
	input  [31:0] din_96_i;
	input  [31:0] din_97_i;
	input  [31:0] din_98_i;
	input  [31:0] din_99_i;
	input  [31:0] din_100_i;
	input  [31:0] din_101_i;
	input  [31:0] din_102_i;
	input  [31:0] din_103_i;
	input  [31:0] din_104_i;
	input  [31:0] din_105_i;
	input  [31:0] din_106_i;
	input  [31:0] din_107_i;
	input  [31:0] din_108_i;
	input  [31:0] din_109_i;
	input  [31:0] din_110_i;
	input  [31:0] din_111_i;
	input  [31:0] din_112_i;
	input  [31:0] din_113_i;
	input  [31:0] din_114_i;
	input  [31:0] din_115_i;
	input  [31:0] din_116_i;
	input  [31:0] din_117_i;
	input  [31:0] din_118_i;
	input  [31:0] din_119_i;
	input  [31:0] din_120_i;
	input  [31:0] din_121_i;
	input  [31:0] din_122_i;
	input  [31:0] din_123_i;
	input  [31:0] din_124_i;
	input  [31:0] din_125_i;
	input  [31:0] din_126_i;
	input  [31:0] din_127_i;

    input  din_vld_i;
    input  din_sof_i;
	input  din_eof_i;
	
	output find_max_o;
	
    output [31:0] dout_o;
    output dout_vld_o;	

    wire   [31:0] din_0;
    wire   [31:0] din_1;
    wire   [31:0] din_2;
    wire   [31:0] din_3;
    wire   [31:0] din_4;
    wire   [31:0] din_5;
    wire   [31:0] din_6;
    wire   [31:0] din_7;
    wire   [31:0] din_8;
    wire   [31:0] din_9;
    wire   [31:0] din_10;
    wire   [31:0] din_11;
    wire   [31:0] din_12;
    wire   [31:0] din_13;
    wire   [31:0] din_14;
    wire   [31:0] din_15;
    wire   [31:0] din_16;
    wire   [31:0] din_17;
    wire   [31:0] din_18;
    wire   [31:0] din_19;
    wire   [31:0] din_20;
    wire   [31:0] din_21;
    wire   [31:0] din_22;
    wire   [31:0] din_23;
    wire   [31:0] din_24;
    wire   [31:0] din_25;
    wire   [31:0] din_26;
    wire   [31:0] din_27;
    wire   [31:0] din_28;
    wire   [31:0] din_29;
    wire   [31:0] din_30;
    wire   [31:0] din_31;

    wire   [31:0] max_or_din_0;
    wire   [31:0] max_or_din_1;
    wire   [31:0] max_or_din_2;
    wire   [31:0] max_or_din_3;
    wire   [31:0] max_or_din_4;
    wire   [31:0] max_or_din_5;
    wire   [31:0] max_or_din_6;
    wire   [31:0] max_or_din_7;
    wire   [31:0] max_or_din_8;
    wire   [31:0] max_or_din_9;
    wire   [31:0] max_or_din_10;
    wire   [31:0] max_or_din_11;
    wire   [31:0] max_or_din_12;
    wire   [31:0] max_or_din_13;
    wire   [31:0] max_or_din_14;
    wire   [31:0] max_or_din_15;
    wire   [31:0] max_or_din_16;
    wire   [31:0] max_or_din_17;
    wire   [31:0] max_or_din_18;
    wire   [31:0] max_or_din_19;
    wire   [31:0] max_or_din_20;
    wire   [31:0] max_or_din_21;
    wire   [31:0] max_or_din_22;
    wire   [31:0] max_or_din_23;
    wire   [31:0] max_or_din_24;
    wire   [31:0] max_or_din_25;
    wire   [31:0] max_or_din_26;
    wire   [31:0] max_or_din_27;
    wire   [31:0] max_or_din_28;
    wire   [31:0] max_or_din_29;
    wire   [31:0] max_or_din_30;
    wire   [31:0] max_or_din_31;
	
    wire   [31:0] din_0_dly_3;
    wire   [31:0] din_1_dly_3;
    wire   [31:0] din_2_dly_3;
    wire   [31:0] din_3_dly_3;
    wire   [31:0] din_4_dly_3;
    wire   [31:0] din_5_dly_3;
    wire   [31:0] din_6_dly_3;
    wire   [31:0] din_7_dly_3;
    wire   [31:0] din_8_dly_3;
    wire   [31:0] din_9_dly_3;
    wire   [31:0] din_10_dly_3;
    wire   [31:0] din_11_dly_3;
    wire   [31:0] din_12_dly_3;
    wire   [31:0] din_13_dly_3;
    wire   [31:0] din_14_dly_3;
    wire   [31:0] din_15_dly_3;
    wire   [31:0] din_16_dly_3;
    wire   [31:0] din_17_dly_3;
    wire   [31:0] din_18_dly_3;
    wire   [31:0] din_19_dly_3;
    wire   [31:0] din_20_dly_3;
    wire   [31:0] din_21_dly_3;
    wire   [31:0] din_22_dly_3;
    wire   [31:0] din_23_dly_3;
    wire   [31:0] din_24_dly_3;
    wire   [31:0] din_25_dly_3;
    wire   [31:0] din_26_dly_3;
    wire   [31:0] din_27_dly_3;
    wire   [31:0] din_28_dly_3;
    wire   [31:0] din_29_dly_3;
    wire   [31:0] din_30_dly_3;
    wire   [31:0] din_31_dly_3;

    wire   [31:0] S0_din_0;
    wire   [31:0] S0_din_1;
    wire   [31:0] S0_din_2;
    wire   [31:0] S0_din_3;
    wire   [31:0] S0_din_4;
    wire   [31:0] S0_din_5;
    wire   [31:0] S0_din_6;
    wire   [31:0] S0_din_7;
    wire   [31:0] S0_din_8;
    wire   [31:0] S0_din_9;
    wire   [31:0] S0_din_10;
    wire   [31:0] S0_din_11;
    wire   [31:0] S0_din_12;
    wire   [31:0] S0_din_13;
    wire   [31:0] S0_din_14;
    wire   [31:0] S0_din_15;

    wire   [31:0] S0_din_0_dly_3;
    wire   [31:0] S0_din_1_dly_3;
    wire   [31:0] S0_din_2_dly_3;
    wire   [31:0] S0_din_3_dly_3;
    wire   [31:0] S0_din_4_dly_3;
    wire   [31:0] S0_din_5_dly_3;
    wire   [31:0] S0_din_6_dly_3;
    wire   [31:0] S0_din_7_dly_3;
    wire   [31:0] S0_din_8_dly_3;
    wire   [31:0] S0_din_9_dly_3;
    wire   [31:0] S0_din_10_dly_3;
    wire   [31:0] S0_din_11_dly_3;
    wire   [31:0] S0_din_12_dly_3;
    wire   [31:0] S0_din_13_dly_3;
    wire   [31:0] S0_din_14_dly_3;
    wire   [31:0] S0_din_15_dly_3;
	
    wire   [31:0] S1_din_0;
    wire   [31:0] S1_din_1;
    wire   [31:0] S1_din_2;
    wire   [31:0] S1_din_3;
    wire   [31:0] S1_din_4;
    wire   [31:0] S1_din_5;
    wire   [31:0] S1_din_6;
    wire   [31:0] S1_din_7;

    wire   [31:0] S1_din_0_dly_3;
    wire   [31:0] S1_din_1_dly_3;
    wire   [31:0] S1_din_2_dly_3;
    wire   [31:0] S1_din_3_dly_3;
    wire   [31:0] S1_din_4_dly_3;
    wire   [31:0] S1_din_5_dly_3;
    wire   [31:0] S1_din_6_dly_3;
    wire   [31:0] S1_din_7_dly_3;

    wire   [31:0] S2_din_0;
    wire   [31:0] S2_din_1;
    wire   [31:0] S2_din_2;
    wire   [31:0] S2_din_3;

    wire   [31:0] S2_din_0_dly_3;
    wire   [31:0] S2_din_1_dly_3;
    wire   [31:0] S2_din_2_dly_3;
    wire   [31:0] S2_din_3_dly_3;

    wire   [31:0] S3_din_0;
    wire   [31:0] S3_din_1;

    wire   [31:0] S3_din_0_dly_3;
    wire   [31:0] S3_din_1_dly_3;

    wire   [31:0] S4_din;
    wire   [31:0] S4_din_dly_1;
    wire   [31:0] S4_din_dly_2;
    wire   [31:0] S4_din_dly_3;
    wire   [31:0] S4_din_dly_4;

    wire   [31:0] max_dly_1;
    wire   [31:0] max_dly_2;
    wire   [31:0] max_dly_3;
    wire   [31:0] max_dly_4;
    wire   [31:0] max_dly_5;
    wire   [31:0] max_dly_6;
    wire   [31:0] max_dly_7;
    wire   [31:0] max_dly_8;
    wire   [31:0] max_dly_9;
    wire   [31:0] max_dly_10;
    wire   [31:0] max_dly_11;
    wire   [31:0] max_dly_12;
    wire   [31:0] max_dly_13;
    wire   [31:0] max_dly_14;
    wire   [31:0] max_dly_15;
    wire   [31:0] max_dly_16;
    wire   [31:0] max_dly_17;
    wire   [31:0] max_dly_18;
    wire   [31:0] max_dly_19;
    wire   [31:0] max_dly_20;
    wire   [31:0] max_dly_21;
    wire   [31:0] max_dly_22;
    wire   [31:0] max_dly_23;
    wire   [31:0] max_dly_24;
    wire   [31:0] max_dly_25;
    wire   [31:0] max_dly_26;
    wire   [31:0] max_dly_27;
    wire   [31:0] max_dly_28;
    wire   [31:0] max_dly_29;
    wire   [31:0] max_dly_30;
    wire   [31:0] max_dly_31;
    wire   [31:0] max_dly_32;
	
    wire   [7:0] din_Cmp_0_res;
    wire   [7:0] din_Cmp_1_res;
    wire   [7:0] din_Cmp_2_res;
    wire   [7:0] din_Cmp_3_res;
    wire   [7:0] din_Cmp_4_res;
    wire   [7:0] din_Cmp_5_res;
    wire   [7:0] din_Cmp_6_res;
    wire   [7:0] din_Cmp_7_res;
    wire   [7:0] din_Cmp_8_res;
    wire   [7:0] din_Cmp_9_res;
    wire   [7:0] din_Cmp_10_res;
    wire   [7:0] din_Cmp_11_res;
    wire   [7:0] din_Cmp_12_res;
    wire   [7:0] din_Cmp_13_res;
    wire   [7:0] din_Cmp_14_res;
    wire   [7:0] din_Cmp_15_res;
	
    wire   [7:0] S0_Cmp_0_res;
    wire   [7:0] S0_Cmp_1_res;
    wire   [7:0] S0_Cmp_2_res;
    wire   [7:0] S0_Cmp_3_res;
    wire   [7:0] S0_Cmp_4_res;
    wire   [7:0] S0_Cmp_5_res;
    wire   [7:0] S0_Cmp_6_res;
    wire   [7:0] S0_Cmp_7_res;

    wire   [7:0] S1_Cmp_0_res;
    wire   [7:0] S1_Cmp_1_res;
    wire   [7:0] S1_Cmp_2_res;
    wire   [7:0] S1_Cmp_3_res;

    wire   [7:0] S2_Cmp_0_res;
    wire   [7:0] S2_Cmp_1_res;

    wire   [7:0] S3_Cmp_res;

    wire   S4_din_wr;
	wire   S4_din_wr_dly_16;
	
    wire   [1:0] din_sel;

    wire   max_128_sel;
	wire   max_4096_sel;
    wire   max_set_zero;

    wire   max_128_wr;
	wire   max_4096_wr;

DLY_16_1b inst_S4_din_wr_dly_16 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S4_din_wr),
	.out_o(S4_din_wr_dly_16)
    );

find_max_ctrl inst_find_max_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
    .din_vld_i(din_vld_i),
    .din_sof_i(din_sof_i),
	.din_eof_i(din_eof_i),
	.S4_din_wr_o(S4_din_wr),
	.din_sel_o(din_sel),
	.max_128_sel_o(max_128_sel),
	.max_4096_sel_o(max_4096_sel),
    .max_set_zero_o(max_set_zero),
	.max_128_wr_o(max_128_wr),
	.max_4096_wr_o(max_4096_wr),	
	.find_max_o(find_max_o)
    );

    // Latency = 1 + 5*3 = 16

Mux_4I1O_32b_dly inst_din_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_0_i),
	.in_1_i(din_32_i),
	.in_2_i(din_64_i),
	.in_3_i(din_96_i),
	.sel_i(din_sel),
	.out_o(din_0)	 
    );	
Mux_4I1O_32b_dly inst_din_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_1_i),
	.in_1_i(din_33_i),
	.in_2_i(din_65_i),
	.in_3_i(din_97_i),
	.sel_i(din_sel),
	.out_o(din_1)	 
    );	
Mux_4I1O_32b_dly inst_din_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_2_i),
	.in_1_i(din_34_i),
	.in_2_i(din_66_i),
	.in_3_i(din_98_i),
	.sel_i(din_sel),
	.out_o(din_2)	 
    );	
Mux_4I1O_32b_dly inst_din_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_3_i),
	.in_1_i(din_35_i),
	.in_2_i(din_67_i),
	.in_3_i(din_99_i),
	.sel_i(din_sel),
	.out_o(din_3)	 
    );
Mux_4I1O_32b_dly inst_din_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_4_i),
	.in_1_i(din_36_i),
	.in_2_i(din_68_i),
	.in_3_i(din_100_i),
	.sel_i(din_sel),
	.out_o(din_4)	 
    );	
Mux_4I1O_32b_dly inst_din_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_5_i),
	.in_1_i(din_37_i),
	.in_2_i(din_69_i),
	.in_3_i(din_101_i),
	.sel_i(din_sel),
	.out_o(din_5)	 
    );	
Mux_4I1O_32b_dly inst_din_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_6_i),
	.in_1_i(din_38_i),
	.in_2_i(din_70_i),
	.in_3_i(din_102_i),
	.sel_i(din_sel),
	.out_o(din_6)	 
    );	
Mux_4I1O_32b_dly inst_din_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_7_i),
	.in_1_i(din_39_i),
	.in_2_i(din_71_i),
	.in_3_i(din_103_i),
	.sel_i(din_sel),
	.out_o(din_7)	 
    );
Mux_4I1O_32b_dly inst_din_8 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_8_i),
	.in_1_i(din_40_i),
	.in_2_i(din_72_i),
	.in_3_i(din_104_i),
	.sel_i(din_sel),
	.out_o(din_8)	 
    );	
Mux_4I1O_32b_dly inst_din_9 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_9_i),
	.in_1_i(din_41_i),
	.in_2_i(din_73_i),
	.in_3_i(din_105_i),
	.sel_i(din_sel),
	.out_o(din_9)	 
    );	
Mux_4I1O_32b_dly inst_din_10 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_10_i),
	.in_1_i(din_42_i),
	.in_2_i(din_74_i),
	.in_3_i(din_106_i),
	.sel_i(din_sel),
	.out_o(din_10)	 
    );	
Mux_4I1O_32b_dly inst_din_11 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_11_i),
	.in_1_i(din_43_i),
	.in_2_i(din_75_i),
	.in_3_i(din_107_i),
	.sel_i(din_sel),
	.out_o(din_11)	 
    );
Mux_4I1O_32b_dly inst_din_12 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_12_i),
	.in_1_i(din_44_i),
	.in_2_i(din_76_i),
	.in_3_i(din_108_i),
	.sel_i(din_sel),
	.out_o(din_12)	 
    );	
Mux_4I1O_32b_dly inst_din_13 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_13_i),
	.in_1_i(din_45_i),
	.in_2_i(din_77_i),
	.in_3_i(din_109_i),
	.sel_i(din_sel),
	.out_o(din_13)	 
    );	
Mux_4I1O_32b_dly inst_din_14 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_14_i),
	.in_1_i(din_46_i),
	.in_2_i(din_78_i),
	.in_3_i(din_110_i),
	.sel_i(din_sel),
	.out_o(din_14)	 
    );	
Mux_4I1O_32b_dly inst_din_15 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_15_i),
	.in_1_i(din_47_i),
	.in_2_i(din_79_i),
	.in_3_i(din_111_i),
	.sel_i(din_sel),
	.out_o(din_15)	 
    );
Mux_4I1O_32b_dly inst_din_16 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_16_i),
	.in_1_i(din_48_i),
	.in_2_i(din_80_i),
	.in_3_i(din_112_i),
	.sel_i(din_sel),
	.out_o(din_16)	 
    );	
Mux_4I1O_32b_dly inst_din_17 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_17_i),
	.in_1_i(din_49_i),
	.in_2_i(din_81_i),
	.in_3_i(din_113_i),
	.sel_i(din_sel),
	.out_o(din_17)	 
    );	
Mux_4I1O_32b_dly inst_din_18 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_18_i),
	.in_1_i(din_50_i),
	.in_2_i(din_82_i),
	.in_3_i(din_114_i),
	.sel_i(din_sel),
	.out_o(din_18)	 
    );	
Mux_4I1O_32b_dly inst_din_19 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_19_i),
	.in_1_i(din_51_i),
	.in_2_i(din_83_i),
	.in_3_i(din_115_i),
	.sel_i(din_sel),
	.out_o(din_19)	 
    );
Mux_4I1O_32b_dly inst_din_20 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_20_i),
	.in_1_i(din_52_i),
	.in_2_i(din_84_i),
	.in_3_i(din_116_i),
	.sel_i(din_sel),
	.out_o(din_20)	 
    );	
Mux_4I1O_32b_dly inst_din_21 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_21_i),
	.in_1_i(din_53_i),
	.in_2_i(din_85_i),
	.in_3_i(din_117_i),
	.sel_i(din_sel),
	.out_o(din_21)	 
    );	
Mux_4I1O_32b_dly inst_din_22 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_22_i),
	.in_1_i(din_54_i),
	.in_2_i(din_86_i),
	.in_3_i(din_118_i),
	.sel_i(din_sel),
	.out_o(din_22)	 
    );	
Mux_4I1O_32b_dly inst_din_23 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_23_i),
	.in_1_i(din_55_i),
	.in_2_i(din_87_i),
	.in_3_i(din_119_i),
	.sel_i(din_sel),
	.out_o(din_23)	 
    );
Mux_4I1O_32b_dly inst_din_24 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_24_i),
	.in_1_i(din_56_i),
	.in_2_i(din_88_i),
	.in_3_i(din_120_i),
	.sel_i(din_sel),
	.out_o(din_24)	 
    );	
Mux_4I1O_32b_dly inst_din_25 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_25_i),
	.in_1_i(din_57_i),
	.in_2_i(din_89_i),
	.in_3_i(din_121_i),
	.sel_i(din_sel),
	.out_o(din_25)	 
    );	
Mux_4I1O_32b_dly inst_din_26 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_26_i),
	.in_1_i(din_58_i),
	.in_2_i(din_90_i),
	.in_3_i(din_122_i),
	.sel_i(din_sel),
	.out_o(din_26)	 
    );	
Mux_4I1O_32b_dly inst_din_27 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_27_i),
	.in_1_i(din_59_i),
	.in_2_i(din_91_i),
	.in_3_i(din_123_i),
	.sel_i(din_sel),
	.out_o(din_27)	 
    );
Mux_4I1O_32b_dly inst_din_28 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_28_i),
	.in_1_i(din_60_i),
	.in_2_i(din_92_i),
	.in_3_i(din_124_i),
	.sel_i(din_sel),
	.out_o(din_28)	 
    );	
Mux_4I1O_32b_dly inst_din_29 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_29_i),
	.in_1_i(din_61_i),
	.in_2_i(din_93_i),
	.in_3_i(din_125_i),
	.sel_i(din_sel),
	.out_o(din_29)	 
    );	
Mux_4I1O_32b_dly inst_din_30 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_30_i),
	.in_1_i(din_62_i),
	.in_2_i(din_94_i),
	.in_3_i(din_126_i),
	.sel_i(din_sel),
	.out_o(din_30)	 
    );	
Mux_4I1O_32b_dly inst_din_31 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(din_31_i),
	.in_1_i(din_63_i),
	.in_2_i(din_95_i),
	.in_3_i(din_127_i),
	.sel_i(din_sel),
	.out_o(din_31)	 
    );

	assign max_or_din_0 = max_4096_sel ? max_dly_1 : din_0;
	assign max_or_din_1 = max_4096_sel ? max_dly_2 : din_1;
	assign max_or_din_2 = max_4096_sel ? max_dly_3 : din_2;
	assign max_or_din_3 = max_4096_sel ? max_dly_4 : din_3;
	assign max_or_din_4 = max_4096_sel ? max_dly_5 : din_4;
	assign max_or_din_5 = max_4096_sel ? max_dly_6 : din_5;
	assign max_or_din_6 = max_4096_sel ? max_dly_7 : din_6;
	assign max_or_din_7 = max_4096_sel ? max_dly_8 : din_7;
	assign max_or_din_8 = max_4096_sel ? max_dly_9 : din_8;
	assign max_or_din_9 = max_4096_sel ? max_dly_10 : din_9;
	assign max_or_din_10 = max_4096_sel ? max_dly_11 : din_10;
	assign max_or_din_11 = max_4096_sel ? max_dly_12 : din_11;
	assign max_or_din_12 = max_4096_sel ? max_dly_13 : din_12;
	assign max_or_din_13 = max_4096_sel ? max_dly_14 : din_13;
	assign max_or_din_14 = max_4096_sel ? max_dly_15 : din_14;
	assign max_or_din_15 = max_4096_sel ? max_dly_16 : din_15;
	assign max_or_din_16 = max_4096_sel ? max_dly_17 : din_16;
	assign max_or_din_17 = max_4096_sel ? max_dly_18 : din_17;
	assign max_or_din_18 = max_4096_sel ? max_dly_19 : din_18;
	assign max_or_din_19 = max_4096_sel ? max_dly_20 : din_19;
	assign max_or_din_20 = max_4096_sel ? max_dly_21 : din_20;
	assign max_or_din_21 = max_4096_sel ? max_dly_22 : din_21;
	assign max_or_din_22 = max_4096_sel ? max_dly_23 : din_22;
	assign max_or_din_23 = max_4096_sel ? max_dly_24 : din_23;
	assign max_or_din_24 = max_4096_sel ? max_dly_25 : din_24;
	assign max_or_din_25 = max_4096_sel ? max_dly_26 : din_25;
	assign max_or_din_26 = max_4096_sel ? max_dly_27 : din_26;
	assign max_or_din_27 = max_4096_sel ? max_dly_28 : din_27;
	assign max_or_din_28 = max_4096_sel ? max_dly_29 : din_28;
	assign max_or_din_29 = max_4096_sel ? max_dly_30 : din_29;
	assign max_or_din_30 = max_4096_sel ? max_dly_31 : din_30;
	assign max_or_din_31 = max_4096_sel ? max_dly_32 : din_31;
	
Floating_Cmp inst_din_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_0),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_2),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_4),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_5),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_6),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_7),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_8),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_9),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_4_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_10),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_11),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_5_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_12),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_13),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_6_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_14),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_15),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_7_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_16),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_17),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_8_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_18),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_19),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_9_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_20),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_21),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_10_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_22),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_23),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_11_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_24),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_25),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_12_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_26),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_27),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_13_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_28),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_29),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_14_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_din_Cmp_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(max_or_din_30),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_or_din_31),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(din_Cmp_15_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
DLY_3_32b inst_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_0),
	.out_o(din_0_dly_3)
    );
DLY_3_32b inst_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_1),
	.out_o(din_1_dly_3)
    );
DLY_3_32b inst_din_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_2),
	.out_o(din_2_dly_3)
    );
DLY_3_32b inst_din_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_3),
	.out_o(din_3_dly_3)
    );
DLY_3_32b inst_din_4_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_4),
	.out_o(din_4_dly_3)
    );
DLY_3_32b inst_din_5_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_5),
	.out_o(din_5_dly_3)
    );
DLY_3_32b inst_din_6_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_6),
	.out_o(din_6_dly_3)
    );
DLY_3_32b inst_din_7_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_7),
	.out_o(din_7_dly_3)
    );
DLY_3_32b inst_din_8_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_8),
	.out_o(din_8_dly_3)
    );
DLY_3_32b inst_din_9_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_9),
	.out_o(din_9_dly_3)
    );
DLY_3_32b inst_din_10_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_10),
	.out_o(din_10_dly_3)
    );
DLY_3_32b inst_din_11_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_11),
	.out_o(din_11_dly_3)
    );
DLY_3_32b inst_din_12_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_12),
	.out_o(din_12_dly_3)
    );
DLY_3_32b inst_din_13_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_13),
	.out_o(din_13_dly_3)
    );
DLY_3_32b inst_din_14_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_14),
	.out_o(din_14_dly_3)
    );
DLY_3_32b inst_din_15_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_15),
	.out_o(din_15_dly_3)
    );	
DLY_3_32b inst_din_16_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_16),
	.out_o(din_16_dly_3)
    );
DLY_3_32b inst_din_17_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_17),
	.out_o(din_17_dly_3)
    );
DLY_3_32b inst_din_18_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_18),
	.out_o(din_18_dly_3)
    );
DLY_3_32b inst_din_19_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_19),
	.out_o(din_19_dly_3)
    );
DLY_3_32b inst_din_20_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_20),
	.out_o(din_20_dly_3)
    );
DLY_3_32b inst_din_21_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_21),
	.out_o(din_21_dly_3)
    );
DLY_3_32b inst_din_22_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_22),
	.out_o(din_22_dly_3)
    );
DLY_3_32b inst_din_23_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_23),
	.out_o(din_23_dly_3)
    );
DLY_3_32b inst_din_24_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_24),
	.out_o(din_24_dly_3)
    );
DLY_3_32b inst_din_25_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_25),
	.out_o(din_25_dly_3)
    );
DLY_3_32b inst_din_26_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_26),
	.out_o(din_26_dly_3)
    );
DLY_3_32b inst_din_27_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_27),
	.out_o(din_27_dly_3)
    );
DLY_3_32b inst_din_28_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_28),
	.out_o(din_28_dly_3)
    );
DLY_3_32b inst_din_29_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_29),
	.out_o(din_29_dly_3)
    );
DLY_3_32b inst_din_30_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_30),
	.out_o(din_30_dly_3)
    );
DLY_3_32b inst_din_31_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_or_din_31),
	.out_o(din_31_dly_3)
    );	

	assign S0_din_0 = din_Cmp_0_res[0] ? din_1_dly_3 : din_0_dly_3;
	assign S0_din_1 = din_Cmp_1_res[0] ? din_3_dly_3 : din_2_dly_3;
	assign S0_din_2 = din_Cmp_2_res[0] ? din_5_dly_3 : din_4_dly_3;
	assign S0_din_3 = din_Cmp_3_res[0] ? din_7_dly_3 : din_6_dly_3;
	assign S0_din_4 = din_Cmp_4_res[0] ? din_9_dly_3 : din_8_dly_3;
	assign S0_din_5 = din_Cmp_5_res[0] ? din_11_dly_3 : din_10_dly_3;
	assign S0_din_6 = din_Cmp_6_res[0] ? din_13_dly_3 : din_12_dly_3;
	assign S0_din_7 = din_Cmp_7_res[0] ? din_15_dly_3 : din_14_dly_3;
	assign S0_din_8 = din_Cmp_8_res[0] ? din_17_dly_3 : din_16_dly_3;
	assign S0_din_9 = din_Cmp_9_res[0] ? din_19_dly_3 : din_18_dly_3;
	assign S0_din_10 = din_Cmp_10_res[0] ? din_21_dly_3 : din_20_dly_3;
	assign S0_din_11 = din_Cmp_11_res[0] ? din_23_dly_3 : din_22_dly_3;
	assign S0_din_12 = din_Cmp_12_res[0] ? din_25_dly_3 : din_24_dly_3;
	assign S0_din_13 = din_Cmp_13_res[0] ? din_27_dly_3 : din_26_dly_3;
	assign S0_din_14 = din_Cmp_14_res[0] ? din_29_dly_3 : din_28_dly_3;
	assign S0_din_15 = din_Cmp_15_res[0] ? din_31_dly_3 : din_30_dly_3;
	
Floating_Cmp inst_S0_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_0),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_2),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_4),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_5),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_6),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_7),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_8),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_9),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_4_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_10),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_11),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_5_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_12),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_13),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_6_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S0_Cmp_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S0_din_14),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S0_din_15),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S0_Cmp_7_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_3_32b inst_S0_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_0),
	.out_o(S0_din_0_dly_3)
    );
DLY_3_32b inst_S0_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_1),
	.out_o(S0_din_1_dly_3)
    );
DLY_3_32b inst_S0_din_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_2),
	.out_o(S0_din_2_dly_3)
    );
DLY_3_32b inst_S0_din_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_3),
	.out_o(S0_din_3_dly_3)
    );
DLY_3_32b inst_S0_din_4_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_4),
	.out_o(S0_din_4_dly_3)
    );
DLY_3_32b inst_S0_din_5_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_5),
	.out_o(S0_din_5_dly_3)
    );
DLY_3_32b inst_S0_din_6_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_6),
	.out_o(S0_din_6_dly_3)
    );
DLY_3_32b inst_S0_din_7_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_7),
	.out_o(S0_din_7_dly_3)
    );
DLY_3_32b inst_S0_din_8_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_8),
	.out_o(S0_din_8_dly_3)
    );
DLY_3_32b inst_S0_din_9_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_9),
	.out_o(S0_din_9_dly_3)
    );
DLY_3_32b inst_S0_din_10_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_10),
	.out_o(S0_din_10_dly_3)
    );
DLY_3_32b inst_S0_din_11_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_11),
	.out_o(S0_din_11_dly_3)
    );
DLY_3_32b inst_S0_din_12_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_12),
	.out_o(S0_din_12_dly_3)
    );
DLY_3_32b inst_S0_din_13_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_13),
	.out_o(S0_din_13_dly_3)
    );
DLY_3_32b inst_S0_din_14_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_14),
	.out_o(S0_din_14_dly_3)
    );
DLY_3_32b inst_S0_din_15_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S0_din_15),
	.out_o(S0_din_15_dly_3)
    );	

	assign S1_din_0 = S0_Cmp_0_res[0] ? S0_din_1_dly_3 : S0_din_0_dly_3;
	assign S1_din_1 = S0_Cmp_1_res[0] ? S0_din_3_dly_3 : S0_din_2_dly_3;
	assign S1_din_2 = S0_Cmp_2_res[0] ? S0_din_5_dly_3 : S0_din_4_dly_3;
	assign S1_din_3 = S0_Cmp_3_res[0] ? S0_din_7_dly_3 : S0_din_6_dly_3;
	assign S1_din_4 = S0_Cmp_4_res[0] ? S0_din_9_dly_3 : S0_din_8_dly_3;
	assign S1_din_5 = S0_Cmp_5_res[0] ? S0_din_11_dly_3 : S0_din_10_dly_3;
	assign S1_din_6 = S0_Cmp_6_res[0] ? S0_din_13_dly_3 : S0_din_12_dly_3;
	assign S1_din_7 = S0_Cmp_7_res[0] ? S0_din_15_dly_3 : S0_din_14_dly_3;

Floating_Cmp inst_S1_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S1_din_0),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S1_din_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S1_din_2),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S1_din_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S1_din_4),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S1_din_5),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S1_din_6),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S1_din_7),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );	

DLY_3_32b inst_S1_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_0),
	.out_o(S1_din_0_dly_3)
    );
DLY_3_32b inst_S1_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_1),
	.out_o(S1_din_1_dly_3)
    );
DLY_3_32b inst_S1_din_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_2),
	.out_o(S1_din_2_dly_3)
    );
DLY_3_32b inst_S1_din_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_3),
	.out_o(S1_din_3_dly_3)
    );
DLY_3_32b inst_S1_din_4_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_4),
	.out_o(S1_din_4_dly_3)
    );
DLY_3_32b inst_S1_din_5_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_5),
	.out_o(S1_din_5_dly_3)
    );
DLY_3_32b inst_S1_din_6_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_6),
	.out_o(S1_din_6_dly_3)
    );
DLY_3_32b inst_S1_din_7_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S1_din_7),
	.out_o(S1_din_7_dly_3)
    );

Mux_4I1O_32b_no_dly inst_S2_din_0 (
	.in_0_i(S1_din_0_dly_3),
	.in_1_i(S1_din_1_dly_3),
	.in_2_i(S4_din_dly_1),
	.in_3_i(S4_din_dly_1),
	.sel_i({max_128_sel,S1_Cmp_0_res[0]}),
	.out_o(S2_din_0)	 
    );
Mux_4I1O_32b_no_dly inst_S2_din_1 (
	.in_0_i(S1_din_2_dly_3),
	.in_1_i(S1_din_3_dly_3),
	.in_2_i(S4_din_dly_2),
	.in_3_i(S4_din_dly_2),
	.sel_i({max_128_sel,S1_Cmp_1_res[0]}),
	.out_o(S2_din_1)	 
    );
Mux_4I1O_32b_no_dly inst_S2_din_2 (
	.in_0_i(S1_din_4_dly_3),
	.in_1_i(S1_din_5_dly_3),
	.in_2_i(S4_din_dly_3),
	.in_3_i(S4_din_dly_3),
	.sel_i({max_128_sel,S1_Cmp_2_res[0]}),
	.out_o(S2_din_2)	 
    );
Mux_4I1O_32b_no_dly inst_S2_din_3 (
	.in_0_i(S1_din_6_dly_3),
	.in_1_i(S1_din_7_dly_3),
	.in_2_i(S4_din_dly_4),
	.in_3_i(S4_din_dly_4),
	.sel_i({max_128_sel,S1_Cmp_3_res[0]}),
	.out_o(S2_din_3)	 
    );
	
Floating_Cmp inst_S2_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S2_din_0),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S2_din_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S2_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S2_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S2_din_2),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S2_din_3),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S2_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_3_32b inst_S2_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_0),
	.out_o(S2_din_0_dly_3)
    );
DLY_3_32b inst_S2_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_1),
	.out_o(S2_din_1_dly_3)
    );
DLY_3_32b inst_S2_din_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_2),
	.out_o(S2_din_2_dly_3)
    );
DLY_3_32b inst_S2_din_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_3),
	.out_o(S2_din_3_dly_3)
    );

	assign S3_din_0 = S2_Cmp_0_res[0] ? S2_din_1_dly_3 : S2_din_0_dly_3;
	assign S3_din_1 = S2_Cmp_1_res[0] ? S2_din_3_dly_3 : S2_din_2_dly_3;

Floating_Cmp inst_S3_Cmp (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S3_din_0),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S3_din_1),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S3_Cmp_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_3_32b inst_S3_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S3_din_0),
	.out_o(S3_din_0_dly_3)
    );
DLY_3_32b inst_S3_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S3_din_1),
	.out_o(S3_din_1_dly_3)
    );

	assign S4_din = S3_Cmp_res[0] ? S3_din_1_dly_3 : S3_din_0_dly_3;

DLY_1_32b inst_S4_din_dly_1 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_16),
	.in_i(S4_din),
	.out_o(S4_din_dly_1)
    );
DLY_1_32b inst_S4_din_dly_2 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_16),
	.in_i(S4_din_dly_1),
	.out_o(S4_din_dly_2)
    );
DLY_1_32b inst_S4_din_dly_3 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_16),
	.in_i(S4_din_dly_2),
	.out_o(S4_din_dly_3)
    );
DLY_1_32b inst_S4_din_dly_4 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_16),
	.in_i(S4_din_dly_3),
	.out_o(S4_din_dly_4)
    );

DLY_1_32b_clr inst_max_dly_1 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(S4_din),
	.out_o(max_dly_1)
    );
DLY_1_32b_clr inst_max_dly_2 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_1),
	.out_o(max_dly_2)
    );
DLY_1_32b_clr inst_max_dly_3 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_2),
	.out_o(max_dly_3)
    );
DLY_1_32b_clr inst_max_dly_4 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_3),
	.out_o(max_dly_4)
    );
DLY_1_32b_clr inst_max_dly_5 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_4),
	.out_o(max_dly_5)
    );
DLY_1_32b_clr inst_max_dly_6 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_5),
	.out_o(max_dly_6)
    );
DLY_1_32b_clr inst_max_dly_7 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_6),
	.out_o(max_dly_7)
    );
DLY_1_32b_clr inst_max_dly_8 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_7),
	.out_o(max_dly_8)
    );
DLY_1_32b_clr inst_max_dly_9 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_8),
	.out_o(max_dly_9)
    );
DLY_1_32b_clr inst_max_dly_10 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_9),
	.out_o(max_dly_10)
    );
DLY_1_32b_clr inst_max_dly_11 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_10),
	.out_o(max_dly_11)
    );
DLY_1_32b_clr inst_max_dly_12 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_11),
	.out_o(max_dly_12)
    );
DLY_1_32b_clr inst_max_dly_13 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_12),
	.out_o(max_dly_13)
    );
DLY_1_32b_clr inst_max_dly_14 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_13),
	.out_o(max_dly_14)
    );
DLY_1_32b_clr inst_max_dly_15 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_14),
	.out_o(max_dly_15)
    );
DLY_1_32b_clr inst_max_dly_16 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_15),
	.out_o(max_dly_16)
    );
DLY_1_32b_clr inst_max_dly_17 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_16),
	.out_o(max_dly_17)
    );
DLY_1_32b_clr inst_max_dly_18 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_17),
	.out_o(max_dly_18)
    );
DLY_1_32b_clr inst_max_dly_19 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_18),
	.out_o(max_dly_19)
    );
DLY_1_32b_clr inst_max_dly_20 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_19),
	.out_o(max_dly_20)
    );
DLY_1_32b_clr inst_max_dly_21 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_20),
	.out_o(max_dly_21)
    );
DLY_1_32b_clr inst_max_dly_22 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_21),
	.out_o(max_dly_22)
    );
DLY_1_32b_clr inst_max_dly_23 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_22),
	.out_o(max_dly_23)
    );
DLY_1_32b_clr inst_max_dly_24 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_23),
	.out_o(max_dly_24)
    );
DLY_1_32b_clr inst_max_dly_25 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_24),
	.out_o(max_dly_25)
    );
DLY_1_32b_clr inst_max_dly_26 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_25),
	.out_o(max_dly_26)
    );
DLY_1_32b_clr inst_max_dly_27 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_26),
	.out_o(max_dly_27)
    );
DLY_1_32b_clr inst_max_dly_28 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_27),
	.out_o(max_dly_28)
    );
DLY_1_32b_clr inst_max_dly_29 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_28),
	.out_o(max_dly_29)
    );
DLY_1_32b_clr inst_max_dly_30 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_29),
	.out_o(max_dly_30)
    );
DLY_1_32b_clr inst_max_dly_31 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_30),
	.out_o(max_dly_31)
    );
DLY_1_32b_clr inst_max_dly_32 (
    .clk_i(clk_i),
	.rst_i(max_set_zero),
	.ce_i(max_128_wr),
	.in_i(max_dly_31),
	.out_o(max_dly_32)
    );
	
DLY_1_32b inst_dout (
    .clk_i(clk_i),
	.ce_i(max_4096_wr),
	.in_i(S4_din),
	.out_o(dout_o)
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) dout_vld_inst (
      .Q(dout_vld_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(max_4096_wr)       // Data input
   );	
	
endmodule
