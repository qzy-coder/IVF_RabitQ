`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/07 11:06:14
// Design Name: 
// Module Name: Min_Exact_Dist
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
module Min_Exact_Dist(
    clk_i,
	rst_i,
	ce_i,
	
	Exact_dist_init_i,// 00 <-> normal, 01 <-> max, 10 <-> top 4 cluster.
	find_min_en_i,
    no_more_data_i,
	
	in_vld_i,
	
	in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	in_4_i,
	in_5_i,
	in_6_i,
	in_7_i,
	
	top_out_vld_o,
	
	top_0_out_o,
	top_1_out_o,
	top_2_out_o,
	top_3_out_o,
	top_4_out_o,
	top_5_out_o,
	top_6_out_o,
	top_7_out_o,
	top_8_out_o,
	top_9_out_o,
	
	find_min_end_o	
    );

    input  clk_i;
	input  rst_i;
	input  ce_i;
	
	input  [1:0] Exact_dist_init_i;
	input  find_min_en_i;	
    input  no_more_data_i;
	
    input  [7:0] in_vld_i;
	
	input  [63:0] in_0_i;
	input  [63:0] in_1_i;
	input  [63:0] in_2_i;
	input  [63:0] in_3_i;
	input  [63:0] in_4_i;
	input  [63:0] in_5_i;
	input  [63:0] in_6_i;
	input  [63:0] in_7_i;
	
	output top_out_vld_o;
	
	output [63:0] top_0_out_o;
	output [63:0] top_1_out_o;
	output [63:0] top_2_out_o;
	output [63:0] top_3_out_o;
	output [63:0] top_4_out_o;
	output [63:0] top_5_out_o;
	output [63:0] top_6_out_o;
	output [63:0] top_7_out_o;
	output [63:0] top_8_out_o;
	output [63:0] top_9_out_o;	
	
	output find_min_end_o;

    wire   [7:0] in_vld_dly_3;
	wire   [63:0] in_0_dly_3;
	wire   [63:0] in_1_dly_3;
	wire   [63:0] in_2_dly_3;
	wire   [63:0] in_3_dly_3;
	wire   [63:0] in_4_dly_3;
	wire   [63:0] in_5_dly_3;
	wire   [63:0] in_6_dly_3;
	wire   [63:0] in_7_dly_3;
	
    wire   [31:0] Cmp_0_a;
    wire   [31:0] Cmp_1_a;
    wire   [31:0] Cmp_2_a;
    wire   [31:0] Cmp_3_a;
    wire   [31:0] Cmp_4_a;
    wire   [31:0] Cmp_5_a;
    wire   [31:0] Cmp_6_a;
    wire   [31:0] Cmp_7_a;

    wire   [31:0] Cmp_00_b;
    wire   [31:0] Cmp_01_b;
    wire   [31:0] Cmp_02_b;
    wire   [31:0] Cmp_03_b;
    wire   [31:0] Cmp_04_b;
    wire   [31:0] Cmp_05_b;
    wire   [31:0] Cmp_06_b;
    wire   [31:0] Cmp_07_b;
    wire   [31:0] Cmp_08_b;
    wire   [31:0] Cmp_09_b;
    wire   [31:0] Cmp_10_b;
    wire   [31:0] Cmp_11_b;
    wire   [31:0] Cmp_12_b;
    wire   [31:0] Cmp_13_b;
    wire   [31:0] Cmp_14_b;
    wire   [31:0] Cmp_15_b;
    wire   [31:0] Cmp_16_b;
    wire   [31:0] Cmp_17_b;
    wire   [31:0] Cmp_18_b;
    wire   [31:0] Cmp_19_b;
    wire   [31:0] Cmp_20_b;
    wire   [31:0] Cmp_21_b;
    wire   [31:0] Cmp_22_b;
    wire   [31:0] Cmp_23_b;
    wire   [31:0] Cmp_24_b;
    wire   [31:0] Cmp_25_b;
    wire   [31:0] Cmp_26_b;
    wire   [31:0] Cmp_27_b;
    wire   [31:0] Cmp_28_b;
    wire   [31:0] Cmp_29_b;
    wire   [31:0] Cmp_30_b;
    wire   [31:0] Cmp_31_b;
    wire   [31:0] Cmp_32_b;
    wire   [31:0] Cmp_33_b;
    wire   [31:0] Cmp_34_b;
    wire   [31:0] Cmp_35_b;
    wire   [31:0] Cmp_36_b;
    wire   [31:0] Cmp_37_b;
    wire   [31:0] Cmp_38_b;
    wire   [31:0] Cmp_39_b;
    wire   [31:0] Cmp_40_b;
    wire   [31:0] Cmp_41_b;
    wire   [31:0] Cmp_42_b;
    wire   [31:0] Cmp_43_b;
    wire   [31:0] Cmp_44_b;
    wire   [31:0] Cmp_45_b;
    wire   [31:0] Cmp_46_b;
    wire   [31:0] Cmp_47_b;
    wire   [31:0] Cmp_48_b;
    wire   [31:0] Cmp_49_b;
    wire   [31:0] Cmp_50_b;
    wire   [31:0] Cmp_51_b;
    wire   [31:0] Cmp_52_b;
    wire   [31:0] Cmp_53_b;
    wire   [31:0] Cmp_54_b;
    wire   [31:0] Cmp_55_b;
    wire   [31:0] Cmp_56_b;
    wire   [31:0] Cmp_57_b;
    wire   [31:0] Cmp_58_b;
    wire   [31:0] Cmp_59_b;
    wire   [31:0] Cmp_60_b;
    wire   [31:0] Cmp_61_b;
    wire   [31:0] Cmp_62_b;
    wire   [31:0] Cmp_63_b;
    wire   [31:0] Cmp_64_b;
    wire   [31:0] Cmp_65_b;
    wire   [31:0] Cmp_66_b;
    wire   [31:0] Cmp_67_b;
    wire   [31:0] Cmp_68_b;
    wire   [31:0] Cmp_69_b;
    wire   [31:0] Cmp_70_b;
    wire   [31:0] Cmp_71_b;
    wire   [31:0] Cmp_72_b;
    wire   [31:0] Cmp_73_b;
    wire   [31:0] Cmp_74_b;
    wire   [31:0] Cmp_75_b;
    wire   [31:0] Cmp_76_b;
    wire   [31:0] Cmp_77_b;
    wire   [31:0] Cmp_78_b;
    wire   [31:0] Cmp_79_b;

    wire   Reg_group_00_ce;
    wire   Reg_group_01_ce;
    wire   Reg_group_02_ce;
    wire   Reg_group_03_ce;
    wire   Reg_group_10_ce;
    wire   Reg_group_11_ce;
    wire   Reg_group_12_ce;
    wire   Reg_group_13_ce;
    wire   Reg_group_20_ce;
    wire   Reg_group_21_ce;
    wire   Reg_group_22_ce;
    wire   Reg_group_23_ce;
    wire   Reg_group_30_ce;
    wire   Reg_group_31_ce;
    wire   Reg_group_32_ce;
    wire   Reg_group_33_ce;
    wire   Reg_group_40_ce;
    wire   Reg_group_41_ce;
    wire   Reg_group_42_ce;
    wire   Reg_group_43_ce;
    wire   Reg_group_50_ce;
    wire   Reg_group_51_ce;
    wire   Reg_group_52_ce;
    wire   Reg_group_53_ce;
    wire   Reg_group_60_ce;
    wire   Reg_group_61_ce;
    wire   Reg_group_62_ce;
    wire   Reg_group_63_ce;
    wire   Reg_group_70_ce;
    wire   Reg_group_71_ce;
    wire   Reg_group_72_ce;
    wire   Reg_group_73_ce;
	
    wire   [63:0] Reg_group_00_din_0;
    wire   [63:0] Reg_group_00_din_1;
    wire   [63:0] Reg_group_00_din_2;
    wire   [63:0] Reg_group_00_din_3;
    wire   [63:0] Reg_group_00_din_4;
    wire   [63:0] Reg_group_00_din_5;
    wire   [63:0] Reg_group_00_din_6;
    wire   [63:0] Reg_group_00_din_7;
    wire   [63:0] Reg_group_00_din_8;
    wire   [63:0] Reg_group_00_din_9;
    wire   [63:0] Reg_group_01_din_0;
    wire   [63:0] Reg_group_01_din_1;
    wire   [63:0] Reg_group_01_din_2;
    wire   [63:0] Reg_group_01_din_3;
    wire   [63:0] Reg_group_01_din_4;
    wire   [63:0] Reg_group_01_din_5;
    wire   [63:0] Reg_group_01_din_6;
    wire   [63:0] Reg_group_01_din_7;
    wire   [63:0] Reg_group_01_din_8;
    wire   [63:0] Reg_group_01_din_9;
    wire   [63:0] Reg_group_02_din_0;
    wire   [63:0] Reg_group_02_din_1;
    wire   [63:0] Reg_group_02_din_2;
    wire   [63:0] Reg_group_02_din_3;
    wire   [63:0] Reg_group_02_din_4;
    wire   [63:0] Reg_group_02_din_5;
    wire   [63:0] Reg_group_02_din_6;
    wire   [63:0] Reg_group_02_din_7;
    wire   [63:0] Reg_group_02_din_8;
    wire   [63:0] Reg_group_02_din_9;
    wire   [63:0] Reg_group_03_din_0;
    wire   [63:0] Reg_group_03_din_1;
    wire   [63:0] Reg_group_03_din_2;
    wire   [63:0] Reg_group_03_din_3;
    wire   [63:0] Reg_group_03_din_4;
    wire   [63:0] Reg_group_03_din_5;
    wire   [63:0] Reg_group_03_din_6;
    wire   [63:0] Reg_group_03_din_7;
    wire   [63:0] Reg_group_03_din_8;
    wire   [63:0] Reg_group_03_din_9;

    wire   [63:0] Reg_group_10_din_0;
    wire   [63:0] Reg_group_10_din_1;
    wire   [63:0] Reg_group_10_din_2;
    wire   [63:0] Reg_group_10_din_3;
    wire   [63:0] Reg_group_10_din_4;
    wire   [63:0] Reg_group_10_din_5;
    wire   [63:0] Reg_group_10_din_6;
    wire   [63:0] Reg_group_10_din_7;
    wire   [63:0] Reg_group_10_din_8;
    wire   [63:0] Reg_group_10_din_9;
    wire   [63:0] Reg_group_11_din_0;
    wire   [63:0] Reg_group_11_din_1;
    wire   [63:0] Reg_group_11_din_2;
    wire   [63:0] Reg_group_11_din_3;
    wire   [63:0] Reg_group_11_din_4;
    wire   [63:0] Reg_group_11_din_5;
    wire   [63:0] Reg_group_11_din_6;
    wire   [63:0] Reg_group_11_din_7;
    wire   [63:0] Reg_group_11_din_8;
    wire   [63:0] Reg_group_11_din_9;
    wire   [63:0] Reg_group_12_din_0;
    wire   [63:0] Reg_group_12_din_1;
    wire   [63:0] Reg_group_12_din_2;
    wire   [63:0] Reg_group_12_din_3;
    wire   [63:0] Reg_group_12_din_4;
    wire   [63:0] Reg_group_12_din_5;
    wire   [63:0] Reg_group_12_din_6;
    wire   [63:0] Reg_group_12_din_7;
    wire   [63:0] Reg_group_12_din_8;
    wire   [63:0] Reg_group_12_din_9;
    wire   [63:0] Reg_group_13_din_0;
    wire   [63:0] Reg_group_13_din_1;
    wire   [63:0] Reg_group_13_din_2;
    wire   [63:0] Reg_group_13_din_3;
    wire   [63:0] Reg_group_13_din_4;
    wire   [63:0] Reg_group_13_din_5;
    wire   [63:0] Reg_group_13_din_6;
    wire   [63:0] Reg_group_13_din_7;
    wire   [63:0] Reg_group_13_din_8;
    wire   [63:0] Reg_group_13_din_9;

    wire   [63:0] Reg_group_20_din_0;
    wire   [63:0] Reg_group_20_din_1;
    wire   [63:0] Reg_group_20_din_2;
    wire   [63:0] Reg_group_20_din_3;
    wire   [63:0] Reg_group_20_din_4;
    wire   [63:0] Reg_group_20_din_5;
    wire   [63:0] Reg_group_20_din_6;
    wire   [63:0] Reg_group_20_din_7;
    wire   [63:0] Reg_group_20_din_8;
    wire   [63:0] Reg_group_20_din_9;
    wire   [63:0] Reg_group_21_din_0;
    wire   [63:0] Reg_group_21_din_1;
    wire   [63:0] Reg_group_21_din_2;
    wire   [63:0] Reg_group_21_din_3;
    wire   [63:0] Reg_group_21_din_4;
    wire   [63:0] Reg_group_21_din_5;
    wire   [63:0] Reg_group_21_din_6;
    wire   [63:0] Reg_group_21_din_7;
    wire   [63:0] Reg_group_21_din_8;
    wire   [63:0] Reg_group_21_din_9;
    wire   [63:0] Reg_group_22_din_0;
    wire   [63:0] Reg_group_22_din_1;
    wire   [63:0] Reg_group_22_din_2;
    wire   [63:0] Reg_group_22_din_3;
    wire   [63:0] Reg_group_22_din_4;
    wire   [63:0] Reg_group_22_din_5;
    wire   [63:0] Reg_group_22_din_6;
    wire   [63:0] Reg_group_22_din_7;
    wire   [63:0] Reg_group_22_din_8;
    wire   [63:0] Reg_group_22_din_9;
    wire   [63:0] Reg_group_23_din_0;
    wire   [63:0] Reg_group_23_din_1;
    wire   [63:0] Reg_group_23_din_2;
    wire   [63:0] Reg_group_23_din_3;
    wire   [63:0] Reg_group_23_din_4;
    wire   [63:0] Reg_group_23_din_5;
    wire   [63:0] Reg_group_23_din_6;
    wire   [63:0] Reg_group_23_din_7;
    wire   [63:0] Reg_group_23_din_8;
    wire   [63:0] Reg_group_23_din_9;

    wire   [63:0] Reg_group_30_din_0;
    wire   [63:0] Reg_group_30_din_1;
    wire   [63:0] Reg_group_30_din_2;
    wire   [63:0] Reg_group_30_din_3;
    wire   [63:0] Reg_group_30_din_4;
    wire   [63:0] Reg_group_30_din_5;
    wire   [63:0] Reg_group_30_din_6;
    wire   [63:0] Reg_group_30_din_7;
    wire   [63:0] Reg_group_30_din_8;
    wire   [63:0] Reg_group_30_din_9;
    wire   [63:0] Reg_group_31_din_0;
    wire   [63:0] Reg_group_31_din_1;
    wire   [63:0] Reg_group_31_din_2;
    wire   [63:0] Reg_group_31_din_3;
    wire   [63:0] Reg_group_31_din_4;
    wire   [63:0] Reg_group_31_din_5;
    wire   [63:0] Reg_group_31_din_6;
    wire   [63:0] Reg_group_31_din_7;
    wire   [63:0] Reg_group_31_din_8;
    wire   [63:0] Reg_group_31_din_9;
    wire   [63:0] Reg_group_32_din_0;
    wire   [63:0] Reg_group_32_din_1;
    wire   [63:0] Reg_group_32_din_2;
    wire   [63:0] Reg_group_32_din_3;
    wire   [63:0] Reg_group_32_din_4;
    wire   [63:0] Reg_group_32_din_5;
    wire   [63:0] Reg_group_32_din_6;
    wire   [63:0] Reg_group_32_din_7;
    wire   [63:0] Reg_group_32_din_8;
    wire   [63:0] Reg_group_32_din_9;
    wire   [63:0] Reg_group_33_din_0;
    wire   [63:0] Reg_group_33_din_1;
    wire   [63:0] Reg_group_33_din_2;
    wire   [63:0] Reg_group_33_din_3;
    wire   [63:0] Reg_group_33_din_4;
    wire   [63:0] Reg_group_33_din_5;
    wire   [63:0] Reg_group_33_din_6;
    wire   [63:0] Reg_group_33_din_7;
    wire   [63:0] Reg_group_33_din_8;
    wire   [63:0] Reg_group_33_din_9;

    wire   [63:0] Reg_group_40_din_0;
    wire   [63:0] Reg_group_40_din_1;
    wire   [63:0] Reg_group_40_din_2;
    wire   [63:0] Reg_group_40_din_3;
    wire   [63:0] Reg_group_40_din_4;
    wire   [63:0] Reg_group_40_din_5;
    wire   [63:0] Reg_group_40_din_6;
    wire   [63:0] Reg_group_40_din_7;
    wire   [63:0] Reg_group_40_din_8;
    wire   [63:0] Reg_group_40_din_9;
    wire   [63:0] Reg_group_41_din_0;
    wire   [63:0] Reg_group_41_din_1;
    wire   [63:0] Reg_group_41_din_2;
    wire   [63:0] Reg_group_41_din_3;
    wire   [63:0] Reg_group_41_din_4;
    wire   [63:0] Reg_group_41_din_5;
    wire   [63:0] Reg_group_41_din_6;
    wire   [63:0] Reg_group_41_din_7;
    wire   [63:0] Reg_group_41_din_8;
    wire   [63:0] Reg_group_41_din_9;
    wire   [63:0] Reg_group_42_din_0;
    wire   [63:0] Reg_group_42_din_1;
    wire   [63:0] Reg_group_42_din_2;
    wire   [63:0] Reg_group_42_din_3;
    wire   [63:0] Reg_group_42_din_4;
    wire   [63:0] Reg_group_42_din_5;
    wire   [63:0] Reg_group_42_din_6;
    wire   [63:0] Reg_group_42_din_7;
    wire   [63:0] Reg_group_42_din_8;
    wire   [63:0] Reg_group_42_din_9;
    wire   [63:0] Reg_group_43_din_0;
    wire   [63:0] Reg_group_43_din_1;
    wire   [63:0] Reg_group_43_din_2;
    wire   [63:0] Reg_group_43_din_3;
    wire   [63:0] Reg_group_43_din_4;
    wire   [63:0] Reg_group_43_din_5;
    wire   [63:0] Reg_group_43_din_6;
    wire   [63:0] Reg_group_43_din_7;
    wire   [63:0] Reg_group_43_din_8;
    wire   [63:0] Reg_group_43_din_9;

    wire   [63:0] Reg_group_50_din_0;
    wire   [63:0] Reg_group_50_din_1;
    wire   [63:0] Reg_group_50_din_2;
    wire   [63:0] Reg_group_50_din_3;
    wire   [63:0] Reg_group_50_din_4;
    wire   [63:0] Reg_group_50_din_5;
    wire   [63:0] Reg_group_50_din_6;
    wire   [63:0] Reg_group_50_din_7;
    wire   [63:0] Reg_group_50_din_8;
    wire   [63:0] Reg_group_50_din_9;
    wire   [63:0] Reg_group_51_din_0;
    wire   [63:0] Reg_group_51_din_1;
    wire   [63:0] Reg_group_51_din_2;
    wire   [63:0] Reg_group_51_din_3;
    wire   [63:0] Reg_group_51_din_4;
    wire   [63:0] Reg_group_51_din_5;
    wire   [63:0] Reg_group_51_din_6;
    wire   [63:0] Reg_group_51_din_7;
    wire   [63:0] Reg_group_51_din_8;
    wire   [63:0] Reg_group_51_din_9;
    wire   [63:0] Reg_group_52_din_0;
    wire   [63:0] Reg_group_52_din_1;
    wire   [63:0] Reg_group_52_din_2;
    wire   [63:0] Reg_group_52_din_3;
    wire   [63:0] Reg_group_52_din_4;
    wire   [63:0] Reg_group_52_din_5;
    wire   [63:0] Reg_group_52_din_6;
    wire   [63:0] Reg_group_52_din_7;
    wire   [63:0] Reg_group_52_din_8;
    wire   [63:0] Reg_group_52_din_9;
    wire   [63:0] Reg_group_53_din_0;
    wire   [63:0] Reg_group_53_din_1;
    wire   [63:0] Reg_group_53_din_2;
    wire   [63:0] Reg_group_53_din_3;
    wire   [63:0] Reg_group_53_din_4;
    wire   [63:0] Reg_group_53_din_5;
    wire   [63:0] Reg_group_53_din_6;
    wire   [63:0] Reg_group_53_din_7;
    wire   [63:0] Reg_group_53_din_8;
    wire   [63:0] Reg_group_53_din_9;

    wire   [63:0] Reg_group_60_din_0;
    wire   [63:0] Reg_group_60_din_1;
    wire   [63:0] Reg_group_60_din_2;
    wire   [63:0] Reg_group_60_din_3;
    wire   [63:0] Reg_group_60_din_4;
    wire   [63:0] Reg_group_60_din_5;
    wire   [63:0] Reg_group_60_din_6;
    wire   [63:0] Reg_group_60_din_7;
    wire   [63:0] Reg_group_60_din_8;
    wire   [63:0] Reg_group_60_din_9;
    wire   [63:0] Reg_group_61_din_0;
    wire   [63:0] Reg_group_61_din_1;
    wire   [63:0] Reg_group_61_din_2;
    wire   [63:0] Reg_group_61_din_3;
    wire   [63:0] Reg_group_61_din_4;
    wire   [63:0] Reg_group_61_din_5;
    wire   [63:0] Reg_group_61_din_6;
    wire   [63:0] Reg_group_61_din_7;
    wire   [63:0] Reg_group_61_din_8;
    wire   [63:0] Reg_group_61_din_9;
    wire   [63:0] Reg_group_62_din_0;
    wire   [63:0] Reg_group_62_din_1;
    wire   [63:0] Reg_group_62_din_2;
    wire   [63:0] Reg_group_62_din_3;
    wire   [63:0] Reg_group_62_din_4;
    wire   [63:0] Reg_group_62_din_5;
    wire   [63:0] Reg_group_62_din_6;
    wire   [63:0] Reg_group_62_din_7;
    wire   [63:0] Reg_group_62_din_8;
    wire   [63:0] Reg_group_62_din_9;
    wire   [63:0] Reg_group_63_din_0;
    wire   [63:0] Reg_group_63_din_1;
    wire   [63:0] Reg_group_63_din_2;
    wire   [63:0] Reg_group_63_din_3;
    wire   [63:0] Reg_group_63_din_4;
    wire   [63:0] Reg_group_63_din_5;
    wire   [63:0] Reg_group_63_din_6;
    wire   [63:0] Reg_group_63_din_7;
    wire   [63:0] Reg_group_63_din_8;
    wire   [63:0] Reg_group_63_din_9;

    wire   [63:0] Reg_group_70_din_0;
    wire   [63:0] Reg_group_70_din_1;
    wire   [63:0] Reg_group_70_din_2;
    wire   [63:0] Reg_group_70_din_3;
    wire   [63:0] Reg_group_70_din_4;
    wire   [63:0] Reg_group_70_din_5;
    wire   [63:0] Reg_group_70_din_6;
    wire   [63:0] Reg_group_70_din_7;
    wire   [63:0] Reg_group_70_din_8;
    wire   [63:0] Reg_group_70_din_9;
    wire   [63:0] Reg_group_71_din_0;
    wire   [63:0] Reg_group_71_din_1;
    wire   [63:0] Reg_group_71_din_2;
    wire   [63:0] Reg_group_71_din_3;
    wire   [63:0] Reg_group_71_din_4;
    wire   [63:0] Reg_group_71_din_5;
    wire   [63:0] Reg_group_71_din_6;
    wire   [63:0] Reg_group_71_din_7;
    wire   [63:0] Reg_group_71_din_8;
    wire   [63:0] Reg_group_71_din_9;
    wire   [63:0] Reg_group_72_din_0;
    wire   [63:0] Reg_group_72_din_1;
    wire   [63:0] Reg_group_72_din_2;
    wire   [63:0] Reg_group_72_din_3;
    wire   [63:0] Reg_group_72_din_4;
    wire   [63:0] Reg_group_72_din_5;
    wire   [63:0] Reg_group_72_din_6;
    wire   [63:0] Reg_group_72_din_7;
    wire   [63:0] Reg_group_72_din_8;
    wire   [63:0] Reg_group_72_din_9;
    wire   [63:0] Reg_group_73_din_0;
    wire   [63:0] Reg_group_73_din_1;
    wire   [63:0] Reg_group_73_din_2;
    wire   [63:0] Reg_group_73_din_3;
    wire   [63:0] Reg_group_73_din_4;
    wire   [63:0] Reg_group_73_din_5;
    wire   [63:0] Reg_group_73_din_6;
    wire   [63:0] Reg_group_73_din_7;
    wire   [63:0] Reg_group_73_din_8;
    wire   [63:0] Reg_group_73_din_9;

    wire   [63:0] Reg_group_00_dout_0;
    wire   [63:0] Reg_group_00_dout_1;
    wire   [63:0] Reg_group_00_dout_2;
    wire   [63:0] Reg_group_00_dout_3;
    wire   [63:0] Reg_group_00_dout_4;
    wire   [63:0] Reg_group_00_dout_5;
    wire   [63:0] Reg_group_00_dout_6;
    wire   [63:0] Reg_group_00_dout_7;
    wire   [63:0] Reg_group_00_dout_8;
    wire   [63:0] Reg_group_00_dout_9;
    wire   [63:0] Reg_group_01_dout_0;
    wire   [63:0] Reg_group_01_dout_1;
    wire   [63:0] Reg_group_01_dout_2;
    wire   [63:0] Reg_group_01_dout_3;
    wire   [63:0] Reg_group_01_dout_4;
    wire   [63:0] Reg_group_01_dout_5;
    wire   [63:0] Reg_group_01_dout_6;
    wire   [63:0] Reg_group_01_dout_7;
    wire   [63:0] Reg_group_01_dout_8;
    wire   [63:0] Reg_group_01_dout_9;
    wire   [63:0] Reg_group_02_dout_0;
    wire   [63:0] Reg_group_02_dout_1;
    wire   [63:0] Reg_group_02_dout_2;
    wire   [63:0] Reg_group_02_dout_3;
    wire   [63:0] Reg_group_02_dout_4;
    wire   [63:0] Reg_group_02_dout_5;
    wire   [63:0] Reg_group_02_dout_6;
    wire   [63:0] Reg_group_02_dout_7;
    wire   [63:0] Reg_group_02_dout_8;
    wire   [63:0] Reg_group_02_dout_9;
    wire   [63:0] Reg_group_03_dout_0;
    wire   [63:0] Reg_group_03_dout_1;
    wire   [63:0] Reg_group_03_dout_2;
    wire   [63:0] Reg_group_03_dout_3;
    wire   [63:0] Reg_group_03_dout_4;
    wire   [63:0] Reg_group_03_dout_5;
    wire   [63:0] Reg_group_03_dout_6;
    wire   [63:0] Reg_group_03_dout_7;
    wire   [63:0] Reg_group_03_dout_8;
    wire   [63:0] Reg_group_03_dout_9;

    wire   [63:0] Reg_group_10_dout_0;
    wire   [63:0] Reg_group_10_dout_1;
    wire   [63:0] Reg_group_10_dout_2;
    wire   [63:0] Reg_group_10_dout_3;
    wire   [63:0] Reg_group_10_dout_4;
    wire   [63:0] Reg_group_10_dout_5;
    wire   [63:0] Reg_group_10_dout_6;
    wire   [63:0] Reg_group_10_dout_7;
    wire   [63:0] Reg_group_10_dout_8;
    wire   [63:0] Reg_group_10_dout_9;
    wire   [63:0] Reg_group_11_dout_0;
    wire   [63:0] Reg_group_11_dout_1;
    wire   [63:0] Reg_group_11_dout_2;
    wire   [63:0] Reg_group_11_dout_3;
    wire   [63:0] Reg_group_11_dout_4;
    wire   [63:0] Reg_group_11_dout_5;
    wire   [63:0] Reg_group_11_dout_6;
    wire   [63:0] Reg_group_11_dout_7;
    wire   [63:0] Reg_group_11_dout_8;
    wire   [63:0] Reg_group_11_dout_9;
    wire   [63:0] Reg_group_12_dout_0;
    wire   [63:0] Reg_group_12_dout_1;
    wire   [63:0] Reg_group_12_dout_2;
    wire   [63:0] Reg_group_12_dout_3;
    wire   [63:0] Reg_group_12_dout_4;
    wire   [63:0] Reg_group_12_dout_5;
    wire   [63:0] Reg_group_12_dout_6;
    wire   [63:0] Reg_group_12_dout_7;
    wire   [63:0] Reg_group_12_dout_8;
    wire   [63:0] Reg_group_12_dout_9;
    wire   [63:0] Reg_group_13_dout_0;
    wire   [63:0] Reg_group_13_dout_1;
    wire   [63:0] Reg_group_13_dout_2;
    wire   [63:0] Reg_group_13_dout_3;
    wire   [63:0] Reg_group_13_dout_4;
    wire   [63:0] Reg_group_13_dout_5;
    wire   [63:0] Reg_group_13_dout_6;
    wire   [63:0] Reg_group_13_dout_7;
    wire   [63:0] Reg_group_13_dout_8;
    wire   [63:0] Reg_group_13_dout_9;

    wire   [63:0] Reg_group_20_dout_0;
    wire   [63:0] Reg_group_20_dout_1;
    wire   [63:0] Reg_group_20_dout_2;
    wire   [63:0] Reg_group_20_dout_3;
    wire   [63:0] Reg_group_20_dout_4;
    wire   [63:0] Reg_group_20_dout_5;
    wire   [63:0] Reg_group_20_dout_6;
    wire   [63:0] Reg_group_20_dout_7;
    wire   [63:0] Reg_group_20_dout_8;
    wire   [63:0] Reg_group_20_dout_9;
    wire   [63:0] Reg_group_21_dout_0;
    wire   [63:0] Reg_group_21_dout_1;
    wire   [63:0] Reg_group_21_dout_2;
    wire   [63:0] Reg_group_21_dout_3;
    wire   [63:0] Reg_group_21_dout_4;
    wire   [63:0] Reg_group_21_dout_5;
    wire   [63:0] Reg_group_21_dout_6;
    wire   [63:0] Reg_group_21_dout_7;
    wire   [63:0] Reg_group_21_dout_8;
    wire   [63:0] Reg_group_21_dout_9;
    wire   [63:0] Reg_group_22_dout_0;
    wire   [63:0] Reg_group_22_dout_1;
    wire   [63:0] Reg_group_22_dout_2;
    wire   [63:0] Reg_group_22_dout_3;
    wire   [63:0] Reg_group_22_dout_4;
    wire   [63:0] Reg_group_22_dout_5;
    wire   [63:0] Reg_group_22_dout_6;
    wire   [63:0] Reg_group_22_dout_7;
    wire   [63:0] Reg_group_22_dout_8;
    wire   [63:0] Reg_group_22_dout_9;
    wire   [63:0] Reg_group_23_dout_0;
    wire   [63:0] Reg_group_23_dout_1;
    wire   [63:0] Reg_group_23_dout_2;
    wire   [63:0] Reg_group_23_dout_3;
    wire   [63:0] Reg_group_23_dout_4;
    wire   [63:0] Reg_group_23_dout_5;
    wire   [63:0] Reg_group_23_dout_6;
    wire   [63:0] Reg_group_23_dout_7;
    wire   [63:0] Reg_group_23_dout_8;
    wire   [63:0] Reg_group_23_dout_9;

    wire   [63:0] Reg_group_30_dout_0;
    wire   [63:0] Reg_group_30_dout_1;
    wire   [63:0] Reg_group_30_dout_2;
    wire   [63:0] Reg_group_30_dout_3;
    wire   [63:0] Reg_group_30_dout_4;
    wire   [63:0] Reg_group_30_dout_5;
    wire   [63:0] Reg_group_30_dout_6;
    wire   [63:0] Reg_group_30_dout_7;
    wire   [63:0] Reg_group_30_dout_8;
    wire   [63:0] Reg_group_30_dout_9;
    wire   [63:0] Reg_group_31_dout_0;
    wire   [63:0] Reg_group_31_dout_1;
    wire   [63:0] Reg_group_31_dout_2;
    wire   [63:0] Reg_group_31_dout_3;
    wire   [63:0] Reg_group_31_dout_4;
    wire   [63:0] Reg_group_31_dout_5;
    wire   [63:0] Reg_group_31_dout_6;
    wire   [63:0] Reg_group_31_dout_7;
    wire   [63:0] Reg_group_31_dout_8;
    wire   [63:0] Reg_group_31_dout_9;
    wire   [63:0] Reg_group_32_dout_0;
    wire   [63:0] Reg_group_32_dout_1;
    wire   [63:0] Reg_group_32_dout_2;
    wire   [63:0] Reg_group_32_dout_3;
    wire   [63:0] Reg_group_32_dout_4;
    wire   [63:0] Reg_group_32_dout_5;
    wire   [63:0] Reg_group_32_dout_6;
    wire   [63:0] Reg_group_32_dout_7;
    wire   [63:0] Reg_group_32_dout_8;
    wire   [63:0] Reg_group_32_dout_9;
    wire   [63:0] Reg_group_33_dout_0;
    wire   [63:0] Reg_group_33_dout_1;
    wire   [63:0] Reg_group_33_dout_2;
    wire   [63:0] Reg_group_33_dout_3;
    wire   [63:0] Reg_group_33_dout_4;
    wire   [63:0] Reg_group_33_dout_5;
    wire   [63:0] Reg_group_33_dout_6;
    wire   [63:0] Reg_group_33_dout_7;
    wire   [63:0] Reg_group_33_dout_8;
    wire   [63:0] Reg_group_33_dout_9;

    wire   [63:0] Reg_group_40_dout_0;
    wire   [63:0] Reg_group_40_dout_1;
    wire   [63:0] Reg_group_40_dout_2;
    wire   [63:0] Reg_group_40_dout_3;
    wire   [63:0] Reg_group_40_dout_4;
    wire   [63:0] Reg_group_40_dout_5;
    wire   [63:0] Reg_group_40_dout_6;
    wire   [63:0] Reg_group_40_dout_7;
    wire   [63:0] Reg_group_40_dout_8;
    wire   [63:0] Reg_group_40_dout_9;
    wire   [63:0] Reg_group_41_dout_0;
    wire   [63:0] Reg_group_41_dout_1;
    wire   [63:0] Reg_group_41_dout_2;
    wire   [63:0] Reg_group_41_dout_3;
    wire   [63:0] Reg_group_41_dout_4;
    wire   [63:0] Reg_group_41_dout_5;
    wire   [63:0] Reg_group_41_dout_6;
    wire   [63:0] Reg_group_41_dout_7;
    wire   [63:0] Reg_group_41_dout_8;
    wire   [63:0] Reg_group_41_dout_9;
    wire   [63:0] Reg_group_42_dout_0;
    wire   [63:0] Reg_group_42_dout_1;
    wire   [63:0] Reg_group_42_dout_2;
    wire   [63:0] Reg_group_42_dout_3;
    wire   [63:0] Reg_group_42_dout_4;
    wire   [63:0] Reg_group_42_dout_5;
    wire   [63:0] Reg_group_42_dout_6;
    wire   [63:0] Reg_group_42_dout_7;
    wire   [63:0] Reg_group_42_dout_8;
    wire   [63:0] Reg_group_42_dout_9;
    wire   [63:0] Reg_group_43_dout_0;
    wire   [63:0] Reg_group_43_dout_1;
    wire   [63:0] Reg_group_43_dout_2;
    wire   [63:0] Reg_group_43_dout_3;
    wire   [63:0] Reg_group_43_dout_4;
    wire   [63:0] Reg_group_43_dout_5;
    wire   [63:0] Reg_group_43_dout_6;
    wire   [63:0] Reg_group_43_dout_7;
    wire   [63:0] Reg_group_43_dout_8;
    wire   [63:0] Reg_group_43_dout_9;

    wire   [63:0] Reg_group_50_dout_0;
    wire   [63:0] Reg_group_50_dout_1;
    wire   [63:0] Reg_group_50_dout_2;
    wire   [63:0] Reg_group_50_dout_3;
    wire   [63:0] Reg_group_50_dout_4;
    wire   [63:0] Reg_group_50_dout_5;
    wire   [63:0] Reg_group_50_dout_6;
    wire   [63:0] Reg_group_50_dout_7;
    wire   [63:0] Reg_group_50_dout_8;
    wire   [63:0] Reg_group_50_dout_9;
    wire   [63:0] Reg_group_51_dout_0;
    wire   [63:0] Reg_group_51_dout_1;
    wire   [63:0] Reg_group_51_dout_2;
    wire   [63:0] Reg_group_51_dout_3;
    wire   [63:0] Reg_group_51_dout_4;
    wire   [63:0] Reg_group_51_dout_5;
    wire   [63:0] Reg_group_51_dout_6;
    wire   [63:0] Reg_group_51_dout_7;
    wire   [63:0] Reg_group_51_dout_8;
    wire   [63:0] Reg_group_51_dout_9;
    wire   [63:0] Reg_group_52_dout_0;
    wire   [63:0] Reg_group_52_dout_1;
    wire   [63:0] Reg_group_52_dout_2;
    wire   [63:0] Reg_group_52_dout_3;
    wire   [63:0] Reg_group_52_dout_4;
    wire   [63:0] Reg_group_52_dout_5;
    wire   [63:0] Reg_group_52_dout_6;
    wire   [63:0] Reg_group_52_dout_7;
    wire   [63:0] Reg_group_52_dout_8;
    wire   [63:0] Reg_group_52_dout_9;
    wire   [63:0] Reg_group_53_dout_0;
    wire   [63:0] Reg_group_53_dout_1;
    wire   [63:0] Reg_group_53_dout_2;
    wire   [63:0] Reg_group_53_dout_3;
    wire   [63:0] Reg_group_53_dout_4;
    wire   [63:0] Reg_group_53_dout_5;
    wire   [63:0] Reg_group_53_dout_6;
    wire   [63:0] Reg_group_53_dout_7;
    wire   [63:0] Reg_group_53_dout_8;
    wire   [63:0] Reg_group_53_dout_9;

    wire   [63:0] Reg_group_60_dout_0;
    wire   [63:0] Reg_group_60_dout_1;
    wire   [63:0] Reg_group_60_dout_2;
    wire   [63:0] Reg_group_60_dout_3;
    wire   [63:0] Reg_group_60_dout_4;
    wire   [63:0] Reg_group_60_dout_5;
    wire   [63:0] Reg_group_60_dout_6;
    wire   [63:0] Reg_group_60_dout_7;
    wire   [63:0] Reg_group_60_dout_8;
    wire   [63:0] Reg_group_60_dout_9;
    wire   [63:0] Reg_group_61_dout_0;
    wire   [63:0] Reg_group_61_dout_1;
    wire   [63:0] Reg_group_61_dout_2;
    wire   [63:0] Reg_group_61_dout_3;
    wire   [63:0] Reg_group_61_dout_4;
    wire   [63:0] Reg_group_61_dout_5;
    wire   [63:0] Reg_group_61_dout_6;
    wire   [63:0] Reg_group_61_dout_7;
    wire   [63:0] Reg_group_61_dout_8;
    wire   [63:0] Reg_group_61_dout_9;
    wire   [63:0] Reg_group_62_dout_0;
    wire   [63:0] Reg_group_62_dout_1;
    wire   [63:0] Reg_group_62_dout_2;
    wire   [63:0] Reg_group_62_dout_3;
    wire   [63:0] Reg_group_62_dout_4;
    wire   [63:0] Reg_group_62_dout_5;
    wire   [63:0] Reg_group_62_dout_6;
    wire   [63:0] Reg_group_62_dout_7;
    wire   [63:0] Reg_group_62_dout_8;
    wire   [63:0] Reg_group_62_dout_9;
    wire   [63:0] Reg_group_63_dout_0;
    wire   [63:0] Reg_group_63_dout_1;
    wire   [63:0] Reg_group_63_dout_2;
    wire   [63:0] Reg_group_63_dout_3;
    wire   [63:0] Reg_group_63_dout_4;
    wire   [63:0] Reg_group_63_dout_5;
    wire   [63:0] Reg_group_63_dout_6;
    wire   [63:0] Reg_group_63_dout_7;
    wire   [63:0] Reg_group_63_dout_8;
    wire   [63:0] Reg_group_63_dout_9;

    wire   [63:0] Reg_group_70_dout_0;
    wire   [63:0] Reg_group_70_dout_1;
    wire   [63:0] Reg_group_70_dout_2;
    wire   [63:0] Reg_group_70_dout_3;
    wire   [63:0] Reg_group_70_dout_4;
    wire   [63:0] Reg_group_70_dout_5;
    wire   [63:0] Reg_group_70_dout_6;
    wire   [63:0] Reg_group_70_dout_7;
    wire   [63:0] Reg_group_70_dout_8;
    wire   [63:0] Reg_group_70_dout_9;
    wire   [63:0] Reg_group_71_dout_0;
    wire   [63:0] Reg_group_71_dout_1;
    wire   [63:0] Reg_group_71_dout_2;
    wire   [63:0] Reg_group_71_dout_3;
    wire   [63:0] Reg_group_71_dout_4;
    wire   [63:0] Reg_group_71_dout_5;
    wire   [63:0] Reg_group_71_dout_6;
    wire   [63:0] Reg_group_71_dout_7;
    wire   [63:0] Reg_group_71_dout_8;
    wire   [63:0] Reg_group_71_dout_9;
    wire   [63:0] Reg_group_72_dout_0;
    wire   [63:0] Reg_group_72_dout_1;
    wire   [63:0] Reg_group_72_dout_2;
    wire   [63:0] Reg_group_72_dout_3;
    wire   [63:0] Reg_group_72_dout_4;
    wire   [63:0] Reg_group_72_dout_5;
    wire   [63:0] Reg_group_72_dout_6;
    wire   [63:0] Reg_group_72_dout_7;
    wire   [63:0] Reg_group_72_dout_8;
    wire   [63:0] Reg_group_72_dout_9;
    wire   [63:0] Reg_group_73_dout_0;
    wire   [63:0] Reg_group_73_dout_1;
    wire   [63:0] Reg_group_73_dout_2;
    wire   [63:0] Reg_group_73_dout_3;
    wire   [63:0] Reg_group_73_dout_4;
    wire   [63:0] Reg_group_73_dout_5;
    wire   [63:0] Reg_group_73_dout_6;
    wire   [63:0] Reg_group_73_dout_7;
    wire   [63:0] Reg_group_73_dout_8;
    wire   [63:0] Reg_group_73_dout_9;

    wire   [63:0] Reg_group_00_dout;    
    wire   [63:0] Reg_group_01_dout;    
    wire   [63:0] Reg_group_02_dout;    
    wire   [63:0] Reg_group_03_dout;  
    wire   [63:0] Reg_group_10_dout;    
    wire   [63:0] Reg_group_11_dout;    
    wire   [63:0] Reg_group_12_dout;    
    wire   [63:0] Reg_group_13_dout; 
    wire   [63:0] Reg_group_20_dout;    
    wire   [63:0] Reg_group_21_dout;    
    wire   [63:0] Reg_group_22_dout;    
    wire   [63:0] Reg_group_23_dout;  
    wire   [63:0] Reg_group_30_dout;    
    wire   [63:0] Reg_group_31_dout;    
    wire   [63:0] Reg_group_32_dout;    
    wire   [63:0] Reg_group_33_dout;    
    wire   [63:0] Reg_group_40_dout;    
    wire   [63:0] Reg_group_41_dout;    
    wire   [63:0] Reg_group_42_dout;    
    wire   [63:0] Reg_group_43_dout;  
    wire   [63:0] Reg_group_50_dout;    
    wire   [63:0] Reg_group_51_dout;    
    wire   [63:0] Reg_group_52_dout;    
    wire   [63:0] Reg_group_53_dout; 
    wire   [63:0] Reg_group_60_dout;    
    wire   [63:0] Reg_group_61_dout;    
    wire   [63:0] Reg_group_62_dout;    
    wire   [63:0] Reg_group_63_dout;  
    wire   [63:0] Reg_group_70_dout;    
    wire   [63:0] Reg_group_71_dout;    
    wire   [63:0] Reg_group_72_dout;    
    wire   [63:0] Reg_group_73_dout;    

    wire   [63:0] Reg_group_0_dout;    
    wire   [63:0] Reg_group_1_dout;    
    wire   [63:0] Reg_group_2_dout;    
    wire   [63:0] Reg_group_3_dout;  
    wire   [63:0] Reg_group_4_dout;    
    wire   [63:0] Reg_group_5_dout;    
    wire   [63:0] Reg_group_6_dout;    
    wire   [63:0] Reg_group_7_dout;  

    wire   [63:0] Reg_group_0_dout_dly_3;    
    wire   [63:0] Reg_group_1_dout_dly_3;    
    wire   [63:0] Reg_group_2_dout_dly_3;    
    wire   [63:0] Reg_group_3_dout_dly_3;  
    wire   [63:0] Reg_group_4_dout_dly_3;    
    wire   [63:0] Reg_group_5_dout_dly_3;    
    wire   [63:0] Reg_group_6_dout_dly_3;    
    wire   [63:0] Reg_group_7_dout_dly_3; 

	wire   [63:0] min_of_32_dly_1;
	wire   [63:0] min_of_32_dly_2;
	wire   [63:0] min_of_32_dly_3;
	wire   [63:0] min_of_32_dly_4;
	wire   [63:0] min_of_32_dly_5;
	wire   [63:0] min_of_32_dly_6;
	wire   [63:0] min_of_32_dly_7;
	wire   [63:0] min_of_32_dly_8;
	wire   [63:0] min_of_32_dly_9;
	wire   [63:0] min_of_32_dly_10;
	
    wire   [7:0] Cmp_00_res;
    wire   [7:0] Cmp_01_res;
    wire   [7:0] Cmp_02_res;
    wire   [7:0] Cmp_03_res;
    wire   [7:0] Cmp_04_res;
    wire   [7:0] Cmp_05_res;
    wire   [7:0] Cmp_06_res;
    wire   [7:0] Cmp_07_res;
    wire   [7:0] Cmp_08_res;
    wire   [7:0] Cmp_09_res;
    wire   [7:0] Cmp_10_res;
    wire   [7:0] Cmp_11_res;
    wire   [7:0] Cmp_12_res;
    wire   [7:0] Cmp_13_res;
    wire   [7:0] Cmp_14_res;
    wire   [7:0] Cmp_15_res;
    wire   [7:0] Cmp_16_res;
    wire   [7:0] Cmp_17_res;
    wire   [7:0] Cmp_18_res;
    wire   [7:0] Cmp_19_res;
    wire   [7:0] Cmp_20_res;
    wire   [7:0] Cmp_21_res;
    wire   [7:0] Cmp_22_res;
    wire   [7:0] Cmp_23_res;
    wire   [7:0] Cmp_24_res;
    wire   [7:0] Cmp_25_res;
    wire   [7:0] Cmp_26_res;
    wire   [7:0] Cmp_27_res;
    wire   [7:0] Cmp_28_res;
    wire   [7:0] Cmp_29_res;
    wire   [7:0] Cmp_30_res;
    wire   [7:0] Cmp_31_res;
    wire   [7:0] Cmp_32_res;
    wire   [7:0] Cmp_33_res;
    wire   [7:0] Cmp_34_res;
    wire   [7:0] Cmp_35_res;
    wire   [7:0] Cmp_36_res;
    wire   [7:0] Cmp_37_res;
    wire   [7:0] Cmp_38_res;
    wire   [7:0] Cmp_39_res;
    wire   [7:0] Cmp_40_res;
    wire   [7:0] Cmp_41_res;
    wire   [7:0] Cmp_42_res;
    wire   [7:0] Cmp_43_res;
    wire   [7:0] Cmp_44_res;
    wire   [7:0] Cmp_45_res;
    wire   [7:0] Cmp_46_res;
    wire   [7:0] Cmp_47_res;
    wire   [7:0] Cmp_48_res;
    wire   [7:0] Cmp_49_res;
    wire   [7:0] Cmp_50_res;
    wire   [7:0] Cmp_51_res;
    wire   [7:0] Cmp_52_res;
    wire   [7:0] Cmp_53_res;
    wire   [7:0] Cmp_54_res;
    wire   [7:0] Cmp_55_res;
    wire   [7:0] Cmp_56_res;
    wire   [7:0] Cmp_57_res;
    wire   [7:0] Cmp_58_res;
    wire   [7:0] Cmp_59_res;
    wire   [7:0] Cmp_60_res;
    wire   [7:0] Cmp_61_res;
    wire   [7:0] Cmp_62_res;
    wire   [7:0] Cmp_63_res;
    wire   [7:0] Cmp_64_res;
    wire   [7:0] Cmp_65_res;
    wire   [7:0] Cmp_66_res;
    wire   [7:0] Cmp_67_res;
    wire   [7:0] Cmp_68_res;
    wire   [7:0] Cmp_69_res;
    wire   [7:0] Cmp_70_res;
    wire   [7:0] Cmp_71_res;
    wire   [7:0] Cmp_72_res;
    wire   [7:0] Cmp_73_res;
    wire   [7:0] Cmp_74_res;
    wire   [7:0] Cmp_75_res;
    wire   [7:0] Cmp_76_res;
    wire   [7:0] Cmp_77_res;
    wire   [7:0] Cmp_78_res;
    wire   [7:0] Cmp_79_res;

    wire   [7:0] Cmp_80_res;
    wire   [7:0] Cmp_81_res;
    wire   [7:0] Cmp_82_res;
    wire   [7:0] Cmp_83_res;
    wire   [7:0] Cmp_84_res;
    wire   [7:0] Cmp_85_res;
	wire   [7:0] Cmp_86_res;
	
	wire   [1:0] Reg_group_dout_sel;

    wire   cnt_2b_ce0;
    wire   cnt_2b_ce1;
    wire   cnt_2b_ce2;
    wire   cnt_2b_ce3;
    wire   cnt_2b_ce4;
    wire   cnt_2b_ce5;
    wire   cnt_2b_ce6;
    wire   cnt_2b_ce7;	
    wire   cnt_2b_ce8;	
	
	wire   cnt_2b_clr;
    wire   cnt_2b_clr8;
	
    wire   [1:0] cnt_2b_q0;
    wire   [1:0] cnt_2b_q1;
    wire   [1:0] cnt_2b_q2;
    wire   [1:0] cnt_2b_q3;
    wire   [1:0] cnt_2b_q4;
    wire   [1:0] cnt_2b_q5;
    wire   [1:0] cnt_2b_q6;
    wire   [1:0] cnt_2b_q7;
    wire   [1:0] cnt_2b_q8;
	
    wire   [1:0] cnt_2b_q8_dly_10;
	
    wire   [1:0] cnt_2b_q0_dly_3;
    wire   [1:0] cnt_2b_q1_dly_3;
    wire   [1:0] cnt_2b_q2_dly_3;
    wire   [1:0] cnt_2b_q3_dly_3;
    wire   [1:0] cnt_2b_q4_dly_3;
    wire   [1:0] cnt_2b_q5_dly_3;
    wire   [1:0] cnt_2b_q6_dly_3;
    wire   [1:0] cnt_2b_q7_dly_3;
	
    wire   [1:0] Cmp_0_b_sel;
    wire   [1:0] Cmp_1_b_sel;
    wire   [1:0] Cmp_2_b_sel;
    wire   [1:0] Cmp_3_b_sel;
    wire   [1:0] Cmp_4_b_sel;
    wire   [1:0] Cmp_5_b_sel;
    wire   [1:0] Cmp_6_b_sel;
    wire   [1:0] Cmp_7_b_sel;
	
cnt_2b inst_cnt_2b_0 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce0),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q0)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_1 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce1),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q1)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_2 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce2),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q2)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_3 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce3),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q3)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_4 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce4),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q4)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_5 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce5),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q5)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_6 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce6),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q6)        // output wire [1 : 0] Q
    );
cnt_2b inst_cnt_2b_7 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce7),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q7)        // output wire [1 : 0] Q
    );

DLY_3_2b inst_cnt_2b_q0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q0),
	.out_o(cnt_2b_q0_dly_3)
    );
DLY_3_2b inst_cnt_2b_q1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q1),
	.out_o(cnt_2b_q1_dly_3)
    );
DLY_3_2b inst_cnt_2b_q2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q2),
	.out_o(cnt_2b_q2_dly_3)
    );
DLY_3_2b inst_cnt_2b_q3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q3),
	.out_o(cnt_2b_q3_dly_3)
    );
DLY_3_2b inst_cnt_2b_q4_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q4),
	.out_o(cnt_2b_q4_dly_3)
    );
DLY_3_2b inst_cnt_2b_q5_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q5),
	.out_o(cnt_2b_q5_dly_3)
    );
DLY_3_2b inst_cnt_2b_q6_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q6),
	.out_o(cnt_2b_q6_dly_3)
    );
DLY_3_2b inst_cnt_2b_q7_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q7),
	.out_o(cnt_2b_q7_dly_3)
    );
	
    assign cnt_2b_ce0 = in_vld_i[0];
    assign cnt_2b_ce1 = in_vld_i[1];
    assign cnt_2b_ce2 = in_vld_i[2];
    assign cnt_2b_ce3 = in_vld_i[3];
    assign cnt_2b_ce4 = in_vld_i[4];
    assign cnt_2b_ce5 = in_vld_i[5];
    assign cnt_2b_ce6 = in_vld_i[6];
    assign cnt_2b_ce7 = in_vld_i[7];	
	
    assign Cmp_0_a = in_0_i[31:0];
    assign Cmp_1_a = in_1_i[31:0];
    assign Cmp_2_a = in_2_i[31:0];
    assign Cmp_3_a = in_3_i[31:0];
    assign Cmp_4_a = in_4_i[31:0];
    assign Cmp_5_a = in_5_i[31:0];
    assign Cmp_6_a = in_6_i[31:0];
    assign Cmp_7_a = in_7_i[31:0];

    assign Cmp_0_b_sel = cnt_2b_q0;
    assign Cmp_1_b_sel = cnt_2b_q1;
    assign Cmp_2_b_sel = cnt_2b_q2;
    assign Cmp_3_b_sel = cnt_2b_q3;
    assign Cmp_4_b_sel = cnt_2b_q4;
    assign Cmp_5_b_sel = cnt_2b_q5;
    assign Cmp_6_b_sel = cnt_2b_q6;
    assign Cmp_7_b_sel = cnt_2b_q7;

Mux_4I1O_32b_no_dly inst_Cmp_00_b (
	.in_0_i(Reg_group_00_dout_0[31:0]),
	.in_1_i(Reg_group_01_dout_0[31:0]),
	.in_2_i(Reg_group_02_dout_0[31:0]),
	.in_3_i(Reg_group_03_dout_0[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_00_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_01_b (
	.in_0_i(Reg_group_00_dout_1[31:0]),
	.in_1_i(Reg_group_01_dout_1[31:0]),
	.in_2_i(Reg_group_02_dout_1[31:0]),
	.in_3_i(Reg_group_03_dout_1[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_01_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_02_b (
	.in_0_i(Reg_group_00_dout_2[31:0]),
	.in_1_i(Reg_group_01_dout_2[31:0]),
	.in_2_i(Reg_group_02_dout_2[31:0]),
	.in_3_i(Reg_group_03_dout_2[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_02_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_03_b (
	.in_0_i(Reg_group_00_dout_3[31:0]),
	.in_1_i(Reg_group_01_dout_3[31:0]),
	.in_2_i(Reg_group_02_dout_3[31:0]),
	.in_3_i(Reg_group_03_dout_3[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_03_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_04_b (
	.in_0_i(Reg_group_00_dout_4[31:0]),
	.in_1_i(Reg_group_01_dout_4[31:0]),
	.in_2_i(Reg_group_02_dout_4[31:0]),
	.in_3_i(Reg_group_03_dout_4[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_04_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_05_b (
	.in_0_i(Reg_group_00_dout_5[31:0]),
	.in_1_i(Reg_group_01_dout_5[31:0]),
	.in_2_i(Reg_group_02_dout_5[31:0]),
	.in_3_i(Reg_group_03_dout_5[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_05_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_06_b (
	.in_0_i(Reg_group_00_dout_6[31:0]),
	.in_1_i(Reg_group_01_dout_6[31:0]),
	.in_2_i(Reg_group_02_dout_6[31:0]),
	.in_3_i(Reg_group_03_dout_6[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_06_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_07_b (
	.in_0_i(Reg_group_00_dout_7[31:0]),
	.in_1_i(Reg_group_01_dout_7[31:0]),
	.in_2_i(Reg_group_02_dout_7[31:0]),
	.in_3_i(Reg_group_03_dout_7[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_07_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_08_b (
	.in_0_i(Reg_group_00_dout_8[31:0]),
	.in_1_i(Reg_group_01_dout_8[31:0]),
	.in_2_i(Reg_group_02_dout_8[31:0]),
	.in_3_i(Reg_group_03_dout_8[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_08_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_09_b (
	.in_0_i(Reg_group_00_dout_9[31:0]),
	.in_1_i(Reg_group_01_dout_9[31:0]),
	.in_2_i(Reg_group_02_dout_9[31:0]),
	.in_3_i(Reg_group_03_dout_9[31:0]),
	.sel_i(Cmp_0_b_sel),
	.out_o(Cmp_09_b)	 
    );
	
Mux_4I1O_32b_no_dly inst_Cmp_10_b (
	.in_0_i(Reg_group_10_dout_0[31:0]),
	.in_1_i(Reg_group_11_dout_0[31:0]),
	.in_2_i(Reg_group_12_dout_0[31:0]),
	.in_3_i(Reg_group_13_dout_0[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_10_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_11_b (
	.in_0_i(Reg_group_10_dout_1[31:0]),
	.in_1_i(Reg_group_11_dout_1[31:0]),
	.in_2_i(Reg_group_12_dout_1[31:0]),
	.in_3_i(Reg_group_13_dout_1[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_11_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_12_b (
	.in_0_i(Reg_group_10_dout_2[31:0]),
	.in_1_i(Reg_group_11_dout_2[31:0]),
	.in_2_i(Reg_group_12_dout_2[31:0]),
	.in_3_i(Reg_group_13_dout_2[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_12_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_13_b (
	.in_0_i(Reg_group_10_dout_3[31:0]),
	.in_1_i(Reg_group_11_dout_3[31:0]),
	.in_2_i(Reg_group_12_dout_3[31:0]),
	.in_3_i(Reg_group_13_dout_3[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_13_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_14_b (
	.in_0_i(Reg_group_10_dout_4[31:0]),
	.in_1_i(Reg_group_11_dout_4[31:0]),
	.in_2_i(Reg_group_12_dout_4[31:0]),
	.in_3_i(Reg_group_13_dout_4[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_14_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_15_b (
	.in_0_i(Reg_group_10_dout_5[31:0]),
	.in_1_i(Reg_group_11_dout_5[31:0]),
	.in_2_i(Reg_group_12_dout_5[31:0]),
	.in_3_i(Reg_group_13_dout_5[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_15_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_16_b (
	.in_0_i(Reg_group_10_dout_6[31:0]),
	.in_1_i(Reg_group_11_dout_6[31:0]),
	.in_2_i(Reg_group_12_dout_6[31:0]),
	.in_3_i(Reg_group_13_dout_6[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_16_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_17_b (
	.in_0_i(Reg_group_10_dout_7[31:0]),
	.in_1_i(Reg_group_11_dout_7[31:0]),
	.in_2_i(Reg_group_12_dout_7[31:0]),
	.in_3_i(Reg_group_13_dout_7[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_17_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_18_b (
	.in_0_i(Reg_group_10_dout_8[31:0]),
	.in_1_i(Reg_group_11_dout_8[31:0]),
	.in_2_i(Reg_group_12_dout_8[31:0]),
	.in_3_i(Reg_group_13_dout_8[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_18_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_19_b (
	.in_0_i(Reg_group_10_dout_9[31:0]),
	.in_1_i(Reg_group_11_dout_9[31:0]),
	.in_2_i(Reg_group_12_dout_9[31:0]),
	.in_3_i(Reg_group_13_dout_9[31:0]),
	.sel_i(Cmp_1_b_sel),
	.out_o(Cmp_19_b)	 
    );

Mux_4I1O_32b_no_dly inst_Cmp_20_b (
	.in_0_i(Reg_group_20_dout_0[31:0]),
	.in_1_i(Reg_group_21_dout_0[31:0]),
	.in_2_i(Reg_group_22_dout_0[31:0]),
	.in_3_i(Reg_group_23_dout_0[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_20_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_21_b (
	.in_0_i(Reg_group_20_dout_1[31:0]),
	.in_1_i(Reg_group_21_dout_1[31:0]),
	.in_2_i(Reg_group_22_dout_1[31:0]),
	.in_3_i(Reg_group_23_dout_1[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_21_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_22_b (
	.in_0_i(Reg_group_20_dout_2[31:0]),
	.in_1_i(Reg_group_21_dout_2[31:0]),
	.in_2_i(Reg_group_22_dout_2[31:0]),
	.in_3_i(Reg_group_23_dout_2[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_22_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_23_b (
	.in_0_i(Reg_group_20_dout_3[31:0]),
	.in_1_i(Reg_group_21_dout_3[31:0]),
	.in_2_i(Reg_group_22_dout_3[31:0]),
	.in_3_i(Reg_group_23_dout_3[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_23_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_24_b (
	.in_0_i(Reg_group_20_dout_4[31:0]),
	.in_1_i(Reg_group_21_dout_4[31:0]),
	.in_2_i(Reg_group_22_dout_4[31:0]),
	.in_3_i(Reg_group_23_dout_4[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_24_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_25_b (
	.in_0_i(Reg_group_20_dout_5[31:0]),
	.in_1_i(Reg_group_21_dout_5[31:0]),
	.in_2_i(Reg_group_22_dout_5[31:0]),
	.in_3_i(Reg_group_23_dout_5[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_25_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_26_b (
	.in_0_i(Reg_group_20_dout_6[31:0]),
	.in_1_i(Reg_group_21_dout_6[31:0]),
	.in_2_i(Reg_group_22_dout_6[31:0]),
	.in_3_i(Reg_group_23_dout_6[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_26_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_27_b (
	.in_0_i(Reg_group_20_dout_7[31:0]),
	.in_1_i(Reg_group_21_dout_7[31:0]),
	.in_2_i(Reg_group_22_dout_7[31:0]),
	.in_3_i(Reg_group_23_dout_7[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_27_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_28_b (
	.in_0_i(Reg_group_20_dout_8[31:0]),
	.in_1_i(Reg_group_21_dout_8[31:0]),
	.in_2_i(Reg_group_22_dout_8[31:0]),
	.in_3_i(Reg_group_23_dout_8[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_28_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_29_b (
	.in_0_i(Reg_group_20_dout_9[31:0]),
	.in_1_i(Reg_group_21_dout_9[31:0]),
	.in_2_i(Reg_group_22_dout_9[31:0]),
	.in_3_i(Reg_group_23_dout_9[31:0]),
	.sel_i(Cmp_2_b_sel),
	.out_o(Cmp_29_b)	 
    );
	
Mux_4I1O_32b_no_dly inst_Cmp_30_b (
	.in_0_i(Reg_group_30_dout_0[31:0]),
	.in_1_i(Reg_group_31_dout_0[31:0]),
	.in_2_i(Reg_group_32_dout_0[31:0]),
	.in_3_i(Reg_group_33_dout_0[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_30_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_31_b (
	.in_0_i(Reg_group_30_dout_1[31:0]),
	.in_1_i(Reg_group_31_dout_1[31:0]),
	.in_2_i(Reg_group_32_dout_1[31:0]),
	.in_3_i(Reg_group_33_dout_1[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_31_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_32_b (
	.in_0_i(Reg_group_30_dout_2[31:0]),
	.in_1_i(Reg_group_31_dout_2[31:0]),
	.in_2_i(Reg_group_32_dout_2[31:0]),
	.in_3_i(Reg_group_33_dout_2[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_32_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_33_b (
	.in_0_i(Reg_group_30_dout_3[31:0]),
	.in_1_i(Reg_group_31_dout_3[31:0]),
	.in_2_i(Reg_group_32_dout_3[31:0]),
	.in_3_i(Reg_group_33_dout_3[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_33_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_34_b (
	.in_0_i(Reg_group_30_dout_4[31:0]),
	.in_1_i(Reg_group_31_dout_4[31:0]),
	.in_2_i(Reg_group_32_dout_4[31:0]),
	.in_3_i(Reg_group_33_dout_4[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_34_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_35_b (
	.in_0_i(Reg_group_30_dout_5[31:0]),
	.in_1_i(Reg_group_31_dout_5[31:0]),
	.in_2_i(Reg_group_32_dout_5[31:0]),
	.in_3_i(Reg_group_33_dout_5[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_35_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_36_b (
	.in_0_i(Reg_group_30_dout_6[31:0]),
	.in_1_i(Reg_group_31_dout_6[31:0]),
	.in_2_i(Reg_group_32_dout_6[31:0]),
	.in_3_i(Reg_group_33_dout_6[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_36_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_37_b (
	.in_0_i(Reg_group_30_dout_7[31:0]),
	.in_1_i(Reg_group_31_dout_7[31:0]),
	.in_2_i(Reg_group_32_dout_7[31:0]),
	.in_3_i(Reg_group_33_dout_7[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_37_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_38_b (
	.in_0_i(Reg_group_30_dout_8[31:0]),
	.in_1_i(Reg_group_31_dout_8[31:0]),
	.in_2_i(Reg_group_32_dout_8[31:0]),
	.in_3_i(Reg_group_33_dout_8[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_38_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_39_b (
	.in_0_i(Reg_group_30_dout_9[31:0]),
	.in_1_i(Reg_group_31_dout_9[31:0]),
	.in_2_i(Reg_group_32_dout_9[31:0]),
	.in_3_i(Reg_group_33_dout_9[31:0]),
	.sel_i(Cmp_3_b_sel),
	.out_o(Cmp_39_b)	 
    );

Mux_4I1O_32b_no_dly inst_Cmp_40_b (
	.in_0_i(Reg_group_40_dout_0[31:0]),
	.in_1_i(Reg_group_41_dout_0[31:0]),
	.in_2_i(Reg_group_42_dout_0[31:0]),
	.in_3_i(Reg_group_43_dout_0[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_40_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_41_b (
	.in_0_i(Reg_group_40_dout_1[31:0]),
	.in_1_i(Reg_group_41_dout_1[31:0]),
	.in_2_i(Reg_group_42_dout_1[31:0]),
	.in_3_i(Reg_group_43_dout_1[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_41_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_42_b (
	.in_0_i(Reg_group_40_dout_2[31:0]),
	.in_1_i(Reg_group_41_dout_2[31:0]),
	.in_2_i(Reg_group_42_dout_2[31:0]),
	.in_3_i(Reg_group_43_dout_2[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_42_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_43_b (
	.in_0_i(Reg_group_40_dout_3[31:0]),
	.in_1_i(Reg_group_41_dout_3[31:0]),
	.in_2_i(Reg_group_42_dout_3[31:0]),
	.in_3_i(Reg_group_43_dout_3[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_43_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_44_b (
	.in_0_i(Reg_group_40_dout_4[31:0]),
	.in_1_i(Reg_group_41_dout_4[31:0]),
	.in_2_i(Reg_group_42_dout_4[31:0]),
	.in_3_i(Reg_group_43_dout_4[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_44_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_45_b (
	.in_0_i(Reg_group_40_dout_5[31:0]),
	.in_1_i(Reg_group_41_dout_5[31:0]),
	.in_2_i(Reg_group_42_dout_5[31:0]),
	.in_3_i(Reg_group_43_dout_5[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_45_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_46_b (
	.in_0_i(Reg_group_40_dout_6[31:0]),
	.in_1_i(Reg_group_41_dout_6[31:0]),
	.in_2_i(Reg_group_42_dout_6[31:0]),
	.in_3_i(Reg_group_43_dout_6[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_46_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_47_b (
	.in_0_i(Reg_group_40_dout_7[31:0]),
	.in_1_i(Reg_group_41_dout_7[31:0]),
	.in_2_i(Reg_group_42_dout_7[31:0]),
	.in_3_i(Reg_group_43_dout_7[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_47_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_48_b (
	.in_0_i(Reg_group_40_dout_8[31:0]),
	.in_1_i(Reg_group_41_dout_8[31:0]),
	.in_2_i(Reg_group_42_dout_8[31:0]),
	.in_3_i(Reg_group_43_dout_8[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_48_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_49_b (
	.in_0_i(Reg_group_40_dout_9[31:0]),
	.in_1_i(Reg_group_41_dout_9[31:0]),
	.in_2_i(Reg_group_42_dout_9[31:0]),
	.in_3_i(Reg_group_43_dout_9[31:0]),
	.sel_i(Cmp_4_b_sel),
	.out_o(Cmp_49_b)	 
    );
	
Mux_4I1O_32b_no_dly inst_Cmp_50_b (
	.in_0_i(Reg_group_50_dout_0[31:0]),
	.in_1_i(Reg_group_51_dout_0[31:0]),
	.in_2_i(Reg_group_52_dout_0[31:0]),
	.in_3_i(Reg_group_53_dout_0[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_50_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_51_b (
	.in_0_i(Reg_group_50_dout_1[31:0]),
	.in_1_i(Reg_group_51_dout_1[31:0]),
	.in_2_i(Reg_group_52_dout_1[31:0]),
	.in_3_i(Reg_group_53_dout_1[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_51_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_52_b (
	.in_0_i(Reg_group_50_dout_2[31:0]),
	.in_1_i(Reg_group_51_dout_2[31:0]),
	.in_2_i(Reg_group_52_dout_2[31:0]),
	.in_3_i(Reg_group_53_dout_2[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_52_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_53_b (
	.in_0_i(Reg_group_50_dout_3[31:0]),
	.in_1_i(Reg_group_51_dout_3[31:0]),
	.in_2_i(Reg_group_52_dout_3[31:0]),
	.in_3_i(Reg_group_53_dout_3[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_53_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_54_b (
	.in_0_i(Reg_group_50_dout_4[31:0]),
	.in_1_i(Reg_group_51_dout_4[31:0]),
	.in_2_i(Reg_group_52_dout_4[31:0]),
	.in_3_i(Reg_group_53_dout_4[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_54_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_55_b (
	.in_0_i(Reg_group_50_dout_5[31:0]),
	.in_1_i(Reg_group_51_dout_5[31:0]),
	.in_2_i(Reg_group_52_dout_5[31:0]),
	.in_3_i(Reg_group_53_dout_5[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_55_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_56_b (
	.in_0_i(Reg_group_50_dout_6[31:0]),
	.in_1_i(Reg_group_51_dout_6[31:0]),
	.in_2_i(Reg_group_52_dout_6[31:0]),
	.in_3_i(Reg_group_53_dout_6[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_56_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_57_b (
	.in_0_i(Reg_group_50_dout_7[31:0]),
	.in_1_i(Reg_group_51_dout_7[31:0]),
	.in_2_i(Reg_group_52_dout_7[31:0]),
	.in_3_i(Reg_group_53_dout_7[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_57_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_58_b (
	.in_0_i(Reg_group_50_dout_8[31:0]),
	.in_1_i(Reg_group_51_dout_8[31:0]),
	.in_2_i(Reg_group_52_dout_8[31:0]),
	.in_3_i(Reg_group_53_dout_8[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_58_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_59_b (
	.in_0_i(Reg_group_50_dout_9[31:0]),
	.in_1_i(Reg_group_51_dout_9[31:0]),
	.in_2_i(Reg_group_52_dout_9[31:0]),
	.in_3_i(Reg_group_53_dout_9[31:0]),
	.sel_i(Cmp_5_b_sel),
	.out_o(Cmp_59_b)	 
    );

Mux_4I1O_32b_no_dly inst_Cmp_60_b (
	.in_0_i(Reg_group_60_dout_0[31:0]),
	.in_1_i(Reg_group_61_dout_0[31:0]),
	.in_2_i(Reg_group_62_dout_0[31:0]),
	.in_3_i(Reg_group_63_dout_0[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_60_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_61_b (
	.in_0_i(Reg_group_60_dout_1[31:0]),
	.in_1_i(Reg_group_61_dout_1[31:0]),
	.in_2_i(Reg_group_62_dout_1[31:0]),
	.in_3_i(Reg_group_63_dout_1[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_61_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_62_b (
	.in_0_i(Reg_group_60_dout_2[31:0]),
	.in_1_i(Reg_group_61_dout_2[31:0]),
	.in_2_i(Reg_group_62_dout_2[31:0]),
	.in_3_i(Reg_group_63_dout_2[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_62_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_63_b (
	.in_0_i(Reg_group_60_dout_3[31:0]),
	.in_1_i(Reg_group_61_dout_3[31:0]),
	.in_2_i(Reg_group_62_dout_3[31:0]),
	.in_3_i(Reg_group_63_dout_3[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_63_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_64_b (
	.in_0_i(Reg_group_60_dout_4[31:0]),
	.in_1_i(Reg_group_61_dout_4[31:0]),
	.in_2_i(Reg_group_62_dout_4[31:0]),
	.in_3_i(Reg_group_63_dout_4[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_64_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_65_b (
	.in_0_i(Reg_group_60_dout_5[31:0]),
	.in_1_i(Reg_group_61_dout_5[31:0]),
	.in_2_i(Reg_group_62_dout_5[31:0]),
	.in_3_i(Reg_group_63_dout_5[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_65_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_66_b (
	.in_0_i(Reg_group_60_dout_6[31:0]),
	.in_1_i(Reg_group_61_dout_6[31:0]),
	.in_2_i(Reg_group_62_dout_6[31:0]),
	.in_3_i(Reg_group_63_dout_6[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_66_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_67_b (
	.in_0_i(Reg_group_60_dout_7[31:0]),
	.in_1_i(Reg_group_61_dout_7[31:0]),
	.in_2_i(Reg_group_62_dout_7[31:0]),
	.in_3_i(Reg_group_63_dout_7[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_67_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_68_b (
	.in_0_i(Reg_group_60_dout_8[31:0]),
	.in_1_i(Reg_group_61_dout_8[31:0]),
	.in_2_i(Reg_group_62_dout_8[31:0]),
	.in_3_i(Reg_group_63_dout_8[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_68_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_69_b (
	.in_0_i(Reg_group_60_dout_9[31:0]),
	.in_1_i(Reg_group_61_dout_9[31:0]),
	.in_2_i(Reg_group_62_dout_9[31:0]),
	.in_3_i(Reg_group_63_dout_9[31:0]),
	.sel_i(Cmp_6_b_sel),
	.out_o(Cmp_69_b)	 
    );
	
Mux_4I1O_32b_no_dly inst_Cmp_70_b (
	.in_0_i(Reg_group_70_dout_0[31:0]),
	.in_1_i(Reg_group_71_dout_0[31:0]),
	.in_2_i(Reg_group_72_dout_0[31:0]),
	.in_3_i(Reg_group_73_dout_0[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_70_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_71_b (
	.in_0_i(Reg_group_70_dout_1[31:0]),
	.in_1_i(Reg_group_71_dout_1[31:0]),
	.in_2_i(Reg_group_72_dout_1[31:0]),
	.in_3_i(Reg_group_73_dout_1[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_71_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_72_b (
	.in_0_i(Reg_group_70_dout_2[31:0]),
	.in_1_i(Reg_group_71_dout_2[31:0]),
	.in_2_i(Reg_group_72_dout_2[31:0]),
	.in_3_i(Reg_group_73_dout_2[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_72_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_73_b (
	.in_0_i(Reg_group_70_dout_3[31:0]),
	.in_1_i(Reg_group_71_dout_3[31:0]),
	.in_2_i(Reg_group_72_dout_3[31:0]),
	.in_3_i(Reg_group_73_dout_3[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_73_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_74_b (
	.in_0_i(Reg_group_70_dout_4[31:0]),
	.in_1_i(Reg_group_71_dout_4[31:0]),
	.in_2_i(Reg_group_72_dout_4[31:0]),
	.in_3_i(Reg_group_73_dout_4[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_74_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_75_b (
	.in_0_i(Reg_group_70_dout_5[31:0]),
	.in_1_i(Reg_group_71_dout_5[31:0]),
	.in_2_i(Reg_group_72_dout_5[31:0]),
	.in_3_i(Reg_group_73_dout_5[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_75_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_76_b (
	.in_0_i(Reg_group_70_dout_6[31:0]),
	.in_1_i(Reg_group_71_dout_6[31:0]),
	.in_2_i(Reg_group_72_dout_6[31:0]),
	.in_3_i(Reg_group_73_dout_6[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_76_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_77_b (
	.in_0_i(Reg_group_70_dout_7[31:0]),
	.in_1_i(Reg_group_71_dout_7[31:0]),
	.in_2_i(Reg_group_72_dout_7[31:0]),
	.in_3_i(Reg_group_73_dout_7[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_77_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_78_b (
	.in_0_i(Reg_group_70_dout_8[31:0]),
	.in_1_i(Reg_group_71_dout_8[31:0]),
	.in_2_i(Reg_group_72_dout_8[31:0]),
	.in_3_i(Reg_group_73_dout_8[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_78_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_79_b (
	.in_0_i(Reg_group_70_dout_9[31:0]),
	.in_1_i(Reg_group_71_dout_9[31:0]),
	.in_2_i(Reg_group_72_dout_9[31:0]),
	.in_3_i(Reg_group_73_dout_9[31:0]),
	.sel_i(Cmp_7_b_sel),
	.out_o(Cmp_79_b)	 
    );

Floating_Cmp inst_Floating_Cmp_00 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_00_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_00_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_01 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_01_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_01_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_02 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_02_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_02_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_03 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_03_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_03_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_04 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_04_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_04_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_05 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_05_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_05_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_06 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_06_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_06_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_07 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_07_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_07_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_08 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_08_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_08_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_09 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_0_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_09_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_09_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
Floating_Cmp inst_Floating_Cmp_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_10_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_10_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_11_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_11_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_12_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_12_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_13_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_13_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_14_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_14_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_15_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_15_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_16_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_16_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_17_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_17_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_18_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_18_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_1_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_19_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_19_res)    // output wire [7 : 0] m_axis_result_tdata
    );

Floating_Cmp inst_Floating_Cmp_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_20_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_20_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_21_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_21_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_22_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_22_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_23_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_23_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_24_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_24_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_25_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_25_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_26_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_26_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_27_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_27_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_28_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_28_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_2_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_29_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_29_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
Floating_Cmp inst_Floating_Cmp_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_30_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_30_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_31_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_31_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_32_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_32_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_33_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_33_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_34_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_34_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_35_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_35_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_36_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_36_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_37_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_37_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_38_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_38_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_3_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_39_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_39_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
Floating_Cmp inst_Floating_Cmp_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_40_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_40_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_41_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_41_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_42_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_42_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_43_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_43_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_44_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_44_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_45_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_45_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_46_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_46_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_47_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_47_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_48_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_48_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_4_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_49_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_49_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
Floating_Cmp inst_Floating_Cmp_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_50_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_50_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_51_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_51_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_52_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_52_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_53_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_53_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_54_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_54_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_55_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_55_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_56_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_56_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_57_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_57_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_58_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_58_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_5_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_59_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_59_res)    // output wire [7 : 0] m_axis_result_tdata
    );

Floating_Cmp inst_Floating_Cmp_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_60_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_60_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_61_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_61_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_62_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_62_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_63_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_63_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_64 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_64_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_64_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_65 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_65_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_65_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_66 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_66_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_66_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_67 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_67_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_67_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_68 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_68_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_68_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_69 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_6_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_69_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_69_res)    // output wire [7 : 0] m_axis_result_tdata
    );
	
Floating_Cmp inst_Floating_Cmp_70 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_70_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_70_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_71 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_71_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_71_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_72 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_72_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_72_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_73 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_73_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_73_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_74 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_74_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_74_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_75 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_75_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_75_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_76 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_76_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_76_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_77 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_77_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_77_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_78 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_78_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_78_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_79 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Cmp_7_a),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_79_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_79_res)    // output wire [7 : 0] m_axis_result_tdata
    );	

DLY_3_8b inst_in_vld_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_vld_i),
	.out_o(in_vld_dly_3)
    );

DLY_3_64b inst_in_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_0_i),
	.out_o(in_0_dly_3)
    );
DLY_3_64b inst_in_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_1_i),
	.out_o(in_1_dly_3)
    );
DLY_3_64b inst_in_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_2_i),
	.out_o(in_2_dly_3)
    );
DLY_3_64b inst_in_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_3_i),
	.out_o(in_3_dly_3)
    );
DLY_3_64b inst_in_4_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_4_i),
	.out_o(in_4_dly_3)
    );
DLY_3_64b inst_in_5_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_5_i),
	.out_o(in_5_dly_3)
    );
DLY_3_64b inst_in_6_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_6_i),
	.out_o(in_6_dly_3)
    );
DLY_3_64b inst_in_7_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(in_7_i),
	.out_o(in_7_dly_3)
    );
	
    assign Reg_group_00_ce = in_vld_dly_3[0] & (cnt_2b_q0_dly_3 == 2'b00);
    assign Reg_group_01_ce = in_vld_dly_3[0] & (cnt_2b_q0_dly_3 == 2'b01);
    assign Reg_group_02_ce = in_vld_dly_3[0] & (cnt_2b_q0_dly_3 == 2'b10);
    assign Reg_group_03_ce = in_vld_dly_3[0] & (cnt_2b_q0_dly_3 == 2'b11);
    assign Reg_group_10_ce = in_vld_dly_3[1] & (cnt_2b_q1_dly_3 == 2'b00);
    assign Reg_group_11_ce = in_vld_dly_3[1] & (cnt_2b_q1_dly_3 == 2'b01);
    assign Reg_group_12_ce = in_vld_dly_3[1] & (cnt_2b_q1_dly_3 == 2'b10);
    assign Reg_group_13_ce = in_vld_dly_3[1] & (cnt_2b_q1_dly_3 == 2'b11);
    assign Reg_group_20_ce = in_vld_dly_3[2] & (cnt_2b_q2_dly_3 == 2'b00);
    assign Reg_group_21_ce = in_vld_dly_3[2] & (cnt_2b_q2_dly_3 == 2'b01);
    assign Reg_group_22_ce = in_vld_dly_3[2] & (cnt_2b_q2_dly_3 == 2'b10);
    assign Reg_group_23_ce = in_vld_dly_3[2] & (cnt_2b_q2_dly_3 == 2'b11);
    assign Reg_group_30_ce = in_vld_dly_3[3] & (cnt_2b_q3_dly_3 == 2'b00);
    assign Reg_group_31_ce = in_vld_dly_3[3] & (cnt_2b_q3_dly_3 == 2'b01);
    assign Reg_group_32_ce = in_vld_dly_3[3] & (cnt_2b_q3_dly_3 == 2'b10);
    assign Reg_group_33_ce = in_vld_dly_3[3] & (cnt_2b_q3_dly_3 == 2'b11);
    assign Reg_group_40_ce = in_vld_dly_3[4] & (cnt_2b_q4_dly_3 == 2'b00);
    assign Reg_group_41_ce = in_vld_dly_3[4] & (cnt_2b_q4_dly_3 == 2'b01);
    assign Reg_group_42_ce = in_vld_dly_3[4] & (cnt_2b_q4_dly_3 == 2'b10);
    assign Reg_group_43_ce = in_vld_dly_3[4] & (cnt_2b_q4_dly_3 == 2'b11);
    assign Reg_group_50_ce = in_vld_dly_3[5] & (cnt_2b_q5_dly_3 == 2'b00);
    assign Reg_group_51_ce = in_vld_dly_3[5] & (cnt_2b_q5_dly_3 == 2'b01);
    assign Reg_group_52_ce = in_vld_dly_3[5] & (cnt_2b_q5_dly_3 == 2'b10);
    assign Reg_group_53_ce = in_vld_dly_3[5] & (cnt_2b_q5_dly_3 == 2'b11);
    assign Reg_group_60_ce = in_vld_dly_3[6] & (cnt_2b_q6_dly_3 == 2'b00);
    assign Reg_group_61_ce = in_vld_dly_3[6] & (cnt_2b_q6_dly_3 == 2'b01);
    assign Reg_group_62_ce = in_vld_dly_3[6] & (cnt_2b_q6_dly_3 == 2'b10);
    assign Reg_group_63_ce = in_vld_dly_3[6] & (cnt_2b_q6_dly_3 == 2'b11);
    assign Reg_group_70_ce = in_vld_dly_3[7] & (cnt_2b_q7_dly_3 == 2'b00);
    assign Reg_group_71_ce = in_vld_dly_3[7] & (cnt_2b_q7_dly_3 == 2'b01);
    assign Reg_group_72_ce = in_vld_dly_3[7] & (cnt_2b_q7_dly_3 == 2'b10);
    assign Reg_group_73_ce = in_vld_dly_3[7] & (cnt_2b_q7_dly_3 == 2'b11);
	
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_0 (
	.in_0_i(Reg_group_00_dout_0),
	.in_1_i(Reg_group_00_dout_0),
	.in_2_i(in_0_dly_3),
	.in_3_i(in_0_dly_3),
	.sel_i({Cmp_00_res[0],1'b0}),
	.out_o(Reg_group_00_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_1 (
	.in_0_i(Reg_group_00_dout_1),
	.in_1_i(Reg_group_00_dout_1),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_0),
	.sel_i({Cmp_01_res[0],Cmp_00_res[0]}),
	.out_o(Reg_group_00_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_2 (
	.in_0_i(Reg_group_00_dout_2),
	.in_1_i(Reg_group_00_dout_2),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_1),
	.sel_i({Cmp_02_res[0],Cmp_01_res[0]}),
	.out_o(Reg_group_00_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_3 (
	.in_0_i(Reg_group_00_dout_3),
	.in_1_i(Reg_group_00_dout_3),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_2),
	.sel_i({Cmp_03_res[0],Cmp_02_res[0]}),
	.out_o(Reg_group_00_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_4 (
	.in_0_i(Reg_group_00_dout_4),
	.in_1_i(Reg_group_00_dout_4),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_3),
	.sel_i({Cmp_04_res[0],Cmp_03_res[0]}),
	.out_o(Reg_group_00_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_5 (
	.in_0_i(Reg_group_00_dout_5),
	.in_1_i(Reg_group_00_dout_5),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_4),
	.sel_i({Cmp_05_res[0],Cmp_04_res[0]}),
	.out_o(Reg_group_00_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_6 (
	.in_0_i(Reg_group_00_dout_6),
	.in_1_i(Reg_group_00_dout_6),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_5),
	.sel_i({Cmp_06_res[0],Cmp_05_res[0]}),
	.out_o(Reg_group_00_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_7 (
	.in_0_i(Reg_group_00_dout_7),
	.in_1_i(Reg_group_00_dout_7),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_6),
	.sel_i({Cmp_07_res[0],Cmp_06_res[0]}),
	.out_o(Reg_group_00_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_8 (
	.in_0_i(Reg_group_00_dout_8),
	.in_1_i(Reg_group_00_dout_8),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_7),
	.sel_i({Cmp_08_res[0],Cmp_07_res[0]}),
	.out_o(Reg_group_00_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_00_din_9 (
	.in_0_i(Reg_group_00_dout_9),
	.in_1_i(Reg_group_00_dout_9),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_00_dout_8),
	.sel_i({Cmp_09_res[0],Cmp_08_res[0]}),
	.out_o(Reg_group_00_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_0 (
	.in_0_i(Reg_group_01_dout_0),
	.in_1_i(Reg_group_01_dout_0),
	.in_2_i(in_0_dly_3),
	.in_3_i(in_0_dly_3),
	.sel_i({Cmp_00_res[0],1'b0}),
	.out_o(Reg_group_01_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_1 (
	.in_0_i(Reg_group_01_dout_1),
	.in_1_i(Reg_group_01_dout_1),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_0),
	.sel_i({Cmp_01_res[0],Cmp_00_res[0]}),
	.out_o(Reg_group_01_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_2 (
	.in_0_i(Reg_group_01_dout_2),
	.in_1_i(Reg_group_01_dout_2),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_1),
	.sel_i({Cmp_02_res[0],Cmp_01_res[0]}),
	.out_o(Reg_group_01_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_3 (
	.in_0_i(Reg_group_01_dout_3),
	.in_1_i(Reg_group_01_dout_3),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_2),
	.sel_i({Cmp_03_res[0],Cmp_02_res[0]}),
	.out_o(Reg_group_01_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_4 (
	.in_0_i(Reg_group_01_dout_4),
	.in_1_i(Reg_group_01_dout_4),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_3),
	.sel_i({Cmp_04_res[0],Cmp_03_res[0]}),
	.out_o(Reg_group_01_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_5 (
	.in_0_i(Reg_group_01_dout_5),
	.in_1_i(Reg_group_01_dout_5),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_4),
	.sel_i({Cmp_05_res[0],Cmp_04_res[0]}),
	.out_o(Reg_group_01_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_6 (
	.in_0_i(Reg_group_01_dout_6),
	.in_1_i(Reg_group_01_dout_6),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_5),
	.sel_i({Cmp_06_res[0],Cmp_05_res[0]}),
	.out_o(Reg_group_01_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_7 (
	.in_0_i(Reg_group_01_dout_7),
	.in_1_i(Reg_group_01_dout_7),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_6),
	.sel_i({Cmp_07_res[0],Cmp_06_res[0]}),
	.out_o(Reg_group_01_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_8 (
	.in_0_i(Reg_group_01_dout_8),
	.in_1_i(Reg_group_01_dout_8),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_7),
	.sel_i({Cmp_08_res[0],Cmp_07_res[0]}),
	.out_o(Reg_group_01_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_01_din_9 (
	.in_0_i(Reg_group_01_dout_9),
	.in_1_i(Reg_group_01_dout_9),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_01_dout_8),
	.sel_i({Cmp_09_res[0],Cmp_08_res[0]}),
	.out_o(Reg_group_01_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_0 (
	.in_0_i(Reg_group_02_dout_0),
	.in_1_i(Reg_group_02_dout_0),
	.in_2_i(in_0_dly_3),
	.in_3_i(in_0_dly_3),
	.sel_i({Cmp_00_res[0],1'b0}),
	.out_o(Reg_group_02_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_1 (
	.in_0_i(Reg_group_02_dout_1),
	.in_1_i(Reg_group_02_dout_1),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_0),
	.sel_i({Cmp_01_res[0],Cmp_00_res[0]}),
	.out_o(Reg_group_02_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_2 (
	.in_0_i(Reg_group_02_dout_2),
	.in_1_i(Reg_group_02_dout_2),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_1),
	.sel_i({Cmp_02_res[0],Cmp_01_res[0]}),
	.out_o(Reg_group_02_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_3 (
	.in_0_i(Reg_group_02_dout_3),
	.in_1_i(Reg_group_02_dout_3),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_2),
	.sel_i({Cmp_03_res[0],Cmp_02_res[0]}),
	.out_o(Reg_group_02_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_4 (
	.in_0_i(Reg_group_02_dout_4),
	.in_1_i(Reg_group_02_dout_4),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_3),
	.sel_i({Cmp_04_res[0],Cmp_03_res[0]}),
	.out_o(Reg_group_02_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_5 (
	.in_0_i(Reg_group_02_dout_5),
	.in_1_i(Reg_group_02_dout_5),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_4),
	.sel_i({Cmp_05_res[0],Cmp_04_res[0]}),
	.out_o(Reg_group_02_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_6 (
	.in_0_i(Reg_group_02_dout_6),
	.in_1_i(Reg_group_02_dout_6),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_5),
	.sel_i({Cmp_06_res[0],Cmp_05_res[0]}),
	.out_o(Reg_group_02_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_7 (
	.in_0_i(Reg_group_02_dout_7),
	.in_1_i(Reg_group_02_dout_7),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_6),
	.sel_i({Cmp_07_res[0],Cmp_06_res[0]}),
	.out_o(Reg_group_02_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_8 (
	.in_0_i(Reg_group_02_dout_8),
	.in_1_i(Reg_group_02_dout_8),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_7),
	.sel_i({Cmp_08_res[0],Cmp_07_res[0]}),
	.out_o(Reg_group_02_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_02_din_9 (
	.in_0_i(Reg_group_02_dout_9),
	.in_1_i(Reg_group_02_dout_9),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_02_dout_8),
	.sel_i({Cmp_09_res[0],Cmp_08_res[0]}),
	.out_o(Reg_group_02_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_0 (
	.in_0_i(Reg_group_03_dout_0),
	.in_1_i(Reg_group_03_dout_0),
	.in_2_i(in_0_dly_3),
	.in_3_i(in_0_dly_3),
	.sel_i({Cmp_00_res[0],1'b0}),
	.out_o(Reg_group_03_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_1 (
	.in_0_i(Reg_group_03_dout_1),
	.in_1_i(Reg_group_03_dout_1),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_0),
	.sel_i({Cmp_01_res[0],Cmp_00_res[0]}),
	.out_o(Reg_group_03_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_2 (
	.in_0_i(Reg_group_03_dout_2),
	.in_1_i(Reg_group_03_dout_2),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_1),
	.sel_i({Cmp_02_res[0],Cmp_01_res[0]}),
	.out_o(Reg_group_03_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_3 (
	.in_0_i(Reg_group_03_dout_3),
	.in_1_i(Reg_group_03_dout_3),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_2),
	.sel_i({Cmp_03_res[0],Cmp_02_res[0]}),
	.out_o(Reg_group_03_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_4 (
	.in_0_i(Reg_group_03_dout_4),
	.in_1_i(Reg_group_03_dout_4),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_3),
	.sel_i({Cmp_04_res[0],Cmp_03_res[0]}),
	.out_o(Reg_group_03_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_5 (
	.in_0_i(Reg_group_03_dout_5),
	.in_1_i(Reg_group_03_dout_5),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_4),
	.sel_i({Cmp_05_res[0],Cmp_04_res[0]}),
	.out_o(Reg_group_03_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_6 (
	.in_0_i(Reg_group_03_dout_6),
	.in_1_i(Reg_group_03_dout_6),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_5),
	.sel_i({Cmp_06_res[0],Cmp_05_res[0]}),
	.out_o(Reg_group_03_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_7 (
	.in_0_i(Reg_group_03_dout_7),
	.in_1_i(Reg_group_03_dout_7),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_6),
	.sel_i({Cmp_07_res[0],Cmp_06_res[0]}),
	.out_o(Reg_group_03_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_8 (
	.in_0_i(Reg_group_03_dout_8),
	.in_1_i(Reg_group_03_dout_8),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_7),
	.sel_i({Cmp_08_res[0],Cmp_07_res[0]}),
	.out_o(Reg_group_03_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_03_din_9 (
	.in_0_i(Reg_group_03_dout_9),
	.in_1_i(Reg_group_03_dout_9),
	.in_2_i(in_0_dly_3),
	.in_3_i(Reg_group_03_dout_8),
	.sel_i({Cmp_09_res[0],Cmp_08_res[0]}),
	.out_o(Reg_group_03_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_10_din_0 (
	.in_0_i(Reg_group_10_dout_0),
	.in_1_i(Reg_group_10_dout_0),
	.in_2_i(in_1_dly_3),
	.in_3_i(in_1_dly_3),
	.sel_i({Cmp_10_res[0],1'b0}),
	.out_o(Reg_group_10_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_1 (
	.in_0_i(Reg_group_10_dout_1),
	.in_1_i(Reg_group_10_dout_1),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_0),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_10_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_2 (
	.in_0_i(Reg_group_10_dout_2),
	.in_1_i(Reg_group_10_dout_2),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_1),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_10_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_3 (
	.in_0_i(Reg_group_10_dout_3),
	.in_1_i(Reg_group_10_dout_3),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_2),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_10_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_4 (
	.in_0_i(Reg_group_10_dout_4),
	.in_1_i(Reg_group_10_dout_4),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_3),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_10_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_5 (
	.in_0_i(Reg_group_10_dout_5),
	.in_1_i(Reg_group_10_dout_5),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_4),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_10_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_6 (
	.in_0_i(Reg_group_10_dout_6),
	.in_1_i(Reg_group_10_dout_6),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_5),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_10_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_7 (
	.in_0_i(Reg_group_10_dout_7),
	.in_1_i(Reg_group_10_dout_7),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_6),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_10_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_8 (
	.in_0_i(Reg_group_10_dout_8),
	.in_1_i(Reg_group_10_dout_8),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_7),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_10_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_10_din_9 (
	.in_0_i(Reg_group_10_dout_9),
	.in_1_i(Reg_group_10_dout_9),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_10_dout_8),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_10_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_0 (
	.in_0_i(Reg_group_11_dout_0),
	.in_1_i(Reg_group_11_dout_0),
	.in_2_i(in_1_dly_3),
	.in_3_i(in_1_dly_3),
	.sel_i({Cmp_10_res[0],1'b0}),
	.out_o(Reg_group_11_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_1 (
	.in_0_i(Reg_group_11_dout_1),
	.in_1_i(Reg_group_11_dout_1),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_0),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_11_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_2 (
	.in_0_i(Reg_group_11_dout_2),
	.in_1_i(Reg_group_11_dout_2),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_1),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_11_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_3 (
	.in_0_i(Reg_group_11_dout_3),
	.in_1_i(Reg_group_11_dout_3),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_2),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_11_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_4 (
	.in_0_i(Reg_group_11_dout_4),
	.in_1_i(Reg_group_11_dout_4),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_3),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_11_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_5 (
	.in_0_i(Reg_group_11_dout_5),
	.in_1_i(Reg_group_11_dout_5),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_4),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_11_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_6 (
	.in_0_i(Reg_group_11_dout_6),
	.in_1_i(Reg_group_11_dout_6),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_5),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_11_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_7 (
	.in_0_i(Reg_group_11_dout_7),
	.in_1_i(Reg_group_11_dout_7),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_6),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_11_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_8 (
	.in_0_i(Reg_group_11_dout_8),
	.in_1_i(Reg_group_11_dout_8),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_7),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_11_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_11_din_9 (
	.in_0_i(Reg_group_11_dout_9),
	.in_1_i(Reg_group_11_dout_9),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_11_dout_8),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_11_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_0 (
	.in_0_i(Reg_group_12_dout_0),
	.in_1_i(Reg_group_12_dout_0),
	.in_2_i(in_1_dly_3),
	.in_3_i(in_1_dly_3),
	.sel_i({Cmp_10_res[0],1'b0}),
	.out_o(Reg_group_12_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_1 (
	.in_0_i(Reg_group_12_dout_1),
	.in_1_i(Reg_group_12_dout_1),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_0),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_02_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_2 (
	.in_0_i(Reg_group_12_dout_2),
	.in_1_i(Reg_group_12_dout_2),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_1),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_12_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_3 (
	.in_0_i(Reg_group_12_dout_3),
	.in_1_i(Reg_group_12_dout_3),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_2),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_12_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_4 (
	.in_0_i(Reg_group_12_dout_4),
	.in_1_i(Reg_group_12_dout_4),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_3),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_12_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_5 (
	.in_0_i(Reg_group_12_dout_5),
	.in_1_i(Reg_group_12_dout_5),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_4),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_12_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_6 (
	.in_0_i(Reg_group_12_dout_6),
	.in_1_i(Reg_group_12_dout_6),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_5),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_12_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_7 (
	.in_0_i(Reg_group_12_dout_7),
	.in_1_i(Reg_group_12_dout_7),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_6),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_12_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_8 (
	.in_0_i(Reg_group_12_dout_8),
	.in_1_i(Reg_group_12_dout_8),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_7),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_12_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_12_din_9 (
	.in_0_i(Reg_group_12_dout_9),
	.in_1_i(Reg_group_12_dout_9),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_12_dout_8),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_12_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_0 (
	.in_0_i(Reg_group_13_dout_0),
	.in_1_i(Reg_group_13_dout_0),
	.in_2_i(in_1_dly_3),
	.in_3_i(in_1_dly_3),
	.sel_i({Cmp_10_res[0],1'b0}),
	.out_o(Reg_group_03_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_1 (
	.in_0_i(Reg_group_13_dout_1),
	.in_1_i(Reg_group_13_dout_1),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_0),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_13_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_2 (
	.in_0_i(Reg_group_13_dout_2),
	.in_1_i(Reg_group_13_dout_2),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_1),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_13_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_3 (
	.in_0_i(Reg_group_13_dout_3),
	.in_1_i(Reg_group_13_dout_3),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_2),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_13_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_4 (
	.in_0_i(Reg_group_13_dout_4),
	.in_1_i(Reg_group_13_dout_4),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_3),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_13_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_5 (
	.in_0_i(Reg_group_13_dout_5),
	.in_1_i(Reg_group_13_dout_5),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_4),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_13_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_6 (
	.in_0_i(Reg_group_13_dout_6),
	.in_1_i(Reg_group_13_dout_6),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_5),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_13_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_7 (
	.in_0_i(Reg_group_13_dout_7),
	.in_1_i(Reg_group_13_dout_7),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_6),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_13_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_8 (
	.in_0_i(Reg_group_13_dout_8),
	.in_1_i(Reg_group_13_dout_8),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_7),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_13_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_13_din_9 (
	.in_0_i(Reg_group_13_dout_9),
	.in_1_i(Reg_group_13_dout_9),
	.in_2_i(in_1_dly_3),
	.in_3_i(Reg_group_13_dout_8),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_13_din_9)	 
    );
	
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_0 (
	.in_0_i(Reg_group_20_dout_0),
	.in_1_i(Reg_group_20_dout_0),
	.in_2_i(in_2_dly_3),
	.in_3_i(in_2_dly_3),
	.sel_i({Cmp_20_res[0],1'b0}),
	.out_o(Reg_group_20_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_1 (
	.in_0_i(Reg_group_20_dout_1),
	.in_1_i(Reg_group_20_dout_1),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_0),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_20_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_2 (
	.in_0_i(Reg_group_20_dout_2),
	.in_1_i(Reg_group_20_dout_2),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_1),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_20_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_3 (
	.in_0_i(Reg_group_20_dout_3),
	.in_1_i(Reg_group_20_dout_3),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_2),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_20_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_4 (
	.in_0_i(Reg_group_20_dout_4),
	.in_1_i(Reg_group_20_dout_4),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_3),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_20_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_5 (
	.in_0_i(Reg_group_20_dout_5),
	.in_1_i(Reg_group_20_dout_5),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_4),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_20_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_6 (
	.in_0_i(Reg_group_20_dout_6),
	.in_1_i(Reg_group_20_dout_6),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_5),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_20_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_7 (
	.in_0_i(Reg_group_20_dout_7),
	.in_1_i(Reg_group_20_dout_7),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_6),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_20_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_8 (
	.in_0_i(Reg_group_20_dout_8),
	.in_1_i(Reg_group_20_dout_8),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_7),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_20_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_20_din_9 (
	.in_0_i(Reg_group_20_dout_9),
	.in_1_i(Reg_group_20_dout_9),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_20_dout_8),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_20_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_0 (
	.in_0_i(Reg_group_21_dout_0),
	.in_1_i(Reg_group_21_dout_0),
	.in_2_i(in_2_dly_3),
	.in_3_i(in_2_dly_3),
	.sel_i({Cmp_20_res[0],1'b0}),
	.out_o(Reg_group_21_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_1 (
	.in_0_i(Reg_group_21_dout_1),
	.in_1_i(Reg_group_21_dout_1),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_0),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_21_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_2 (
	.in_0_i(Reg_group_21_dout_2),
	.in_1_i(Reg_group_21_dout_2),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_1),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_21_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_3 (
	.in_0_i(Reg_group_21_dout_3),
	.in_1_i(Reg_group_21_dout_3),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_2),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_21_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_4 (
	.in_0_i(Reg_group_21_dout_4),
	.in_1_i(Reg_group_21_dout_4),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_3),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_21_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_5 (
	.in_0_i(Reg_group_21_dout_5),
	.in_1_i(Reg_group_21_dout_5),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_4),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_21_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_6 (
	.in_0_i(Reg_group_21_dout_6),
	.in_1_i(Reg_group_21_dout_6),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_5),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_21_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_7 (
	.in_0_i(Reg_group_21_dout_7),
	.in_1_i(Reg_group_21_dout_7),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_6),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_21_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_8 (
	.in_0_i(Reg_group_21_dout_8),
	.in_1_i(Reg_group_21_dout_8),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_7),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_21_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_21_din_9 (
	.in_0_i(Reg_group_21_dout_9),
	.in_1_i(Reg_group_21_dout_9),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_21_dout_8),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_21_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_0 (
	.in_0_i(Reg_group_22_dout_0),
	.in_1_i(Reg_group_22_dout_0),
	.in_2_i(in_2_dly_3),
	.in_3_i(in_2_dly_3),
	.sel_i({Cmp_20_res[0],1'b0}),
	.out_o(Reg_group_22_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_1 (
	.in_0_i(Reg_group_22_dout_1),
	.in_1_i(Reg_group_22_dout_1),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_0),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_22_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_2 (
	.in_0_i(Reg_group_22_dout_2),
	.in_1_i(Reg_group_22_dout_2),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_1),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_22_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_3 (
	.in_0_i(Reg_group_22_dout_3),
	.in_1_i(Reg_group_22_dout_3),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_2),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_22_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_4 (
	.in_0_i(Reg_group_22_dout_4),
	.in_1_i(Reg_group_22_dout_4),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_3),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_22_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_5 (
	.in_0_i(Reg_group_22_dout_5),
	.in_1_i(Reg_group_22_dout_5),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_4),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_22_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_6 (
	.in_0_i(Reg_group_22_dout_6),
	.in_1_i(Reg_group_22_dout_6),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_5),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_22_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_7 (
	.in_0_i(Reg_group_22_dout_7),
	.in_1_i(Reg_group_22_dout_7),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_6),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_22_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_8 (
	.in_0_i(Reg_group_22_dout_8),
	.in_1_i(Reg_group_22_dout_8),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_7),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_22_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_22_din_9 (
	.in_0_i(Reg_group_22_dout_9),
	.in_1_i(Reg_group_22_dout_9),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_22_dout_8),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_22_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_0 (
	.in_0_i(Reg_group_23_dout_0),
	.in_1_i(Reg_group_23_dout_0),
	.in_2_i(in_2_dly_3),
	.in_3_i(in_2_dly_3),
	.sel_i({Cmp_20_res[0],1'b0}),
	.out_o(Reg_group_23_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_1 (
	.in_0_i(Reg_group_23_dout_1),
	.in_1_i(Reg_group_23_dout_1),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_0),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_23_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_2 (
	.in_0_i(Reg_group_23_dout_2),
	.in_1_i(Reg_group_23_dout_2),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_1),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_23_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_3 (
	.in_0_i(Reg_group_23_dout_3),
	.in_1_i(Reg_group_23_dout_3),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_2),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_23_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_4 (
	.in_0_i(Reg_group_23_dout_4),
	.in_1_i(Reg_group_23_dout_4),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_3),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_23_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_5 (
	.in_0_i(Reg_group_23_dout_5),
	.in_1_i(Reg_group_23_dout_5),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_4),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_23_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_6 (
	.in_0_i(Reg_group_23_dout_6),
	.in_1_i(Reg_group_23_dout_6),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_5),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_23_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_7 (
	.in_0_i(Reg_group_23_dout_7),
	.in_1_i(Reg_group_23_dout_7),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_6),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_23_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_8 (
	.in_0_i(Reg_group_23_dout_8),
	.in_1_i(Reg_group_23_dout_8),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_7),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_23_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_23_din_9 (
	.in_0_i(Reg_group_23_dout_9),
	.in_1_i(Reg_group_23_dout_9),
	.in_2_i(in_2_dly_3),
	.in_3_i(Reg_group_23_dout_8),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_23_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_30_din_0 (
	.in_0_i(Reg_group_30_dout_0),
	.in_1_i(Reg_group_30_dout_0),
	.in_2_i(in_3_dly_3),
	.in_3_i(in_3_dly_3),
	.sel_i({Cmp_30_res[0],1'b0}),
	.out_o(Reg_group_30_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_1 (
	.in_0_i(Reg_group_30_dout_1),
	.in_1_i(Reg_group_30_dout_1),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_0),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_30_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_2 (
	.in_0_i(Reg_group_30_dout_2),
	.in_1_i(Reg_group_30_dout_2),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_1),
	.sel_i({Cmp_32_res[0],Cmp_31_res[0]}),
	.out_o(Reg_group_30_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_3 (
	.in_0_i(Reg_group_30_dout_3),
	.in_1_i(Reg_group_30_dout_3),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_2),
	.sel_i({Cmp_33_res[0],Cmp_32_res[0]}),
	.out_o(Reg_group_30_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_4 (
	.in_0_i(Reg_group_30_dout_4),
	.in_1_i(Reg_group_30_dout_4),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_3),
	.sel_i({Cmp_34_res[0],Cmp_33_res[0]}),
	.out_o(Reg_group_30_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_5 (
	.in_0_i(Reg_group_30_dout_5),
	.in_1_i(Reg_group_30_dout_5),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_4),
	.sel_i({Cmp_35_res[0],Cmp_34_res[0]}),
	.out_o(Reg_group_30_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_6 (
	.in_0_i(Reg_group_30_dout_6),
	.in_1_i(Reg_group_30_dout_6),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_5),
	.sel_i({Cmp_36_res[0],Cmp_35_res[0]}),
	.out_o(Reg_group_30_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_7 (
	.in_0_i(Reg_group_30_dout_7),
	.in_1_i(Reg_group_30_dout_7),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_6),
	.sel_i({Cmp_37_res[0],Cmp_36_res[0]}),
	.out_o(Reg_group_30_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_8 (
	.in_0_i(Reg_group_30_dout_8),
	.in_1_i(Reg_group_30_dout_8),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_7),
	.sel_i({Cmp_38_res[0],Cmp_37_res[0]}),
	.out_o(Reg_group_30_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_30_din_9 (
	.in_0_i(Reg_group_30_dout_9),
	.in_1_i(Reg_group_30_dout_9),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_30_dout_8),
	.sel_i({Cmp_39_res[0],Cmp_38_res[0]}),
	.out_o(Reg_group_30_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_0 (
	.in_0_i(Reg_group_31_dout_0),
	.in_1_i(Reg_group_31_dout_0),
	.in_2_i(in_3_dly_3),
	.in_3_i(in_3_dly_3),
	.sel_i({Cmp_30_res[0],1'b0}),
	.out_o(Reg_group_31_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_1 (
	.in_0_i(Reg_group_31_dout_1),
	.in_1_i(Reg_group_31_dout_1),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_0),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_31_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_2 (
	.in_0_i(Reg_group_31_dout_2),
	.in_1_i(Reg_group_31_dout_2),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_1),
	.sel_i({Cmp_32_res[0],Cmp_31_res[0]}),
	.out_o(Reg_group_31_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_3 (
	.in_0_i(Reg_group_31_dout_3),
	.in_1_i(Reg_group_31_dout_3),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_2),
	.sel_i({Cmp_33_res[0],Cmp_32_res[0]}),
	.out_o(Reg_group_31_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_4 (
	.in_0_i(Reg_group_31_dout_4),
	.in_1_i(Reg_group_31_dout_4),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_3),
	.sel_i({Cmp_34_res[0],Cmp_33_res[0]}),
	.out_o(Reg_group_31_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_5 (
	.in_0_i(Reg_group_31_dout_5),
	.in_1_i(Reg_group_31_dout_5),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_4),
	.sel_i({Cmp_35_res[0],Cmp_34_res[0]}),
	.out_o(Reg_group_31_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_6 (
	.in_0_i(Reg_group_31_dout_6),
	.in_1_i(Reg_group_31_dout_6),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_5),
	.sel_i({Cmp_36_res[0],Cmp_35_res[0]}),
	.out_o(Reg_group_31_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_7 (
	.in_0_i(Reg_group_31_dout_7),
	.in_1_i(Reg_group_31_dout_7),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_6),
	.sel_i({Cmp_37_res[0],Cmp_36_res[0]}),
	.out_o(Reg_group_31_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_8 (
	.in_0_i(Reg_group_31_dout_8),
	.in_1_i(Reg_group_31_dout_8),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_7),
	.sel_i({Cmp_38_res[0],Cmp_37_res[0]}),
	.out_o(Reg_group_31_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_31_din_9 (
	.in_0_i(Reg_group_31_dout_9),
	.in_1_i(Reg_group_31_dout_9),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_31_dout_8),
	.sel_i({Cmp_39_res[0],Cmp_38_res[0]}),
	.out_o(Reg_group_31_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_0 (
	.in_0_i(Reg_group_32_dout_0),
	.in_1_i(Reg_group_32_dout_0),
	.in_2_i(in_3_dly_3),
	.in_3_i(in_3_dly_3),
	.sel_i({Cmp_30_res[0],1'b0}),
	.out_o(Reg_group_32_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_1 (
	.in_0_i(Reg_group_32_dout_1),
	.in_1_i(Reg_group_32_dout_1),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_0),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_32_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_2 (
	.in_0_i(Reg_group_32_dout_2),
	.in_1_i(Reg_group_32_dout_2),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_1),
	.sel_i({Cmp_32_res[0],Cmp_31_res[0]}),
	.out_o(Reg_group_32_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_3 (
	.in_0_i(Reg_group_32_dout_3),
	.in_1_i(Reg_group_32_dout_3),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_2),
	.sel_i({Cmp_33_res[0],Cmp_32_res[0]}),
	.out_o(Reg_group_32_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_4 (
	.in_0_i(Reg_group_32_dout_4),
	.in_1_i(Reg_group_32_dout_4),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_02_dout_3),
	.sel_i({Cmp_34_res[0],Cmp_33_res[0]}),
	.out_o(Reg_group_32_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_5 (
	.in_0_i(Reg_group_32_dout_5),
	.in_1_i(Reg_group_32_dout_5),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_4),
	.sel_i({Cmp_35_res[0],Cmp_34_res[0]}),
	.out_o(Reg_group_32_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_6 (
	.in_0_i(Reg_group_32_dout_6),
	.in_1_i(Reg_group_32_dout_6),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_5),
	.sel_i({Cmp_36_res[0],Cmp_35_res[0]}),
	.out_o(Reg_group_32_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_7 (
	.in_0_i(Reg_group_32_dout_7),
	.in_1_i(Reg_group_32_dout_7),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_6),
	.sel_i({Cmp_37_res[0],Cmp_36_res[0]}),
	.out_o(Reg_group_32_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_8 (
	.in_0_i(Reg_group_32_dout_8),
	.in_1_i(Reg_group_32_dout_8),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_7),
	.sel_i({Cmp_38_res[0],Cmp_37_res[0]}),
	.out_o(Reg_group_32_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_32_din_9 (
	.in_0_i(Reg_group_32_dout_9),
	.in_1_i(Reg_group_32_dout_9),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_32_dout_8),
	.sel_i({Cmp_39_res[0],Cmp_38_res[0]}),
	.out_o(Reg_group_32_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_0 (
	.in_0_i(Reg_group_33_dout_0),
	.in_1_i(Reg_group_33_dout_0),
	.in_2_i(in_3_dly_3),
	.in_3_i(in_3_dly_3),
	.sel_i({Cmp_30_res[0],1'b0}),
	.out_o(Reg_group_33_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_1 (
	.in_0_i(Reg_group_33_dout_1),
	.in_1_i(Reg_group_33_dout_1),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_0),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_33_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_2 (
	.in_0_i(Reg_group_33_dout_2),
	.in_1_i(Reg_group_33_dout_2),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_1),
	.sel_i({Cmp_32_res[0],Cmp_31_res[0]}),
	.out_o(Reg_group_33_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_3 (
	.in_0_i(Reg_group_33_dout_3),
	.in_1_i(Reg_group_33_dout_3),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_2),
	.sel_i({Cmp_33_res[0],Cmp_32_res[0]}),
	.out_o(Reg_group_33_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_4 (
	.in_0_i(Reg_group_33_dout_4),
	.in_1_i(Reg_group_33_dout_4),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_3),
	.sel_i({Cmp_34_res[0],Cmp_33_res[0]}),
	.out_o(Reg_group_33_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_5 (
	.in_0_i(Reg_group_33_dout_5),
	.in_1_i(Reg_group_33_dout_5),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_4),
	.sel_i({Cmp_35_res[0],Cmp_34_res[0]}),
	.out_o(Reg_group_33_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_6 (
	.in_0_i(Reg_group_33_dout_6),
	.in_1_i(Reg_group_33_dout_6),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_5),
	.sel_i({Cmp_36_res[0],Cmp_35_res[0]}),
	.out_o(Reg_group_33_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_7 (
	.in_0_i(Reg_group_33_dout_7),
	.in_1_i(Reg_group_33_dout_7),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_6),
	.sel_i({Cmp_37_res[0],Cmp_36_res[0]}),
	.out_o(Reg_group_33_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_8 (
	.in_0_i(Reg_group_33_dout_8),
	.in_1_i(Reg_group_33_dout_8),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_7),
	.sel_i({Cmp_38_res[0],Cmp_37_res[0]}),
	.out_o(Reg_group_33_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_33_din_9 (
	.in_0_i(Reg_group_33_dout_9),
	.in_1_i(Reg_group_33_dout_9),
	.in_2_i(in_3_dly_3),
	.in_3_i(Reg_group_33_dout_8),
	.sel_i({Cmp_39_res[0],Cmp_38_res[0]}),
	.out_o(Reg_group_33_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_40_din_0 (
	.in_0_i(Reg_group_40_dout_0),
	.in_1_i(Reg_group_40_dout_0),
	.in_2_i(in_4_dly_3),
	.in_3_i(in_4_dly_3),
	.sel_i({Cmp_40_res[0],1'b0}),
	.out_o(Reg_group_40_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_1 (
	.in_0_i(Reg_group_40_dout_1),
	.in_1_i(Reg_group_40_dout_1),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_0),
	.sel_i({Cmp_41_res[0],Cmp_40_res[0]}),
	.out_o(Reg_group_40_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_2 (
	.in_0_i(Reg_group_40_dout_2),
	.in_1_i(Reg_group_40_dout_2),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_1),
	.sel_i({Cmp_42_res[0],Cmp_41_res[0]}),
	.out_o(Reg_group_40_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_3 (
	.in_0_i(Reg_group_40_dout_3),
	.in_1_i(Reg_group_40_dout_3),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_2),
	.sel_i({Cmp_43_res[0],Cmp_42_res[0]}),
	.out_o(Reg_group_40_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_4 (
	.in_0_i(Reg_group_40_dout_4),
	.in_1_i(Reg_group_40_dout_4),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_3),
	.sel_i({Cmp_44_res[0],Cmp_43_res[0]}),
	.out_o(Reg_group_40_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_5 (
	.in_0_i(Reg_group_40_dout_5),
	.in_1_i(Reg_group_40_dout_5),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_4),
	.sel_i({Cmp_45_res[0],Cmp_44_res[0]}),
	.out_o(Reg_group_40_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_6 (
	.in_0_i(Reg_group_40_dout_6),
	.in_1_i(Reg_group_40_dout_6),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_5),
	.sel_i({Cmp_46_res[0],Cmp_45_res[0]}),
	.out_o(Reg_group_40_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_7 (
	.in_0_i(Reg_group_40_dout_7),
	.in_1_i(Reg_group_40_dout_7),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_6),
	.sel_i({Cmp_47_res[0],Cmp_46_res[0]}),
	.out_o(Reg_group_40_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_8 (
	.in_0_i(Reg_group_40_dout_8),
	.in_1_i(Reg_group_40_dout_8),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_7),
	.sel_i({Cmp_48_res[0],Cmp_47_res[0]}),
	.out_o(Reg_group_40_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_40_din_9 (
	.in_0_i(Reg_group_40_dout_9),
	.in_1_i(Reg_group_40_dout_9),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_40_dout_8),
	.sel_i({Cmp_49_res[0],Cmp_48_res[0]}),
	.out_o(Reg_group_40_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_0 (
	.in_0_i(Reg_group_41_dout_0),
	.in_1_i(Reg_group_41_dout_0),
	.in_2_i(in_4_dly_3),
	.in_3_i(in_4_dly_3),
	.sel_i({Cmp_40_res[0],1'b0}),
	.out_o(Reg_group_41_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_1 (
	.in_0_i(Reg_group_41_dout_1),
	.in_1_i(Reg_group_41_dout_1),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_0),
	.sel_i({Cmp_41_res[0],Cmp_40_res[0]}),
	.out_o(Reg_group_41_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_2 (
	.in_0_i(Reg_group_41_dout_2),
	.in_1_i(Reg_group_41_dout_2),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_1),
	.sel_i({Cmp_42_res[0],Cmp_41_res[0]}),
	.out_o(Reg_group_41_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_3 (
	.in_0_i(Reg_group_41_dout_3),
	.in_1_i(Reg_group_41_dout_3),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_2),
	.sel_i({Cmp_43_res[0],Cmp_42_res[0]}),
	.out_o(Reg_group_41_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_4 (
	.in_0_i(Reg_group_41_dout_4),
	.in_1_i(Reg_group_41_dout_4),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_3),
	.sel_i({Cmp_44_res[0],Cmp_43_res[0]}),
	.out_o(Reg_group_41_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_5 (
	.in_0_i(Reg_group_41_dout_5),
	.in_1_i(Reg_group_41_dout_5),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_4),
	.sel_i({Cmp_45_res[0],Cmp_44_res[0]}),
	.out_o(Reg_group_41_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_6 (
	.in_0_i(Reg_group_41_dout_6),
	.in_1_i(Reg_group_41_dout_6),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_5),
	.sel_i({Cmp_46_res[0],Cmp_45_res[0]}),
	.out_o(Reg_group_41_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_7 (
	.in_0_i(Reg_group_41_dout_7),
	.in_1_i(Reg_group_41_dout_7),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_6),
	.sel_i({Cmp_47_res[0],Cmp_46_res[0]}),
	.out_o(Reg_group_41_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_8 (
	.in_0_i(Reg_group_41_dout_8),
	.in_1_i(Reg_group_41_dout_8),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_7),
	.sel_i({Cmp_48_res[0],Cmp_47_res[0]}),
	.out_o(Reg_group_41_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_41_din_9 (
	.in_0_i(Reg_group_41_dout_9),
	.in_1_i(Reg_group_41_dout_9),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_41_dout_8),
	.sel_i({Cmp_49_res[0],Cmp_48_res[0]}),
	.out_o(Reg_group_41_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_0 (
	.in_0_i(Reg_group_42_dout_0),
	.in_1_i(Reg_group_42_dout_0),
	.in_2_i(in_4_dly_3),
	.in_3_i(in_4_dly_3),
	.sel_i({Cmp_40_res[0],1'b0}),
	.out_o(Reg_group_42_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_1 (
	.in_0_i(Reg_group_42_dout_1),
	.in_1_i(Reg_group_42_dout_1),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_0),
	.sel_i({Cmp_41_res[0],Cmp_40_res[0]}),
	.out_o(Reg_group_42_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_2 (
	.in_0_i(Reg_group_42_dout_2),
	.in_1_i(Reg_group_42_dout_2),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_1),
	.sel_i({Cmp_42_res[0],Cmp_41_res[0]}),
	.out_o(Reg_group_42_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_3 (
	.in_0_i(Reg_group_42_dout_3),
	.in_1_i(Reg_group_42_dout_3),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_2),
	.sel_i({Cmp_43_res[0],Cmp_42_res[0]}),
	.out_o(Reg_group_42_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_4 (
	.in_0_i(Reg_group_42_dout_4),
	.in_1_i(Reg_group_42_dout_4),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_3),
	.sel_i({Cmp_44_res[0],Cmp_43_res[0]}),
	.out_o(Reg_group_42_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_5 (
	.in_0_i(Reg_group_42_dout_5),
	.in_1_i(Reg_group_42_dout_5),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_4),
	.sel_i({Cmp_45_res[0],Cmp_44_res[0]}),
	.out_o(Reg_group_42_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_6 (
	.in_0_i(Reg_group_42_dout_6),
	.in_1_i(Reg_group_42_dout_6),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_5),
	.sel_i({Cmp_46_res[0],Cmp_45_res[0]}),
	.out_o(Reg_group_42_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_7 (
	.in_0_i(Reg_group_42_dout_7),
	.in_1_i(Reg_group_42_dout_7),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_6),
	.sel_i({Cmp_47_res[0],Cmp_46_res[0]}),
	.out_o(Reg_group_42_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_8 (
	.in_0_i(Reg_group_42_dout_8),
	.in_1_i(Reg_group_42_dout_8),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_7),
	.sel_i({Cmp_48_res[0],Cmp_47_res[0]}),
	.out_o(Reg_group_42_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_42_din_9 (
	.in_0_i(Reg_group_42_dout_9),
	.in_1_i(Reg_group_42_dout_9),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_42_dout_8),
	.sel_i({Cmp_49_res[0],Cmp_48_res[0]}),
	.out_o(Reg_group_42_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_0 (
	.in_0_i(Reg_group_43_dout_0),
	.in_1_i(Reg_group_43_dout_0),
	.in_2_i(in_4_dly_3),
	.in_3_i(in_4_dly_3),
	.sel_i({Cmp_40_res[0],1'b0}),
	.out_o(Reg_group_43_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_1 (
	.in_0_i(Reg_group_43_dout_1),
	.in_1_i(Reg_group_43_dout_1),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_0),
	.sel_i({Cmp_41_res[0],Cmp_40_res[0]}),
	.out_o(Reg_group_43_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_2 (
	.in_0_i(Reg_group_43_dout_2),
	.in_1_i(Reg_group_43_dout_2),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_1),
	.sel_i({Cmp_42_res[0],Cmp_41_res[0]}),
	.out_o(Reg_group_43_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_3 (
	.in_0_i(Reg_group_43_dout_3),
	.in_1_i(Reg_group_43_dout_3),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_2),
	.sel_i({Cmp_43_res[0],Cmp_42_res[0]}),
	.out_o(Reg_group_43_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_4 (
	.in_0_i(Reg_group_43_dout_4),
	.in_1_i(Reg_group_43_dout_4),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_3),
	.sel_i({Cmp_44_res[0],Cmp_43_res[0]}),
	.out_o(Reg_group_43_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_5 (
	.in_0_i(Reg_group_43_dout_5),
	.in_1_i(Reg_group_43_dout_5),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_4),
	.sel_i({Cmp_45_res[0],Cmp_44_res[0]}),
	.out_o(Reg_group_43_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_6 (
	.in_0_i(Reg_group_43_dout_6),
	.in_1_i(Reg_group_43_dout_6),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_5),
	.sel_i({Cmp_46_res[0],Cmp_45_res[0]}),
	.out_o(Reg_group_43_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_7 (
	.in_0_i(Reg_group_43_dout_7),
	.in_1_i(Reg_group_43_dout_7),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_6),
	.sel_i({Cmp_47_res[0],Cmp_46_res[0]}),
	.out_o(Reg_group_43_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_8 (
	.in_0_i(Reg_group_43_dout_8),
	.in_1_i(Reg_group_43_dout_8),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_7),
	.sel_i({Cmp_48_res[0],Cmp_47_res[0]}),
	.out_o(Reg_group_43_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_43_din_9 (
	.in_0_i(Reg_group_43_dout_9),
	.in_1_i(Reg_group_43_dout_9),
	.in_2_i(in_4_dly_3),
	.in_3_i(Reg_group_43_dout_8),
	.sel_i({Cmp_49_res[0],Cmp_48_res[0]}),
	.out_o(Reg_group_43_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_50_din_0 (
	.in_0_i(Reg_group_50_dout_0),
	.in_1_i(Reg_group_50_dout_0),
	.in_2_i(in_5_dly_3),
	.in_3_i(in_5_dly_3),
	.sel_i({Cmp_50_res[0],1'b0}),
	.out_o(Reg_group_50_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_1 (
	.in_0_i(Reg_group_50_dout_1),
	.in_1_i(Reg_group_50_dout_1),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_0),
	.sel_i({Cmp_51_res[0],Cmp_50_res[0]}),
	.out_o(Reg_group_50_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_2 (
	.in_0_i(Reg_group_50_dout_2),
	.in_1_i(Reg_group_50_dout_2),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_1),
	.sel_i({Cmp_52_res[0],Cmp_51_res[0]}),
	.out_o(Reg_group_50_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_3 (
	.in_0_i(Reg_group_50_dout_3),
	.in_1_i(Reg_group_50_dout_3),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_2),
	.sel_i({Cmp_53_res[0],Cmp_52_res[0]}),
	.out_o(Reg_group_50_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_4 (
	.in_0_i(Reg_group_50_dout_4),
	.in_1_i(Reg_group_50_dout_4),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_3),
	.sel_i({Cmp_54_res[0],Cmp_53_res[0]}),
	.out_o(Reg_group_50_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_5 (
	.in_0_i(Reg_group_50_dout_5),
	.in_1_i(Reg_group_50_dout_5),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_4),
	.sel_i({Cmp_55_res[0],Cmp_54_res[0]}),
	.out_o(Reg_group_50_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_6 (
	.in_0_i(Reg_group_50_dout_6),
	.in_1_i(Reg_group_50_dout_6),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_5),
	.sel_i({Cmp_56_res[0],Cmp_55_res[0]}),
	.out_o(Reg_group_50_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_7 (
	.in_0_i(Reg_group_50_dout_7),
	.in_1_i(Reg_group_50_dout_7),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_6),
	.sel_i({Cmp_57_res[0],Cmp_56_res[0]}),
	.out_o(Reg_group_50_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_8 (
	.in_0_i(Reg_group_50_dout_8),
	.in_1_i(Reg_group_50_dout_8),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_7),
	.sel_i({Cmp_58_res[0],Cmp_57_res[0]}),
	.out_o(Reg_group_50_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_50_din_9 (
	.in_0_i(Reg_group_50_dout_9),
	.in_1_i(Reg_group_50_dout_9),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_50_dout_8),
	.sel_i({Cmp_59_res[0],Cmp_58_res[0]}),
	.out_o(Reg_group_50_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_0 (
	.in_0_i(Reg_group_51_dout_0),
	.in_1_i(Reg_group_51_dout_0),
	.in_2_i(in_5_dly_3),
	.in_3_i(in_5_dly_3),
	.sel_i({Cmp_50_res[0],1'b0}),
	.out_o(Reg_group_51_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_1 (
	.in_0_i(Reg_group_51_dout_1),
	.in_1_i(Reg_group_51_dout_1),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_0),
	.sel_i({Cmp_51_res[0],Cmp_50_res[0]}),
	.out_o(Reg_group_51_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_2 (
	.in_0_i(Reg_group_51_dout_2),
	.in_1_i(Reg_group_51_dout_2),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_1),
	.sel_i({Cmp_52_res[0],Cmp_51_res[0]}),
	.out_o(Reg_group_51_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_3 (
	.in_0_i(Reg_group_51_dout_3),
	.in_1_i(Reg_group_51_dout_3),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_2),
	.sel_i({Cmp_53_res[0],Cmp_52_res[0]}),
	.out_o(Reg_group_51_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_4 (
	.in_0_i(Reg_group_51_dout_4),
	.in_1_i(Reg_group_51_dout_4),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_3),
	.sel_i({Cmp_54_res[0],Cmp_53_res[0]}),
	.out_o(Reg_group_51_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_5 (
	.in_0_i(Reg_group_51_dout_5),
	.in_1_i(Reg_group_51_dout_5),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_4),
	.sel_i({Cmp_55_res[0],Cmp_54_res[0]}),
	.out_o(Reg_group_51_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_6 (
	.in_0_i(Reg_group_51_dout_6),
	.in_1_i(Reg_group_51_dout_6),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_5),
	.sel_i({Cmp_56_res[0],Cmp_55_res[0]}),
	.out_o(Reg_group_51_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_7 (
	.in_0_i(Reg_group_51_dout_7),
	.in_1_i(Reg_group_51_dout_7),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_6),
	.sel_i({Cmp_57_res[0],Cmp_56_res[0]}),
	.out_o(Reg_group_51_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_8 (
	.in_0_i(Reg_group_51_dout_8),
	.in_1_i(Reg_group_51_dout_8),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_7),
	.sel_i({Cmp_58_res[0],Cmp_57_res[0]}),
	.out_o(Reg_group_51_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_51_din_9 (
	.in_0_i(Reg_group_51_dout_9),
	.in_1_i(Reg_group_51_dout_9),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_51_dout_8),
	.sel_i({Cmp_59_res[0],Cmp_58_res[0]}),
	.out_o(Reg_group_51_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_0 (
	.in_0_i(Reg_group_52_dout_0),
	.in_1_i(Reg_group_52_dout_0),
	.in_2_i(in_5_dly_3),
	.in_3_i(in_5_dly_3),
	.sel_i({Cmp_50_res[0],1'b0}),
	.out_o(Reg_group_52_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_1 (
	.in_0_i(Reg_group_52_dout_1),
	.in_1_i(Reg_group_52_dout_1),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_0),
	.sel_i({Cmp_51_res[0],Cmp_50_res[0]}),
	.out_o(Reg_group_52_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_2 (
	.in_0_i(Reg_group_52_dout_2),
	.in_1_i(Reg_group_52_dout_2),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_1),
	.sel_i({Cmp_52_res[0],Cmp_51_res[0]}),
	.out_o(Reg_group_52_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_3 (
	.in_0_i(Reg_group_52_dout_3),
	.in_1_i(Reg_group_52_dout_3),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_2),
	.sel_i({Cmp_53_res[0],Cmp_52_res[0]}),
	.out_o(Reg_group_52_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_4 (
	.in_0_i(Reg_group_52_dout_4),
	.in_1_i(Reg_group_52_dout_4),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_3),
	.sel_i({Cmp_54_res[0],Cmp_53_res[0]}),
	.out_o(Reg_group_52_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_5 (
	.in_0_i(Reg_group_52_dout_5),
	.in_1_i(Reg_group_52_dout_5),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_4),
	.sel_i({Cmp_55_res[0],Cmp_54_res[0]}),
	.out_o(Reg_group_52_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_6 (
	.in_0_i(Reg_group_52_dout_6),
	.in_1_i(Reg_group_52_dout_6),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_5),
	.sel_i({Cmp_56_res[0],Cmp_55_res[0]}),
	.out_o(Reg_group_52_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_7 (
	.in_0_i(Reg_group_52_dout_7),
	.in_1_i(Reg_group_52_dout_7),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_6),
	.sel_i({Cmp_57_res[0],Cmp_56_res[0]}),
	.out_o(Reg_group_52_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_8 (
	.in_0_i(Reg_group_52_dout_8),
	.in_1_i(Reg_group_52_dout_8),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_7),
	.sel_i({Cmp_58_res[0],Cmp_57_res[0]}),
	.out_o(Reg_group_52_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_52_din_9 (
	.in_0_i(Reg_group_52_dout_9),
	.in_1_i(Reg_group_52_dout_9),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_52_dout_8),
	.sel_i({Cmp_59_res[0],Cmp_58_res[0]}),
	.out_o(Reg_group_52_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_0 (
	.in_0_i(Reg_group_53_dout_0),
	.in_1_i(Reg_group_53_dout_0),
	.in_2_i(in_5_dly_3),
	.in_3_i(in_5_dly_3),
	.sel_i({Cmp_50_res[0],1'b0}),
	.out_o(Reg_group_53_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_1 (
	.in_0_i(Reg_group_53_dout_1),
	.in_1_i(Reg_group_53_dout_1),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_0),
	.sel_i({Cmp_51_res[0],Cmp_50_res[0]}),
	.out_o(Reg_group_53_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_2 (
	.in_0_i(Reg_group_53_dout_2),
	.in_1_i(Reg_group_53_dout_2),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_1),
	.sel_i({Cmp_52_res[0],Cmp_51_res[0]}),
	.out_o(Reg_group_53_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_3 (
	.in_0_i(Reg_group_53_dout_3),
	.in_1_i(Reg_group_53_dout_3),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_2),
	.sel_i({Cmp_53_res[0],Cmp_52_res[0]}),
	.out_o(Reg_group_53_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_4 (
	.in_0_i(Reg_group_53_dout_4),
	.in_1_i(Reg_group_53_dout_4),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_3),
	.sel_i({Cmp_54_res[0],Cmp_53_res[0]}),
	.out_o(Reg_group_53_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_5 (
	.in_0_i(Reg_group_53_dout_5),
	.in_1_i(Reg_group_53_dout_5),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_4),
	.sel_i({Cmp_55_res[0],Cmp_54_res[0]}),
	.out_o(Reg_group_53_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_6 (
	.in_0_i(Reg_group_53_dout_6),
	.in_1_i(Reg_group_53_dout_6),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_5),
	.sel_i({Cmp_56_res[0],Cmp_55_res[0]}),
	.out_o(Reg_group_53_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_7 (
	.in_0_i(Reg_group_53_dout_7),
	.in_1_i(Reg_group_53_dout_7),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_6),
	.sel_i({Cmp_57_res[0],Cmp_56_res[0]}),
	.out_o(Reg_group_53_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_8 (
	.in_0_i(Reg_group_53_dout_8),
	.in_1_i(Reg_group_53_dout_8),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_7),
	.sel_i({Cmp_58_res[0],Cmp_57_res[0]}),
	.out_o(Reg_group_53_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_53_din_9 (
	.in_0_i(Reg_group_53_dout_9),
	.in_1_i(Reg_group_53_dout_9),
	.in_2_i(in_5_dly_3),
	.in_3_i(Reg_group_53_dout_8),
	.sel_i({Cmp_59_res[0],Cmp_58_res[0]}),
	.out_o(Reg_group_53_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_60_din_0 (
	.in_0_i(Reg_group_60_dout_0),
	.in_1_i(Reg_group_60_dout_0),
	.in_2_i(in_6_dly_3),
	.in_3_i(in_6_dly_3),
	.sel_i({Cmp_60_res[0],1'b0}),
	.out_o(Reg_group_60_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_1 (
	.in_0_i(Reg_group_60_dout_1),
	.in_1_i(Reg_group_60_dout_1),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_0),
	.sel_i({Cmp_61_res[0],Cmp_60_res[0]}),
	.out_o(Reg_group_60_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_2 (
	.in_0_i(Reg_group_60_dout_2),
	.in_1_i(Reg_group_60_dout_2),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_1),
	.sel_i({Cmp_62_res[0],Cmp_61_res[0]}),
	.out_o(Reg_group_60_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_3 (
	.in_0_i(Reg_group_60_dout_3),
	.in_1_i(Reg_group_60_dout_3),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_2),
	.sel_i({Cmp_63_res[0],Cmp_62_res[0]}),
	.out_o(Reg_group_60_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_4 (
	.in_0_i(Reg_group_60_dout_4),
	.in_1_i(Reg_group_60_dout_4),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_3),
	.sel_i({Cmp_64_res[0],Cmp_63_res[0]}),
	.out_o(Reg_group_60_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_5 (
	.in_0_i(Reg_group_60_dout_5),
	.in_1_i(Reg_group_60_dout_5),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_4),
	.sel_i({Cmp_65_res[0],Cmp_64_res[0]}),
	.out_o(Reg_group_60_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_6 (
	.in_0_i(Reg_group_60_dout_6),
	.in_1_i(Reg_group_60_dout_6),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_5),
	.sel_i({Cmp_66_res[0],Cmp_65_res[0]}),
	.out_o(Reg_group_60_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_7 (
	.in_0_i(Reg_group_60_dout_7),
	.in_1_i(Reg_group_60_dout_7),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_6),
	.sel_i({Cmp_67_res[0],Cmp_66_res[0]}),
	.out_o(Reg_group_60_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_8 (
	.in_0_i(Reg_group_60_dout_8),
	.in_1_i(Reg_group_60_dout_8),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_7),
	.sel_i({Cmp_68_res[0],Cmp_67_res[0]}),
	.out_o(Reg_group_60_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_60_din_9 (
	.in_0_i(Reg_group_60_dout_9),
	.in_1_i(Reg_group_60_dout_9),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_60_dout_8),
	.sel_i({Cmp_69_res[0],Cmp_68_res[0]}),
	.out_o(Reg_group_60_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_0 (
	.in_0_i(Reg_group_61_dout_0),
	.in_1_i(Reg_group_61_dout_0),
	.in_2_i(in_6_dly_3),
	.in_3_i(in_6_dly_3),
	.sel_i({Cmp_60_res[0],1'b0}),
	.out_o(Reg_group_61_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_1 (
	.in_0_i(Reg_group_61_dout_1),
	.in_1_i(Reg_group_61_dout_1),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_0),
	.sel_i({Cmp_61_res[0],Cmp_60_res[0]}),
	.out_o(Reg_group_61_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_2 (
	.in_0_i(Reg_group_61_dout_2),
	.in_1_i(Reg_group_61_dout_2),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_1),
	.sel_i({Cmp_62_res[0],Cmp_61_res[0]}),
	.out_o(Reg_group_61_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_3 (
	.in_0_i(Reg_group_61_dout_3),
	.in_1_i(Reg_group_61_dout_3),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_2),
	.sel_i({Cmp_63_res[0],Cmp_62_res[0]}),
	.out_o(Reg_group_61_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_4 (
	.in_0_i(Reg_group_61_dout_4),
	.in_1_i(Reg_group_61_dout_4),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_3),
	.sel_i({Cmp_64_res[0],Cmp_63_res[0]}),
	.out_o(Reg_group_61_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_5 (
	.in_0_i(Reg_group_61_dout_5),
	.in_1_i(Reg_group_61_dout_5),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_4),
	.sel_i({Cmp_65_res[0],Cmp_64_res[0]}),
	.out_o(Reg_group_61_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_6 (
	.in_0_i(Reg_group_61_dout_6),
	.in_1_i(Reg_group_61_dout_6),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_5),
	.sel_i({Cmp_66_res[0],Cmp_65_res[0]}),
	.out_o(Reg_group_61_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_7 (
	.in_0_i(Reg_group_61_dout_7),
	.in_1_i(Reg_group_61_dout_7),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_6),
	.sel_i({Cmp_67_res[0],Cmp_66_res[0]}),
	.out_o(Reg_group_61_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_8 (
	.in_0_i(Reg_group_61_dout_8),
	.in_1_i(Reg_group_61_dout_8),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_7),
	.sel_i({Cmp_68_res[0],Cmp_67_res[0]}),
	.out_o(Reg_group_61_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_61_din_9 (
	.in_0_i(Reg_group_61_dout_9),
	.in_1_i(Reg_group_61_dout_9),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_61_dout_8),
	.sel_i({Cmp_69_res[0],Cmp_68_res[0]}),
	.out_o(Reg_group_61_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_0 (
	.in_0_i(Reg_group_62_dout_0),
	.in_1_i(Reg_group_62_dout_0),
	.in_2_i(in_6_dly_3),
	.in_3_i(in_6_dly_3),
	.sel_i({Cmp_60_res[0],1'b0}),
	.out_o(Reg_group_62_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_1 (
	.in_0_i(Reg_group_62_dout_1),
	.in_1_i(Reg_group_62_dout_1),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_0),
	.sel_i({Cmp_61_res[0],Cmp_60_res[0]}),
	.out_o(Reg_group_62_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_2 (
	.in_0_i(Reg_group_62_dout_2),
	.in_1_i(Reg_group_62_dout_2),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_1),
	.sel_i({Cmp_62_res[0],Cmp_61_res[0]}),
	.out_o(Reg_group_62_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_3 (
	.in_0_i(Reg_group_62_dout_3),
	.in_1_i(Reg_group_62_dout_3),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_2),
	.sel_i({Cmp_63_res[0],Cmp_62_res[0]}),
	.out_o(Reg_group_62_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_4 (
	.in_0_i(Reg_group_62_dout_4),
	.in_1_i(Reg_group_62_dout_4),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_3),
	.sel_i({Cmp_64_res[0],Cmp_63_res[0]}),
	.out_o(Reg_group_62_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_5 (
	.in_0_i(Reg_group_62_dout_5),
	.in_1_i(Reg_group_62_dout_5),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_4),
	.sel_i({Cmp_65_res[0],Cmp_64_res[0]}),
	.out_o(Reg_group_62_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_6 (
	.in_0_i(Reg_group_62_dout_6),
	.in_1_i(Reg_group_62_dout_6),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_5),
	.sel_i({Cmp_66_res[0],Cmp_65_res[0]}),
	.out_o(Reg_group_62_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_7 (
	.in_0_i(Reg_group_62_dout_7),
	.in_1_i(Reg_group_62_dout_7),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_6),
	.sel_i({Cmp_67_res[0],Cmp_66_res[0]}),
	.out_o(Reg_group_62_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_8 (
	.in_0_i(Reg_group_62_dout_8),
	.in_1_i(Reg_group_62_dout_8),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_7),
	.sel_i({Cmp_68_res[0],Cmp_67_res[0]}),
	.out_o(Reg_group_62_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_62_din_9 (
	.in_0_i(Reg_group_62_dout_9),
	.in_1_i(Reg_group_62_dout_9),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_62_dout_8),
	.sel_i({Cmp_69_res[0],Cmp_68_res[0]}),
	.out_o(Reg_group_62_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_0 (
	.in_0_i(Reg_group_63_dout_0),
	.in_1_i(Reg_group_63_dout_0),
	.in_2_i(in_6_dly_3),
	.in_3_i(in_6_dly_3),
	.sel_i({Cmp_60_res[0],1'b0}),
	.out_o(Reg_group_63_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_1 (
	.in_0_i(Reg_group_63_dout_1),
	.in_1_i(Reg_group_63_dout_1),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_0),
	.sel_i({Cmp_61_res[0],Cmp_60_res[0]}),
	.out_o(Reg_group_63_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_2 (
	.in_0_i(Reg_group_63_dout_2),
	.in_1_i(Reg_group_63_dout_2),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_1),
	.sel_i({Cmp_62_res[0],Cmp_61_res[0]}),
	.out_o(Reg_group_63_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_3 (
	.in_0_i(Reg_group_63_dout_3),
	.in_1_i(Reg_group_63_dout_3),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_2),
	.sel_i({Cmp_63_res[0],Cmp_62_res[0]}),
	.out_o(Reg_group_63_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_4 (
	.in_0_i(Reg_group_63_dout_4),
	.in_1_i(Reg_group_63_dout_4),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_3),
	.sel_i({Cmp_64_res[0],Cmp_63_res[0]}),
	.out_o(Reg_group_63_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_5 (
	.in_0_i(Reg_group_63_dout_5),
	.in_1_i(Reg_group_63_dout_5),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_4),
	.sel_i({Cmp_65_res[0],Cmp_64_res[0]}),
	.out_o(Reg_group_63_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_6 (
	.in_0_i(Reg_group_63_dout_6),
	.in_1_i(Reg_group_63_dout_6),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_5),
	.sel_i({Cmp_66_res[0],Cmp_65_res[0]}),
	.out_o(Reg_group_63_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_7 (
	.in_0_i(Reg_group_63_dout_7),
	.in_1_i(Reg_group_63_dout_7),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_6),
	.sel_i({Cmp_67_res[0],Cmp_66_res[0]}),
	.out_o(Reg_group_63_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_8 (
	.in_0_i(Reg_group_63_dout_8),
	.in_1_i(Reg_group_63_dout_8),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_7),
	.sel_i({Cmp_68_res[0],Cmp_67_res[0]}),
	.out_o(Reg_group_63_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_63_din_9 (
	.in_0_i(Reg_group_63_dout_9),
	.in_1_i(Reg_group_63_dout_9),
	.in_2_i(in_6_dly_3),
	.in_3_i(Reg_group_63_dout_8),
	.sel_i({Cmp_69_res[0],Cmp_68_res[0]}),
	.out_o(Reg_group_63_din_9)	 
    );

Mux_4I1O_64b_no_dly inst_Reg_group_70_din_0 (
	.in_0_i(Reg_group_70_dout_0),
	.in_1_i(Reg_group_70_dout_0),
	.in_2_i(in_7_dly_3),
	.in_3_i(in_7_dly_3),
	.sel_i({Cmp_70_res[0],1'b0}),
	.out_o(Reg_group_70_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_1 (
	.in_0_i(Reg_group_70_dout_1),
	.in_1_i(Reg_group_70_dout_1),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_0),
	.sel_i({Cmp_71_res[0],Cmp_70_res[0]}),
	.out_o(Reg_group_70_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_2 (
	.in_0_i(Reg_group_70_dout_2),
	.in_1_i(Reg_group_70_dout_2),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_1),
	.sel_i({Cmp_72_res[0],Cmp_71_res[0]}),
	.out_o(Reg_group_70_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_3 (
	.in_0_i(Reg_group_70_dout_3),
	.in_1_i(Reg_group_70_dout_3),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_2),
	.sel_i({Cmp_73_res[0],Cmp_72_res[0]}),
	.out_o(Reg_group_70_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_4 (
	.in_0_i(Reg_group_70_dout_4),
	.in_1_i(Reg_group_70_dout_4),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_3),
	.sel_i({Cmp_74_res[0],Cmp_73_res[0]}),
	.out_o(Reg_group_70_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_5 (
	.in_0_i(Reg_group_70_dout_5),
	.in_1_i(Reg_group_70_dout_5),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_4),
	.sel_i({Cmp_75_res[0],Cmp_74_res[0]}),
	.out_o(Reg_group_70_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_6 (
	.in_0_i(Reg_group_70_dout_6),
	.in_1_i(Reg_group_70_dout_6),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_5),
	.sel_i({Cmp_76_res[0],Cmp_75_res[0]}),
	.out_o(Reg_group_70_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_7 (
	.in_0_i(Reg_group_70_dout_7),
	.in_1_i(Reg_group_70_dout_7),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_6),
	.sel_i({Cmp_77_res[0],Cmp_76_res[0]}),
	.out_o(Reg_group_70_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_8 (
	.in_0_i(Reg_group_70_dout_8),
	.in_1_i(Reg_group_70_dout_8),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_7),
	.sel_i({Cmp_78_res[0],Cmp_77_res[0]}),
	.out_o(Reg_group_70_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_70_din_9 (
	.in_0_i(Reg_group_70_dout_9),
	.in_1_i(Reg_group_70_dout_9),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_70_dout_8),
	.sel_i({Cmp_79_res[0],Cmp_78_res[0]}),
	.out_o(Reg_group_70_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_0 (
	.in_0_i(Reg_group_71_dout_0),
	.in_1_i(Reg_group_71_dout_0),
	.in_2_i(in_7_dly_3),
	.in_3_i(in_7_dly_3),
	.sel_i({Cmp_70_res[0],1'b0}),
	.out_o(Reg_group_71_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_1 (
	.in_0_i(Reg_group_71_dout_1),
	.in_1_i(Reg_group_71_dout_1),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_0),
	.sel_i({Cmp_71_res[0],Cmp_70_res[0]}),
	.out_o(Reg_group_71_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_2 (
	.in_0_i(Reg_group_71_dout_2),
	.in_1_i(Reg_group_71_dout_2),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_1),
	.sel_i({Cmp_72_res[0],Cmp_71_res[0]}),
	.out_o(Reg_group_71_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_3 (
	.in_0_i(Reg_group_71_dout_3),
	.in_1_i(Reg_group_71_dout_3),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_2),
	.sel_i({Cmp_73_res[0],Cmp_72_res[0]}),
	.out_o(Reg_group_71_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_4 (
	.in_0_i(Reg_group_71_dout_4),
	.in_1_i(Reg_group_71_dout_4),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_3),
	.sel_i({Cmp_74_res[0],Cmp_73_res[0]}),
	.out_o(Reg_group_71_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_5 (
	.in_0_i(Reg_group_71_dout_5),
	.in_1_i(Reg_group_71_dout_5),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_4),
	.sel_i({Cmp_75_res[0],Cmp_74_res[0]}),
	.out_o(Reg_group_71_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_6 (
	.in_0_i(Reg_group_71_dout_6),
	.in_1_i(Reg_group_71_dout_6),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_5),
	.sel_i({Cmp_76_res[0],Cmp_75_res[0]}),
	.out_o(Reg_group_71_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_7 (
	.in_0_i(Reg_group_71_dout_7),
	.in_1_i(Reg_group_71_dout_7),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_6),
	.sel_i({Cmp_77_res[0],Cmp_76_res[0]}),
	.out_o(Reg_group_71_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_8 (
	.in_0_i(Reg_group_71_dout_8),
	.in_1_i(Reg_group_71_dout_8),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_7),
	.sel_i({Cmp_78_res[0],Cmp_77_res[0]}),
	.out_o(Reg_group_71_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_71_din_9 (
	.in_0_i(Reg_group_71_dout_9),
	.in_1_i(Reg_group_71_dout_9),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_71_dout_8),
	.sel_i({Cmp_79_res[0],Cmp_78_res[0]}),
	.out_o(Reg_group_71_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_0 (
	.in_0_i(Reg_group_72_dout_0),
	.in_1_i(Reg_group_72_dout_0),
	.in_2_i(in_7_dly_3),
	.in_3_i(in_7_dly_3),
	.sel_i({Cmp_70_res[0],1'b0}),
	.out_o(Reg_group_72_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_1 (
	.in_0_i(Reg_group_72_dout_1),
	.in_1_i(Reg_group_72_dout_1),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_0),
	.sel_i({Cmp_71_res[0],Cmp_70_res[0]}),
	.out_o(Reg_group_72_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_2 (
	.in_0_i(Reg_group_72_dout_2),
	.in_1_i(Reg_group_72_dout_2),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_1),
	.sel_i({Cmp_72_res[0],Cmp_71_res[0]}),
	.out_o(Reg_group_72_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_3 (
	.in_0_i(Reg_group_72_dout_3),
	.in_1_i(Reg_group_72_dout_3),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_2),
	.sel_i({Cmp_73_res[0],Cmp_72_res[0]}),
	.out_o(Reg_group_72_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_4 (
	.in_0_i(Reg_group_72_dout_4),
	.in_1_i(Reg_group_72_dout_4),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_3),
	.sel_i({Cmp_74_res[0],Cmp_73_res[0]}),
	.out_o(Reg_group_72_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_5 (
	.in_0_i(Reg_group_72_dout_5),
	.in_1_i(Reg_group_72_dout_5),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_4),
	.sel_i({Cmp_75_res[0],Cmp_74_res[0]}),
	.out_o(Reg_group_72_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_6 (
	.in_0_i(Reg_group_72_dout_6),
	.in_1_i(Reg_group_72_dout_6),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_5),
	.sel_i({Cmp_76_res[0],Cmp_75_res[0]}),
	.out_o(Reg_group_72_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_7 (
	.in_0_i(Reg_group_72_dout_7),
	.in_1_i(Reg_group_72_dout_7),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_6),
	.sel_i({Cmp_77_res[0],Cmp_76_res[0]}),
	.out_o(Reg_group_72_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_8 (
	.in_0_i(Reg_group_72_dout_8),
	.in_1_i(Reg_group_72_dout_8),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_7),
	.sel_i({Cmp_78_res[0],Cmp_77_res[0]}),
	.out_o(Reg_group_72_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_72_din_9 (
	.in_0_i(Reg_group_72_dout_9),
	.in_1_i(Reg_group_72_dout_9),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_72_dout_8),
	.sel_i({Cmp_79_res[0],Cmp_78_res[0]}),
	.out_o(Reg_group_72_din_9)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_0 (
	.in_0_i(Reg_group_73_dout_0),
	.in_1_i(Reg_group_73_dout_0),
	.in_2_i(in_7_dly_3),
	.in_3_i(in_7_dly_3),
	.sel_i({Cmp_70_res[0],1'b0}),
	.out_o(Reg_group_73_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_1 (
	.in_0_i(Reg_group_73_dout_1),
	.in_1_i(Reg_group_73_dout_1),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_0),
	.sel_i({Cmp_71_res[0],Cmp_70_res[0]}),
	.out_o(Reg_group_73_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_2 (
	.in_0_i(Reg_group_73_dout_2),
	.in_1_i(Reg_group_73_dout_2),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_1),
	.sel_i({Cmp_72_res[0],Cmp_71_res[0]}),
	.out_o(Reg_group_73_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_3 (
	.in_0_i(Reg_group_73_dout_3),
	.in_1_i(Reg_group_73_dout_3),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_2),
	.sel_i({Cmp_73_res[0],Cmp_72_res[0]}),
	.out_o(Reg_group_73_din_3)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_4 (
	.in_0_i(Reg_group_73_dout_4),
	.in_1_i(Reg_group_73_dout_4),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_3),
	.sel_i({Cmp_74_res[0],Cmp_73_res[0]}),
	.out_o(Reg_group_73_din_4)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_5 (
	.in_0_i(Reg_group_73_dout_5),
	.in_1_i(Reg_group_73_dout_5),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_4),
	.sel_i({Cmp_75_res[0],Cmp_74_res[0]}),
	.out_o(Reg_group_73_din_5)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_6 (
	.in_0_i(Reg_group_73_dout_6),
	.in_1_i(Reg_group_73_dout_6),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_5),
	.sel_i({Cmp_76_res[0],Cmp_75_res[0]}),
	.out_o(Reg_group_73_din_6)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_7 (
	.in_0_i(Reg_group_73_dout_7),
	.in_1_i(Reg_group_73_dout_7),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_6),
	.sel_i({Cmp_77_res[0],Cmp_76_res[0]}),
	.out_o(Reg_group_73_din_7)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_8 (
	.in_0_i(Reg_group_73_dout_8),
	.in_1_i(Reg_group_73_dout_8),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_7),
	.sel_i({Cmp_78_res[0],Cmp_77_res[0]}),
	.out_o(Reg_group_73_din_8)	 
    );
Mux_4I1O_64b_no_dly inst_Reg_group_73_din_9 (
	.in_0_i(Reg_group_73_dout_9),
	.in_1_i(Reg_group_73_dout_9),
	.in_2_i(in_7_dly_3),
	.in_3_i(Reg_group_73_dout_8),
	.sel_i({Cmp_79_res[0],Cmp_78_res[0]}),
	.out_o(Reg_group_73_din_9)	 
    );	

Top_10_reg_group inst_Top_10_reg_group_00 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_00_ce),
    .din_0_i(Reg_group_00_din_0),
    .din_1_i(Reg_group_00_din_1),
    .din_2_i(Reg_group_00_din_2),
    .din_3_i(Reg_group_00_din_3),
    .din_4_i(Reg_group_00_din_4),
    .din_5_i(Reg_group_00_din_5),
    .din_6_i(Reg_group_00_din_6),
    .din_7_i(Reg_group_00_din_7),
    .din_8_i(Reg_group_00_din_8),
    .din_9_i(Reg_group_00_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),	
	.dout_0_o(Reg_group_00_dout_0),
	.dout_1_o(Reg_group_00_dout_1),	
	.dout_2_o(Reg_group_00_dout_2),
	.dout_3_o(Reg_group_00_dout_3),	
	.dout_4_o(Reg_group_00_dout_4),
	.dout_5_o(Reg_group_00_dout_5),	
	.dout_6_o(Reg_group_00_dout_6),
	.dout_7_o(Reg_group_00_dout_7),	
	.dout_8_o(Reg_group_00_dout_8),
	.dout_9_o(Reg_group_00_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_01 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_01_ce),
    .din_0_i(Reg_group_01_din_0),
    .din_1_i(Reg_group_01_din_1),
    .din_2_i(Reg_group_01_din_2),
    .din_3_i(Reg_group_01_din_3),
    .din_4_i(Reg_group_01_din_4),
    .din_5_i(Reg_group_01_din_5),
    .din_6_i(Reg_group_01_din_6),
    .din_7_i(Reg_group_01_din_7),
    .din_8_i(Reg_group_01_din_8),
    .din_9_i(Reg_group_01_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_01_dout_0),
	.dout_1_o(Reg_group_01_dout_1),	
	.dout_2_o(Reg_group_01_dout_2),
	.dout_3_o(Reg_group_01_dout_3),	
	.dout_4_o(Reg_group_01_dout_4),
	.dout_5_o(Reg_group_01_dout_5),	
	.dout_6_o(Reg_group_01_dout_6),
	.dout_7_o(Reg_group_01_dout_7),	
	.dout_8_o(Reg_group_01_dout_8),
	.dout_9_o(Reg_group_01_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_02 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_02_ce),
    .din_0_i(Reg_group_02_din_0),
    .din_1_i(Reg_group_02_din_1),
    .din_2_i(Reg_group_02_din_2),
    .din_3_i(Reg_group_02_din_3),
    .din_4_i(Reg_group_02_din_4),
    .din_5_i(Reg_group_02_din_5),
    .din_6_i(Reg_group_02_din_6),
    .din_7_i(Reg_group_02_din_7),
    .din_8_i(Reg_group_02_din_8),
    .din_9_i(Reg_group_02_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_02_dout_0),
	.dout_1_o(Reg_group_02_dout_1),	
	.dout_2_o(Reg_group_02_dout_2),
	.dout_3_o(Reg_group_02_dout_3),	
	.dout_4_o(Reg_group_02_dout_4),
	.dout_5_o(Reg_group_02_dout_5),	
	.dout_6_o(Reg_group_02_dout_6),
	.dout_7_o(Reg_group_02_dout_7),	
	.dout_8_o(Reg_group_02_dout_8),
	.dout_9_o(Reg_group_02_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_03 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_03_ce),
    .din_0_i(Reg_group_03_din_0),
    .din_1_i(Reg_group_03_din_1),
    .din_2_i(Reg_group_03_din_2),
    .din_3_i(Reg_group_03_din_3),
    .din_4_i(Reg_group_03_din_4),
    .din_5_i(Reg_group_03_din_5),
    .din_6_i(Reg_group_03_din_6),
    .din_7_i(Reg_group_03_din_7),
    .din_8_i(Reg_group_03_din_8),
    .din_9_i(Reg_group_03_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_03_dout_0),
	.dout_1_o(Reg_group_03_dout_1),	
	.dout_2_o(Reg_group_03_dout_2),
	.dout_3_o(Reg_group_03_dout_3),	
	.dout_4_o(Reg_group_03_dout_4),
	.dout_5_o(Reg_group_03_dout_5),	
	.dout_6_o(Reg_group_03_dout_6),
	.dout_7_o(Reg_group_03_dout_7),	
	.dout_8_o(Reg_group_03_dout_8),
	.dout_9_o(Reg_group_03_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_10 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_10_ce),
    .din_0_i(Reg_group_10_din_0),
    .din_1_i(Reg_group_10_din_1),
    .din_2_i(Reg_group_10_din_2),
    .din_3_i(Reg_group_10_din_3),
    .din_4_i(Reg_group_10_din_4),
    .din_5_i(Reg_group_10_din_5),
    .din_6_i(Reg_group_10_din_6),
    .din_7_i(Reg_group_10_din_7),
    .din_8_i(Reg_group_10_din_8),
    .din_9_i(Reg_group_10_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_10_dout_0),
	.dout_1_o(Reg_group_10_dout_1),	
	.dout_2_o(Reg_group_10_dout_2),
	.dout_3_o(Reg_group_10_dout_3),	
	.dout_4_o(Reg_group_10_dout_4),
	.dout_5_o(Reg_group_10_dout_5),	
	.dout_6_o(Reg_group_10_dout_6),
	.dout_7_o(Reg_group_10_dout_7),	
	.dout_8_o(Reg_group_10_dout_8),
	.dout_9_o(Reg_group_10_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_11 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_11_ce),
    .din_0_i(Reg_group_11_din_0),
    .din_1_i(Reg_group_11_din_1),
    .din_2_i(Reg_group_11_din_2),
    .din_3_i(Reg_group_11_din_3),
    .din_4_i(Reg_group_11_din_4),
    .din_5_i(Reg_group_11_din_5),
    .din_6_i(Reg_group_11_din_6),
    .din_7_i(Reg_group_11_din_7),
    .din_8_i(Reg_group_11_din_8),
    .din_9_i(Reg_group_11_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_11_dout_0),
	.dout_1_o(Reg_group_11_dout_1),	
	.dout_2_o(Reg_group_11_dout_2),
	.dout_3_o(Reg_group_11_dout_3),	
	.dout_4_o(Reg_group_11_dout_4),
	.dout_5_o(Reg_group_11_dout_5),	
	.dout_6_o(Reg_group_11_dout_6),
	.dout_7_o(Reg_group_11_dout_7),	
	.dout_8_o(Reg_group_11_dout_8),
	.dout_9_o(Reg_group_11_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_12 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_12_ce),
    .din_0_i(Reg_group_12_din_0),
    .din_1_i(Reg_group_12_din_1),
    .din_2_i(Reg_group_12_din_2),
    .din_3_i(Reg_group_12_din_3),
    .din_4_i(Reg_group_12_din_4),
    .din_5_i(Reg_group_12_din_5),
    .din_6_i(Reg_group_12_din_6),
    .din_7_i(Reg_group_12_din_7),
    .din_8_i(Reg_group_12_din_8),
    .din_9_i(Reg_group_12_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_12_dout_0),
	.dout_1_o(Reg_group_12_dout_1),	
	.dout_2_o(Reg_group_12_dout_2),
	.dout_3_o(Reg_group_12_dout_3),	
	.dout_4_o(Reg_group_12_dout_4),
	.dout_5_o(Reg_group_12_dout_5),	
	.dout_6_o(Reg_group_12_dout_6),
	.dout_7_o(Reg_group_12_dout_7),	
	.dout_8_o(Reg_group_12_dout_8),
	.dout_9_o(Reg_group_12_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_13 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_13_ce),
    .din_0_i(Reg_group_13_din_0),
    .din_1_i(Reg_group_13_din_1),
    .din_2_i(Reg_group_13_din_2),
    .din_3_i(Reg_group_13_din_3),
    .din_4_i(Reg_group_13_din_4),
    .din_5_i(Reg_group_13_din_5),
    .din_6_i(Reg_group_13_din_6),
    .din_7_i(Reg_group_13_din_7),
    .din_8_i(Reg_group_13_din_8),
    .din_9_i(Reg_group_13_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_13_dout_0),
	.dout_1_o(Reg_group_13_dout_1),	
	.dout_2_o(Reg_group_13_dout_2),
	.dout_3_o(Reg_group_13_dout_3),	
	.dout_4_o(Reg_group_13_dout_4),
	.dout_5_o(Reg_group_13_dout_5),	
	.dout_6_o(Reg_group_13_dout_6),
	.dout_7_o(Reg_group_13_dout_7),	
	.dout_8_o(Reg_group_13_dout_8),
	.dout_9_o(Reg_group_13_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_20 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_20_ce),
    .din_0_i(Reg_group_20_din_0),
    .din_1_i(Reg_group_20_din_1),
    .din_2_i(Reg_group_20_din_2),
    .din_3_i(Reg_group_20_din_3),
    .din_4_i(Reg_group_20_din_4),
    .din_5_i(Reg_group_20_din_5),
    .din_6_i(Reg_group_20_din_6),
    .din_7_i(Reg_group_20_din_7),
    .din_8_i(Reg_group_20_din_8),
    .din_9_i(Reg_group_20_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_20_dout_0),
	.dout_1_o(Reg_group_20_dout_1),	
	.dout_2_o(Reg_group_20_dout_2),
	.dout_3_o(Reg_group_20_dout_3),	
	.dout_4_o(Reg_group_20_dout_4),
	.dout_5_o(Reg_group_20_dout_5),	
	.dout_6_o(Reg_group_20_dout_6),
	.dout_7_o(Reg_group_20_dout_7),	
	.dout_8_o(Reg_group_20_dout_8),
	.dout_9_o(Reg_group_20_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_21 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_21_ce),
    .din_0_i(Reg_group_21_din_0),
    .din_1_i(Reg_group_21_din_1),
    .din_2_i(Reg_group_21_din_2),
    .din_3_i(Reg_group_21_din_3),
    .din_4_i(Reg_group_21_din_4),
    .din_5_i(Reg_group_21_din_5),
    .din_6_i(Reg_group_21_din_6),
    .din_7_i(Reg_group_21_din_7),
    .din_8_i(Reg_group_21_din_8),
    .din_9_i(Reg_group_21_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_21_dout_0),
	.dout_1_o(Reg_group_21_dout_1),	
	.dout_2_o(Reg_group_21_dout_2),
	.dout_3_o(Reg_group_21_dout_3),	
	.dout_4_o(Reg_group_21_dout_4),
	.dout_5_o(Reg_group_21_dout_5),	
	.dout_6_o(Reg_group_21_dout_6),
	.dout_7_o(Reg_group_21_dout_7),	
	.dout_8_o(Reg_group_21_dout_8),
	.dout_9_o(Reg_group_21_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_22 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_22_ce),
    .din_0_i(Reg_group_22_din_0),
    .din_1_i(Reg_group_22_din_1),
    .din_2_i(Reg_group_22_din_2),
    .din_3_i(Reg_group_22_din_3),
    .din_4_i(Reg_group_22_din_4),
    .din_5_i(Reg_group_22_din_5),
    .din_6_i(Reg_group_22_din_6),
    .din_7_i(Reg_group_22_din_7),
    .din_8_i(Reg_group_22_din_8),
    .din_9_i(Reg_group_22_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_22_dout_0),
	.dout_1_o(Reg_group_22_dout_1),	
	.dout_2_o(Reg_group_22_dout_2),
	.dout_3_o(Reg_group_22_dout_3),	
	.dout_4_o(Reg_group_22_dout_4),
	.dout_5_o(Reg_group_22_dout_5),	
	.dout_6_o(Reg_group_22_dout_6),
	.dout_7_o(Reg_group_22_dout_7),	
	.dout_8_o(Reg_group_22_dout_8),
	.dout_9_o(Reg_group_22_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_23 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_23_ce),
    .din_0_i(Reg_group_23_din_0),
    .din_1_i(Reg_group_23_din_1),
    .din_2_i(Reg_group_23_din_2),
    .din_3_i(Reg_group_23_din_3),
    .din_4_i(Reg_group_23_din_4),
    .din_5_i(Reg_group_23_din_5),
    .din_6_i(Reg_group_23_din_6),
    .din_7_i(Reg_group_23_din_7),
    .din_8_i(Reg_group_23_din_8),
    .din_9_i(Reg_group_23_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_23_dout_0),
	.dout_1_o(Reg_group_23_dout_1),	
	.dout_2_o(Reg_group_23_dout_2),
	.dout_3_o(Reg_group_23_dout_3),	
	.dout_4_o(Reg_group_23_dout_4),
	.dout_5_o(Reg_group_23_dout_5),	
	.dout_6_o(Reg_group_23_dout_6),
	.dout_7_o(Reg_group_23_dout_7),	
	.dout_8_o(Reg_group_23_dout_8),
	.dout_9_o(Reg_group_23_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_30 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_30_ce),
    .din_0_i(Reg_group_30_din_0),
    .din_1_i(Reg_group_30_din_1),
    .din_2_i(Reg_group_30_din_2),
    .din_3_i(Reg_group_30_din_3),
    .din_4_i(Reg_group_30_din_4),
    .din_5_i(Reg_group_30_din_5),
    .din_6_i(Reg_group_30_din_6),
    .din_7_i(Reg_group_30_din_7),
    .din_8_i(Reg_group_30_din_8),
    .din_9_i(Reg_group_30_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_30_dout_0),
	.dout_1_o(Reg_group_30_dout_1),	
	.dout_2_o(Reg_group_30_dout_2),
	.dout_3_o(Reg_group_30_dout_3),	
	.dout_4_o(Reg_group_30_dout_4),
	.dout_5_o(Reg_group_30_dout_5),	
	.dout_6_o(Reg_group_30_dout_6),
	.dout_7_o(Reg_group_30_dout_7),	
	.dout_8_o(Reg_group_30_dout_8),
	.dout_9_o(Reg_group_30_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_31 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_31_ce),
    .din_0_i(Reg_group_31_din_0),
    .din_1_i(Reg_group_31_din_1),
    .din_2_i(Reg_group_31_din_2),
    .din_3_i(Reg_group_31_din_3),
    .din_4_i(Reg_group_31_din_4),
    .din_5_i(Reg_group_31_din_5),
    .din_6_i(Reg_group_31_din_6),
    .din_7_i(Reg_group_31_din_7),
    .din_8_i(Reg_group_31_din_8),
    .din_9_i(Reg_group_31_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_31_dout_0),
	.dout_1_o(Reg_group_31_dout_1),	
	.dout_2_o(Reg_group_31_dout_2),
	.dout_3_o(Reg_group_31_dout_3),	
	.dout_4_o(Reg_group_31_dout_4),
	.dout_5_o(Reg_group_31_dout_5),	
	.dout_6_o(Reg_group_31_dout_6),
	.dout_7_o(Reg_group_31_dout_7),	
	.dout_8_o(Reg_group_31_dout_8),
	.dout_9_o(Reg_group_31_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_32 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_32_ce),
    .din_0_i(Reg_group_32_din_0),
    .din_1_i(Reg_group_32_din_1),
    .din_2_i(Reg_group_32_din_2),
    .din_3_i(Reg_group_32_din_3),
    .din_4_i(Reg_group_32_din_4),
    .din_5_i(Reg_group_32_din_5),
    .din_6_i(Reg_group_32_din_6),
    .din_7_i(Reg_group_32_din_7),
    .din_8_i(Reg_group_32_din_8),
    .din_9_i(Reg_group_32_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_32_dout_0),
	.dout_1_o(Reg_group_32_dout_1),	
	.dout_2_o(Reg_group_32_dout_2),
	.dout_3_o(Reg_group_32_dout_3),	
	.dout_4_o(Reg_group_32_dout_4),
	.dout_5_o(Reg_group_32_dout_5),	
	.dout_6_o(Reg_group_32_dout_6),
	.dout_7_o(Reg_group_32_dout_7),	
	.dout_8_o(Reg_group_32_dout_8),
	.dout_9_o(Reg_group_32_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_33 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_33_ce),
    .din_0_i(Reg_group_33_din_0),
    .din_1_i(Reg_group_33_din_1),
    .din_2_i(Reg_group_33_din_2),
    .din_3_i(Reg_group_33_din_3),
    .din_4_i(Reg_group_33_din_4),
    .din_5_i(Reg_group_33_din_5),
    .din_6_i(Reg_group_33_din_6),
    .din_7_i(Reg_group_33_din_7),
    .din_8_i(Reg_group_33_din_8),
    .din_9_i(Reg_group_33_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_33_dout_0),
	.dout_1_o(Reg_group_33_dout_1),	
	.dout_2_o(Reg_group_33_dout_2),
	.dout_3_o(Reg_group_33_dout_3),	
	.dout_4_o(Reg_group_33_dout_4),
	.dout_5_o(Reg_group_33_dout_5),	
	.dout_6_o(Reg_group_33_dout_6),
	.dout_7_o(Reg_group_33_dout_7),	
	.dout_8_o(Reg_group_33_dout_8),
	.dout_9_o(Reg_group_33_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_40 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_40_ce),
    .din_0_i(Reg_group_40_din_0),
    .din_1_i(Reg_group_40_din_1),
    .din_2_i(Reg_group_40_din_2),
    .din_3_i(Reg_group_40_din_3),
    .din_4_i(Reg_group_40_din_4),
    .din_5_i(Reg_group_40_din_5),
    .din_6_i(Reg_group_40_din_6),
    .din_7_i(Reg_group_40_din_7),
    .din_8_i(Reg_group_40_din_8),
    .din_9_i(Reg_group_40_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_40_dout_0),
	.dout_1_o(Reg_group_40_dout_1),	
	.dout_2_o(Reg_group_40_dout_2),
	.dout_3_o(Reg_group_40_dout_3),	
	.dout_4_o(Reg_group_40_dout_4),
	.dout_5_o(Reg_group_40_dout_5),	
	.dout_6_o(Reg_group_40_dout_6),
	.dout_7_o(Reg_group_40_dout_7),	
	.dout_8_o(Reg_group_40_dout_8),
	.dout_9_o(Reg_group_40_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_41 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_41_ce),
    .din_0_i(Reg_group_41_din_0),
    .din_1_i(Reg_group_41_din_1),
    .din_2_i(Reg_group_41_din_2),
    .din_3_i(Reg_group_41_din_3),
    .din_4_i(Reg_group_41_din_4),
    .din_5_i(Reg_group_41_din_5),
    .din_6_i(Reg_group_41_din_6),
    .din_7_i(Reg_group_41_din_7),
    .din_8_i(Reg_group_41_din_8),
    .din_9_i(Reg_group_41_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_41_dout_0),
	.dout_1_o(Reg_group_41_dout_1),	
	.dout_2_o(Reg_group_41_dout_2),
	.dout_3_o(Reg_group_41_dout_3),	
	.dout_4_o(Reg_group_41_dout_4),
	.dout_5_o(Reg_group_41_dout_5),	
	.dout_6_o(Reg_group_41_dout_6),
	.dout_7_o(Reg_group_41_dout_7),	
	.dout_8_o(Reg_group_41_dout_8),
	.dout_9_o(Reg_group_41_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_42 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_42_ce),
    .din_0_i(Reg_group_42_din_0),
    .din_1_i(Reg_group_42_din_1),
    .din_2_i(Reg_group_42_din_2),
    .din_3_i(Reg_group_42_din_3),
    .din_4_i(Reg_group_42_din_4),
    .din_5_i(Reg_group_42_din_5),
    .din_6_i(Reg_group_42_din_6),
    .din_7_i(Reg_group_42_din_7),
    .din_8_i(Reg_group_42_din_8),
    .din_9_i(Reg_group_42_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_42_dout_0),
	.dout_1_o(Reg_group_42_dout_1),	
	.dout_2_o(Reg_group_42_dout_2),
	.dout_3_o(Reg_group_42_dout_3),	
	.dout_4_o(Reg_group_42_dout_4),
	.dout_5_o(Reg_group_42_dout_5),	
	.dout_6_o(Reg_group_42_dout_6),
	.dout_7_o(Reg_group_42_dout_7),	
	.dout_8_o(Reg_group_42_dout_8),
	.dout_9_o(Reg_group_42_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_43 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_43_ce),
    .din_0_i(Reg_group_43_din_0),
    .din_1_i(Reg_group_43_din_1),
    .din_2_i(Reg_group_43_din_2),
    .din_3_i(Reg_group_43_din_3),
    .din_4_i(Reg_group_43_din_4),
    .din_5_i(Reg_group_43_din_5),
    .din_6_i(Reg_group_43_din_6),
    .din_7_i(Reg_group_43_din_7),
    .din_8_i(Reg_group_43_din_8),
    .din_9_i(Reg_group_43_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_43_dout_0),
	.dout_1_o(Reg_group_43_dout_1),	
	.dout_2_o(Reg_group_43_dout_2),
	.dout_3_o(Reg_group_43_dout_3),	
	.dout_4_o(Reg_group_43_dout_4),
	.dout_5_o(Reg_group_43_dout_5),	
	.dout_6_o(Reg_group_43_dout_6),
	.dout_7_o(Reg_group_43_dout_7),	
	.dout_8_o(Reg_group_43_dout_8),
	.dout_9_o(Reg_group_43_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_50 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_50_ce),
    .din_0_i(Reg_group_50_din_0),
    .din_1_i(Reg_group_50_din_1),
    .din_2_i(Reg_group_50_din_2),
    .din_3_i(Reg_group_50_din_3),
    .din_4_i(Reg_group_50_din_4),
    .din_5_i(Reg_group_50_din_5),
    .din_6_i(Reg_group_50_din_6),
    .din_7_i(Reg_group_50_din_7),
    .din_8_i(Reg_group_50_din_8),
    .din_9_i(Reg_group_50_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_50_dout_0),
	.dout_1_o(Reg_group_50_dout_1),	
	.dout_2_o(Reg_group_50_dout_2),
	.dout_3_o(Reg_group_50_dout_3),	
	.dout_4_o(Reg_group_50_dout_4),
	.dout_5_o(Reg_group_50_dout_5),	
	.dout_6_o(Reg_group_50_dout_6),
	.dout_7_o(Reg_group_50_dout_7),	
	.dout_8_o(Reg_group_50_dout_8),
	.dout_9_o(Reg_group_50_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_51 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_51_ce),
    .din_0_i(Reg_group_51_din_0),
    .din_1_i(Reg_group_51_din_1),
    .din_2_i(Reg_group_51_din_2),
    .din_3_i(Reg_group_51_din_3),
    .din_4_i(Reg_group_51_din_4),
    .din_5_i(Reg_group_51_din_5),
    .din_6_i(Reg_group_51_din_6),
    .din_7_i(Reg_group_51_din_7),
    .din_8_i(Reg_group_51_din_8),
    .din_9_i(Reg_group_51_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_51_dout_0),
	.dout_1_o(Reg_group_51_dout_1),	
	.dout_2_o(Reg_group_51_dout_2),
	.dout_3_o(Reg_group_51_dout_3),	
	.dout_4_o(Reg_group_51_dout_4),
	.dout_5_o(Reg_group_51_dout_5),	
	.dout_6_o(Reg_group_51_dout_6),
	.dout_7_o(Reg_group_51_dout_7),	
	.dout_8_o(Reg_group_51_dout_8),
	.dout_9_o(Reg_group_51_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_52 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_52_ce),
    .din_0_i(Reg_group_52_din_0),
    .din_1_i(Reg_group_52_din_1),
    .din_2_i(Reg_group_52_din_2),
    .din_3_i(Reg_group_52_din_3),
    .din_4_i(Reg_group_52_din_4),
    .din_5_i(Reg_group_52_din_5),
    .din_6_i(Reg_group_52_din_6),
    .din_7_i(Reg_group_52_din_7),
    .din_8_i(Reg_group_52_din_8),
    .din_9_i(Reg_group_52_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_52_dout_0),
	.dout_1_o(Reg_group_52_dout_1),	
	.dout_2_o(Reg_group_52_dout_2),
	.dout_3_o(Reg_group_52_dout_3),	
	.dout_4_o(Reg_group_52_dout_4),
	.dout_5_o(Reg_group_52_dout_5),	
	.dout_6_o(Reg_group_52_dout_6),
	.dout_7_o(Reg_group_52_dout_7),	
	.dout_8_o(Reg_group_52_dout_8),
	.dout_9_o(Reg_group_52_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_53 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_53_ce),
    .din_0_i(Reg_group_53_din_0),
    .din_1_i(Reg_group_53_din_1),
    .din_2_i(Reg_group_53_din_2),
    .din_3_i(Reg_group_53_din_3),
    .din_4_i(Reg_group_53_din_4),
    .din_5_i(Reg_group_53_din_5),
    .din_6_i(Reg_group_53_din_6),
    .din_7_i(Reg_group_53_din_7),
    .din_8_i(Reg_group_53_din_8),
    .din_9_i(Reg_group_53_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_53_dout_0),
	.dout_1_o(Reg_group_53_dout_1),	
	.dout_2_o(Reg_group_53_dout_2),
	.dout_3_o(Reg_group_53_dout_3),	
	.dout_4_o(Reg_group_53_dout_4),
	.dout_5_o(Reg_group_53_dout_5),	
	.dout_6_o(Reg_group_53_dout_6),
	.dout_7_o(Reg_group_53_dout_7),	
	.dout_8_o(Reg_group_53_dout_8),
	.dout_9_o(Reg_group_53_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_60 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_60_ce),
    .din_0_i(Reg_group_60_din_0),
    .din_1_i(Reg_group_60_din_1),
    .din_2_i(Reg_group_60_din_2),
    .din_3_i(Reg_group_60_din_3),
    .din_4_i(Reg_group_60_din_4),
    .din_5_i(Reg_group_60_din_5),
    .din_6_i(Reg_group_60_din_6),
    .din_7_i(Reg_group_60_din_7),
    .din_8_i(Reg_group_60_din_8),
    .din_9_i(Reg_group_60_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_60_dout_0),
	.dout_1_o(Reg_group_60_dout_1),	
	.dout_2_o(Reg_group_60_dout_2),
	.dout_3_o(Reg_group_60_dout_3),	
	.dout_4_o(Reg_group_60_dout_4),
	.dout_5_o(Reg_group_60_dout_5),	
	.dout_6_o(Reg_group_60_dout_6),
	.dout_7_o(Reg_group_60_dout_7),	
	.dout_8_o(Reg_group_60_dout_8),
	.dout_9_o(Reg_group_60_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_61 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_61_ce),
    .din_0_i(Reg_group_61_din_0),
    .din_1_i(Reg_group_61_din_1),
    .din_2_i(Reg_group_61_din_2),
    .din_3_i(Reg_group_61_din_3),
    .din_4_i(Reg_group_61_din_4),
    .din_5_i(Reg_group_61_din_5),
    .din_6_i(Reg_group_61_din_6),
    .din_7_i(Reg_group_61_din_7),
    .din_8_i(Reg_group_61_din_8),
    .din_9_i(Reg_group_61_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_61_dout_0),
	.dout_1_o(Reg_group_61_dout_1),	
	.dout_2_o(Reg_group_61_dout_2),
	.dout_3_o(Reg_group_61_dout_3),	
	.dout_4_o(Reg_group_61_dout_4),
	.dout_5_o(Reg_group_61_dout_5),	
	.dout_6_o(Reg_group_61_dout_6),
	.dout_7_o(Reg_group_61_dout_7),	
	.dout_8_o(Reg_group_61_dout_8),
	.dout_9_o(Reg_group_61_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_62 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_62_ce),
    .din_0_i(Reg_group_62_din_0),
    .din_1_i(Reg_group_62_din_1),
    .din_2_i(Reg_group_62_din_2),
    .din_3_i(Reg_group_62_din_3),
    .din_4_i(Reg_group_62_din_4),
    .din_5_i(Reg_group_62_din_5),
    .din_6_i(Reg_group_62_din_6),
    .din_7_i(Reg_group_62_din_7),
    .din_8_i(Reg_group_62_din_8),
    .din_9_i(Reg_group_62_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_62_dout_0),
	.dout_1_o(Reg_group_62_dout_1),	
	.dout_2_o(Reg_group_62_dout_2),
	.dout_3_o(Reg_group_62_dout_3),	
	.dout_4_o(Reg_group_62_dout_4),
	.dout_5_o(Reg_group_62_dout_5),	
	.dout_6_o(Reg_group_62_dout_6),
	.dout_7_o(Reg_group_62_dout_7),	
	.dout_8_o(Reg_group_62_dout_8),
	.dout_9_o(Reg_group_62_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_63 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_63_ce),
    .din_0_i(Reg_group_63_din_0),
    .din_1_i(Reg_group_63_din_1),
    .din_2_i(Reg_group_63_din_2),
    .din_3_i(Reg_group_63_din_3),
    .din_4_i(Reg_group_63_din_4),
    .din_5_i(Reg_group_63_din_5),
    .din_6_i(Reg_group_63_din_6),
    .din_7_i(Reg_group_63_din_7),
    .din_8_i(Reg_group_63_din_8),
    .din_9_i(Reg_group_63_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_63_dout_0),
	.dout_1_o(Reg_group_63_dout_1),	
	.dout_2_o(Reg_group_63_dout_2),
	.dout_3_o(Reg_group_63_dout_3),	
	.dout_4_o(Reg_group_63_dout_4),
	.dout_5_o(Reg_group_63_dout_5),	
	.dout_6_o(Reg_group_63_dout_6),
	.dout_7_o(Reg_group_63_dout_7),	
	.dout_8_o(Reg_group_63_dout_8),
	.dout_9_o(Reg_group_63_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_70 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_70_ce),
    .din_0_i(Reg_group_70_din_0),
    .din_1_i(Reg_group_70_din_1),
    .din_2_i(Reg_group_70_din_2),
    .din_3_i(Reg_group_70_din_3),
    .din_4_i(Reg_group_70_din_4),
    .din_5_i(Reg_group_70_din_5),
    .din_6_i(Reg_group_70_din_6),
    .din_7_i(Reg_group_70_din_7),
    .din_8_i(Reg_group_70_din_8),
    .din_9_i(Reg_group_70_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_70_dout_0),
	.dout_1_o(Reg_group_70_dout_1),	
	.dout_2_o(Reg_group_70_dout_2),
	.dout_3_o(Reg_group_70_dout_3),	
	.dout_4_o(Reg_group_70_dout_4),
	.dout_5_o(Reg_group_70_dout_5),	
	.dout_6_o(Reg_group_70_dout_6),
	.dout_7_o(Reg_group_70_dout_7),	
	.dout_8_o(Reg_group_70_dout_8),
	.dout_9_o(Reg_group_70_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_71 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_71_ce),
    .din_0_i(Reg_group_71_din_0),
    .din_1_i(Reg_group_71_din_1),
    .din_2_i(Reg_group_71_din_2),
    .din_3_i(Reg_group_71_din_3),
    .din_4_i(Reg_group_71_din_4),
    .din_5_i(Reg_group_71_din_5),
    .din_6_i(Reg_group_71_din_6),
    .din_7_i(Reg_group_71_din_7),
    .din_8_i(Reg_group_71_din_8),
    .din_9_i(Reg_group_71_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_71_dout_0),
	.dout_1_o(Reg_group_71_dout_1),	
	.dout_2_o(Reg_group_71_dout_2),
	.dout_3_o(Reg_group_71_dout_3),	
	.dout_4_o(Reg_group_71_dout_4),
	.dout_5_o(Reg_group_71_dout_5),	
	.dout_6_o(Reg_group_71_dout_6),
	.dout_7_o(Reg_group_71_dout_7),	
	.dout_8_o(Reg_group_71_dout_8),
	.dout_9_o(Reg_group_71_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_72 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_72_ce),
    .din_0_i(Reg_group_72_din_0),
    .din_1_i(Reg_group_72_din_1),
    .din_2_i(Reg_group_72_din_2),
    .din_3_i(Reg_group_72_din_3),
    .din_4_i(Reg_group_72_din_4),
    .din_5_i(Reg_group_72_din_5),
    .din_6_i(Reg_group_72_din_6),
    .din_7_i(Reg_group_72_din_7),
    .din_8_i(Reg_group_72_din_8),
    .din_9_i(Reg_group_72_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_72_dout_0),
	.dout_1_o(Reg_group_72_dout_1),	
	.dout_2_o(Reg_group_72_dout_2),
	.dout_3_o(Reg_group_72_dout_3),	
	.dout_4_o(Reg_group_72_dout_4),
	.dout_5_o(Reg_group_72_dout_5),	
	.dout_6_o(Reg_group_72_dout_6),
	.dout_7_o(Reg_group_72_dout_7),	
	.dout_8_o(Reg_group_72_dout_8),
	.dout_9_o(Reg_group_72_dout_9)
    );
Top_10_reg_group inst_Top_10_reg_group_73 (
    .clk_i(clk_i),
	.init_i(Exact_dist_init_i),	
	.ce_i(Reg_group_73_ce),
    .din_0_i(Reg_group_73_din_0),
    .din_1_i(Reg_group_73_din_1),
    .din_2_i(Reg_group_73_din_2),
    .din_3_i(Reg_group_73_din_3),
    .din_4_i(Reg_group_73_din_4),
    .din_5_i(Reg_group_73_din_5),
    .din_6_i(Reg_group_73_din_6),
    .din_7_i(Reg_group_73_din_7),
    .din_8_i(Reg_group_73_din_8),
    .din_9_i(Reg_group_73_din_9),
	.min_din_0_i(min_of_32_dly_1),
	.min_din_1_i(min_of_32_dly_2),
	.min_din_2_i(min_of_32_dly_3),
	.min_din_3_i(min_of_32_dly_4),
	.min_din_4_i(min_of_32_dly_5),
	.min_din_5_i(min_of_32_dly_6),
	.min_din_6_i(min_of_32_dly_7),
	.min_din_7_i(min_of_32_dly_8),
	.min_din_8_i(min_of_32_dly_9),
	.min_din_9_i(min_of_32_dly_10),		
	.dout_0_o(Reg_group_73_dout_0),
	.dout_1_o(Reg_group_73_dout_1),	
	.dout_2_o(Reg_group_73_dout_2),
	.dout_3_o(Reg_group_73_dout_3),	
	.dout_4_o(Reg_group_73_dout_4),
	.dout_5_o(Reg_group_73_dout_5),	
	.dout_6_o(Reg_group_73_dout_6),
	.dout_7_o(Reg_group_73_dout_7),	
	.dout_8_o(Reg_group_73_dout_8),
	.dout_9_o(Reg_group_73_dout_9)
    );	

    wire   cnt_4b_ce;
    wire   cnt_4b_ce0;
    wire   cnt_4b_ce1;
    wire   cnt_4b_ce2;
    wire   cnt_4b_ce3;
    wire   cnt_4b_ce4;
    wire   cnt_4b_ce5;
    wire   cnt_4b_ce6;
    wire   cnt_4b_ce7;	
    wire   cnt_4b_ce8;
    wire   cnt_4b_ce9;	
    wire   cnt_4b_ce10;
    wire   cnt_4b_ce11;
    wire   cnt_4b_ce12;
    wire   cnt_4b_ce13;
    wire   cnt_4b_ce14;
    wire   cnt_4b_ce15;
    wire   cnt_4b_ce16;
    wire   cnt_4b_ce17;	
    wire   cnt_4b_ce18;
    wire   cnt_4b_ce19;	
    wire   cnt_4b_ce20;
    wire   cnt_4b_ce21;
    wire   cnt_4b_ce22;
    wire   cnt_4b_ce23;
    wire   cnt_4b_ce24;
    wire   cnt_4b_ce25;
    wire   cnt_4b_ce26;
    wire   cnt_4b_ce27;	
    wire   cnt_4b_ce28;
    wire   cnt_4b_ce29;	
    wire   cnt_4b_ce30;
    wire   cnt_4b_ce31;
	
	wire   cnt_4b_clr;

    wire   [3:0] cnt_4b_q0;
    wire   [3:0] cnt_4b_q1;
    wire   [3:0] cnt_4b_q2;
    wire   [3:0] cnt_4b_q3;
    wire   [3:0] cnt_4b_q4;
    wire   [3:0] cnt_4b_q5;
    wire   [3:0] cnt_4b_q6;
    wire   [3:0] cnt_4b_q7;
    wire   [3:0] cnt_4b_q8;
    wire   [3:0] cnt_4b_q9;
    wire   [3:0] cnt_4b_q10;
    wire   [3:0] cnt_4b_q11;
    wire   [3:0] cnt_4b_q12;
    wire   [3:0] cnt_4b_q13;
    wire   [3:0] cnt_4b_q14;
    wire   [3:0] cnt_4b_q15;
    wire   [3:0] cnt_4b_q16;
    wire   [3:0] cnt_4b_q17;
    wire   [3:0] cnt_4b_q18;
    wire   [3:0] cnt_4b_q19;
    wire   [3:0] cnt_4b_q20;
    wire   [3:0] cnt_4b_q21;
    wire   [3:0] cnt_4b_q22;
    wire   [3:0] cnt_4b_q23;
    wire   [3:0] cnt_4b_q24;
    wire   [3:0] cnt_4b_q25;
    wire   [3:0] cnt_4b_q26;
    wire   [3:0] cnt_4b_q27;
    wire   [3:0] cnt_4b_q28;
    wire   [3:0] cnt_4b_q29;
    wire   [3:0] cnt_4b_q30;
    wire   [3:0] cnt_4b_q31;

    wire   cnt_4b_0_sel;
    wire   cnt_4b_1_sel;
	wire   cnt_4b_2_sel;
    wire   cnt_4b_3_sel;
    wire   cnt_4b_4_sel;
    wire   cnt_4b_5_sel;
	wire   cnt_4b_6_sel;
    wire   cnt_4b_7_sel;
	wire   cnt_4b_8_sel;
    wire   cnt_4b_9_sel;
    wire   cnt_4b_10_sel;
    wire   cnt_4b_11_sel;
	wire   cnt_4b_12_sel;
    wire   cnt_4b_13_sel;
    wire   cnt_4b_14_sel;
    wire   cnt_4b_15_sel;
	wire   cnt_4b_16_sel;
    wire   cnt_4b_17_sel;
	wire   cnt_4b_18_sel;
    wire   cnt_4b_19_sel;
    wire   cnt_4b_20_sel;
    wire   cnt_4b_21_sel;
	wire   cnt_4b_22_sel;
    wire   cnt_4b_23_sel;
    wire   cnt_4b_24_sel;
    wire   cnt_4b_25_sel;
	wire   cnt_4b_26_sel;
    wire   cnt_4b_27_sel;
	wire   cnt_4b_28_sel;
    wire   cnt_4b_29_sel;
    wire   cnt_4b_30_sel;
    wire   cnt_4b_31_sel;	

    wire   cnt_4b_0_to_7_sel;
    wire   cnt_4b_8_to_15_sel;
    wire   cnt_4b_16_to_23_sel;
    wire   cnt_4b_24_to_31_sel;
	
	wire    [7:0] S1_Cmp_0_res;
	wire    [7:0] S1_Cmp_1_res;
	wire    [7:0] S1_Cmp_2_res;
	wire    [7:0] S1_Cmp_3_res;

	wire    [7:0] S2_Cmp_0_res;
	wire    [7:0] S2_Cmp_1_res;

	wire    [7:0] S3_Cmp_res;

    wire    S1_Cmp_0_res_b0_dly_6;
    wire    S1_Cmp_1_res_b0_dly_6;
    wire    S1_Cmp_2_res_b0_dly_6;
    wire    S1_Cmp_3_res_b0_dly_6;

    wire    S2_Cmp_0_res_b0_dly_3;
    wire    S2_Cmp_1_res_b0_dly_3;
	
    wire    [63:0] S2_din_0;
    wire    [63:0] S2_din_1;
    wire    [63:0] S2_din_2;
    wire    [63:0] S2_din_3;

    wire    [63:0] S2_din_0_dly_3;
    wire    [63:0] S2_din_1_dly_3;
    wire    [63:0] S2_din_2_dly_3;
    wire    [63:0] S2_din_3_dly_3;

    wire    [63:0] S3_din_0;
    wire    [63:0] S3_din_1;

    wire    [63:0] S3_din_0_dly_3;
    wire    [63:0] S3_din_1_dly_3;

    wire    [63:0] S4_din;

    wire    [63:0] S4_din_dly_1;
    wire    [63:0] S4_din_dly_2;
    wire    [63:0] S4_din_dly_3;
    wire    [63:0] S4_din_dly_4;
	
	wire    min_32_sel;
	wire    S4_din_wr;
	wire    min_32_wr;

	wire    S4_din_wr_dly_10;
    wire    min_32_wr_dly_6;

DLY_10_1b inst_S4_din_wr_dly_10 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S4_din_wr),
	.out_o(S4_din_wr_dly_10)
    );

DLY_6_1b inst_min_32_wr_dly_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(min_32_wr),
	.out_o(min_32_wr_dly_6)
    );
	
cnt_4b inst_cnt_4b_0 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce0),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q0)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_1 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce1),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q1)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_2 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce2),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q2)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_3 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce3),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q3)        // output wire [3 : 0] Q
    );	
cnt_4b inst_cnt_4b_4 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce4),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q4)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_5 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce5),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q5)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_6 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce6),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q6)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_7 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce7),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q7)        // output wire [3 : 0] Q
    );	
cnt_4b inst_cnt_4b_8 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce8),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q8)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_9 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce9),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q9)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_10 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce10),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q10)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_11 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce11),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q11)        // output wire [3 : 0] Q
    );	
cnt_4b inst_cnt_4b_12 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce12),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q12)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_13 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce13),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q13)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_14 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce14),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q14)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_15 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce15),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q15)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_16 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce16),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q16)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_17 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce17),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q17)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_18 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce18),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q18)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_19 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce19),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q19)        // output wire [3 : 0] Q
    );	
cnt_4b inst_cnt_4b_20 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce20),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q20)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_21 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce21),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q21)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_22 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce22),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q22)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_23 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce23),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q23)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_24 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce24),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q24)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_25 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce25),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q25)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_26 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce26),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q26)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_27 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce27),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q27)        // output wire [3 : 0] Q
    );	
cnt_4b inst_cnt_4b_28 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce28),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q28)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_29 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce29),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q29)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_30 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce30),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q30)        // output wire [3 : 0] Q
    );
cnt_4b inst_cnt_4b_31 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_4b_ce31),      // input wire CE
    .SCLR(cnt_4b_clr),  // input wire SCLR
    .Q(cnt_4b_q31)        // output wire [3 : 0] Q
    );
	
    assign Reg_group_00_dout_sel = cnt_4b_q0;
    assign Reg_group_01_dout_sel = cnt_4b_q1;
    assign Reg_group_02_dout_sel = cnt_4b_q2;
    assign Reg_group_03_dout_sel = cnt_4b_q3;
    assign Reg_group_10_dout_sel = cnt_4b_q4;
    assign Reg_group_11_dout_sel = cnt_4b_q5;
    assign Reg_group_12_dout_sel = cnt_4b_q6;
    assign Reg_group_13_dout_sel = cnt_4b_q7;
    assign Reg_group_20_dout_sel = cnt_4b_q8;
    assign Reg_group_21_dout_sel = cnt_4b_q9;
    assign Reg_group_22_dout_sel = cnt_4b_q10;
    assign Reg_group_23_dout_sel = cnt_4b_q11;
    assign Reg_group_30_dout_sel = cnt_4b_q12;
    assign Reg_group_31_dout_sel = cnt_4b_q13;
    assign Reg_group_32_dout_sel = cnt_4b_q14;
    assign Reg_group_33_dout_sel = cnt_4b_q15;
    assign Reg_group_40_dout_sel = cnt_4b_q16;
    assign Reg_group_41_dout_sel = cnt_4b_q17;
    assign Reg_group_42_dout_sel = cnt_4b_q18;
    assign Reg_group_43_dout_sel = cnt_4b_q19;
    assign Reg_group_50_dout_sel = cnt_4b_q20;
    assign Reg_group_51_dout_sel = cnt_4b_q21;
    assign Reg_group_52_dout_sel = cnt_4b_q22;
    assign Reg_group_53_dout_sel = cnt_4b_q23;
    assign Reg_group_60_dout_sel = cnt_4b_q24;
    assign Reg_group_61_dout_sel = cnt_4b_q25;
    assign Reg_group_62_dout_sel = cnt_4b_q26;
    assign Reg_group_63_dout_sel = cnt_4b_q27;
    assign Reg_group_70_dout_sel = cnt_4b_q28;
    assign Reg_group_71_dout_sel = cnt_4b_q29;
    assign Reg_group_72_dout_sel = cnt_4b_q30;
    assign Reg_group_73_dout_sel = cnt_4b_q31;

Mux_16I1O_64b_dly inst_Reg_group_00_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_00_dout_0),
	.din_1_i(Reg_group_00_dout_1),
	.din_2_i(Reg_group_00_dout_2),
	.din_3_i(Reg_group_00_dout_3),	
	.din_4_i(Reg_group_00_dout_4),
	.din_5_i(Reg_group_00_dout_5),
	.din_6_i(Reg_group_00_dout_6),
	.din_7_i(Reg_group_00_dout_7),	 
	.din_8_i(Reg_group_00_dout_8),
	.din_9_i(Reg_group_00_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_00_dout_sel), 
    .dout_o(Reg_group_00_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_01_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_01_dout_0),
	.din_1_i(Reg_group_01_dout_1),
	.din_2_i(Reg_group_01_dout_2),
	.din_3_i(Reg_group_01_dout_3),	
	.din_4_i(Reg_group_01_dout_4),
	.din_5_i(Reg_group_01_dout_5),
	.din_6_i(Reg_group_01_dout_6),
	.din_7_i(Reg_group_01_dout_7),	 
	.din_8_i(Reg_group_01_dout_8),
	.din_9_i(Reg_group_01_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_01_dout_sel), 
    .dout_o(Reg_group_01_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_02_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_02_dout_0),
	.din_1_i(Reg_group_02_dout_1),
	.din_2_i(Reg_group_02_dout_2),
	.din_3_i(Reg_group_02_dout_3),	
	.din_4_i(Reg_group_02_dout_4),
	.din_5_i(Reg_group_02_dout_5),
	.din_6_i(Reg_group_02_dout_6),
	.din_7_i(Reg_group_02_dout_7),	 
	.din_8_i(Reg_group_02_dout_8),
	.din_9_i(Reg_group_02_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_02_dout_sel), 
    .dout_o(Reg_group_02_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_03_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_03_dout_0),
	.din_1_i(Reg_group_03_dout_1),
	.din_2_i(Reg_group_03_dout_2),
	.din_3_i(Reg_group_03_dout_3),	
	.din_4_i(Reg_group_03_dout_4),
	.din_5_i(Reg_group_03_dout_5),
	.din_6_i(Reg_group_03_dout_6),
	.din_7_i(Reg_group_03_dout_7),	 
	.din_8_i(Reg_group_03_dout_8),
	.din_9_i(Reg_group_03_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_03_dout_sel), 
    .dout_o(Reg_group_03_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_10_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_10_dout_0),
	.din_1_i(Reg_group_10_dout_1),
	.din_2_i(Reg_group_10_dout_2),
	.din_3_i(Reg_group_10_dout_3),	
	.din_4_i(Reg_group_10_dout_4),
	.din_5_i(Reg_group_10_dout_5),
	.din_6_i(Reg_group_10_dout_6),
	.din_7_i(Reg_group_10_dout_7),	 
	.din_8_i(Reg_group_10_dout_8),
	.din_9_i(Reg_group_10_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_10_dout_sel), 
    .dout_o(Reg_group_10_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_11_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_11_dout_0),
	.din_1_i(Reg_group_11_dout_1),
	.din_2_i(Reg_group_11_dout_2),
	.din_3_i(Reg_group_11_dout_3),	
	.din_4_i(Reg_group_11_dout_4),
	.din_5_i(Reg_group_11_dout_5),
	.din_6_i(Reg_group_11_dout_6),
	.din_7_i(Reg_group_11_dout_7),	 
	.din_8_i(Reg_group_11_dout_8),
	.din_9_i(Reg_group_11_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_11_dout_sel), 
    .dout_o(Reg_group_11_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_12_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_12_dout_0),
	.din_1_i(Reg_group_12_dout_1),
	.din_2_i(Reg_group_12_dout_2),
	.din_3_i(Reg_group_12_dout_3),	
	.din_4_i(Reg_group_12_dout_4),
	.din_5_i(Reg_group_12_dout_5),
	.din_6_i(Reg_group_12_dout_6),
	.din_7_i(Reg_group_12_dout_7),	 
	.din_8_i(Reg_group_12_dout_8),
	.din_9_i(Reg_group_12_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_12_dout_sel), 
    .dout_o(Reg_group_12_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_13_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_13_dout_0),
	.din_1_i(Reg_group_13_dout_1),
	.din_2_i(Reg_group_13_dout_2),
	.din_3_i(Reg_group_13_dout_3),	
	.din_4_i(Reg_group_13_dout_4),
	.din_5_i(Reg_group_13_dout_5),
	.din_6_i(Reg_group_13_dout_6),
	.din_7_i(Reg_group_13_dout_7),	 
	.din_8_i(Reg_group_13_dout_8),
	.din_9_i(Reg_group_13_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_13_dout_sel), 
    .dout_o(Reg_group_13_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_20_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_20_dout_0),
	.din_1_i(Reg_group_20_dout_1),
	.din_2_i(Reg_group_20_dout_2),
	.din_3_i(Reg_group_20_dout_3),	
	.din_4_i(Reg_group_20_dout_4),
	.din_5_i(Reg_group_20_dout_5),
	.din_6_i(Reg_group_20_dout_6),
	.din_7_i(Reg_group_20_dout_7),	 
	.din_8_i(Reg_group_20_dout_8),
	.din_9_i(Reg_group_20_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_20_dout_sel), 
    .dout_o(Reg_group_20_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_21_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_21_dout_0),
	.din_1_i(Reg_group_21_dout_1),
	.din_2_i(Reg_group_21_dout_2),
	.din_3_i(Reg_group_21_dout_3),	
	.din_4_i(Reg_group_21_dout_4),
	.din_5_i(Reg_group_21_dout_5),
	.din_6_i(Reg_group_21_dout_6),
	.din_7_i(Reg_group_21_dout_7),	 
	.din_8_i(Reg_group_21_dout_8),
	.din_9_i(Reg_group_21_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_21_dout_sel), 
    .dout_o(Reg_group_21_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_22_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_22_dout_0),
	.din_1_i(Reg_group_22_dout_1),
	.din_2_i(Reg_group_22_dout_2),
	.din_3_i(Reg_group_22_dout_3),	
	.din_4_i(Reg_group_22_dout_4),
	.din_5_i(Reg_group_22_dout_5),
	.din_6_i(Reg_group_22_dout_6),
	.din_7_i(Reg_group_22_dout_7),	 
	.din_8_i(Reg_group_22_dout_8),
	.din_9_i(Reg_group_22_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_22_dout_sel), 
    .dout_o(Reg_group_22_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_23_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_23_dout_0),
	.din_1_i(Reg_group_23_dout_1),
	.din_2_i(Reg_group_23_dout_2),
	.din_3_i(Reg_group_23_dout_3),	
	.din_4_i(Reg_group_23_dout_4),
	.din_5_i(Reg_group_23_dout_5),
	.din_6_i(Reg_group_23_dout_6),
	.din_7_i(Reg_group_23_dout_7),	 
	.din_8_i(Reg_group_23_dout_8),
	.din_9_i(Reg_group_23_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_23_dout_sel), 
    .dout_o(Reg_group_23_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_30_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_30_dout_0),
	.din_1_i(Reg_group_30_dout_1),
	.din_2_i(Reg_group_30_dout_2),
	.din_3_i(Reg_group_30_dout_3),	
	.din_4_i(Reg_group_30_dout_4),
	.din_5_i(Reg_group_30_dout_5),
	.din_6_i(Reg_group_30_dout_6),
	.din_7_i(Reg_group_30_dout_7),	 
	.din_8_i(Reg_group_30_dout_8),
	.din_9_i(Reg_group_30_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_30_dout_sel), 
    .dout_o(Reg_group_30_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_31_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_31_dout_0),
	.din_1_i(Reg_group_31_dout_1),
	.din_2_i(Reg_group_31_dout_2),
	.din_3_i(Reg_group_31_dout_3),	
	.din_4_i(Reg_group_31_dout_4),
	.din_5_i(Reg_group_31_dout_5),
	.din_6_i(Reg_group_31_dout_6),
	.din_7_i(Reg_group_31_dout_7),	 
	.din_8_i(Reg_group_31_dout_8),
	.din_9_i(Reg_group_31_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_31_dout_sel), 
    .dout_o(Reg_group_31_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_32_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_32_dout_0),
	.din_1_i(Reg_group_32_dout_1),
	.din_2_i(Reg_group_32_dout_2),
	.din_3_i(Reg_group_32_dout_3),	
	.din_4_i(Reg_group_32_dout_4),
	.din_5_i(Reg_group_32_dout_5),
	.din_6_i(Reg_group_32_dout_6),
	.din_7_i(Reg_group_32_dout_7),	 
	.din_8_i(Reg_group_32_dout_8),
	.din_9_i(Reg_group_32_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_32_dout_sel), 
    .dout_o(Reg_group_32_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_33_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_33_dout_0),
	.din_1_i(Reg_group_33_dout_1),
	.din_2_i(Reg_group_33_dout_2),
	.din_3_i(Reg_group_33_dout_3),	
	.din_4_i(Reg_group_33_dout_4),
	.din_5_i(Reg_group_33_dout_5),
	.din_6_i(Reg_group_33_dout_6),
	.din_7_i(Reg_group_33_dout_7),	 
	.din_8_i(Reg_group_33_dout_8),
	.din_9_i(Reg_group_33_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_33_dout_sel), 
    .dout_o(Reg_group_33_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_40_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_40_dout_0),
	.din_1_i(Reg_group_40_dout_1),
	.din_2_i(Reg_group_40_dout_2),
	.din_3_i(Reg_group_40_dout_3),	
	.din_4_i(Reg_group_40_dout_4),
	.din_5_i(Reg_group_40_dout_5),
	.din_6_i(Reg_group_40_dout_6),
	.din_7_i(Reg_group_40_dout_7),	 
	.din_8_i(Reg_group_40_dout_8),
	.din_9_i(Reg_group_40_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_40_dout_sel), 
    .dout_o(Reg_group_40_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_41_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_41_dout_0),
	.din_1_i(Reg_group_41_dout_1),
	.din_2_i(Reg_group_41_dout_2),
	.din_3_i(Reg_group_41_dout_3),	
	.din_4_i(Reg_group_41_dout_4),
	.din_5_i(Reg_group_41_dout_5),
	.din_6_i(Reg_group_41_dout_6),
	.din_7_i(Reg_group_41_dout_7),	 
	.din_8_i(Reg_group_41_dout_8),
	.din_9_i(Reg_group_41_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_41_dout_sel), 
    .dout_o(Reg_group_41_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_42_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_42_dout_0),
	.din_1_i(Reg_group_42_dout_1),
	.din_2_i(Reg_group_42_dout_2),
	.din_3_i(Reg_group_42_dout_3),	
	.din_4_i(Reg_group_42_dout_4),
	.din_5_i(Reg_group_42_dout_5),
	.din_6_i(Reg_group_42_dout_6),
	.din_7_i(Reg_group_42_dout_7),	 
	.din_8_i(Reg_group_42_dout_8),
	.din_9_i(Reg_group_42_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_42_dout_sel), 
    .dout_o(Reg_group_42_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_43_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_43_dout_0),
	.din_1_i(Reg_group_43_dout_1),
	.din_2_i(Reg_group_43_dout_2),
	.din_3_i(Reg_group_43_dout_3),	
	.din_4_i(Reg_group_43_dout_4),
	.din_5_i(Reg_group_43_dout_5),
	.din_6_i(Reg_group_43_dout_6),
	.din_7_i(Reg_group_43_dout_7),	 
	.din_8_i(Reg_group_43_dout_8),
	.din_9_i(Reg_group_43_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_43_dout_sel), 
    .dout_o(Reg_group_43_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_50_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_50_dout_0),
	.din_1_i(Reg_group_50_dout_1),
	.din_2_i(Reg_group_50_dout_2),
	.din_3_i(Reg_group_50_dout_3),	
	.din_4_i(Reg_group_50_dout_4),
	.din_5_i(Reg_group_50_dout_5),
	.din_6_i(Reg_group_50_dout_6),
	.din_7_i(Reg_group_50_dout_7),	 
	.din_8_i(Reg_group_50_dout_8),
	.din_9_i(Reg_group_50_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_50_dout_sel), 
    .dout_o(Reg_group_50_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_51_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_51_dout_0),
	.din_1_i(Reg_group_51_dout_1),
	.din_2_i(Reg_group_51_dout_2),
	.din_3_i(Reg_group_51_dout_3),	
	.din_4_i(Reg_group_51_dout_4),
	.din_5_i(Reg_group_51_dout_5),
	.din_6_i(Reg_group_51_dout_6),
	.din_7_i(Reg_group_51_dout_7),	 
	.din_8_i(Reg_group_51_dout_8),
	.din_9_i(Reg_group_51_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_51_dout_sel), 
    .dout_o(Reg_group_51_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_52_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_52_dout_0),
	.din_1_i(Reg_group_52_dout_1),
	.din_2_i(Reg_group_52_dout_2),
	.din_3_i(Reg_group_52_dout_3),	
	.din_4_i(Reg_group_52_dout_4),
	.din_5_i(Reg_group_52_dout_5),
	.din_6_i(Reg_group_52_dout_6),
	.din_7_i(Reg_group_52_dout_7),	 
	.din_8_i(Reg_group_52_dout_8),
	.din_9_i(Reg_group_52_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_52_dout_sel), 
    .dout_o(Reg_group_52_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_53_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_53_dout_0),
	.din_1_i(Reg_group_53_dout_1),
	.din_2_i(Reg_group_53_dout_2),
	.din_3_i(Reg_group_53_dout_3),	
	.din_4_i(Reg_group_53_dout_4),
	.din_5_i(Reg_group_53_dout_5),
	.din_6_i(Reg_group_53_dout_6),
	.din_7_i(Reg_group_53_dout_7),	 
	.din_8_i(Reg_group_53_dout_8),
	.din_9_i(Reg_group_53_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_53_dout_sel), 
    .dout_o(Reg_group_53_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_60_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_60_dout_0),
	.din_1_i(Reg_group_60_dout_1),
	.din_2_i(Reg_group_60_dout_2),
	.din_3_i(Reg_group_60_dout_3),	
	.din_4_i(Reg_group_60_dout_4),
	.din_5_i(Reg_group_60_dout_5),
	.din_6_i(Reg_group_60_dout_6),
	.din_7_i(Reg_group_60_dout_7),	 
	.din_8_i(Reg_group_60_dout_8),
	.din_9_i(Reg_group_60_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_60_dout_sel), 
    .dout_o(Reg_group_60_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_61_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_61_dout_0),
	.din_1_i(Reg_group_61_dout_1),
	.din_2_i(Reg_group_61_dout_2),
	.din_3_i(Reg_group_61_dout_3),	
	.din_4_i(Reg_group_61_dout_4),
	.din_5_i(Reg_group_61_dout_5),
	.din_6_i(Reg_group_61_dout_6),
	.din_7_i(Reg_group_61_dout_7),	 
	.din_8_i(Reg_group_61_dout_8),
	.din_9_i(Reg_group_61_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_61_dout_sel), 
    .dout_o(Reg_group_61_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_62_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_62_dout_0),
	.din_1_i(Reg_group_62_dout_1),
	.din_2_i(Reg_group_62_dout_2),
	.din_3_i(Reg_group_62_dout_3),	
	.din_4_i(Reg_group_62_dout_4),
	.din_5_i(Reg_group_62_dout_5),
	.din_6_i(Reg_group_62_dout_6),
	.din_7_i(Reg_group_62_dout_7),	 
	.din_8_i(Reg_group_62_dout_8),
	.din_9_i(Reg_group_62_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_62_dout_sel), 
    .dout_o(Reg_group_62_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_63_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_63_dout_0),
	.din_1_i(Reg_group_63_dout_1),
	.din_2_i(Reg_group_63_dout_2),
	.din_3_i(Reg_group_63_dout_3),	
	.din_4_i(Reg_group_63_dout_4),
	.din_5_i(Reg_group_63_dout_5),
	.din_6_i(Reg_group_63_dout_6),
	.din_7_i(Reg_group_63_dout_7),	 
	.din_8_i(Reg_group_63_dout_8),
	.din_9_i(Reg_group_63_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_63_dout_sel), 
    .dout_o(Reg_group_63_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_70_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_70_dout_0),
	.din_1_i(Reg_group_70_dout_1),
	.din_2_i(Reg_group_70_dout_2),
	.din_3_i(Reg_group_70_dout_3),	
	.din_4_i(Reg_group_70_dout_4),
	.din_5_i(Reg_group_70_dout_5),
	.din_6_i(Reg_group_70_dout_6),
	.din_7_i(Reg_group_70_dout_7),	 
	.din_8_i(Reg_group_70_dout_8),
	.din_9_i(Reg_group_70_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_70_dout_sel), 
    .dout_o(Reg_group_70_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_71_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_71_dout_0),
	.din_1_i(Reg_group_71_dout_1),
	.din_2_i(Reg_group_71_dout_2),
	.din_3_i(Reg_group_71_dout_3),	
	.din_4_i(Reg_group_71_dout_4),
	.din_5_i(Reg_group_71_dout_5),
	.din_6_i(Reg_group_71_dout_6),
	.din_7_i(Reg_group_71_dout_7),	 
	.din_8_i(Reg_group_71_dout_8),
	.din_9_i(Reg_group_71_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_71_dout_sel), 
    .dout_o(Reg_group_71_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_72_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_72_dout_0),
	.din_1_i(Reg_group_72_dout_1),
	.din_2_i(Reg_group_72_dout_2),
	.din_3_i(Reg_group_72_dout_3),	
	.din_4_i(Reg_group_72_dout_4),
	.din_5_i(Reg_group_72_dout_5),
	.din_6_i(Reg_group_72_dout_6),
	.din_7_i(Reg_group_72_dout_7),	 
	.din_8_i(Reg_group_72_dout_8),
	.din_9_i(Reg_group_72_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_72_dout_sel), 
    .dout_o(Reg_group_72_dout)
    );
Mux_16I1O_64b_dly inst_Reg_group_73_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.din_0_i(Reg_group_73_dout_0),
	.din_1_i(Reg_group_73_dout_1),
	.din_2_i(Reg_group_73_dout_2),
	.din_3_i(Reg_group_73_dout_3),	
	.din_4_i(Reg_group_73_dout_4),
	.din_5_i(Reg_group_73_dout_5),
	.din_6_i(Reg_group_73_dout_6),
	.din_7_i(Reg_group_73_dout_7),	 
	.din_8_i(Reg_group_73_dout_8),
	.din_9_i(Reg_group_73_dout_9),
	.din_10_i(64'h0000_0000_0000_0000),
	.din_11_i(64'h0000_0000_0000_0000),	
	.din_12_i(64'h0000_0000_0000_0000),
	.din_13_i(64'h0000_0000_0000_0000),
	.din_14_i(64'h0000_0000_0000_0000),
	.din_15_i(64'h0000_0000_0000_0000),
    .sel_i(Reg_group_73_dout_sel), 
    .dout_o(Reg_group_73_dout)
    );

cnt_2b inst_cnt_2b_8 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce8),      // input wire CE
    .SCLR(cnt_2b_clr8),  // input wire SCLR
    .Q(cnt_2b_q8)        // output wire [1 : 0] Q
    );

DLY_10_2b inst_cnt_2b_q8_dly_10 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q8),
	.out_o(cnt_2b_q8_dly_10)
    );

Mux_4I1O_64b_dly inst_Reg_group_0_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_00_dout),
	.in_1_i(Reg_group_01_dout),
	.in_2_i(Reg_group_02_dout),
	.in_3_i(Reg_group_03_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_0_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_1_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_10_dout),
	.in_1_i(Reg_group_11_dout),
	.in_2_i(Reg_group_12_dout),
	.in_3_i(Reg_group_13_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_1_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_2_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_20_dout),
	.in_1_i(Reg_group_21_dout),
	.in_2_i(Reg_group_22_dout),
	.in_3_i(Reg_group_23_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_2_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_3_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_30_dout),
	.in_1_i(Reg_group_31_dout),
	.in_2_i(Reg_group_32_dout),
	.in_3_i(Reg_group_33_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_3_dout)	 
    );

Mux_4I1O_64b_dly inst_Reg_group_4_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_40_dout),
	.in_1_i(Reg_group_41_dout),
	.in_2_i(Reg_group_42_dout),
	.in_3_i(Reg_group_43_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_4_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_5_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_50_dout),
	.in_1_i(Reg_group_51_dout),
	.in_2_i(Reg_group_52_dout),
	.in_3_i(Reg_group_53_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_5_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_6_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_60_dout),
	.in_1_i(Reg_group_61_dout),
	.in_2_i(Reg_group_62_dout),
	.in_3_i(Reg_group_63_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_6_dout)	 
    );
Mux_4I1O_64b_dly inst_Reg_group_7_dout (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(Reg_group_70_dout),
	.in_1_i(Reg_group_71_dout),
	.in_2_i(Reg_group_72_dout),
	.in_3_i(Reg_group_73_dout),
	.sel_i(cnt_2b_q8),
	.out_o(Reg_group_7_dout)	 
    );
	
Floating_Cmp inst_S1_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_0_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_1_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_2_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_3_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_4_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_5_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S1_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_6_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_7_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S1_Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );	

DLY_6_4b inst_S1_Cmp_res_b0_dly_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({S1_Cmp_3_res[0],S1_Cmp_2_res[0],S1_Cmp_1_res[0],S1_Cmp_0_res[0]}),
	.out_o({S1_Cmp_3_res_b0_dly_6,S1_Cmp_2_res_b0_dly_6,S1_Cmp_1_res_b0_dly_6,S1_Cmp_0_res_b0_dly_6})
    );

DLY_3_64b inst_Reg_group_0_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_0_dout),
	.out_o(Reg_group_0_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_1_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_1_dout),
	.out_o(Reg_group_1_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_2_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_2_dout),
	.out_o(Reg_group_2_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_3_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_3_dout),
	.out_o(Reg_group_3_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_4_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_4_dout),
	.out_o(Reg_group_4_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_5_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_5_dout),
	.out_o(Reg_group_5_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_6_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_6_dout),
	.out_o(Reg_group_6_dout_dly_3)
    );
DLY_3_64b inst_Reg_group_7_dout_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_7_dout),
	.out_o(Reg_group_7_dout_dly_3)
    );

Mux_4I1O_64b_no_dly inst_S2_din_0 (
	.in_0_i(Reg_group_1_dout_dly_3),
	.in_1_i(Reg_group_0_dout_dly_3),
	.in_2_i(S4_din_dly_1),
	.in_3_i(S4_din_dly_1),
	.sel_i({min_32_sel,S1_Cmp_0_res[0]}),
	.out_o(S2_din_0)	 
    );
Mux_4I1O_64b_no_dly inst_S2_din_1 (
	.in_0_i(Reg_group_3_dout_dly_3),
	.in_1_i(Reg_group_2_dout_dly_3),
	.in_2_i(S4_din_dly_2),
	.in_3_i(S4_din_dly_2),
	.sel_i({min_32_sel,S1_Cmp_1_res[0]}),
	.out_o(S2_din_1)	 
    );
Mux_4I1O_64b_no_dly inst_S2_din_2 (
	.in_0_i(Reg_group_5_dout_dly_3),
	.in_1_i(Reg_group_4_dout_dly_3),
	.in_2_i(S4_din_dly_3),
	.in_3_i(S4_din_dly_3),
	.sel_i({min_32_sel,S1_Cmp_2_res[0]}),
	.out_o(S2_din_2)	 
    );
Mux_4I1O_64b_no_dly inst_S2_din_3 (
	.in_0_i(Reg_group_7_dout_dly_3),
	.in_1_i(Reg_group_6_dout_dly_3),
	.in_2_i(S4_din_dly_4),
	.in_3_i(S4_din_dly_4),
	.sel_i({min_32_sel,S1_Cmp_3_res[0]}),
	.out_o(S2_din_3)	 
    );
	
Floating_Cmp inst_S2_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S2_din_0[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S2_din_1[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S2_Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_S2_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(S2_din_2[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(S2_din_3[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(S2_Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_3_2b inst_S2_Cmp_res_b0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({S2_Cmp_1_res[0],S2_Cmp_0_res[0]}),
	.out_o({S2_Cmp_1_res_b0_dly_3,S2_Cmp_0_res_b0_dly_3})
    );

DLY_3_64b inst_S2_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_0),
	.out_o(S2_din_0_dly_3)
    );
DLY_3_64b inst_S2_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_1),
	.out_o(S2_din_1_dly_3)
    );
DLY_3_64b inst_S2_din_2_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_2),
	.out_o(S2_din_2_dly_3)
    );
DLY_3_64b inst_S2_din_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S2_din_3),
	.out_o(S2_din_3_dly_3)
    );

	assign S3_din_0 = S2_Cmp_0_res[0] ? S2_din_0_dly_3 : S2_din_1_dly_3;
	assign S3_din_1 = S2_Cmp_1_res[0] ? S2_din_2_dly_3 : S2_din_3_dly_3;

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

DLY_3_64b inst_S3_din_0_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S3_din_0),
	.out_o(S3_din_0_dly_3)
    );
DLY_3_64b inst_S3_din_1_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(S3_din_1),
	.out_o(S3_din_1_dly_3)
    );

	assign S4_din = S3_Cmp_res[0] ? S3_din_0_dly_3 : S3_din_1_dly_3;

DLY_1_64b inst_S4_din_dly_1 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_10),
	.in_i(S4_din),
	.out_o(S4_din_dly_1)
    );
DLY_1_64b inst_S4_din_dly_2 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_10),
	.in_i(S4_din_dly_1),
	.out_o(S4_din_dly_2)
    );
DLY_1_64b inst_S4_din_dly_3 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_10),
	.in_i(S4_din_dly_2),
	.out_o(S4_din_dly_3)
    );
DLY_1_64b inst_S4_din_dly_4 (
    .clk_i(clk_i),
	.ce_i(S4_din_wr_dly_10),
	.in_i(S4_din_dly_3),
	.out_o(S4_din_dly_4)
    );

DLY_1_64b inst_min_of_32_dly_1 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(S4_din),
	.out_o(min_of_32_dly_1)
    );
DLY_1_64b inst_min_of_32_dly_2 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_1),
	.out_o(min_of_32_dly_2)
    );
DLY_1_64b inst_min_of_32_dly_3 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_2),
	.out_o(min_of_32_dly_3)
    );
DLY_1_64b inst_min_of_32_dly_4 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_3),
	.out_o(min_of_32_dly_4)
    );
DLY_1_64b inst_min_of_32_dly_5 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_4),
	.out_o(min_of_32_dly_5)
    );
DLY_1_64b inst_min_of_32_dly_6 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_5),
	.out_o(min_of_32_dly_6)
    );
DLY_1_64b inst_min_of_32_dly_7 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_6),
	.out_o(min_of_32_dly_7)
    );
DLY_1_64b inst_min_of_32_dly_8 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_7),
	.out_o(min_of_32_dly_8)
    );
DLY_1_64b inst_min_of_32_dly_9 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_8),
	.out_o(min_of_32_dly_9)
    );
DLY_1_64b inst_min_of_32_dly_10 (
    .clk_i(clk_i),
	.ce_i(min_32_wr_dly_6),
	.in_i(min_of_32_dly_9),
	.out_o(min_of_32_dly_10)
    );

	assign top_0_out_o = min_of_32_dly_1;
	assign top_1_out_o = min_of_32_dly_2;
	assign top_2_out_o = min_of_32_dly_3;
	assign top_3_out_o = min_of_32_dly_4;
	assign top_4_out_o = min_of_32_dly_5;
	assign top_5_out_o = min_of_32_dly_6;
	assign top_6_out_o = min_of_32_dly_7;
	assign top_7_out_o = min_of_32_dly_8;
	assign top_8_out_o = min_of_32_dly_9;
	assign top_9_out_o = min_of_32_dly_10;	

Min_Exact_Dist_ctrl inst_Min_Exact_Dist_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.find_min_en_i(find_min_en_i),
	.no_more_data_i(no_more_data_i),
	.cnt_2b_clr_o(cnt_2b_clr),
	.cnt_2b_clr8_o(cnt_2b_clr8),
	.cnt_2b_ce8_o(cnt_2b_ce8),
	.cnt_4b_clr_o(cnt_4b_clr),
	.cnt_4b_ce_o(cnt_4b_ce),
	.min_32_sel_o(min_32_sel),
	.S4_din_wr_o(S4_din_wr),
	.min_32_wr_o(min_32_wr),
    .top_out_vld_o(top_out_vld_o),	
	.find_min_end_o(find_min_end_o)
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_0_sel_inst (
      .Q(cnt_4b_0_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b111)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_1_sel_inst (
      .Q(cnt_4b_1_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b011)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_2_sel_inst (
      .Q(cnt_4b_2_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b101)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_3_sel_inst (
      .Q(cnt_4b_3_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b001)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_4_sel_inst (
      .Q(cnt_4b_4_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b110)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_5_sel_inst (
      .Q(cnt_4b_5_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b010)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_6_sel_inst (
      .Q(cnt_4b_6_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b100)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_7_sel_inst (
      .Q(cnt_4b_7_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b00)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b000)       // Data input
   );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_8_sel_inst (
      .Q(cnt_4b_8_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b111)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_9_sel_inst (
      .Q(cnt_4b_9_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b011)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_10_sel_inst (
      .Q(cnt_4b_10_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b101)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_11_sel_inst (
      .Q(cnt_4b_11_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b001)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_12_sel_inst (
      .Q(cnt_4b_12_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b110)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_13_sel_inst (
      .Q(cnt_4b_13_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b010)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_14_sel_inst (
      .Q(cnt_4b_14_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b100)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_15_sel_inst (
      .Q(cnt_4b_15_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b01)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b000)       // Data input
   );   

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_16_sel_inst (
      .Q(cnt_4b_16_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b111)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_17_sel_inst (
      .Q(cnt_4b_17_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b011)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_18_sel_inst (
      .Q(cnt_4b_18_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b101)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_19_sel_inst (
      .Q(cnt_4b_19_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b001)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_20_sel_inst (
      .Q(cnt_4b_20_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b110)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_21_sel_inst (
      .Q(cnt_4b_21_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b010)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_22_sel_inst (
      .Q(cnt_4b_22_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b100)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_23_sel_inst (
      .Q(cnt_4b_23_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b10)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b000)       // Data input
   );   

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_24_sel_inst (
      .Q(cnt_4b_24_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b111)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_25_sel_inst (
      .Q(cnt_4b_25_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_0_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b011)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_26_sel_inst (
      .Q(cnt_4b_26_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b101)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_27_sel_inst (
      .Q(cnt_4b_27_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_1_res_b0_dly_6,S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 3'b001)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_28_sel_inst (
      .Q(cnt_4b_28_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b110)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_29_sel_inst (
      .Q(cnt_4b_29_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_2_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b010)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_30_sel_inst (
      .Q(cnt_4b_30_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b100)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_31_sel_inst (
      .Q(cnt_4b_31_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(S4_din_wr_dly_10 & (cnt_2b_q8_dly_10 == 2'b11)),    // Clock enable input
      .D({S1_Cmp_3_res_b0_dly_6,S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 3'b000)       // Data input
   );
   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_0_to_7_sel_inst (
      .Q(cnt_4b_0_to_7_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(min_32_wr_dly_6),    // Clock enable input
      .D({S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 2'b11)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_8_to_15_sel_inst (
      .Q(cnt_4b_8_to_15_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(min_32_wr_dly_6),    // Clock enable input
      .D({S2_Cmp_0_res_b0_dly_3,S3_Cmp_res[0]} == 2'b01)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_16_to_23_sel_inst (
      .Q(cnt_4b_16_to_23_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(min_32_wr_dly_6),    // Clock enable input
      .D({S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 2'b10)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) cnt_4b_24_to_31_sel_inst (
      .Q(cnt_4b_24_to_31_sel),      // Data output
      .C(clk_i),      // Clock input
      .CE(min_32_wr_dly_6),    // Clock enable input
      .D({S2_Cmp_1_res_b0_dly_3,S3_Cmp_res[0]} == 2'b00)       // Data input
   );
   
    assign cnt_4b_ce0 = (cnt_4b_ce & cnt_4b_0_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce1 = (cnt_4b_ce & cnt_4b_1_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce2 = (cnt_4b_ce & cnt_4b_2_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce3 = (cnt_4b_ce & cnt_4b_3_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce4 = (cnt_4b_ce & cnt_4b_4_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce5 = (cnt_4b_ce & cnt_4b_5_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce6 = (cnt_4b_ce & cnt_4b_6_sel & cnt_4b_0_to_7_sel);
    assign cnt_4b_ce7 = (cnt_4b_ce & cnt_4b_7_sel & cnt_4b_0_to_7_sel);	
    assign cnt_4b_ce8 = (cnt_4b_ce & cnt_4b_8_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce9 = (cnt_4b_ce & cnt_4b_9_sel & cnt_4b_8_to_15_sel);	
    assign cnt_4b_ce10 = (cnt_4b_ce & cnt_4b_10_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce11 = (cnt_4b_ce & cnt_4b_11_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce12 = (cnt_4b_ce & cnt_4b_12_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce13 = (cnt_4b_ce & cnt_4b_13_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce14 = (cnt_4b_ce & cnt_4b_14_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce15 = (cnt_4b_ce & cnt_4b_15_sel & cnt_4b_8_to_15_sel);
    assign cnt_4b_ce16 = (cnt_4b_ce & cnt_4b_16_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce17 = (cnt_4b_ce & cnt_4b_17_sel & cnt_4b_16_to_23_sel);	
    assign cnt_4b_ce18 = (cnt_4b_ce & cnt_4b_18_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce19 = (cnt_4b_ce & cnt_4b_19_sel & cnt_4b_16_to_23_sel);	
    assign cnt_4b_ce20 = (cnt_4b_ce & cnt_4b_20_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce21 = (cnt_4b_ce & cnt_4b_21_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce22 = (cnt_4b_ce & cnt_4b_22_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce23 = (cnt_4b_ce & cnt_4b_23_sel & cnt_4b_16_to_23_sel);
    assign cnt_4b_ce24 = (cnt_4b_ce & cnt_4b_24_sel & cnt_4b_24_to_31_sel);
    assign cnt_4b_ce25 = (cnt_4b_ce & cnt_4b_25_sel & cnt_4b_24_to_31_sel);
    assign cnt_4b_ce26 = (cnt_4b_ce & cnt_4b_26_sel & cnt_4b_24_to_31_sel);
    assign cnt_4b_ce27 = (cnt_4b_ce & cnt_4b_27_sel & cnt_4b_24_to_31_sel);	
    assign cnt_4b_ce28 = (cnt_4b_ce & cnt_4b_28_sel & cnt_4b_24_to_31_sel);
    assign cnt_4b_ce29 = (cnt_4b_ce & cnt_4b_29_sel & cnt_4b_24_to_31_sel);	
    assign cnt_4b_ce30 = (cnt_4b_ce & cnt_4b_30_sel & cnt_4b_24_to_31_sel);
    assign cnt_4b_ce31 = (cnt_4b_ce & cnt_4b_31_sel & cnt_4b_24_to_31_sel);
	
endmodule
