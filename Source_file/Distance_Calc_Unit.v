`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 13:54:20
// Design Name: 
// Module Name: Distance_Calc_Unit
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
module Distance_Calc_Unit(
    clk_i,
	rst_i,
	
	data_i,
	query_i,
	
	data_id_i,
	data_dim_num_i,
	
	data_vld_i,
	data_sof_i,
	data_eof_i,
    coef_gen_i,
	
    selected_cluster_id_i,
	selected_cluster_id_vld_i,
	max_abs_en_i,
	
	Euc_dist_o,
	Euc_dist_vld_o,
	cluster_id_o,

    // Pre-computed in IVF
	
    // coef_0: ||q_d - c||^2 + ||q_r||^2 - epsilon_d
	// coef_1: ||q_d - c|| * const_bound - 0.5 * sum(q_d - c)
	// coef_2: ||q_d - c||^2
	// coef_3: ||q_d - c|| * 8191 / max(|q_d - c|)
	// coef_4: (0.5 - (2^(B-1))) * sum(q_d - c)

    // (1) ||q_d - c||^2 <-> coef_2
	// (1) ||q_d - c||
	
	// (2) sum(q_d - c)
	
	// (3) max(|q_d - c|)
	// (3) ||q_d - c|| * 8191 / max(|q_d - c|) <-> coef_3
    // (3) ||q_d - c|| * const_bound - 0.5 * sum(q_d - c) <-> coef_1
	// (3) (0.5 - (2^(B-1))) * sum(q_d - c) <-> coef_4	
	
    // (4) ||q_r||^2
	// (5) ||q_r||^2 - epsilon_d
	// (6) ||q_d - c||^2 + ||q_r||^2 - epsilon_d <-> coef_0
	
	quant_query_o,
	
    selected_cluster_id_o,
	pre_cmptd_coef_0_o,
	pre_cmptd_coef_1_o,
	pre_cmptd_coef_2_o,
	pre_cmptd_coef_3_o,
	pre_cmptd_coef_4_o,
    max_abs_end_o,
	
	PE_sub_data_sel_i,
	PE_mul_data_sel_i,
	Non_prin_coef_rd_addr_i,
	
	qr_Sq_fifo_wr_en_i,
	qr_Sq_fifo_rd_en_i,
	
	quant_query_rd_en_i,
	pre_cmptd_coef_rd_en_i
    );

    input  clk_i;
	input  rst_i;
	
	input  [4095:0] data_i;
	input  [4095:0] query_i;
	
	input  [15:0] data_id_i;
	input  [4:0]  data_dim_num_i;
	
	input  data_vld_i;
	input  data_sof_i;
	input  data_eof_i;	
    input  coef_gen_i;
	
    input  [15:0] selected_cluster_id_i;
	input  selected_cluster_id_vld_i;
    input  max_abs_en_i;
	
    output [31:0] Euc_dist_o;
	output Euc_dist_vld_o;
    output [15:0] cluster_id_o;

    output [3071:0] quant_query_o;	
		
	output [15:0] selected_cluster_id_o;
	output [31:0] pre_cmptd_coef_0_o;
	output [31:0] pre_cmptd_coef_1_o;
	output [31:0] pre_cmptd_coef_2_o;
	output [31:0] pre_cmptd_coef_3_o;
	output [31:0] pre_cmptd_coef_4_o;
    output max_abs_end_o;
	
    input  [1:0] PE_sub_data_sel_i;
    input  [1:0] PE_mul_data_sel_i;
	input  [4:0] Non_prin_coef_rd_addr_i;

	input  qr_Sq_fifo_wr_en_i;
	input  qr_Sq_fifo_rd_en_i;
	input  quant_query_rd_en_i;
	input  pre_cmptd_coef_rd_en_i;
	
    wire   [1:0] PE_0_sub_data_sel;
    wire   [1:0] PE_1_sub_data_sel;
    wire   [1:0] PE_2_sub_data_sel;
    wire   [1:0] PE_3_sub_data_sel;
    wire   [1:0] PE_4_sub_data_sel;
    wire   [1:0] PE_5_sub_data_sel;
    wire   [1:0] PE_6_sub_data_sel;
    wire   [1:0] PE_7_sub_data_sel;
    wire   [1:0] PE_8_sub_data_sel;
    wire   [1:0] PE_9_sub_data_sel;
    wire   [1:0] PE_10_sub_data_sel;
    wire   [1:0] PE_11_sub_data_sel;
    wire   [1:0] PE_12_sub_data_sel;
    wire   [1:0] PE_13_sub_data_sel;
    wire   [1:0] PE_14_sub_data_sel;
    wire   [1:0] PE_15_sub_data_sel;
    wire   [1:0] PE_16_sub_data_sel;
    wire   [1:0] PE_17_sub_data_sel;
    wire   [1:0] PE_18_sub_data_sel;
    wire   [1:0] PE_19_sub_data_sel;
    wire   [1:0] PE_20_sub_data_sel;
    wire   [1:0] PE_21_sub_data_sel;
    wire   [1:0] PE_22_sub_data_sel;
    wire   [1:0] PE_23_sub_data_sel;
    wire   [1:0] PE_24_sub_data_sel;
    wire   [1:0] PE_25_sub_data_sel;
    wire   [1:0] PE_26_sub_data_sel;
    wire   [1:0] PE_27_sub_data_sel;
    wire   [1:0] PE_28_sub_data_sel;
    wire   [1:0] PE_29_sub_data_sel;
    wire   [1:0] PE_30_sub_data_sel;
    wire   [1:0] PE_31_sub_data_sel;
    wire   [1:0] PE_32_sub_data_sel;
    wire   [1:0] PE_33_sub_data_sel;
    wire   [1:0] PE_34_sub_data_sel;
    wire   [1:0] PE_35_sub_data_sel;
    wire   [1:0] PE_36_sub_data_sel;
    wire   [1:0] PE_37_sub_data_sel;
    wire   [1:0] PE_38_sub_data_sel;
    wire   [1:0] PE_39_sub_data_sel;
    wire   [1:0] PE_40_sub_data_sel;
    wire   [1:0] PE_41_sub_data_sel;
    wire   [1:0] PE_42_sub_data_sel;
    wire   [1:0] PE_43_sub_data_sel;
    wire   [1:0] PE_44_sub_data_sel;
    wire   [1:0] PE_45_sub_data_sel;
    wire   [1:0] PE_46_sub_data_sel;
    wire   [1:0] PE_47_sub_data_sel;
    wire   [1:0] PE_48_sub_data_sel;
    wire   [1:0] PE_49_sub_data_sel;
    wire   [1:0] PE_50_sub_data_sel;
    wire   [1:0] PE_51_sub_data_sel;
    wire   [1:0] PE_52_sub_data_sel;
    wire   [1:0] PE_53_sub_data_sel;
    wire   [1:0] PE_54_sub_data_sel;
    wire   [1:0] PE_55_sub_data_sel;
    wire   [1:0] PE_56_sub_data_sel;
    wire   [1:0] PE_57_sub_data_sel;
    wire   [1:0] PE_58_sub_data_sel;
    wire   [1:0] PE_59_sub_data_sel;
    wire   [1:0] PE_60_sub_data_sel;
    wire   [1:0] PE_61_sub_data_sel;
    wire   [1:0] PE_62_sub_data_sel;
    wire   [1:0] PE_63_sub_data_sel;
    wire   [1:0] PE_64_sub_data_sel;
    wire   [1:0] PE_65_sub_data_sel;
    wire   [1:0] PE_66_sub_data_sel;
    wire   [1:0] PE_67_sub_data_sel;
    wire   [1:0] PE_68_sub_data_sel;
    wire   [1:0] PE_69_sub_data_sel;
    wire   [1:0] PE_70_sub_data_sel;
    wire   [1:0] PE_71_sub_data_sel;
    wire   [1:0] PE_72_sub_data_sel;
    wire   [1:0] PE_73_sub_data_sel;
    wire   [1:0] PE_74_sub_data_sel;
    wire   [1:0] PE_75_sub_data_sel;
    wire   [1:0] PE_76_sub_data_sel;
    wire   [1:0] PE_77_sub_data_sel;
    wire   [1:0] PE_78_sub_data_sel;
    wire   [1:0] PE_79_sub_data_sel;
    wire   [1:0] PE_80_sub_data_sel;
    wire   [1:0] PE_81_sub_data_sel;
    wire   [1:0] PE_82_sub_data_sel;
    wire   [1:0] PE_83_sub_data_sel;
    wire   [1:0] PE_84_sub_data_sel;
    wire   [1:0] PE_85_sub_data_sel;
    wire   [1:0] PE_86_sub_data_sel;
    wire   [1:0] PE_87_sub_data_sel;
    wire   [1:0] PE_88_sub_data_sel;
    wire   [1:0] PE_89_sub_data_sel;
    wire   [1:0] PE_90_sub_data_sel;
    wire   [1:0] PE_91_sub_data_sel;
    wire   [1:0] PE_92_sub_data_sel;
    wire   [1:0] PE_93_sub_data_sel;
    wire   [1:0] PE_94_sub_data_sel;
    wire   [1:0] PE_95_sub_data_sel;
    wire   [1:0] PE_96_sub_data_sel;
    wire   [1:0] PE_97_sub_data_sel;
    wire   [1:0] PE_98_sub_data_sel;
    wire   [1:0] PE_99_sub_data_sel;
    wire   [1:0] PE_100_sub_data_sel;
    wire   [1:0] PE_101_sub_data_sel;
    wire   [1:0] PE_102_sub_data_sel;
    wire   [1:0] PE_103_sub_data_sel;
    wire   [1:0] PE_104_sub_data_sel;
    wire   [1:0] PE_105_sub_data_sel;
    wire   [1:0] PE_106_sub_data_sel;
    wire   [1:0] PE_107_sub_data_sel;
    wire   [1:0] PE_108_sub_data_sel;
    wire   [1:0] PE_109_sub_data_sel;
    wire   [1:0] PE_110_sub_data_sel;
    wire   [1:0] PE_111_sub_data_sel;
    wire   [1:0] PE_112_sub_data_sel;
    wire   [1:0] PE_113_sub_data_sel;
    wire   [1:0] PE_114_sub_data_sel;
    wire   [1:0] PE_115_sub_data_sel;
    wire   [1:0] PE_116_sub_data_sel;
    wire   [1:0] PE_117_sub_data_sel;
    wire   [1:0] PE_118_sub_data_sel;
    wire   [1:0] PE_119_sub_data_sel;
    wire   [1:0] PE_120_sub_data_sel;
    wire   [1:0] PE_121_sub_data_sel;
    wire   [1:0] PE_122_sub_data_sel;
    wire   [1:0] PE_123_sub_data_sel;
    wire   [1:0] PE_124_sub_data_sel;
    wire   [1:0] PE_125_sub_data_sel;
    wire   [1:0] PE_126_sub_data_sel;
    wire   [1:0] PE_127_sub_data_sel;

    wire   [1:0] PE_0_mul_data_sel;
    wire   [1:0] PE_1_mul_data_sel;
    wire   [1:0] PE_2_mul_data_sel;
    wire   [1:0] PE_3_mul_data_sel;
    wire   [1:0] PE_4_mul_data_sel;
    wire   [1:0] PE_5_mul_data_sel;
    wire   [1:0] PE_6_mul_data_sel;
    wire   [1:0] PE_7_mul_data_sel;
    wire   [1:0] PE_8_mul_data_sel;
    wire   [1:0] PE_9_mul_data_sel;
    wire   [1:0] PE_10_mul_data_sel;
    wire   [1:0] PE_11_mul_data_sel;
    wire   [1:0] PE_12_mul_data_sel;
    wire   [1:0] PE_13_mul_data_sel;
    wire   [1:0] PE_14_mul_data_sel;
    wire   [1:0] PE_15_mul_data_sel;
    wire   [1:0] PE_16_mul_data_sel;
    wire   [1:0] PE_17_mul_data_sel;
    wire   [1:0] PE_18_mul_data_sel;
    wire   [1:0] PE_19_mul_data_sel;
    wire   [1:0] PE_20_mul_data_sel;
    wire   [1:0] PE_21_mul_data_sel;
    wire   [1:0] PE_22_mul_data_sel;
    wire   [1:0] PE_23_mul_data_sel;
    wire   [1:0] PE_24_mul_data_sel;
    wire   [1:0] PE_25_mul_data_sel;
    wire   [1:0] PE_26_mul_data_sel;
    wire   [1:0] PE_27_mul_data_sel;
    wire   [1:0] PE_28_mul_data_sel;
    wire   [1:0] PE_29_mul_data_sel;
    wire   [1:0] PE_30_mul_data_sel;
    wire   [1:0] PE_31_mul_data_sel;
    wire   [1:0] PE_32_mul_data_sel;
    wire   [1:0] PE_33_mul_data_sel;
    wire   [1:0] PE_34_mul_data_sel;
    wire   [1:0] PE_35_mul_data_sel;
    wire   [1:0] PE_36_mul_data_sel;
    wire   [1:0] PE_37_mul_data_sel;
    wire   [1:0] PE_38_mul_data_sel;
    wire   [1:0] PE_39_mul_data_sel;
    wire   [1:0] PE_40_mul_data_sel;
    wire   [1:0] PE_41_mul_data_sel;
    wire   [1:0] PE_42_mul_data_sel;
    wire   [1:0] PE_43_mul_data_sel;
    wire   [1:0] PE_44_mul_data_sel;
    wire   [1:0] PE_45_mul_data_sel;
    wire   [1:0] PE_46_mul_data_sel;
    wire   [1:0] PE_47_mul_data_sel;
    wire   [1:0] PE_48_mul_data_sel;
    wire   [1:0] PE_49_mul_data_sel;
    wire   [1:0] PE_50_mul_data_sel;
    wire   [1:0] PE_51_mul_data_sel;
    wire   [1:0] PE_52_mul_data_sel;
    wire   [1:0] PE_53_mul_data_sel;
    wire   [1:0] PE_54_mul_data_sel;
    wire   [1:0] PE_55_mul_data_sel;
    wire   [1:0] PE_56_mul_data_sel;
    wire   [1:0] PE_57_mul_data_sel;
    wire   [1:0] PE_58_mul_data_sel;
    wire   [1:0] PE_59_mul_data_sel;
    wire   [1:0] PE_60_mul_data_sel;
    wire   [1:0] PE_61_mul_data_sel;
    wire   [1:0] PE_62_mul_data_sel;
    wire   [1:0] PE_63_mul_data_sel;
    wire   [1:0] PE_64_mul_data_sel;
    wire   [1:0] PE_65_mul_data_sel;
    wire   [1:0] PE_66_mul_data_sel;
    wire   [1:0] PE_67_mul_data_sel;
    wire   [1:0] PE_68_mul_data_sel;
    wire   [1:0] PE_69_mul_data_sel;
    wire   [1:0] PE_70_mul_data_sel;
    wire   [1:0] PE_71_mul_data_sel;
    wire   [1:0] PE_72_mul_data_sel;
    wire   [1:0] PE_73_mul_data_sel;
    wire   [1:0] PE_74_mul_data_sel;
    wire   [1:0] PE_75_mul_data_sel;
    wire   [1:0] PE_76_mul_data_sel;
    wire   [1:0] PE_77_mul_data_sel;
    wire   [1:0] PE_78_mul_data_sel;
    wire   [1:0] PE_79_mul_data_sel;
    wire   [1:0] PE_80_mul_data_sel;
    wire   [1:0] PE_81_mul_data_sel;
    wire   [1:0] PE_82_mul_data_sel;
    wire   [1:0] PE_83_mul_data_sel;
    wire   [1:0] PE_84_mul_data_sel;
    wire   [1:0] PE_85_mul_data_sel;
    wire   [1:0] PE_86_mul_data_sel;
    wire   [1:0] PE_87_mul_data_sel;
    wire   [1:0] PE_88_mul_data_sel;
    wire   [1:0] PE_89_mul_data_sel;
    wire   [1:0] PE_90_mul_data_sel;
    wire   [1:0] PE_91_mul_data_sel;
    wire   [1:0] PE_92_mul_data_sel;
    wire   [1:0] PE_93_mul_data_sel;
    wire   [1:0] PE_94_mul_data_sel;
    wire   [1:0] PE_95_mul_data_sel;
    wire   [1:0] PE_96_mul_data_sel;
    wire   [1:0] PE_97_mul_data_sel;
    wire   [1:0] PE_98_mul_data_sel;
    wire   [1:0] PE_99_mul_data_sel;
    wire   [1:0] PE_100_mul_data_sel;
    wire   [1:0] PE_101_mul_data_sel;
    wire   [1:0] PE_102_mul_data_sel;
    wire   [1:0] PE_103_mul_data_sel;
    wire   [1:0] PE_104_mul_data_sel;
    wire   [1:0] PE_105_mul_data_sel;
    wire   [1:0] PE_106_mul_data_sel;
    wire   [1:0] PE_107_mul_data_sel;
    wire   [1:0] PE_108_mul_data_sel;
    wire   [1:0] PE_109_mul_data_sel;
    wire   [1:0] PE_110_mul_data_sel;
    wire   [1:0] PE_111_mul_data_sel;
    wire   [1:0] PE_112_mul_data_sel;
    wire   [1:0] PE_113_mul_data_sel;
    wire   [1:0] PE_114_mul_data_sel;
    wire   [1:0] PE_115_mul_data_sel;
    wire   [1:0] PE_116_mul_data_sel;
    wire   [1:0] PE_117_mul_data_sel;
    wire   [1:0] PE_118_mul_data_sel;
    wire   [1:0] PE_119_mul_data_sel;
    wire   [1:0] PE_120_mul_data_sel;
    wire   [1:0] PE_121_mul_data_sel;
    wire   [1:0] PE_122_mul_data_sel;
    wire   [1:0] PE_123_mul_data_sel;
    wire   [1:0] PE_124_mul_data_sel;
    wire   [1:0] PE_125_mul_data_sel;
    wire   [1:0] PE_126_mul_data_sel;
    wire   [1:0] PE_127_mul_data_sel;

    wire   [31:0] PE_0_sub_a;
    wire   [31:0] PE_1_sub_a;
    wire   [31:0] PE_2_sub_a;
    wire   [31:0] PE_3_sub_a;
    wire   [31:0] PE_4_sub_a;
    wire   [31:0] PE_5_sub_a;
    wire   [31:0] PE_6_sub_a;
    wire   [31:0] PE_7_sub_a;
    wire   [31:0] PE_8_sub_a;
    wire   [31:0] PE_9_sub_a;
    wire   [31:0] PE_10_sub_a;
    wire   [31:0] PE_11_sub_a;
    wire   [31:0] PE_12_sub_a;
    wire   [31:0] PE_13_sub_a;
    wire   [31:0] PE_14_sub_a;
    wire   [31:0] PE_15_sub_a;
    wire   [31:0] PE_16_sub_a;
    wire   [31:0] PE_17_sub_a;
    wire   [31:0] PE_18_sub_a;
    wire   [31:0] PE_19_sub_a;
    wire   [31:0] PE_20_sub_a;
    wire   [31:0] PE_21_sub_a;
    wire   [31:0] PE_22_sub_a;
    wire   [31:0] PE_23_sub_a;
    wire   [31:0] PE_24_sub_a;
    wire   [31:0] PE_25_sub_a;
    wire   [31:0] PE_26_sub_a;
    wire   [31:0] PE_27_sub_a;
    wire   [31:0] PE_28_sub_a;
    wire   [31:0] PE_29_sub_a;
    wire   [31:0] PE_30_sub_a;
    wire   [31:0] PE_31_sub_a;
    wire   [31:0] PE_32_sub_a;
    wire   [31:0] PE_33_sub_a;
    wire   [31:0] PE_34_sub_a;
    wire   [31:0] PE_35_sub_a;
    wire   [31:0] PE_36_sub_a;
    wire   [31:0] PE_37_sub_a;
    wire   [31:0] PE_38_sub_a;
    wire   [31:0] PE_39_sub_a;
    wire   [31:0] PE_40_sub_a;
    wire   [31:0] PE_41_sub_a;
    wire   [31:0] PE_42_sub_a;
    wire   [31:0] PE_43_sub_a;
    wire   [31:0] PE_44_sub_a;
    wire   [31:0] PE_45_sub_a;
    wire   [31:0] PE_46_sub_a;
    wire   [31:0] PE_47_sub_a;
    wire   [31:0] PE_48_sub_a;
    wire   [31:0] PE_49_sub_a;
    wire   [31:0] PE_50_sub_a;
    wire   [31:0] PE_51_sub_a;
    wire   [31:0] PE_52_sub_a;
    wire   [31:0] PE_53_sub_a;
    wire   [31:0] PE_54_sub_a;
    wire   [31:0] PE_55_sub_a;
    wire   [31:0] PE_56_sub_a;
    wire   [31:0] PE_57_sub_a;
    wire   [31:0] PE_58_sub_a;
    wire   [31:0] PE_59_sub_a;
    wire   [31:0] PE_60_sub_a;
    wire   [31:0] PE_61_sub_a;
    wire   [31:0] PE_62_sub_a;
    wire   [31:0] PE_63_sub_a;
    wire   [31:0] PE_64_sub_a;
    wire   [31:0] PE_65_sub_a;
    wire   [31:0] PE_66_sub_a;
    wire   [31:0] PE_67_sub_a;
    wire   [31:0] PE_68_sub_a;
    wire   [31:0] PE_69_sub_a;
    wire   [31:0] PE_70_sub_a;
    wire   [31:0] PE_71_sub_a;
    wire   [31:0] PE_72_sub_a;
    wire   [31:0] PE_73_sub_a;
    wire   [31:0] PE_74_sub_a;
    wire   [31:0] PE_75_sub_a;
    wire   [31:0] PE_76_sub_a;
    wire   [31:0] PE_77_sub_a;
    wire   [31:0] PE_78_sub_a;
    wire   [31:0] PE_79_sub_a;
    wire   [31:0] PE_80_sub_a;
    wire   [31:0] PE_81_sub_a;
    wire   [31:0] PE_82_sub_a;
    wire   [31:0] PE_83_sub_a;
    wire   [31:0] PE_84_sub_a;
    wire   [31:0] PE_85_sub_a;
    wire   [31:0] PE_86_sub_a;
    wire   [31:0] PE_87_sub_a;
    wire   [31:0] PE_88_sub_a;
    wire   [31:0] PE_89_sub_a;
    wire   [31:0] PE_90_sub_a;
    wire   [31:0] PE_91_sub_a;
    wire   [31:0] PE_92_sub_a;
    wire   [31:0] PE_93_sub_a;
    wire   [31:0] PE_94_sub_a;
    wire   [31:0] PE_95_sub_a;
    wire   [31:0] PE_96_sub_a;
    wire   [31:0] PE_97_sub_a;
    wire   [31:0] PE_98_sub_a;
    wire   [31:0] PE_99_sub_a;
    wire   [31:0] PE_100_sub_a;
    wire   [31:0] PE_101_sub_a;
    wire   [31:0] PE_102_sub_a;
    wire   [31:0] PE_103_sub_a;
    wire   [31:0] PE_104_sub_a;
    wire   [31:0] PE_105_sub_a;
    wire   [31:0] PE_106_sub_a;
    wire   [31:0] PE_107_sub_a;
    wire   [31:0] PE_108_sub_a;
    wire   [31:0] PE_109_sub_a;
    wire   [31:0] PE_110_sub_a;
    wire   [31:0] PE_111_sub_a;
    wire   [31:0] PE_112_sub_a;
    wire   [31:0] PE_113_sub_a;
    wire   [31:0] PE_114_sub_a;
    wire   [31:0] PE_115_sub_a;
    wire   [31:0] PE_116_sub_a;
    wire   [31:0] PE_117_sub_a;
    wire   [31:0] PE_118_sub_a;
    wire   [31:0] PE_119_sub_a;
    wire   [31:0] PE_120_sub_a;
    wire   [31:0] PE_121_sub_a;
    wire   [31:0] PE_122_sub_a;
    wire   [31:0] PE_123_sub_a;
    wire   [31:0] PE_124_sub_a;
    wire   [31:0] PE_125_sub_a;
    wire   [31:0] PE_126_sub_a;
    wire   [31:0] PE_127_sub_a;	

    wire   [31:0] PE_0_sub_b;
    wire   [31:0] PE_1_sub_b;
    wire   [31:0] PE_2_sub_b;
    wire   [31:0] PE_3_sub_b;
    wire   [31:0] PE_4_sub_b;
    wire   [31:0] PE_5_sub_b;
    wire   [31:0] PE_6_sub_b;
    wire   [31:0] PE_7_sub_b;
    wire   [31:0] PE_8_sub_b;
    wire   [31:0] PE_9_sub_b;
    wire   [31:0] PE_10_sub_b;
    wire   [31:0] PE_11_sub_b;
    wire   [31:0] PE_12_sub_b;
    wire   [31:0] PE_13_sub_b;
    wire   [31:0] PE_14_sub_b;
    wire   [31:0] PE_15_sub_b;
    wire   [31:0] PE_16_sub_b;
    wire   [31:0] PE_17_sub_b;
    wire   [31:0] PE_18_sub_b;
    wire   [31:0] PE_19_sub_b;
    wire   [31:0] PE_20_sub_b;
    wire   [31:0] PE_21_sub_b;
    wire   [31:0] PE_22_sub_b;
    wire   [31:0] PE_23_sub_b;
    wire   [31:0] PE_24_sub_b;
    wire   [31:0] PE_25_sub_b;
    wire   [31:0] PE_26_sub_b;
    wire   [31:0] PE_27_sub_b;
    wire   [31:0] PE_28_sub_b;
    wire   [31:0] PE_29_sub_b;
    wire   [31:0] PE_30_sub_b;
    wire   [31:0] PE_31_sub_b;
    wire   [31:0] PE_32_sub_b;
    wire   [31:0] PE_33_sub_b;
    wire   [31:0] PE_34_sub_b;
    wire   [31:0] PE_35_sub_b;
    wire   [31:0] PE_36_sub_b;
    wire   [31:0] PE_37_sub_b;
    wire   [31:0] PE_38_sub_b;
    wire   [31:0] PE_39_sub_b;
    wire   [31:0] PE_40_sub_b;
    wire   [31:0] PE_41_sub_b;
    wire   [31:0] PE_42_sub_b;
    wire   [31:0] PE_43_sub_b;
    wire   [31:0] PE_44_sub_b;
    wire   [31:0] PE_45_sub_b;
    wire   [31:0] PE_46_sub_b;
    wire   [31:0] PE_47_sub_b;
    wire   [31:0] PE_48_sub_b;
    wire   [31:0] PE_49_sub_b;
    wire   [31:0] PE_50_sub_b;
    wire   [31:0] PE_51_sub_b;
    wire   [31:0] PE_52_sub_b;
    wire   [31:0] PE_53_sub_b;
    wire   [31:0] PE_54_sub_b;
    wire   [31:0] PE_55_sub_b;
    wire   [31:0] PE_56_sub_b;
    wire   [31:0] PE_57_sub_b;
    wire   [31:0] PE_58_sub_b;
    wire   [31:0] PE_59_sub_b;
    wire   [31:0] PE_60_sub_b;
    wire   [31:0] PE_61_sub_b;
    wire   [31:0] PE_62_sub_b;
    wire   [31:0] PE_63_sub_b;
    wire   [31:0] PE_64_sub_b;
    wire   [31:0] PE_65_sub_b;
    wire   [31:0] PE_66_sub_b;
    wire   [31:0] PE_67_sub_b;
    wire   [31:0] PE_68_sub_b;
    wire   [31:0] PE_69_sub_b;
    wire   [31:0] PE_70_sub_b;
    wire   [31:0] PE_71_sub_b;
    wire   [31:0] PE_72_sub_b;
    wire   [31:0] PE_73_sub_b;
    wire   [31:0] PE_74_sub_b;
    wire   [31:0] PE_75_sub_b;
    wire   [31:0] PE_76_sub_b;
    wire   [31:0] PE_77_sub_b;
    wire   [31:0] PE_78_sub_b;
    wire   [31:0] PE_79_sub_b;
    wire   [31:0] PE_80_sub_b;
    wire   [31:0] PE_81_sub_b;
    wire   [31:0] PE_82_sub_b;
    wire   [31:0] PE_83_sub_b;
    wire   [31:0] PE_84_sub_b;
    wire   [31:0] PE_85_sub_b;
    wire   [31:0] PE_86_sub_b;
    wire   [31:0] PE_87_sub_b;
    wire   [31:0] PE_88_sub_b;
    wire   [31:0] PE_89_sub_b;
    wire   [31:0] PE_90_sub_b;
    wire   [31:0] PE_91_sub_b;
    wire   [31:0] PE_92_sub_b;
    wire   [31:0] PE_93_sub_b;
    wire   [31:0] PE_94_sub_b;
    wire   [31:0] PE_95_sub_b;
    wire   [31:0] PE_96_sub_b;
    wire   [31:0] PE_97_sub_b;
    wire   [31:0] PE_98_sub_b;
    wire   [31:0] PE_99_sub_b;
    wire   [31:0] PE_100_sub_b;
    wire   [31:0] PE_101_sub_b;
    wire   [31:0] PE_102_sub_b;
    wire   [31:0] PE_103_sub_b;
    wire   [31:0] PE_104_sub_b;
    wire   [31:0] PE_105_sub_b;
    wire   [31:0] PE_106_sub_b;
    wire   [31:0] PE_107_sub_b;
    wire   [31:0] PE_108_sub_b;
    wire   [31:0] PE_109_sub_b;
    wire   [31:0] PE_110_sub_b;
    wire   [31:0] PE_111_sub_b;
    wire   [31:0] PE_112_sub_b;
    wire   [31:0] PE_113_sub_b;
    wire   [31:0] PE_114_sub_b;
    wire   [31:0] PE_115_sub_b;
    wire   [31:0] PE_116_sub_b;
    wire   [31:0] PE_117_sub_b;
    wire   [31:0] PE_118_sub_b;
    wire   [31:0] PE_119_sub_b;
    wire   [31:0] PE_120_sub_b;
    wire   [31:0] PE_121_sub_b;
    wire   [31:0] PE_122_sub_b;
    wire   [31:0] PE_123_sub_b;
    wire   [31:0] PE_124_sub_b;
    wire   [31:0] PE_125_sub_b;
    wire   [31:0] PE_126_sub_b;
    wire   [31:0] PE_127_sub_b;	

    wire   [31:0] PE_0_sub_res;
    wire   [31:0] PE_1_sub_res;
    wire   [31:0] PE_2_sub_res;
    wire   [31:0] PE_3_sub_res;
    wire   [31:0] PE_4_sub_res;
    wire   [31:0] PE_5_sub_res;
    wire   [31:0] PE_6_sub_res;
    wire   [31:0] PE_7_sub_res;
    wire   [31:0] PE_8_sub_res;
    wire   [31:0] PE_9_sub_res;
    wire   [31:0] PE_10_sub_res;
    wire   [31:0] PE_11_sub_res;
    wire   [31:0] PE_12_sub_res;
    wire   [31:0] PE_13_sub_res;
    wire   [31:0] PE_14_sub_res;
    wire   [31:0] PE_15_sub_res;
    wire   [31:0] PE_16_sub_res;
    wire   [31:0] PE_17_sub_res;
    wire   [31:0] PE_18_sub_res;
    wire   [31:0] PE_19_sub_res;
    wire   [31:0] PE_20_sub_res;
    wire   [31:0] PE_21_sub_res;
    wire   [31:0] PE_22_sub_res;
    wire   [31:0] PE_23_sub_res;
    wire   [31:0] PE_24_sub_res;
    wire   [31:0] PE_25_sub_res;
    wire   [31:0] PE_26_sub_res;
    wire   [31:0] PE_27_sub_res;
    wire   [31:0] PE_28_sub_res;
    wire   [31:0] PE_29_sub_res;
    wire   [31:0] PE_30_sub_res;
    wire   [31:0] PE_31_sub_res;
    wire   [31:0] PE_32_sub_res;
    wire   [31:0] PE_33_sub_res;
    wire   [31:0] PE_34_sub_res;
    wire   [31:0] PE_35_sub_res;
    wire   [31:0] PE_36_sub_res;
    wire   [31:0] PE_37_sub_res;
    wire   [31:0] PE_38_sub_res;
    wire   [31:0] PE_39_sub_res;
    wire   [31:0] PE_40_sub_res;
    wire   [31:0] PE_41_sub_res;
    wire   [31:0] PE_42_sub_res;
    wire   [31:0] PE_43_sub_res;
    wire   [31:0] PE_44_sub_res;
    wire   [31:0] PE_45_sub_res;
    wire   [31:0] PE_46_sub_res;
    wire   [31:0] PE_47_sub_res;
    wire   [31:0] PE_48_sub_res;
    wire   [31:0] PE_49_sub_res;
    wire   [31:0] PE_50_sub_res;
    wire   [31:0] PE_51_sub_res;
    wire   [31:0] PE_52_sub_res;
    wire   [31:0] PE_53_sub_res;
    wire   [31:0] PE_54_sub_res;
    wire   [31:0] PE_55_sub_res;
    wire   [31:0] PE_56_sub_res;
    wire   [31:0] PE_57_sub_res;
    wire   [31:0] PE_58_sub_res;
    wire   [31:0] PE_59_sub_res;
    wire   [31:0] PE_60_sub_res;
    wire   [31:0] PE_61_sub_res;
    wire   [31:0] PE_62_sub_res;
    wire   [31:0] PE_63_sub_res;
    wire   [31:0] PE_64_sub_res;
    wire   [31:0] PE_65_sub_res;
    wire   [31:0] PE_66_sub_res;
    wire   [31:0] PE_67_sub_res;
    wire   [31:0] PE_68_sub_res;
    wire   [31:0] PE_69_sub_res;
    wire   [31:0] PE_70_sub_res;
    wire   [31:0] PE_71_sub_res;
    wire   [31:0] PE_72_sub_res;
    wire   [31:0] PE_73_sub_res;
    wire   [31:0] PE_74_sub_res;
    wire   [31:0] PE_75_sub_res;
    wire   [31:0] PE_76_sub_res;
    wire   [31:0] PE_77_sub_res;
    wire   [31:0] PE_78_sub_res;
    wire   [31:0] PE_79_sub_res;
    wire   [31:0] PE_80_sub_res;
    wire   [31:0] PE_81_sub_res;
    wire   [31:0] PE_82_sub_res;
    wire   [31:0] PE_83_sub_res;
    wire   [31:0] PE_84_sub_res;
    wire   [31:0] PE_85_sub_res;
    wire   [31:0] PE_86_sub_res;
    wire   [31:0] PE_87_sub_res;
    wire   [31:0] PE_88_sub_res;
    wire   [31:0] PE_89_sub_res;
    wire   [31:0] PE_90_sub_res;
    wire   [31:0] PE_91_sub_res;
    wire   [31:0] PE_92_sub_res;
    wire   [31:0] PE_93_sub_res;
    wire   [31:0] PE_94_sub_res;
    wire   [31:0] PE_95_sub_res;
    wire   [31:0] PE_96_sub_res;
    wire   [31:0] PE_97_sub_res;
    wire   [31:0] PE_98_sub_res;
    wire   [31:0] PE_99_sub_res;
    wire   [31:0] PE_100_sub_res;
    wire   [31:0] PE_101_sub_res;
    wire   [31:0] PE_102_sub_res;
    wire   [31:0] PE_103_sub_res;
    wire   [31:0] PE_104_sub_res;
    wire   [31:0] PE_105_sub_res;
    wire   [31:0] PE_106_sub_res;
    wire   [31:0] PE_107_sub_res;
    wire   [31:0] PE_108_sub_res;
    wire   [31:0] PE_109_sub_res;
    wire   [31:0] PE_110_sub_res;
    wire   [31:0] PE_111_sub_res;
    wire   [31:0] PE_112_sub_res;
    wire   [31:0] PE_113_sub_res;
    wire   [31:0] PE_114_sub_res;
    wire   [31:0] PE_115_sub_res;
    wire   [31:0] PE_116_sub_res;
    wire   [31:0] PE_117_sub_res;
    wire   [31:0] PE_118_sub_res;
    wire   [31:0] PE_119_sub_res;
    wire   [31:0] PE_120_sub_res;
    wire   [31:0] PE_121_sub_res;
    wire   [31:0] PE_122_sub_res;
    wire   [31:0] PE_123_sub_res;
    wire   [31:0] PE_124_sub_res;
    wire   [31:0] PE_125_sub_res;
    wire   [31:0] PE_126_sub_res;
    wire   [31:0] PE_127_sub_res;	

    wire   [31:0] PE_0_mul_res;
    wire   [31:0] PE_1_mul_res;
    wire   [31:0] PE_2_mul_res;
    wire   [31:0] PE_3_mul_res;
    wire   [31:0] PE_4_mul_res;
    wire   [31:0] PE_5_mul_res;
    wire   [31:0] PE_6_mul_res;
    wire   [31:0] PE_7_mul_res;
    wire   [31:0] PE_8_mul_res;
    wire   [31:0] PE_9_mul_res;
    wire   [31:0] PE_10_mul_res;
    wire   [31:0] PE_11_mul_res;
    wire   [31:0] PE_12_mul_res;
    wire   [31:0] PE_13_mul_res;
    wire   [31:0] PE_14_mul_res;
    wire   [31:0] PE_15_mul_res;
    wire   [31:0] PE_16_mul_res;
    wire   [31:0] PE_17_mul_res;
    wire   [31:0] PE_18_mul_res;
    wire   [31:0] PE_19_mul_res;
    wire   [31:0] PE_20_mul_res;
    wire   [31:0] PE_21_mul_res;
    wire   [31:0] PE_22_mul_res;
    wire   [31:0] PE_23_mul_res;
    wire   [31:0] PE_24_mul_res;
    wire   [31:0] PE_25_mul_res;
    wire   [31:0] PE_26_mul_res;
    wire   [31:0] PE_27_mul_res;
    wire   [31:0] PE_28_mul_res;
    wire   [31:0] PE_29_mul_res;
    wire   [31:0] PE_30_mul_res;
    wire   [31:0] PE_31_mul_res;
    wire   [31:0] PE_32_mul_res;
    wire   [31:0] PE_33_mul_res;
    wire   [31:0] PE_34_mul_res;
    wire   [31:0] PE_35_mul_res;
    wire   [31:0] PE_36_mul_res;
    wire   [31:0] PE_37_mul_res;
    wire   [31:0] PE_38_mul_res;
    wire   [31:0] PE_39_mul_res;
    wire   [31:0] PE_40_mul_res;
    wire   [31:0] PE_41_mul_res;
    wire   [31:0] PE_42_mul_res;
    wire   [31:0] PE_43_mul_res;
    wire   [31:0] PE_44_mul_res;
    wire   [31:0] PE_45_mul_res;
    wire   [31:0] PE_46_mul_res;
    wire   [31:0] PE_47_mul_res;
    wire   [31:0] PE_48_mul_res;
    wire   [31:0] PE_49_mul_res;
    wire   [31:0] PE_50_mul_res;
    wire   [31:0] PE_51_mul_res;
    wire   [31:0] PE_52_mul_res;
    wire   [31:0] PE_53_mul_res;
    wire   [31:0] PE_54_mul_res;
    wire   [31:0] PE_55_mul_res;
    wire   [31:0] PE_56_mul_res;
    wire   [31:0] PE_57_mul_res;
    wire   [31:0] PE_58_mul_res;
    wire   [31:0] PE_59_mul_res;
    wire   [31:0] PE_60_mul_res;
    wire   [31:0] PE_61_mul_res;
    wire   [31:0] PE_62_mul_res;
    wire   [31:0] PE_63_mul_res;
    wire   [31:0] PE_64_mul_res;
    wire   [31:0] PE_65_mul_res;
    wire   [31:0] PE_66_mul_res;
    wire   [31:0] PE_67_mul_res;
    wire   [31:0] PE_68_mul_res;
    wire   [31:0] PE_69_mul_res;
    wire   [31:0] PE_70_mul_res;
    wire   [31:0] PE_71_mul_res;
    wire   [31:0] PE_72_mul_res;
    wire   [31:0] PE_73_mul_res;
    wire   [31:0] PE_74_mul_res;
    wire   [31:0] PE_75_mul_res;
    wire   [31:0] PE_76_mul_res;
    wire   [31:0] PE_77_mul_res;
    wire   [31:0] PE_78_mul_res;
    wire   [31:0] PE_79_mul_res;
    wire   [31:0] PE_80_mul_res;
    wire   [31:0] PE_81_mul_res;
    wire   [31:0] PE_82_mul_res;
    wire   [31:0] PE_83_mul_res;
    wire   [31:0] PE_84_mul_res;
    wire   [31:0] PE_85_mul_res;
    wire   [31:0] PE_86_mul_res;
    wire   [31:0] PE_87_mul_res;
    wire   [31:0] PE_88_mul_res;
    wire   [31:0] PE_89_mul_res;
    wire   [31:0] PE_90_mul_res;
    wire   [31:0] PE_91_mul_res;
    wire   [31:0] PE_92_mul_res;
    wire   [31:0] PE_93_mul_res;
    wire   [31:0] PE_94_mul_res;
    wire   [31:0] PE_95_mul_res;
    wire   [31:0] PE_96_mul_res;
    wire   [31:0] PE_97_mul_res;
    wire   [31:0] PE_98_mul_res;
    wire   [31:0] PE_99_mul_res;
    wire   [31:0] PE_100_mul_res;
    wire   [31:0] PE_101_mul_res;
    wire   [31:0] PE_102_mul_res;
    wire   [31:0] PE_103_mul_res;
    wire   [31:0] PE_104_mul_res;
    wire   [31:0] PE_105_mul_res;
    wire   [31:0] PE_106_mul_res;
    wire   [31:0] PE_107_mul_res;
    wire   [31:0] PE_108_mul_res;
    wire   [31:0] PE_109_mul_res;
    wire   [31:0] PE_110_mul_res;
    wire   [31:0] PE_111_mul_res;
    wire   [31:0] PE_112_mul_res;
    wire   [31:0] PE_113_mul_res;
    wire   [31:0] PE_114_mul_res;
    wire   [31:0] PE_115_mul_res;
    wire   [31:0] PE_116_mul_res;
    wire   [31:0] PE_117_mul_res;
    wire   [31:0] PE_118_mul_res;
    wire   [31:0] PE_119_mul_res;
    wire   [31:0] PE_120_mul_res;
    wire   [31:0] PE_121_mul_res;
    wire   [31:0] PE_122_mul_res;
    wire   [31:0] PE_123_mul_res;
    wire   [31:0] PE_124_mul_res;
    wire   [31:0] PE_125_mul_res;
    wire   [31:0] PE_126_mul_res;
    wire   [31:0] PE_127_mul_res;	

    wire   [4095:0] non_prin_coef;

    wire   quant_query_wr_en;

    wire   abs_qd_sub_c_wr_en;
    wire   abs_qd_sub_c_rd_en;
	
	wire   [127:0] query_fifo_wr_en;
	wire   [127:0] query_fifo_0_rd_en;
	
	wire   [127:0] abs_qd_sub_c_fifo_wr_en;
	wire   [127:0] abs_qd_sub_c_fifo_rd_en;

    wire   [9:0] abs_qd_sub_c_wr_addr;
	wire   [9:0] abs_qd_sub_c_rd_addr;

    wire   [9:0] abs_qd_sub_c_0_wr_addr;
    wire   [9:0] abs_qd_sub_c_1_wr_addr;
    wire   [9:0] abs_qd_sub_c_2_wr_addr;
    wire   [9:0] abs_qd_sub_c_3_wr_addr;
    wire   [9:0] abs_qd_sub_c_4_wr_addr;
    wire   [9:0] abs_qd_sub_c_5_wr_addr;
    wire   [9:0] abs_qd_sub_c_6_wr_addr;
    wire   [9:0] abs_qd_sub_c_7_wr_addr;
    wire   [9:0] abs_qd_sub_c_8_wr_addr;
    wire   [9:0] abs_qd_sub_c_9_wr_addr;
    wire   [9:0] abs_qd_sub_c_10_wr_addr;
    wire   [9:0] abs_qd_sub_c_11_wr_addr;
    wire   [9:0] abs_qd_sub_c_12_wr_addr;
    wire   [9:0] abs_qd_sub_c_13_wr_addr;
    wire   [9:0] abs_qd_sub_c_14_wr_addr;
    wire   [9:0] abs_qd_sub_c_15_wr_addr;
    wire   [9:0] abs_qd_sub_c_16_wr_addr;
    wire   [9:0] abs_qd_sub_c_17_wr_addr;
    wire   [9:0] abs_qd_sub_c_18_wr_addr;
    wire   [9:0] abs_qd_sub_c_19_wr_addr;
    wire   [9:0] abs_qd_sub_c_20_wr_addr;
    wire   [9:0] abs_qd_sub_c_21_wr_addr;
    wire   [9:0] abs_qd_sub_c_22_wr_addr;
    wire   [9:0] abs_qd_sub_c_23_wr_addr;
    wire   [9:0] abs_qd_sub_c_24_wr_addr;
    wire   [9:0] abs_qd_sub_c_25_wr_addr;
    wire   [9:0] abs_qd_sub_c_26_wr_addr;
    wire   [9:0] abs_qd_sub_c_27_wr_addr;
    wire   [9:0] abs_qd_sub_c_28_wr_addr;
    wire   [9:0] abs_qd_sub_c_29_wr_addr;
    wire   [9:0] abs_qd_sub_c_30_wr_addr;
    wire   [9:0] abs_qd_sub_c_31_wr_addr;
    wire   [9:0] abs_qd_sub_c_32_wr_addr;
    wire   [9:0] abs_qd_sub_c_33_wr_addr;
    wire   [9:0] abs_qd_sub_c_34_wr_addr;
    wire   [9:0] abs_qd_sub_c_35_wr_addr;
    wire   [9:0] abs_qd_sub_c_36_wr_addr;
    wire   [9:0] abs_qd_sub_c_37_wr_addr;
    wire   [9:0] abs_qd_sub_c_38_wr_addr;
    wire   [9:0] abs_qd_sub_c_39_wr_addr;
    wire   [9:0] abs_qd_sub_c_40_wr_addr;
    wire   [9:0] abs_qd_sub_c_41_wr_addr;
    wire   [9:0] abs_qd_sub_c_42_wr_addr;
    wire   [9:0] abs_qd_sub_c_43_wr_addr;
    wire   [9:0] abs_qd_sub_c_44_wr_addr;
    wire   [9:0] abs_qd_sub_c_45_wr_addr;
    wire   [9:0] abs_qd_sub_c_46_wr_addr;
    wire   [9:0] abs_qd_sub_c_47_wr_addr;
    wire   [9:0] abs_qd_sub_c_48_wr_addr;
    wire   [9:0] abs_qd_sub_c_49_wr_addr;
    wire   [9:0] abs_qd_sub_c_50_wr_addr;
    wire   [9:0] abs_qd_sub_c_51_wr_addr;
    wire   [9:0] abs_qd_sub_c_52_wr_addr;
    wire   [9:0] abs_qd_sub_c_53_wr_addr;
    wire   [9:0] abs_qd_sub_c_54_wr_addr;
    wire   [9:0] abs_qd_sub_c_55_wr_addr;
    wire   [9:0] abs_qd_sub_c_56_wr_addr;
    wire   [9:0] abs_qd_sub_c_57_wr_addr;
    wire   [9:0] abs_qd_sub_c_58_wr_addr;
    wire   [9:0] abs_qd_sub_c_59_wr_addr;
    wire   [9:0] abs_qd_sub_c_60_wr_addr;
    wire   [9:0] abs_qd_sub_c_61_wr_addr;
    wire   [9:0] abs_qd_sub_c_62_wr_addr;
    wire   [9:0] abs_qd_sub_c_63_wr_addr;
    wire   [9:0] abs_qd_sub_c_64_wr_addr;
    wire   [9:0] abs_qd_sub_c_65_wr_addr;
    wire   [9:0] abs_qd_sub_c_66_wr_addr;
    wire   [9:0] abs_qd_sub_c_67_wr_addr;
    wire   [9:0] abs_qd_sub_c_68_wr_addr;
    wire   [9:0] abs_qd_sub_c_69_wr_addr;
    wire   [9:0] abs_qd_sub_c_70_wr_addr;
    wire   [9:0] abs_qd_sub_c_71_wr_addr;
    wire   [9:0] abs_qd_sub_c_72_wr_addr;
    wire   [9:0] abs_qd_sub_c_73_wr_addr;
    wire   [9:0] abs_qd_sub_c_74_wr_addr;
    wire   [9:0] abs_qd_sub_c_75_wr_addr;
    wire   [9:0] abs_qd_sub_c_76_wr_addr;
    wire   [9:0] abs_qd_sub_c_77_wr_addr;
    wire   [9:0] abs_qd_sub_c_78_wr_addr;
    wire   [9:0] abs_qd_sub_c_79_wr_addr;
    wire   [9:0] abs_qd_sub_c_80_wr_addr;
    wire   [9:0] abs_qd_sub_c_81_wr_addr;
    wire   [9:0] abs_qd_sub_c_82_wr_addr;
    wire   [9:0] abs_qd_sub_c_83_wr_addr;
    wire   [9:0] abs_qd_sub_c_84_wr_addr;
    wire   [9:0] abs_qd_sub_c_85_wr_addr;
    wire   [9:0] abs_qd_sub_c_86_wr_addr;
    wire   [9:0] abs_qd_sub_c_87_wr_addr;
    wire   [9:0] abs_qd_sub_c_88_wr_addr;
    wire   [9:0] abs_qd_sub_c_89_wr_addr;
    wire   [9:0] abs_qd_sub_c_90_wr_addr;
    wire   [9:0] abs_qd_sub_c_91_wr_addr;
    wire   [9:0] abs_qd_sub_c_92_wr_addr;
    wire   [9:0] abs_qd_sub_c_93_wr_addr;
    wire   [9:0] abs_qd_sub_c_94_wr_addr;
    wire   [9:0] abs_qd_sub_c_95_wr_addr;
    wire   [9:0] abs_qd_sub_c_96_wr_addr;
    wire   [9:0] abs_qd_sub_c_97_wr_addr;
    wire   [9:0] abs_qd_sub_c_98_wr_addr;
    wire   [9:0] abs_qd_sub_c_99_wr_addr;
    wire   [9:0] abs_qd_sub_c_100_wr_addr;
    wire   [9:0] abs_qd_sub_c_101_wr_addr;
    wire   [9:0] abs_qd_sub_c_102_wr_addr;
    wire   [9:0] abs_qd_sub_c_103_wr_addr;
    wire   [9:0] abs_qd_sub_c_104_wr_addr;
    wire   [9:0] abs_qd_sub_c_105_wr_addr;
    wire   [9:0] abs_qd_sub_c_106_wr_addr;
    wire   [9:0] abs_qd_sub_c_107_wr_addr;
    wire   [9:0] abs_qd_sub_c_108_wr_addr;
    wire   [9:0] abs_qd_sub_c_109_wr_addr;
    wire   [9:0] abs_qd_sub_c_110_wr_addr;
    wire   [9:0] abs_qd_sub_c_111_wr_addr;
    wire   [9:0] abs_qd_sub_c_112_wr_addr;
    wire   [9:0] abs_qd_sub_c_113_wr_addr;
    wire   [9:0] abs_qd_sub_c_114_wr_addr;
    wire   [9:0] abs_qd_sub_c_115_wr_addr;
    wire   [9:0] abs_qd_sub_c_116_wr_addr;
    wire   [9:0] abs_qd_sub_c_117_wr_addr;
    wire   [9:0] abs_qd_sub_c_118_wr_addr;
    wire   [9:0] abs_qd_sub_c_119_wr_addr;
    wire   [9:0] abs_qd_sub_c_120_wr_addr;
    wire   [9:0] abs_qd_sub_c_121_wr_addr;
    wire   [9:0] abs_qd_sub_c_122_wr_addr;
    wire   [9:0] abs_qd_sub_c_123_wr_addr;
    wire   [9:0] abs_qd_sub_c_124_wr_addr;
    wire   [9:0] abs_qd_sub_c_125_wr_addr;
    wire   [9:0] abs_qd_sub_c_126_wr_addr;
    wire   [9:0] abs_qd_sub_c_127_wr_addr;	

    wire   [9:0] abs_qd_sub_c_0_rd_addr;
    wire   [9:0] abs_qd_sub_c_1_rd_addr;
    wire   [9:0] abs_qd_sub_c_2_rd_addr;
    wire   [9:0] abs_qd_sub_c_3_rd_addr;
    wire   [9:0] abs_qd_sub_c_4_rd_addr;
    wire   [9:0] abs_qd_sub_c_5_rd_addr;
    wire   [9:0] abs_qd_sub_c_6_rd_addr;
    wire   [9:0] abs_qd_sub_c_7_rd_addr;
    wire   [9:0] abs_qd_sub_c_8_rd_addr;
    wire   [9:0] abs_qd_sub_c_9_rd_addr;
    wire   [9:0] abs_qd_sub_c_10_rd_addr;
    wire   [9:0] abs_qd_sub_c_11_rd_addr;
    wire   [9:0] abs_qd_sub_c_12_rd_addr;
    wire   [9:0] abs_qd_sub_c_13_rd_addr;
    wire   [9:0] abs_qd_sub_c_14_rd_addr;
    wire   [9:0] abs_qd_sub_c_15_rd_addr;
    wire   [9:0] abs_qd_sub_c_16_rd_addr;
    wire   [9:0] abs_qd_sub_c_17_rd_addr;
    wire   [9:0] abs_qd_sub_c_18_rd_addr;
    wire   [9:0] abs_qd_sub_c_19_rd_addr;
    wire   [9:0] abs_qd_sub_c_20_rd_addr;
    wire   [9:0] abs_qd_sub_c_21_rd_addr;
    wire   [9:0] abs_qd_sub_c_22_rd_addr;
    wire   [9:0] abs_qd_sub_c_23_rd_addr;
    wire   [9:0] abs_qd_sub_c_24_rd_addr;
    wire   [9:0] abs_qd_sub_c_25_rd_addr;
    wire   [9:0] abs_qd_sub_c_26_rd_addr;
    wire   [9:0] abs_qd_sub_c_27_rd_addr;
    wire   [9:0] abs_qd_sub_c_28_rd_addr;
    wire   [9:0] abs_qd_sub_c_29_rd_addr;
    wire   [9:0] abs_qd_sub_c_30_rd_addr;
    wire   [9:0] abs_qd_sub_c_31_rd_addr;
    wire   [9:0] abs_qd_sub_c_32_rd_addr;
    wire   [9:0] abs_qd_sub_c_33_rd_addr;
    wire   [9:0] abs_qd_sub_c_34_rd_addr;
    wire   [9:0] abs_qd_sub_c_35_rd_addr;
    wire   [9:0] abs_qd_sub_c_36_rd_addr;
    wire   [9:0] abs_qd_sub_c_37_rd_addr;
    wire   [9:0] abs_qd_sub_c_38_rd_addr;
    wire   [9:0] abs_qd_sub_c_39_rd_addr;
    wire   [9:0] abs_qd_sub_c_40_rd_addr;
    wire   [9:0] abs_qd_sub_c_41_rd_addr;
    wire   [9:0] abs_qd_sub_c_42_rd_addr;
    wire   [9:0] abs_qd_sub_c_43_rd_addr;
    wire   [9:0] abs_qd_sub_c_44_rd_addr;
    wire   [9:0] abs_qd_sub_c_45_rd_addr;
    wire   [9:0] abs_qd_sub_c_46_rd_addr;
    wire   [9:0] abs_qd_sub_c_47_rd_addr;
    wire   [9:0] abs_qd_sub_c_48_rd_addr;
    wire   [9:0] abs_qd_sub_c_49_rd_addr;
    wire   [9:0] abs_qd_sub_c_50_rd_addr;
    wire   [9:0] abs_qd_sub_c_51_rd_addr;
    wire   [9:0] abs_qd_sub_c_52_rd_addr;
    wire   [9:0] abs_qd_sub_c_53_rd_addr;
    wire   [9:0] abs_qd_sub_c_54_rd_addr;
    wire   [9:0] abs_qd_sub_c_55_rd_addr;
    wire   [9:0] abs_qd_sub_c_56_rd_addr;
    wire   [9:0] abs_qd_sub_c_57_rd_addr;
    wire   [9:0] abs_qd_sub_c_58_rd_addr;
    wire   [9:0] abs_qd_sub_c_59_rd_addr;
    wire   [9:0] abs_qd_sub_c_60_rd_addr;
    wire   [9:0] abs_qd_sub_c_61_rd_addr;
    wire   [9:0] abs_qd_sub_c_62_rd_addr;
    wire   [9:0] abs_qd_sub_c_63_rd_addr;
    wire   [9:0] abs_qd_sub_c_64_rd_addr;
    wire   [9:0] abs_qd_sub_c_65_rd_addr;
    wire   [9:0] abs_qd_sub_c_66_rd_addr;
    wire   [9:0] abs_qd_sub_c_67_rd_addr;
    wire   [9:0] abs_qd_sub_c_68_rd_addr;
    wire   [9:0] abs_qd_sub_c_69_rd_addr;
    wire   [9:0] abs_qd_sub_c_70_rd_addr;
    wire   [9:0] abs_qd_sub_c_71_rd_addr;
    wire   [9:0] abs_qd_sub_c_72_rd_addr;
    wire   [9:0] abs_qd_sub_c_73_rd_addr;
    wire   [9:0] abs_qd_sub_c_74_rd_addr;
    wire   [9:0] abs_qd_sub_c_75_rd_addr;
    wire   [9:0] abs_qd_sub_c_76_rd_addr;
    wire   [9:0] abs_qd_sub_c_77_rd_addr;
    wire   [9:0] abs_qd_sub_c_78_rd_addr;
    wire   [9:0] abs_qd_sub_c_79_rd_addr;
    wire   [9:0] abs_qd_sub_c_80_rd_addr;
    wire   [9:0] abs_qd_sub_c_81_rd_addr;
    wire   [9:0] abs_qd_sub_c_82_rd_addr;
    wire   [9:0] abs_qd_sub_c_83_rd_addr;
    wire   [9:0] abs_qd_sub_c_84_rd_addr;
    wire   [9:0] abs_qd_sub_c_85_rd_addr;
    wire   [9:0] abs_qd_sub_c_86_rd_addr;
    wire   [9:0] abs_qd_sub_c_87_rd_addr;
    wire   [9:0] abs_qd_sub_c_88_rd_addr;
    wire   [9:0] abs_qd_sub_c_89_rd_addr;
    wire   [9:0] abs_qd_sub_c_90_rd_addr;
    wire   [9:0] abs_qd_sub_c_91_rd_addr;
    wire   [9:0] abs_qd_sub_c_92_rd_addr;
    wire   [9:0] abs_qd_sub_c_93_rd_addr;
    wire   [9:0] abs_qd_sub_c_94_rd_addr;
    wire   [9:0] abs_qd_sub_c_95_rd_addr;
    wire   [9:0] abs_qd_sub_c_96_rd_addr;
    wire   [9:0] abs_qd_sub_c_97_rd_addr;
    wire   [9:0] abs_qd_sub_c_98_rd_addr;
    wire   [9:0] abs_qd_sub_c_99_rd_addr;
    wire   [9:0] abs_qd_sub_c_100_rd_addr;
    wire   [9:0] abs_qd_sub_c_101_rd_addr;
    wire   [9:0] abs_qd_sub_c_102_rd_addr;
    wire   [9:0] abs_qd_sub_c_103_rd_addr;
    wire   [9:0] abs_qd_sub_c_104_rd_addr;
    wire   [9:0] abs_qd_sub_c_105_rd_addr;
    wire   [9:0] abs_qd_sub_c_106_rd_addr;
    wire   [9:0] abs_qd_sub_c_107_rd_addr;
    wire   [9:0] abs_qd_sub_c_108_rd_addr;
    wire   [9:0] abs_qd_sub_c_109_rd_addr;
    wire   [9:0] abs_qd_sub_c_110_rd_addr;
    wire   [9:0] abs_qd_sub_c_111_rd_addr;
    wire   [9:0] abs_qd_sub_c_112_rd_addr;
    wire   [9:0] abs_qd_sub_c_113_rd_addr;
    wire   [9:0] abs_qd_sub_c_114_rd_addr;
    wire   [9:0] abs_qd_sub_c_115_rd_addr;
    wire   [9:0] abs_qd_sub_c_116_rd_addr;
    wire   [9:0] abs_qd_sub_c_117_rd_addr;
    wire   [9:0] abs_qd_sub_c_118_rd_addr;
    wire   [9:0] abs_qd_sub_c_119_rd_addr;
    wire   [9:0] abs_qd_sub_c_120_rd_addr;
    wire   [9:0] abs_qd_sub_c_121_rd_addr;
    wire   [9:0] abs_qd_sub_c_122_rd_addr;
    wire   [9:0] abs_qd_sub_c_123_rd_addr;
    wire   [9:0] abs_qd_sub_c_124_rd_addr;
    wire   [9:0] abs_qd_sub_c_125_rd_addr;
    wire   [9:0] abs_qd_sub_c_126_rd_addr;
    wire   [9:0] abs_qd_sub_c_127_rd_addr;	
	
	wire   qr_Sq_fifo_wr_en_dly_21;
	wire   qr_Sq_fifo_rd_en_dly_1;
	
	wire   [127:0] qr_Sq_fifo_wr_en;
	wire   [127:0] qr_Sq_fifo_rd_en;

    wire   [23:0] quant_query_0;
    wire   [23:0] quant_query_1;
    wire   [23:0] quant_query_2;
    wire   [23:0] quant_query_3;
    wire   [23:0] quant_query_4;
    wire   [23:0] quant_query_5;
    wire   [23:0] quant_query_6;
    wire   [23:0] quant_query_7;
    wire   [23:0] quant_query_8;
    wire   [23:0] quant_query_9;
    wire   [23:0] quant_query_10;
    wire   [23:0] quant_query_11;
    wire   [23:0] quant_query_12;
    wire   [23:0] quant_query_13;
    wire   [23:0] quant_query_14;
    wire   [23:0] quant_query_15;
    wire   [23:0] quant_query_16;
    wire   [23:0] quant_query_17;
    wire   [23:0] quant_query_18;
    wire   [23:0] quant_query_19;
    wire   [23:0] quant_query_20;
    wire   [23:0] quant_query_21;
    wire   [23:0] quant_query_22;
    wire   [23:0] quant_query_23;
    wire   [23:0] quant_query_24;
    wire   [23:0] quant_query_25;
    wire   [23:0] quant_query_26;
    wire   [23:0] quant_query_27;
    wire   [23:0] quant_query_28;
    wire   [23:0] quant_query_29;
    wire   [23:0] quant_query_30;
    wire   [23:0] quant_query_31;
    wire   [23:0] quant_query_32;
    wire   [23:0] quant_query_33;
    wire   [23:0] quant_query_34;
    wire   [23:0] quant_query_35;
    wire   [23:0] quant_query_36;
    wire   [23:0] quant_query_37;
    wire   [23:0] quant_query_38;
    wire   [23:0] quant_query_39;
    wire   [23:0] quant_query_40;
    wire   [23:0] quant_query_41;
    wire   [23:0] quant_query_42;
    wire   [23:0] quant_query_43;
    wire   [23:0] quant_query_44;
    wire   [23:0] quant_query_45;
    wire   [23:0] quant_query_46;
    wire   [23:0] quant_query_47;
    wire   [23:0] quant_query_48;
    wire   [23:0] quant_query_49;
    wire   [23:0] quant_query_50;
    wire   [23:0] quant_query_51;
    wire   [23:0] quant_query_52;
    wire   [23:0] quant_query_53;
    wire   [23:0] quant_query_54;
    wire   [23:0] quant_query_55;
    wire   [23:0] quant_query_56;
    wire   [23:0] quant_query_57;
    wire   [23:0] quant_query_58;
    wire   [23:0] quant_query_59;
    wire   [23:0] quant_query_60;
    wire   [23:0] quant_query_61;
    wire   [23:0] quant_query_62;
    wire   [23:0] quant_query_63;
    wire   [23:0] quant_query_64;
    wire   [23:0] quant_query_65;
    wire   [23:0] quant_query_66;
    wire   [23:0] quant_query_67;
    wire   [23:0] quant_query_68;
    wire   [23:0] quant_query_69;
    wire   [23:0] quant_query_70;
    wire   [23:0] quant_query_71;
    wire   [23:0] quant_query_72;
    wire   [23:0] quant_query_73;
    wire   [23:0] quant_query_74;
    wire   [23:0] quant_query_75;
    wire   [23:0] quant_query_76;
    wire   [23:0] quant_query_77;
    wire   [23:0] quant_query_78;
    wire   [23:0] quant_query_79;
    wire   [23:0] quant_query_80;
    wire   [23:0] quant_query_81;
    wire   [23:0] quant_query_82;
    wire   [23:0] quant_query_83;
    wire   [23:0] quant_query_84;
    wire   [23:0] quant_query_85;
    wire   [23:0] quant_query_86;
    wire   [23:0] quant_query_87;
    wire   [23:0] quant_query_88;
    wire   [23:0] quant_query_89;
    wire   [23:0] quant_query_90;
    wire   [23:0] quant_query_91;
    wire   [23:0] quant_query_92;
    wire   [23:0] quant_query_93;
    wire   [23:0] quant_query_94;
    wire   [23:0] quant_query_95;
    wire   [23:0] quant_query_96;
    wire   [23:0] quant_query_97;
    wire   [23:0] quant_query_98;
    wire   [23:0] quant_query_99;
    wire   [23:0] quant_query_100;
    wire   [23:0] quant_query_101;
    wire   [23:0] quant_query_102;
    wire   [23:0] quant_query_103;
    wire   [23:0] quant_query_104;
    wire   [23:0] quant_query_105;
    wire   [23:0] quant_query_106;
    wire   [23:0] quant_query_107;
    wire   [23:0] quant_query_108;
    wire   [23:0] quant_query_109;
    wire   [23:0] quant_query_110;
    wire   [23:0] quant_query_111;
    wire   [23:0] quant_query_112;
    wire   [23:0] quant_query_113;
    wire   [23:0] quant_query_114;
    wire   [23:0] quant_query_115;
    wire   [23:0] quant_query_116;
    wire   [23:0] quant_query_117;
    wire   [23:0] quant_query_118;
    wire   [23:0] quant_query_119;
    wire   [23:0] quant_query_120;
    wire   [23:0] quant_query_121;
    wire   [23:0] quant_query_122;
    wire   [23:0] quant_query_123;
    wire   [23:0] quant_query_124;
    wire   [23:0] quant_query_125;
    wire   [23:0] quant_query_126;
    wire   [23:0] quant_query_127;
	
    wire   [31:0] abs_qd_sub_c_0;
    wire   [31:0] abs_qd_sub_c_1;
    wire   [31:0] abs_qd_sub_c_2;
    wire   [31:0] abs_qd_sub_c_3;
    wire   [31:0] abs_qd_sub_c_4;
    wire   [31:0] abs_qd_sub_c_5;
    wire   [31:0] abs_qd_sub_c_6;
    wire   [31:0] abs_qd_sub_c_7;
    wire   [31:0] abs_qd_sub_c_8;
    wire   [31:0] abs_qd_sub_c_9;
    wire   [31:0] abs_qd_sub_c_10;
    wire   [31:0] abs_qd_sub_c_11;
    wire   [31:0] abs_qd_sub_c_12;
    wire   [31:0] abs_qd_sub_c_13;
    wire   [31:0] abs_qd_sub_c_14;
    wire   [31:0] abs_qd_sub_c_15;
    wire   [31:0] abs_qd_sub_c_16;
    wire   [31:0] abs_qd_sub_c_17;
    wire   [31:0] abs_qd_sub_c_18;
    wire   [31:0] abs_qd_sub_c_19;
    wire   [31:0] abs_qd_sub_c_20;
    wire   [31:0] abs_qd_sub_c_21;
    wire   [31:0] abs_qd_sub_c_22;
    wire   [31:0] abs_qd_sub_c_23;
    wire   [31:0] abs_qd_sub_c_24;
    wire   [31:0] abs_qd_sub_c_25;
    wire   [31:0] abs_qd_sub_c_26;
    wire   [31:0] abs_qd_sub_c_27;
    wire   [31:0] abs_qd_sub_c_28;
    wire   [31:0] abs_qd_sub_c_29;
    wire   [31:0] abs_qd_sub_c_30;
    wire   [31:0] abs_qd_sub_c_31;
    wire   [31:0] abs_qd_sub_c_32;
    wire   [31:0] abs_qd_sub_c_33;
    wire   [31:0] abs_qd_sub_c_34;
    wire   [31:0] abs_qd_sub_c_35;
    wire   [31:0] abs_qd_sub_c_36;
    wire   [31:0] abs_qd_sub_c_37;
    wire   [31:0] abs_qd_sub_c_38;
    wire   [31:0] abs_qd_sub_c_39;
    wire   [31:0] abs_qd_sub_c_40;
    wire   [31:0] abs_qd_sub_c_41;
    wire   [31:0] abs_qd_sub_c_42;
    wire   [31:0] abs_qd_sub_c_43;
    wire   [31:0] abs_qd_sub_c_44;
    wire   [31:0] abs_qd_sub_c_45;
    wire   [31:0] abs_qd_sub_c_46;
    wire   [31:0] abs_qd_sub_c_47;
    wire   [31:0] abs_qd_sub_c_48;
    wire   [31:0] abs_qd_sub_c_49;
    wire   [31:0] abs_qd_sub_c_50;
    wire   [31:0] abs_qd_sub_c_51;
    wire   [31:0] abs_qd_sub_c_52;
    wire   [31:0] abs_qd_sub_c_53;
    wire   [31:0] abs_qd_sub_c_54;
    wire   [31:0] abs_qd_sub_c_55;
    wire   [31:0] abs_qd_sub_c_56;
    wire   [31:0] abs_qd_sub_c_57;
    wire   [31:0] abs_qd_sub_c_58;
    wire   [31:0] abs_qd_sub_c_59;
    wire   [31:0] abs_qd_sub_c_60;
    wire   [31:0] abs_qd_sub_c_61;
    wire   [31:0] abs_qd_sub_c_62;
    wire   [31:0] abs_qd_sub_c_63;
    wire   [31:0] abs_qd_sub_c_64;
    wire   [31:0] abs_qd_sub_c_65;
    wire   [31:0] abs_qd_sub_c_66;
    wire   [31:0] abs_qd_sub_c_67;
    wire   [31:0] abs_qd_sub_c_68;
    wire   [31:0] abs_qd_sub_c_69;
    wire   [31:0] abs_qd_sub_c_70;
    wire   [31:0] abs_qd_sub_c_71;
    wire   [31:0] abs_qd_sub_c_72;
    wire   [31:0] abs_qd_sub_c_73;
    wire   [31:0] abs_qd_sub_c_74;
    wire   [31:0] abs_qd_sub_c_75;
    wire   [31:0] abs_qd_sub_c_76;
    wire   [31:0] abs_qd_sub_c_77;
    wire   [31:0] abs_qd_sub_c_78;
    wire   [31:0] abs_qd_sub_c_79;
    wire   [31:0] abs_qd_sub_c_80;
    wire   [31:0] abs_qd_sub_c_81;
    wire   [31:0] abs_qd_sub_c_82;
    wire   [31:0] abs_qd_sub_c_83;
    wire   [31:0] abs_qd_sub_c_84;
    wire   [31:0] abs_qd_sub_c_85;
    wire   [31:0] abs_qd_sub_c_86;
    wire   [31:0] abs_qd_sub_c_87;
    wire   [31:0] abs_qd_sub_c_88;
    wire   [31:0] abs_qd_sub_c_89;
    wire   [31:0] abs_qd_sub_c_90;
    wire   [31:0] abs_qd_sub_c_91;
    wire   [31:0] abs_qd_sub_c_92;
    wire   [31:0] abs_qd_sub_c_93;
    wire   [31:0] abs_qd_sub_c_94;
    wire   [31:0] abs_qd_sub_c_95;
    wire   [31:0] abs_qd_sub_c_96;
    wire   [31:0] abs_qd_sub_c_97;
    wire   [31:0] abs_qd_sub_c_98;
    wire   [31:0] abs_qd_sub_c_99;
    wire   [31:0] abs_qd_sub_c_100;
    wire   [31:0] abs_qd_sub_c_101;
    wire   [31:0] abs_qd_sub_c_102;
    wire   [31:0] abs_qd_sub_c_103;
    wire   [31:0] abs_qd_sub_c_104;
    wire   [31:0] abs_qd_sub_c_105;
    wire   [31:0] abs_qd_sub_c_106;
    wire   [31:0] abs_qd_sub_c_107;
    wire   [31:0] abs_qd_sub_c_108;
    wire   [31:0] abs_qd_sub_c_109;
    wire   [31:0] abs_qd_sub_c_110;
    wire   [31:0] abs_qd_sub_c_111;
    wire   [31:0] abs_qd_sub_c_112;
    wire   [31:0] abs_qd_sub_c_113;
    wire   [31:0] abs_qd_sub_c_114;
    wire   [31:0] abs_qd_sub_c_115;
    wire   [31:0] abs_qd_sub_c_116;
    wire   [31:0] abs_qd_sub_c_117;
    wire   [31:0] abs_qd_sub_c_118;
    wire   [31:0] abs_qd_sub_c_119;	
    wire   [31:0] abs_qd_sub_c_120;
    wire   [31:0] abs_qd_sub_c_121;	
    wire   [31:0] abs_qd_sub_c_122;
    wire   [31:0] abs_qd_sub_c_123;
    wire   [31:0] abs_qd_sub_c_124;
    wire   [31:0] abs_qd_sub_c_125;	
    wire   [31:0] abs_qd_sub_c_126;
    wire   [31:0] abs_qd_sub_c_127;

    wire   [31:0] qr_0_Sq;
    wire   [31:0] qr_1_Sq;
    wire   [31:0] qr_2_Sq;
    wire   [31:0] qr_3_Sq;
    wire   [31:0] qr_4_Sq;
    wire   [31:0] qr_5_Sq;
    wire   [31:0] qr_6_Sq;
    wire   [31:0] qr_7_Sq;
    wire   [31:0] qr_8_Sq;
    wire   [31:0] qr_9_Sq;
    wire   [31:0] qr_10_Sq;
    wire   [31:0] qr_11_Sq;
    wire   [31:0] qr_12_Sq;
    wire   [31:0] qr_13_Sq;
    wire   [31:0] qr_14_Sq;
    wire   [31:0] qr_15_Sq;
    wire   [31:0] qr_16_Sq;
    wire   [31:0] qr_17_Sq;
    wire   [31:0] qr_18_Sq;
    wire   [31:0] qr_19_Sq;
    wire   [31:0] qr_20_Sq;
    wire   [31:0] qr_21_Sq;
    wire   [31:0] qr_22_Sq;
    wire   [31:0] qr_23_Sq;
    wire   [31:0] qr_24_Sq;
    wire   [31:0] qr_25_Sq;
    wire   [31:0] qr_26_Sq;
    wire   [31:0] qr_27_Sq;
    wire   [31:0] qr_28_Sq;
    wire   [31:0] qr_29_Sq;
    wire   [31:0] qr_30_Sq;
    wire   [31:0] qr_31_Sq;
    wire   [31:0] qr_32_Sq;
    wire   [31:0] qr_33_Sq;
    wire   [31:0] qr_34_Sq;
    wire   [31:0] qr_35_Sq;
    wire   [31:0] qr_36_Sq;
    wire   [31:0] qr_37_Sq;
    wire   [31:0] qr_38_Sq;
    wire   [31:0] qr_39_Sq;
    wire   [31:0] qr_40_Sq;
    wire   [31:0] qr_41_Sq;
    wire   [31:0] qr_42_Sq;
    wire   [31:0] qr_43_Sq;
    wire   [31:0] qr_44_Sq;
    wire   [31:0] qr_45_Sq;
    wire   [31:0] qr_46_Sq;
    wire   [31:0] qr_47_Sq;
    wire   [31:0] qr_48_Sq;
    wire   [31:0] qr_49_Sq;
    wire   [31:0] qr_50_Sq;
    wire   [31:0] qr_51_Sq;
    wire   [31:0] qr_52_Sq;
    wire   [31:0] qr_53_Sq;
    wire   [31:0] qr_54_Sq;
    wire   [31:0] qr_55_Sq;
    wire   [31:0] qr_56_Sq;
    wire   [31:0] qr_57_Sq;
    wire   [31:0] qr_58_Sq;
    wire   [31:0] qr_59_Sq;
    wire   [31:0] qr_60_Sq;
    wire   [31:0] qr_61_Sq;
    wire   [31:0] qr_62_Sq;
    wire   [31:0] qr_63_Sq;
    wire   [31:0] qr_64_Sq;
    wire   [31:0] qr_65_Sq;
    wire   [31:0] qr_66_Sq;
    wire   [31:0] qr_67_Sq;
    wire   [31:0] qr_68_Sq;
    wire   [31:0] qr_69_Sq;
    wire   [31:0] qr_70_Sq;
    wire   [31:0] qr_71_Sq;
    wire   [31:0] qr_72_Sq;
    wire   [31:0] qr_73_Sq;
    wire   [31:0] qr_74_Sq;
    wire   [31:0] qr_75_Sq;
    wire   [31:0] qr_76_Sq;
    wire   [31:0] qr_77_Sq;
    wire   [31:0] qr_78_Sq;
    wire   [31:0] qr_79_Sq;
    wire   [31:0] qr_80_Sq;
    wire   [31:0] qr_81_Sq;
    wire   [31:0] qr_82_Sq;
    wire   [31:0] qr_83_Sq;
    wire   [31:0] qr_84_Sq;
    wire   [31:0] qr_85_Sq;
    wire   [31:0] qr_86_Sq;
    wire   [31:0] qr_87_Sq;
    wire   [31:0] qr_88_Sq;
    wire   [31:0] qr_89_Sq;
    wire   [31:0] qr_90_Sq;
    wire   [31:0] qr_91_Sq;
    wire   [31:0] qr_92_Sq;
    wire   [31:0] qr_93_Sq;
    wire   [31:0] qr_94_Sq;
    wire   [31:0] qr_95_Sq;
    wire   [31:0] qr_96_Sq;
    wire   [31:0] qr_97_Sq;
    wire   [31:0] qr_98_Sq;
    wire   [31:0] qr_99_Sq;
    wire   [31:0] qr_100_Sq;
    wire   [31:0] qr_101_Sq;
    wire   [31:0] qr_102_Sq;
    wire   [31:0] qr_103_Sq;
    wire   [31:0] qr_104_Sq;
    wire   [31:0] qr_105_Sq;
    wire   [31:0] qr_106_Sq;
    wire   [31:0] qr_107_Sq;
    wire   [31:0] qr_108_Sq;
    wire   [31:0] qr_109_Sq;
    wire   [31:0] qr_110_Sq;
    wire   [31:0] qr_111_Sq;
    wire   [31:0] qr_112_Sq;
    wire   [31:0] qr_113_Sq;
    wire   [31:0] qr_114_Sq;
    wire   [31:0] qr_115_Sq;
    wire   [31:0] qr_116_Sq;
    wire   [31:0] qr_117_Sq;
    wire   [31:0] qr_118_Sq;
    wire   [31:0] qr_119_Sq;	
    wire   [31:0] qr_120_Sq;
    wire   [31:0] qr_121_Sq;
    wire   [31:0] qr_122_Sq;
    wire   [31:0] qr_123_Sq;
    wire   [31:0] qr_124_Sq;
    wire   [31:0] qr_125_Sq;
    wire   [31:0] qr_126_Sq;
    wire   [31:0] qr_127_Sq;

    wire   [31:0] L1_add_0_res;
    wire   [31:0] L1_add_1_res;
    wire   [31:0] L1_add_2_res;
    wire   [31:0] L1_add_3_res;
    wire   [31:0] L1_add_4_res;
    wire   [31:0] L1_add_5_res;
    wire   [31:0] L1_add_6_res;
    wire   [31:0] L1_add_7_res;
    wire   [31:0] L1_add_8_res;
    wire   [31:0] L1_add_9_res;
    wire   [31:0] L1_add_10_res;
    wire   [31:0] L1_add_11_res;
    wire   [31:0] L1_add_12_res;
    wire   [31:0] L1_add_13_res;
    wire   [31:0] L1_add_14_res;
    wire   [31:0] L1_add_15_res;
    wire   [31:0] L1_add_16_res;
    wire   [31:0] L1_add_17_res;
    wire   [31:0] L1_add_18_res;
    wire   [31:0] L1_add_19_res;
    wire   [31:0] L1_add_20_res;
    wire   [31:0] L1_add_21_res;
    wire   [31:0] L1_add_22_res;
    wire   [31:0] L1_add_23_res;
    wire   [31:0] L1_add_24_res;
    wire   [31:0] L1_add_25_res;
    wire   [31:0] L1_add_26_res;
    wire   [31:0] L1_add_27_res;
    wire   [31:0] L1_add_28_res;
    wire   [31:0] L1_add_29_res;
    wire   [31:0] L1_add_30_res;
    wire   [31:0] L1_add_31_res;
    wire   [31:0] L1_add_32_res;
    wire   [31:0] L1_add_33_res;
    wire   [31:0] L1_add_34_res;
    wire   [31:0] L1_add_35_res;
    wire   [31:0] L1_add_36_res;
    wire   [31:0] L1_add_37_res;
    wire   [31:0] L1_add_38_res;
    wire   [31:0] L1_add_39_res;
    wire   [31:0] L1_add_40_res;
    wire   [31:0] L1_add_41_res;
    wire   [31:0] L1_add_42_res;
    wire   [31:0] L1_add_43_res;
    wire   [31:0] L1_add_44_res;
    wire   [31:0] L1_add_45_res;
    wire   [31:0] L1_add_46_res;
    wire   [31:0] L1_add_47_res;
    wire   [31:0] L1_add_48_res;
    wire   [31:0] L1_add_49_res;
    wire   [31:0] L1_add_50_res;
    wire   [31:0] L1_add_51_res;
    wire   [31:0] L1_add_52_res;
    wire   [31:0] L1_add_53_res;
    wire   [31:0] L1_add_54_res;
    wire   [31:0] L1_add_55_res;
    wire   [31:0] L1_add_56_res;
    wire   [31:0] L1_add_57_res;
    wire   [31:0] L1_add_58_res;
    wire   [31:0] L1_add_59_res;
    wire   [31:0] L1_add_60_res;
    wire   [31:0] L1_add_61_res;
    wire   [31:0] L1_add_62_res;
    wire   [31:0] L1_add_63_res;

    wire   [31:0] L2_add_0_res;
    wire   [31:0] L2_add_1_res;
    wire   [31:0] L2_add_2_res;
    wire   [31:0] L2_add_3_res;
    wire   [31:0] L2_add_4_res;
    wire   [31:0] L2_add_5_res;
    wire   [31:0] L2_add_6_res;
    wire   [31:0] L2_add_7_res;
    wire   [31:0] L2_add_8_res;
    wire   [31:0] L2_add_9_res;
    wire   [31:0] L2_add_10_res;
    wire   [31:0] L2_add_11_res;
    wire   [31:0] L2_add_12_res;
    wire   [31:0] L2_add_13_res;
    wire   [31:0] L2_add_14_res;
    wire   [31:0] L2_add_15_res;
    wire   [31:0] L2_add_16_res;
    wire   [31:0] L2_add_17_res;
    wire   [31:0] L2_add_18_res;
    wire   [31:0] L2_add_19_res;
    wire   [31:0] L2_add_20_res;
    wire   [31:0] L2_add_21_res;
    wire   [31:0] L2_add_22_res;
    wire   [31:0] L2_add_23_res;
    wire   [31:0] L2_add_24_res;
    wire   [31:0] L2_add_25_res;
    wire   [31:0] L2_add_26_res;
    wire   [31:0] L2_add_27_res;
    wire   [31:0] L2_add_28_res;
    wire   [31:0] L2_add_29_res;
    wire   [31:0] L2_add_30_res;
    wire   [31:0] L2_add_31_res;

    wire   [31:0] L3_add_0_res;
    wire   [31:0] L3_add_1_res;
    wire   [31:0] L3_add_2_res;
    wire   [31:0] L3_add_3_res;
    wire   [31:0] L3_add_4_res;
    wire   [31:0] L3_add_5_res;
    wire   [31:0] L3_add_6_res;
    wire   [31:0] L3_add_7_res;
    wire   [31:0] L3_add_8_res;
    wire   [31:0] L3_add_9_res;
    wire   [31:0] L3_add_10_res;
    wire   [31:0] L3_add_11_res;
    wire   [31:0] L3_add_12_res;
    wire   [31:0] L3_add_13_res;
    wire   [31:0] L3_add_14_res;
    wire   [31:0] L3_add_15_res;

    wire   [31:0] L4_add_0_res;
    wire   [31:0] L4_add_1_res;
    wire   [31:0] L4_add_2_res;
    wire   [31:0] L4_add_3_res;
    wire   [31:0] L4_add_4_res;
    wire   [31:0] L4_add_5_res;
    wire   [31:0] L4_add_6_res;
    wire   [31:0] L4_add_7_res;

    wire   [31:0] L5_add_0_res;
    wire   [31:0] L5_add_1_res;
    wire   [31:0] L5_add_2_res;
    wire   [31:0] L5_add_3_res;

    wire   [31:0] L6_add_0_res;
    wire   [31:0] L6_add_1_res;

    wire   [31:0] L7_add_res;

    wire   [31:0] L8_add_res;
    wire   [31:0] L8_add_res_dly_3;
    wire   [31:0] L8_b_data;

    wire   data_sof_dly_104;

    // 2'b00 <-> q - c
	// 2'b10 <-> q - 0
	// 2'b11 <-> q^2 - 0

    assign PE_0_sub_data_sel = PE_sub_data_sel_i;
    assign PE_1_sub_data_sel = PE_sub_data_sel_i;
    assign PE_2_sub_data_sel = PE_sub_data_sel_i;
    assign PE_3_sub_data_sel = PE_sub_data_sel_i;
    assign PE_4_sub_data_sel = PE_sub_data_sel_i;
    assign PE_5_sub_data_sel = PE_sub_data_sel_i;
    assign PE_6_sub_data_sel = PE_sub_data_sel_i;
    assign PE_7_sub_data_sel = PE_sub_data_sel_i;
    assign PE_8_sub_data_sel = PE_sub_data_sel_i;
    assign PE_9_sub_data_sel = PE_sub_data_sel_i;
    assign PE_10_sub_data_sel = PE_sub_data_sel_i;
    assign PE_11_sub_data_sel = PE_sub_data_sel_i;
    assign PE_12_sub_data_sel = PE_sub_data_sel_i;
    assign PE_13_sub_data_sel = PE_sub_data_sel_i;
    assign PE_14_sub_data_sel = PE_sub_data_sel_i;
    assign PE_15_sub_data_sel = PE_sub_data_sel_i;
    assign PE_16_sub_data_sel = PE_sub_data_sel_i;
    assign PE_17_sub_data_sel = PE_sub_data_sel_i;
    assign PE_18_sub_data_sel = PE_sub_data_sel_i;
    assign PE_19_sub_data_sel = PE_sub_data_sel_i;
    assign PE_20_sub_data_sel = PE_sub_data_sel_i;
    assign PE_21_sub_data_sel = PE_sub_data_sel_i;
    assign PE_22_sub_data_sel = PE_sub_data_sel_i;
    assign PE_23_sub_data_sel = PE_sub_data_sel_i;
    assign PE_24_sub_data_sel = PE_sub_data_sel_i;
    assign PE_25_sub_data_sel = PE_sub_data_sel_i;
    assign PE_26_sub_data_sel = PE_sub_data_sel_i;
    assign PE_27_sub_data_sel = PE_sub_data_sel_i;
    assign PE_28_sub_data_sel = PE_sub_data_sel_i;
    assign PE_29_sub_data_sel = PE_sub_data_sel_i;
    assign PE_30_sub_data_sel = PE_sub_data_sel_i;
    assign PE_31_sub_data_sel = PE_sub_data_sel_i;
    assign PE_32_sub_data_sel = PE_sub_data_sel_i;
    assign PE_33_sub_data_sel = PE_sub_data_sel_i;
    assign PE_34_sub_data_sel = PE_sub_data_sel_i;
    assign PE_35_sub_data_sel = PE_sub_data_sel_i;
    assign PE_36_sub_data_sel = PE_sub_data_sel_i;
    assign PE_37_sub_data_sel = PE_sub_data_sel_i;
    assign PE_38_sub_data_sel = PE_sub_data_sel_i;
    assign PE_39_sub_data_sel = PE_sub_data_sel_i;
    assign PE_40_sub_data_sel = PE_sub_data_sel_i;
    assign PE_41_sub_data_sel = PE_sub_data_sel_i;
    assign PE_42_sub_data_sel = PE_sub_data_sel_i;
    assign PE_43_sub_data_sel = PE_sub_data_sel_i;
    assign PE_44_sub_data_sel = PE_sub_data_sel_i;
    assign PE_45_sub_data_sel = PE_sub_data_sel_i;
    assign PE_46_sub_data_sel = PE_sub_data_sel_i;
    assign PE_47_sub_data_sel = PE_sub_data_sel_i;
    assign PE_48_sub_data_sel = PE_sub_data_sel_i;
    assign PE_49_sub_data_sel = PE_sub_data_sel_i;
    assign PE_50_sub_data_sel = PE_sub_data_sel_i;
    assign PE_51_sub_data_sel = PE_sub_data_sel_i;
    assign PE_52_sub_data_sel = PE_sub_data_sel_i;
    assign PE_53_sub_data_sel = PE_sub_data_sel_i;
    assign PE_54_sub_data_sel = PE_sub_data_sel_i;
    assign PE_55_sub_data_sel = PE_sub_data_sel_i;
    assign PE_56_sub_data_sel = PE_sub_data_sel_i;
    assign PE_57_sub_data_sel = PE_sub_data_sel_i;
    assign PE_58_sub_data_sel = PE_sub_data_sel_i;
    assign PE_59_sub_data_sel = PE_sub_data_sel_i;
    assign PE_60_sub_data_sel = PE_sub_data_sel_i;
    assign PE_61_sub_data_sel = PE_sub_data_sel_i;
    assign PE_62_sub_data_sel = PE_sub_data_sel_i;
    assign PE_63_sub_data_sel = PE_sub_data_sel_i;
    assign PE_64_sub_data_sel = PE_sub_data_sel_i;
    assign PE_65_sub_data_sel = PE_sub_data_sel_i;
    assign PE_66_sub_data_sel = PE_sub_data_sel_i;
    assign PE_67_sub_data_sel = PE_sub_data_sel_i;
    assign PE_68_sub_data_sel = PE_sub_data_sel_i;
    assign PE_69_sub_data_sel = PE_sub_data_sel_i;
    assign PE_70_sub_data_sel = PE_sub_data_sel_i;
    assign PE_71_sub_data_sel = PE_sub_data_sel_i;
    assign PE_72_sub_data_sel = PE_sub_data_sel_i;
    assign PE_73_sub_data_sel = PE_sub_data_sel_i;
    assign PE_74_sub_data_sel = PE_sub_data_sel_i;
    assign PE_75_sub_data_sel = PE_sub_data_sel_i;
    assign PE_76_sub_data_sel = PE_sub_data_sel_i;
    assign PE_77_sub_data_sel = PE_sub_data_sel_i;
    assign PE_78_sub_data_sel = PE_sub_data_sel_i;
    assign PE_79_sub_data_sel = PE_sub_data_sel_i;
    assign PE_80_sub_data_sel = PE_sub_data_sel_i;
    assign PE_81_sub_data_sel = PE_sub_data_sel_i;
    assign PE_82_sub_data_sel = PE_sub_data_sel_i;
    assign PE_83_sub_data_sel = PE_sub_data_sel_i;
    assign PE_84_sub_data_sel = PE_sub_data_sel_i;
    assign PE_85_sub_data_sel = PE_sub_data_sel_i;
    assign PE_86_sub_data_sel = PE_sub_data_sel_i;
    assign PE_87_sub_data_sel = PE_sub_data_sel_i;
    assign PE_88_sub_data_sel = PE_sub_data_sel_i;
    assign PE_89_sub_data_sel = PE_sub_data_sel_i;
    assign PE_90_sub_data_sel = PE_sub_data_sel_i;
    assign PE_91_sub_data_sel = PE_sub_data_sel_i;
    assign PE_92_sub_data_sel = PE_sub_data_sel_i;
    assign PE_93_sub_data_sel = PE_sub_data_sel_i;
    assign PE_94_sub_data_sel = PE_sub_data_sel_i;
    assign PE_95_sub_data_sel = PE_sub_data_sel_i;
    assign PE_96_sub_data_sel = PE_sub_data_sel_i;
    assign PE_97_sub_data_sel = PE_sub_data_sel_i;
    assign PE_98_sub_data_sel = PE_sub_data_sel_i;
    assign PE_99_sub_data_sel = PE_sub_data_sel_i;
    assign PE_100_sub_data_sel = PE_sub_data_sel_i;
    assign PE_101_sub_data_sel = PE_sub_data_sel_i;
    assign PE_102_sub_data_sel = PE_sub_data_sel_i;
    assign PE_103_sub_data_sel = PE_sub_data_sel_i;
    assign PE_104_sub_data_sel = PE_sub_data_sel_i;
    assign PE_105_sub_data_sel = PE_sub_data_sel_i;
    assign PE_106_sub_data_sel = PE_sub_data_sel_i;
    assign PE_107_sub_data_sel = PE_sub_data_sel_i;
    assign PE_108_sub_data_sel = PE_sub_data_sel_i;
    assign PE_109_sub_data_sel = PE_sub_data_sel_i;
    assign PE_110_sub_data_sel = PE_sub_data_sel_i;
    assign PE_111_sub_data_sel = PE_sub_data_sel_i;
    assign PE_112_sub_data_sel = PE_sub_data_sel_i;
    assign PE_113_sub_data_sel = PE_sub_data_sel_i;
    assign PE_114_sub_data_sel = PE_sub_data_sel_i;
    assign PE_115_sub_data_sel = PE_sub_data_sel_i;
    assign PE_116_sub_data_sel = PE_sub_data_sel_i;
    assign PE_117_sub_data_sel = PE_sub_data_sel_i;
    assign PE_118_sub_data_sel = PE_sub_data_sel_i;
    assign PE_119_sub_data_sel = PE_sub_data_sel_i;
    assign PE_120_sub_data_sel = PE_sub_data_sel_i;
    assign PE_121_sub_data_sel = PE_sub_data_sel_i;
    assign PE_122_sub_data_sel = PE_sub_data_sel_i;
    assign PE_123_sub_data_sel = PE_sub_data_sel_i;
    assign PE_124_sub_data_sel = PE_sub_data_sel_i;
    assign PE_125_sub_data_sel = PE_sub_data_sel_i;
    assign PE_126_sub_data_sel = PE_sub_data_sel_i;
    assign PE_127_sub_data_sel = PE_sub_data_sel_i;

    // 2'b00 <-> ||q_d - c||^2
	// 2'b01 <-> sum(q_d - c)
	// 2'b1x <-> ||q_r||^2

    assign PE_0_mul_data_sel = PE_mul_data_sel_i;
    assign PE_1_mul_data_sel = PE_mul_data_sel_i;
    assign PE_2_mul_data_sel = PE_mul_data_sel_i;
    assign PE_3_mul_data_sel = PE_mul_data_sel_i;
    assign PE_4_mul_data_sel = PE_mul_data_sel_i;
    assign PE_5_mul_data_sel = PE_mul_data_sel_i;
    assign PE_6_mul_data_sel = PE_mul_data_sel_i;
    assign PE_7_mul_data_sel = PE_mul_data_sel_i;
    assign PE_8_mul_data_sel = PE_mul_data_sel_i;
    assign PE_9_mul_data_sel = PE_mul_data_sel_i;
    assign PE_10_mul_data_sel = PE_mul_data_sel_i;
    assign PE_11_mul_data_sel = PE_mul_data_sel_i;
    assign PE_12_mul_data_sel = PE_mul_data_sel_i;
    assign PE_13_mul_data_sel = PE_mul_data_sel_i;
    assign PE_14_mul_data_sel = PE_mul_data_sel_i;
    assign PE_15_mul_data_sel = PE_mul_data_sel_i;
    assign PE_16_mul_data_sel = PE_mul_data_sel_i;
    assign PE_17_mul_data_sel = PE_mul_data_sel_i;
    assign PE_18_mul_data_sel = PE_mul_data_sel_i;
    assign PE_19_mul_data_sel = PE_mul_data_sel_i;
    assign PE_20_mul_data_sel = PE_mul_data_sel_i;
    assign PE_21_mul_data_sel = PE_mul_data_sel_i;
    assign PE_22_mul_data_sel = PE_mul_data_sel_i;
    assign PE_23_mul_data_sel = PE_mul_data_sel_i;
    assign PE_24_mul_data_sel = PE_mul_data_sel_i;
    assign PE_25_mul_data_sel = PE_mul_data_sel_i;
    assign PE_26_mul_data_sel = PE_mul_data_sel_i;
    assign PE_27_mul_data_sel = PE_mul_data_sel_i;
    assign PE_28_mul_data_sel = PE_mul_data_sel_i;
    assign PE_29_mul_data_sel = PE_mul_data_sel_i;
    assign PE_30_mul_data_sel = PE_mul_data_sel_i;
    assign PE_31_mul_data_sel = PE_mul_data_sel_i;
    assign PE_32_mul_data_sel = PE_mul_data_sel_i;
    assign PE_33_mul_data_sel = PE_mul_data_sel_i;
    assign PE_34_mul_data_sel = PE_mul_data_sel_i;
    assign PE_35_mul_data_sel = PE_mul_data_sel_i;
    assign PE_36_mul_data_sel = PE_mul_data_sel_i;
    assign PE_37_mul_data_sel = PE_mul_data_sel_i;
    assign PE_38_mul_data_sel = PE_mul_data_sel_i;
    assign PE_39_mul_data_sel = PE_mul_data_sel_i;
    assign PE_40_mul_data_sel = PE_mul_data_sel_i;
    assign PE_41_mul_data_sel = PE_mul_data_sel_i;
    assign PE_42_mul_data_sel = PE_mul_data_sel_i;
    assign PE_43_mul_data_sel = PE_mul_data_sel_i;
    assign PE_44_mul_data_sel = PE_mul_data_sel_i;
    assign PE_45_mul_data_sel = PE_mul_data_sel_i;
    assign PE_46_mul_data_sel = PE_mul_data_sel_i;
    assign PE_47_mul_data_sel = PE_mul_data_sel_i;
    assign PE_48_mul_data_sel = PE_mul_data_sel_i;
    assign PE_49_mul_data_sel = PE_mul_data_sel_i;
    assign PE_50_mul_data_sel = PE_mul_data_sel_i;
    assign PE_51_mul_data_sel = PE_mul_data_sel_i;
    assign PE_52_mul_data_sel = PE_mul_data_sel_i;
    assign PE_53_mul_data_sel = PE_mul_data_sel_i;
    assign PE_54_mul_data_sel = PE_mul_data_sel_i;
    assign PE_55_mul_data_sel = PE_mul_data_sel_i;
    assign PE_56_mul_data_sel = PE_mul_data_sel_i;
    assign PE_57_mul_data_sel = PE_mul_data_sel_i;
    assign PE_58_mul_data_sel = PE_mul_data_sel_i;
    assign PE_59_mul_data_sel = PE_mul_data_sel_i;
    assign PE_60_mul_data_sel = PE_mul_data_sel_i;
    assign PE_61_mul_data_sel = PE_mul_data_sel_i;
    assign PE_62_mul_data_sel = PE_mul_data_sel_i;
    assign PE_63_mul_data_sel = PE_mul_data_sel_i;
    assign PE_64_mul_data_sel = PE_mul_data_sel_i;
    assign PE_65_mul_data_sel = PE_mul_data_sel_i;
    assign PE_66_mul_data_sel = PE_mul_data_sel_i;
    assign PE_67_mul_data_sel = PE_mul_data_sel_i;
    assign PE_68_mul_data_sel = PE_mul_data_sel_i;
    assign PE_69_mul_data_sel = PE_mul_data_sel_i;
    assign PE_70_mul_data_sel = PE_mul_data_sel_i;
    assign PE_71_mul_data_sel = PE_mul_data_sel_i;
    assign PE_72_mul_data_sel = PE_mul_data_sel_i;
    assign PE_73_mul_data_sel = PE_mul_data_sel_i;
    assign PE_74_mul_data_sel = PE_mul_data_sel_i;
    assign PE_75_mul_data_sel = PE_mul_data_sel_i;
    assign PE_76_mul_data_sel = PE_mul_data_sel_i;
    assign PE_77_mul_data_sel = PE_mul_data_sel_i;
    assign PE_78_mul_data_sel = PE_mul_data_sel_i;
    assign PE_79_mul_data_sel = PE_mul_data_sel_i;
    assign PE_80_mul_data_sel = PE_mul_data_sel_i;
    assign PE_81_mul_data_sel = PE_mul_data_sel_i;
    assign PE_82_mul_data_sel = PE_mul_data_sel_i;
    assign PE_83_mul_data_sel = PE_mul_data_sel_i;
    assign PE_84_mul_data_sel = PE_mul_data_sel_i;
    assign PE_85_mul_data_sel = PE_mul_data_sel_i;
    assign PE_86_mul_data_sel = PE_mul_data_sel_i;
    assign PE_87_mul_data_sel = PE_mul_data_sel_i;
    assign PE_88_mul_data_sel = PE_mul_data_sel_i;
    assign PE_89_mul_data_sel = PE_mul_data_sel_i;
    assign PE_90_mul_data_sel = PE_mul_data_sel_i;
    assign PE_91_mul_data_sel = PE_mul_data_sel_i;
    assign PE_92_mul_data_sel = PE_mul_data_sel_i;
    assign PE_93_mul_data_sel = PE_mul_data_sel_i;
    assign PE_94_mul_data_sel = PE_mul_data_sel_i;
    assign PE_95_mul_data_sel = PE_mul_data_sel_i;
    assign PE_96_mul_data_sel = PE_mul_data_sel_i;
    assign PE_97_mul_data_sel = PE_mul_data_sel_i;
    assign PE_98_mul_data_sel = PE_mul_data_sel_i;
    assign PE_99_mul_data_sel = PE_mul_data_sel_i;
    assign PE_100_mul_data_sel = PE_mul_data_sel_i;
    assign PE_101_mul_data_sel = PE_mul_data_sel_i;
    assign PE_102_mul_data_sel = PE_mul_data_sel_i;
    assign PE_103_mul_data_sel = PE_mul_data_sel_i;
    assign PE_104_mul_data_sel = PE_mul_data_sel_i;
    assign PE_105_mul_data_sel = PE_mul_data_sel_i;
    assign PE_106_mul_data_sel = PE_mul_data_sel_i;
    assign PE_107_mul_data_sel = PE_mul_data_sel_i;
    assign PE_108_mul_data_sel = PE_mul_data_sel_i;
    assign PE_109_mul_data_sel = PE_mul_data_sel_i;
    assign PE_110_mul_data_sel = PE_mul_data_sel_i;
    assign PE_111_mul_data_sel = PE_mul_data_sel_i;
    assign PE_112_mul_data_sel = PE_mul_data_sel_i;
    assign PE_113_mul_data_sel = PE_mul_data_sel_i;
    assign PE_114_mul_data_sel = PE_mul_data_sel_i;
    assign PE_115_mul_data_sel = PE_mul_data_sel_i;
    assign PE_116_mul_data_sel = PE_mul_data_sel_i;
    assign PE_117_mul_data_sel = PE_mul_data_sel_i;
    assign PE_118_mul_data_sel = PE_mul_data_sel_i;
    assign PE_119_mul_data_sel = PE_mul_data_sel_i;
    assign PE_120_mul_data_sel = PE_mul_data_sel_i;
    assign PE_121_mul_data_sel = PE_mul_data_sel_i;
    assign PE_122_mul_data_sel = PE_mul_data_sel_i;
    assign PE_123_mul_data_sel = PE_mul_data_sel_i;
    assign PE_124_mul_data_sel = PE_mul_data_sel_i;
    assign PE_125_mul_data_sel = PE_mul_data_sel_i;
    assign PE_126_mul_data_sel = PE_mul_data_sel_i;
    assign PE_127_mul_data_sel = PE_mul_data_sel_i;

    assign PE_0_sub_a = PE_0_sub_data_sel[0] ? qr_0_Sq : query_i[31:0];
    assign PE_1_sub_a = PE_1_sub_data_sel[0] ? qr_1_Sq : query_i[63:32];
    assign PE_2_sub_a = PE_2_sub_data_sel[0] ? qr_2_Sq : query_i[95:64];
    assign PE_3_sub_a = PE_3_sub_data_sel[0] ? qr_3_Sq : query_i[127:96];
    assign PE_4_sub_a = PE_4_sub_data_sel[0] ? qr_4_Sq : query_i[159:128];
    assign PE_5_sub_a = PE_5_sub_data_sel[0] ? qr_5_Sq : query_i[191:160];
    assign PE_6_sub_a = PE_6_sub_data_sel[0] ? qr_6_Sq : query_i[223:192];
    assign PE_7_sub_a = PE_7_sub_data_sel[0] ? qr_7_Sq : query_i[255:224];
    assign PE_8_sub_a = PE_8_sub_data_sel[0] ? qr_8_Sq : query_i[287:256];
    assign PE_9_sub_a = PE_9_sub_data_sel[0] ? qr_9_Sq : query_i[319:288];
    assign PE_10_sub_a = PE_10_sub_data_sel[0] ? qr_10_Sq : query_i[351:320];
    assign PE_11_sub_a = PE_11_sub_data_sel[0] ? qr_11_Sq : query_i[383:352];
    assign PE_12_sub_a = PE_12_sub_data_sel[0] ? qr_12_Sq : query_i[415:384];
    assign PE_13_sub_a = PE_13_sub_data_sel[0] ? qr_13_Sq : query_i[447:416];
    assign PE_14_sub_a = PE_14_sub_data_sel[0] ? qr_14_Sq : query_i[479:448];
    assign PE_15_sub_a = PE_15_sub_data_sel[0] ? qr_15_Sq : query_i[511:480];
    assign PE_16_sub_a = PE_16_sub_data_sel[0] ? qr_16_Sq : query_i[543:512];
    assign PE_17_sub_a = PE_17_sub_data_sel[0] ? qr_17_Sq : query_i[575:544];
    assign PE_18_sub_a = PE_18_sub_data_sel[0] ? qr_18_Sq : query_i[607:576];
    assign PE_19_sub_a = PE_19_sub_data_sel[0] ? qr_19_Sq : query_i[639:608];
    assign PE_20_sub_a = PE_20_sub_data_sel[0] ? qr_20_Sq : query_i[671:640];
    assign PE_21_sub_a = PE_21_sub_data_sel[0] ? qr_21_Sq : query_i[703:672];
    assign PE_22_sub_a = PE_22_sub_data_sel[0] ? qr_22_Sq : query_i[735:704];
    assign PE_23_sub_a = PE_23_sub_data_sel[0] ? qr_23_Sq : query_i[767:736];
    assign PE_24_sub_a = PE_24_sub_data_sel[0] ? qr_24_Sq : query_i[799:768];
    assign PE_25_sub_a = PE_25_sub_data_sel[0] ? qr_25_Sq : query_i[831:800];
    assign PE_26_sub_a = PE_26_sub_data_sel[0] ? qr_26_Sq : query_i[863:832];
    assign PE_27_sub_a = PE_27_sub_data_sel[0] ? qr_27_Sq : query_i[895:864];
    assign PE_28_sub_a = PE_28_sub_data_sel[0] ? qr_28_Sq : query_i[927:896];
    assign PE_29_sub_a = PE_29_sub_data_sel[0] ? qr_29_Sq : query_i[959:928];
    assign PE_30_sub_a = PE_30_sub_data_sel[0] ? qr_30_Sq : query_i[991:960];
    assign PE_31_sub_a = PE_31_sub_data_sel[0] ? qr_31_Sq : query_i[1023:992];
    assign PE_32_sub_a = PE_32_sub_data_sel[0] ? qr_32_Sq : query_i[1055:1024];
    assign PE_33_sub_a = PE_33_sub_data_sel[0] ? qr_33_Sq : query_i[1087:1056];
    assign PE_34_sub_a = PE_34_sub_data_sel[0] ? qr_34_Sq : query_i[1119:1088];
    assign PE_35_sub_a = PE_35_sub_data_sel[0] ? qr_35_Sq : query_i[1151:1120];
    assign PE_36_sub_a = PE_36_sub_data_sel[0] ? qr_36_Sq : query_i[1183:1152];
    assign PE_37_sub_a = PE_37_sub_data_sel[0] ? qr_37_Sq : query_i[1215:1184];
    assign PE_38_sub_a = PE_38_sub_data_sel[0] ? qr_38_Sq : query_i[1247:1216];
    assign PE_39_sub_a = PE_39_sub_data_sel[0] ? qr_39_Sq : query_i[1279:1248];
    assign PE_40_sub_a = PE_40_sub_data_sel[0] ? qr_40_Sq : query_i[1311:1280];
    assign PE_41_sub_a = PE_41_sub_data_sel[0] ? qr_41_Sq : query_i[1343:1312];
    assign PE_42_sub_a = PE_42_sub_data_sel[0] ? qr_42_Sq : query_i[1375:1344];
    assign PE_43_sub_a = PE_43_sub_data_sel[0] ? qr_43_Sq : query_i[1407:1376];
    assign PE_44_sub_a = PE_44_sub_data_sel[0] ? qr_44_Sq : query_i[1439:1408];
    assign PE_45_sub_a = PE_45_sub_data_sel[0] ? qr_45_Sq : query_i[1471:1440];
    assign PE_46_sub_a = PE_46_sub_data_sel[0] ? qr_46_Sq : query_i[1503:1472];
    assign PE_47_sub_a = PE_47_sub_data_sel[0] ? qr_47_Sq : query_i[1535:1504];
    assign PE_48_sub_a = PE_48_sub_data_sel[0] ? qr_48_Sq : query_i[1567:1536];
    assign PE_49_sub_a = PE_49_sub_data_sel[0] ? qr_49_Sq : query_i[1599:1568];
    assign PE_50_sub_a = PE_50_sub_data_sel[0] ? qr_50_Sq : query_i[1631:1600];
    assign PE_51_sub_a = PE_51_sub_data_sel[0] ? qr_51_Sq : query_i[1663:1632];
    assign PE_52_sub_a = PE_52_sub_data_sel[0] ? qr_52_Sq : query_i[1695:1664];
    assign PE_53_sub_a = PE_53_sub_data_sel[0] ? qr_53_Sq : query_i[1727:1696];
    assign PE_54_sub_a = PE_54_sub_data_sel[0] ? qr_54_Sq : query_i[1759:1728];
    assign PE_55_sub_a = PE_55_sub_data_sel[0] ? qr_55_Sq : query_i[1791:1760];
    assign PE_56_sub_a = PE_56_sub_data_sel[0] ? qr_56_Sq : query_i[1823:1792];
    assign PE_57_sub_a = PE_57_sub_data_sel[0] ? qr_57_Sq : query_i[1855:1824];
    assign PE_58_sub_a = PE_58_sub_data_sel[0] ? qr_58_Sq : query_i[1887:1856];
    assign PE_59_sub_a = PE_59_sub_data_sel[0] ? qr_59_Sq : query_i[1919:1888];
    assign PE_60_sub_a = PE_60_sub_data_sel[0] ? qr_60_Sq : query_i[1951:1920];
    assign PE_61_sub_a = PE_61_sub_data_sel[0] ? qr_61_Sq : query_i[1983:1952];
    assign PE_62_sub_a = PE_62_sub_data_sel[0] ? qr_62_Sq : query_i[2015:1984];
    assign PE_63_sub_a = PE_63_sub_data_sel[0] ? qr_63_Sq : query_i[2047:2016];
    assign PE_64_sub_a = PE_64_sub_data_sel[0] ? qr_64_Sq : query_i[2079:2048];
    assign PE_65_sub_a = PE_65_sub_data_sel[0] ? qr_65_Sq : query_i[2111:2080];
    assign PE_66_sub_a = PE_66_sub_data_sel[0] ? qr_66_Sq : query_i[2143:2112];
    assign PE_67_sub_a = PE_67_sub_data_sel[0] ? qr_67_Sq : query_i[2175:2144];
    assign PE_68_sub_a = PE_68_sub_data_sel[0] ? qr_68_Sq : query_i[2207:2176];
    assign PE_69_sub_a = PE_69_sub_data_sel[0] ? qr_69_Sq : query_i[2239:2208];
    assign PE_70_sub_a = PE_70_sub_data_sel[0] ? qr_70_Sq : query_i[2271:2240];
    assign PE_71_sub_a = PE_71_sub_data_sel[0] ? qr_71_Sq : query_i[2303:2272];
    assign PE_72_sub_a = PE_72_sub_data_sel[0] ? qr_72_Sq : query_i[2335:2304];
    assign PE_73_sub_a = PE_73_sub_data_sel[0] ? qr_73_Sq : query_i[2367:2336];
    assign PE_74_sub_a = PE_74_sub_data_sel[0] ? qr_74_Sq : query_i[2399:2368];
    assign PE_75_sub_a = PE_75_sub_data_sel[0] ? qr_75_Sq : query_i[2431:2400];
    assign PE_76_sub_a = PE_76_sub_data_sel[0] ? qr_76_Sq : query_i[2463:2432];
    assign PE_77_sub_a = PE_77_sub_data_sel[0] ? qr_77_Sq : query_i[2495:2464];
    assign PE_78_sub_a = PE_78_sub_data_sel[0] ? qr_78_Sq : query_i[2527:2496];
    assign PE_79_sub_a = PE_79_sub_data_sel[0] ? qr_79_Sq : query_i[2559:2528];
    assign PE_80_sub_a = PE_80_sub_data_sel[0] ? qr_80_Sq : query_i[2591:2560];
    assign PE_81_sub_a = PE_81_sub_data_sel[0] ? qr_81_Sq : query_i[2623:2592];
    assign PE_82_sub_a = PE_82_sub_data_sel[0] ? qr_82_Sq : query_i[2655:2624];
    assign PE_83_sub_a = PE_83_sub_data_sel[0] ? qr_83_Sq : query_i[2687:2656];
    assign PE_84_sub_a = PE_84_sub_data_sel[0] ? qr_84_Sq : query_i[2719:2688];
    assign PE_85_sub_a = PE_85_sub_data_sel[0] ? qr_85_Sq : query_i[2751:2720];
    assign PE_86_sub_a = PE_86_sub_data_sel[0] ? qr_86_Sq : query_i[2783:2752];
    assign PE_87_sub_a = PE_87_sub_data_sel[0] ? qr_87_Sq : query_i[2815:2784];
    assign PE_88_sub_a = PE_88_sub_data_sel[0] ? qr_88_Sq : query_i[2847:2816];
    assign PE_89_sub_a = PE_89_sub_data_sel[0] ? qr_89_Sq : query_i[2879:2848];
    assign PE_90_sub_a = PE_90_sub_data_sel[0] ? qr_90_Sq : query_i[2911:2880];
    assign PE_91_sub_a = PE_91_sub_data_sel[0] ? qr_91_Sq : query_i[2943:2912];
    assign PE_92_sub_a = PE_92_sub_data_sel[0] ? qr_92_Sq : query_i[2975:2944];
    assign PE_93_sub_a = PE_93_sub_data_sel[0] ? qr_93_Sq : query_i[3007:2976];
    assign PE_94_sub_a = PE_94_sub_data_sel[0] ? qr_94_Sq : query_i[3039:3008];
    assign PE_95_sub_a = PE_95_sub_data_sel[0] ? qr_95_Sq : query_i[3071:3040];
    assign PE_96_sub_a = PE_96_sub_data_sel[0] ? qr_96_Sq : query_i[3103:3072];
    assign PE_97_sub_a = PE_97_sub_data_sel[0] ? qr_97_Sq : query_i[3135:3104];
    assign PE_98_sub_a = PE_98_sub_data_sel[0] ? qr_98_Sq : query_i[3167:3136];
    assign PE_99_sub_a = PE_99_sub_data_sel[0] ? qr_99_Sq : query_i[3199:3168];
    assign PE_100_sub_a = PE_100_sub_data_sel[0] ? qr_100_Sq : query_i[3231:3200];
    assign PE_101_sub_a = PE_101_sub_data_sel[0] ? qr_101_Sq : query_i[3263:3232];
    assign PE_102_sub_a = PE_102_sub_data_sel[0] ? qr_102_Sq : query_i[3295:3264];
    assign PE_103_sub_a = PE_103_sub_data_sel[0] ? qr_103_Sq : query_i[3327:3296];
    assign PE_104_sub_a = PE_104_sub_data_sel[0] ? qr_104_Sq : query_i[3359:3328];
    assign PE_105_sub_a = PE_105_sub_data_sel[0] ? qr_105_Sq : query_i[3391:3360];
    assign PE_106_sub_a = PE_106_sub_data_sel[0] ? qr_106_Sq : query_i[3423:3392];
    assign PE_107_sub_a = PE_107_sub_data_sel[0] ? qr_107_Sq : query_i[3455:3424];
    assign PE_108_sub_a = PE_108_sub_data_sel[0] ? qr_108_Sq : query_i[3487:3456];
    assign PE_109_sub_a = PE_109_sub_data_sel[0] ? qr_109_Sq : query_i[3519:3488];
    assign PE_110_sub_a = PE_110_sub_data_sel[0] ? qr_110_Sq : query_i[3551:3520];
    assign PE_111_sub_a = PE_111_sub_data_sel[0] ? qr_111_Sq : query_i[3583:3552];
    assign PE_112_sub_a = PE_112_sub_data_sel[0] ? qr_112_Sq : query_i[3615:3584];
    assign PE_113_sub_a = PE_113_sub_data_sel[0] ? qr_113_Sq : query_i[3647:3616];
    assign PE_114_sub_a = PE_114_sub_data_sel[0] ? qr_114_Sq : query_i[3679:3648];
    assign PE_115_sub_a = PE_115_sub_data_sel[0] ? qr_115_Sq : query_i[3711:3680];
    assign PE_116_sub_a = PE_116_sub_data_sel[0] ? qr_116_Sq : query_i[3743:3712];
    assign PE_117_sub_a = PE_117_sub_data_sel[0] ? qr_117_Sq : query_i[3775:3744];
    assign PE_118_sub_a = PE_118_sub_data_sel[0] ? qr_118_Sq : query_i[3807:3776];
    assign PE_119_sub_a = PE_119_sub_data_sel[0] ? qr_119_Sq : query_i[3939:3808];
    assign PE_120_sub_a = PE_120_sub_data_sel[0] ? qr_120_Sq : query_i[3871:3840];
    assign PE_121_sub_a = PE_121_sub_data_sel[0] ? qr_121_Sq : query_i[3903:3872];
    assign PE_122_sub_a = PE_122_sub_data_sel[0] ? qr_122_Sq : query_i[3935:3904];
    assign PE_123_sub_a = PE_123_sub_data_sel[0] ? qr_123_Sq : query_i[3967:3936];
    assign PE_124_sub_a = PE_124_sub_data_sel[0] ? qr_124_Sq : query_i[3999:3968];
    assign PE_125_sub_a = PE_125_sub_data_sel[0] ? qr_125_Sq : query_i[4031:4000];
    assign PE_126_sub_a = PE_126_sub_data_sel[0] ? qr_126_Sq : query_i[4063:4032];
    assign PE_127_sub_a = PE_127_sub_data_sel[0] ? qr_127_Sq : query_i[4095:4064];	

    assign PE_0_sub_b = PE_0_sub_data_sel[1] ? 32'h0000_0000 : data_i[31:0];
    assign PE_1_sub_b = PE_1_sub_data_sel[1] ? 32'h0000_0000 : data_i[63:32];
    assign PE_2_sub_b = PE_2_sub_data_sel[1] ? 32'h0000_0000 : data_i[95:64];
    assign PE_3_sub_b = PE_3_sub_data_sel[1] ? 32'h0000_0000 : data_i[127:96];
    assign PE_4_sub_b = PE_4_sub_data_sel[1] ? 32'h0000_0000 : data_i[159:128];
    assign PE_5_sub_b = PE_5_sub_data_sel[1] ? 32'h0000_0000 : data_i[191:160];
    assign PE_6_sub_b = PE_6_sub_data_sel[1] ? 32'h0000_0000 : data_i[223:192];
    assign PE_7_sub_b = PE_7_sub_data_sel[1] ? 32'h0000_0000 : data_i[255:224];
    assign PE_8_sub_b = PE_8_sub_data_sel[1] ? 32'h0000_0000 : data_i[287:256];
    assign PE_9_sub_b = PE_9_sub_data_sel[1] ? 32'h0000_0000 : data_i[319:288];
    assign PE_10_sub_b = PE_10_sub_data_sel[1] ? 32'h0000_0000 : data_i[351:320];
    assign PE_11_sub_b = PE_11_sub_data_sel[1] ? 32'h0000_0000 : data_i[383:352];
    assign PE_12_sub_b = PE_12_sub_data_sel[1] ? 32'h0000_0000 : data_i[415:384];
    assign PE_13_sub_b = PE_13_sub_data_sel[1] ? 32'h0000_0000 : data_i[447:416];
    assign PE_14_sub_b = PE_14_sub_data_sel[1] ? 32'h0000_0000 : data_i[479:448];
    assign PE_15_sub_b = PE_15_sub_data_sel[1] ? 32'h0000_0000 : data_i[511:480];
    assign PE_16_sub_b = PE_16_sub_data_sel[1] ? 32'h0000_0000 : data_i[543:512];
    assign PE_17_sub_b = PE_17_sub_data_sel[1] ? 32'h0000_0000 : data_i[575:544];
    assign PE_18_sub_b = PE_18_sub_data_sel[1] ? 32'h0000_0000 : data_i[607:576];
    assign PE_19_sub_b = PE_19_sub_data_sel[1] ? 32'h0000_0000 : data_i[639:608];
    assign PE_20_sub_b = PE_20_sub_data_sel[1] ? 32'h0000_0000 : data_i[671:640];
    assign PE_21_sub_b = PE_21_sub_data_sel[1] ? 32'h0000_0000 : data_i[703:672];
    assign PE_22_sub_b = PE_22_sub_data_sel[1] ? 32'h0000_0000 : data_i[735:704];
    assign PE_23_sub_b = PE_23_sub_data_sel[1] ? 32'h0000_0000 : data_i[767:736];
    assign PE_24_sub_b = PE_24_sub_data_sel[1] ? 32'h0000_0000 : data_i[799:768];
    assign PE_25_sub_b = PE_25_sub_data_sel[1] ? 32'h0000_0000 : data_i[831:800];
    assign PE_26_sub_b = PE_26_sub_data_sel[1] ? 32'h0000_0000 : data_i[863:832];
    assign PE_27_sub_b = PE_27_sub_data_sel[1] ? 32'h0000_0000 : data_i[895:864];
    assign PE_28_sub_b = PE_28_sub_data_sel[1] ? 32'h0000_0000 : data_i[927:896];
    assign PE_29_sub_b = PE_29_sub_data_sel[1] ? 32'h0000_0000 : data_i[959:928];
    assign PE_30_sub_b = PE_30_sub_data_sel[1] ? 32'h0000_0000 : data_i[991:960];
    assign PE_31_sub_b = PE_31_sub_data_sel[1] ? 32'h0000_0000 : data_i[1023:992];
    assign PE_32_sub_b = PE_32_sub_data_sel[1] ? 32'h0000_0000 : data_i[1055:1024];
    assign PE_33_sub_b = PE_33_sub_data_sel[1] ? 32'h0000_0000 : data_i[1087:1056];
    assign PE_34_sub_b = PE_34_sub_data_sel[1] ? 32'h0000_0000 : data_i[1119:1088];
    assign PE_35_sub_b = PE_35_sub_data_sel[1] ? 32'h0000_0000 : data_i[1151:1120];
    assign PE_36_sub_b = PE_36_sub_data_sel[1] ? 32'h0000_0000 : data_i[1183:1152];
    assign PE_37_sub_b = PE_37_sub_data_sel[1] ? 32'h0000_0000 : data_i[1215:1184];
    assign PE_38_sub_b = PE_38_sub_data_sel[1] ? 32'h0000_0000 : data_i[1247:1216];
    assign PE_39_sub_b = PE_39_sub_data_sel[1] ? 32'h0000_0000 : data_i[1279:1248];
    assign PE_40_sub_b = PE_40_sub_data_sel[1] ? 32'h0000_0000 : data_i[1311:1280];
    assign PE_41_sub_b = PE_41_sub_data_sel[1] ? 32'h0000_0000 : data_i[1343:1312];
    assign PE_42_sub_b = PE_42_sub_data_sel[1] ? 32'h0000_0000 : data_i[1375:1344];
    assign PE_43_sub_b = PE_43_sub_data_sel[1] ? 32'h0000_0000 : data_i[1407:1376];
    assign PE_44_sub_b = PE_44_sub_data_sel[1] ? 32'h0000_0000 : data_i[1439:1408];
    assign PE_45_sub_b = PE_45_sub_data_sel[1] ? 32'h0000_0000 : data_i[1471:1440];
    assign PE_46_sub_b = PE_46_sub_data_sel[1] ? 32'h0000_0000 : data_i[1503:1472];
    assign PE_47_sub_b = PE_47_sub_data_sel[1] ? 32'h0000_0000 : data_i[1535:1504];
    assign PE_48_sub_b = PE_48_sub_data_sel[1] ? 32'h0000_0000 : data_i[1567:1536];
    assign PE_49_sub_b = PE_49_sub_data_sel[1] ? 32'h0000_0000 : data_i[1599:1568];
    assign PE_50_sub_b = PE_50_sub_data_sel[1] ? 32'h0000_0000 : data_i[1631:1600];
    assign PE_51_sub_b = PE_51_sub_data_sel[1] ? 32'h0000_0000 : data_i[1663:1632];
    assign PE_52_sub_b = PE_52_sub_data_sel[1] ? 32'h0000_0000 : data_i[1695:1664];
    assign PE_53_sub_b = PE_53_sub_data_sel[1] ? 32'h0000_0000 : data_i[1727:1696];
    assign PE_54_sub_b = PE_54_sub_data_sel[1] ? 32'h0000_0000 : data_i[1759:1728];
    assign PE_55_sub_b = PE_55_sub_data_sel[1] ? 32'h0000_0000 : data_i[1791:1760];
    assign PE_56_sub_b = PE_56_sub_data_sel[1] ? 32'h0000_0000 : data_i[1823:1792];
    assign PE_57_sub_b = PE_57_sub_data_sel[1] ? 32'h0000_0000 : data_i[1855:1824];
    assign PE_58_sub_b = PE_58_sub_data_sel[1] ? 32'h0000_0000 : data_i[1887:1856];
    assign PE_59_sub_b = PE_59_sub_data_sel[1] ? 32'h0000_0000 : data_i[1919:1888];
    assign PE_60_sub_b = PE_60_sub_data_sel[1] ? 32'h0000_0000 : data_i[1951:1920];
    assign PE_61_sub_b = PE_61_sub_data_sel[1] ? 32'h0000_0000 : data_i[1983:1952];
    assign PE_62_sub_b = PE_62_sub_data_sel[1] ? 32'h0000_0000 : data_i[2015:1984];
    assign PE_63_sub_b = PE_63_sub_data_sel[1] ? 32'h0000_0000 : data_i[2047:2016];
    assign PE_64_sub_b = PE_64_sub_data_sel[1] ? 32'h0000_0000 : data_i[2079:2048];
    assign PE_65_sub_b = PE_65_sub_data_sel[1] ? 32'h0000_0000 : data_i[2111:2080];
    assign PE_66_sub_b = PE_66_sub_data_sel[1] ? 32'h0000_0000 : data_i[2143:2112];
    assign PE_67_sub_b = PE_67_sub_data_sel[1] ? 32'h0000_0000 : data_i[2175:2144];
    assign PE_68_sub_b = PE_68_sub_data_sel[1] ? 32'h0000_0000 : data_i[2207:2176];
    assign PE_69_sub_b = PE_69_sub_data_sel[1] ? 32'h0000_0000 : data_i[2239:2208];
    assign PE_70_sub_b = PE_70_sub_data_sel[1] ? 32'h0000_0000 : data_i[2271:2240];
    assign PE_71_sub_b = PE_71_sub_data_sel[1] ? 32'h0000_0000 : data_i[2303:2272];
    assign PE_72_sub_b = PE_72_sub_data_sel[1] ? 32'h0000_0000 : data_i[2335:2304];
    assign PE_73_sub_b = PE_73_sub_data_sel[1] ? 32'h0000_0000 : data_i[2367:2336];
    assign PE_74_sub_b = PE_74_sub_data_sel[1] ? 32'h0000_0000 : data_i[2399:2368];
    assign PE_75_sub_b = PE_75_sub_data_sel[1] ? 32'h0000_0000 : data_i[2431:2400];
    assign PE_76_sub_b = PE_76_sub_data_sel[1] ? 32'h0000_0000 : data_i[2463:2432];
    assign PE_77_sub_b = PE_77_sub_data_sel[1] ? 32'h0000_0000 : data_i[2495:2464];
    assign PE_78_sub_b = PE_78_sub_data_sel[1] ? 32'h0000_0000 : data_i[2527:2496];
    assign PE_79_sub_b = PE_79_sub_data_sel[1] ? 32'h0000_0000 : data_i[2559:2528];
    assign PE_80_sub_b = PE_80_sub_data_sel[1] ? 32'h0000_0000 : data_i[2591:2560];
    assign PE_81_sub_b = PE_81_sub_data_sel[1] ? 32'h0000_0000 : data_i[2623:2592];
    assign PE_82_sub_b = PE_82_sub_data_sel[1] ? 32'h0000_0000 : data_i[2655:2624];
    assign PE_83_sub_b = PE_83_sub_data_sel[1] ? 32'h0000_0000 : data_i[2687:2656];
    assign PE_84_sub_b = PE_84_sub_data_sel[1] ? 32'h0000_0000 : data_i[2719:2688];
    assign PE_85_sub_b = PE_85_sub_data_sel[1] ? 32'h0000_0000 : data_i[2751:2720];
    assign PE_86_sub_b = PE_86_sub_data_sel[1] ? 32'h0000_0000 : data_i[2783:2752];
    assign PE_87_sub_b = PE_87_sub_data_sel[1] ? 32'h0000_0000 : data_i[2815:2784];
    assign PE_88_sub_b = PE_88_sub_data_sel[1] ? 32'h0000_0000 : data_i[2847:2816];
    assign PE_89_sub_b = PE_89_sub_data_sel[1] ? 32'h0000_0000 : data_i[2879:2848];
    assign PE_90_sub_b = PE_90_sub_data_sel[1] ? 32'h0000_0000 : data_i[2911:2880];
    assign PE_91_sub_b = PE_91_sub_data_sel[1] ? 32'h0000_0000 : data_i[2943:2912];
    assign PE_92_sub_b = PE_92_sub_data_sel[1] ? 32'h0000_0000 : data_i[2975:2944];
    assign PE_93_sub_b = PE_93_sub_data_sel[1] ? 32'h0000_0000 : data_i[3007:2976];
    assign PE_94_sub_b = PE_94_sub_data_sel[1] ? 32'h0000_0000 : data_i[3039:3008];
    assign PE_95_sub_b = PE_95_sub_data_sel[1] ? 32'h0000_0000 : data_i[3071:3040];
    assign PE_96_sub_b = PE_96_sub_data_sel[1] ? 32'h0000_0000 : data_i[3103:3072];
    assign PE_97_sub_b = PE_97_sub_data_sel[1] ? 32'h0000_0000 : data_i[3135:3104];
    assign PE_98_sub_b = PE_98_sub_data_sel[1] ? 32'h0000_0000 : data_i[3167:3136];
    assign PE_99_sub_b = PE_99_sub_data_sel[1] ? 32'h0000_0000 : data_i[3199:3168];
    assign PE_100_sub_b = PE_100_sub_data_sel[1] ? 32'h0000_0000 : data_i[3231:3200];
    assign PE_101_sub_b = PE_101_sub_data_sel[1] ? 32'h0000_0000 : data_i[3263:3232];
    assign PE_102_sub_b = PE_102_sub_data_sel[1] ? 32'h0000_0000 : data_i[3295:3264];
    assign PE_103_sub_b = PE_103_sub_data_sel[1] ? 32'h0000_0000 : data_i[3327:3296];
    assign PE_104_sub_b = PE_104_sub_data_sel[1] ? 32'h0000_0000 : data_i[3359:3328];
    assign PE_105_sub_b = PE_105_sub_data_sel[1] ? 32'h0000_0000 : data_i[3391:3360];
    assign PE_106_sub_b = PE_106_sub_data_sel[1] ? 32'h0000_0000 : data_i[3423:3392];
    assign PE_107_sub_b = PE_107_sub_data_sel[1] ? 32'h0000_0000 : data_i[3455:3424];
    assign PE_108_sub_b = PE_108_sub_data_sel[1] ? 32'h0000_0000 : data_i[3487:3456];
    assign PE_109_sub_b = PE_109_sub_data_sel[1] ? 32'h0000_0000 : data_i[3519:3488];
    assign PE_110_sub_b = PE_110_sub_data_sel[1] ? 32'h0000_0000 : data_i[3551:3520];
    assign PE_111_sub_b = PE_111_sub_data_sel[1] ? 32'h0000_0000 : data_i[3583:3552];
    assign PE_112_sub_b = PE_112_sub_data_sel[1] ? 32'h0000_0000 : data_i[3615:3584];
    assign PE_113_sub_b = PE_113_sub_data_sel[1] ? 32'h0000_0000 : data_i[3647:3616];
    assign PE_114_sub_b = PE_114_sub_data_sel[1] ? 32'h0000_0000 : data_i[3679:3648];
    assign PE_115_sub_b = PE_115_sub_data_sel[1] ? 32'h0000_0000 : data_i[3711:3680];
    assign PE_116_sub_b = PE_116_sub_data_sel[1] ? 32'h0000_0000 : data_i[3743:3712];
    assign PE_117_sub_b = PE_117_sub_data_sel[1] ? 32'h0000_0000 : data_i[3775:3744];
    assign PE_118_sub_b = PE_118_sub_data_sel[1] ? 32'h0000_0000 : data_i[3807:3776];
    assign PE_119_sub_b = PE_119_sub_data_sel[1] ? 32'h0000_0000 : data_i[3939:3808];
    assign PE_120_sub_b = PE_120_sub_data_sel[1] ? 32'h0000_0000 : data_i[3871:3840];
    assign PE_121_sub_b = PE_121_sub_data_sel[1] ? 32'h0000_0000 : data_i[3903:3872];
    assign PE_122_sub_b = PE_122_sub_data_sel[1] ? 32'h0000_0000 : data_i[3935:3904];
    assign PE_123_sub_b = PE_123_sub_data_sel[1] ? 32'h0000_0000 : data_i[3967:3936];
    assign PE_124_sub_b = PE_124_sub_data_sel[1] ? 32'h0000_0000 : data_i[3999:3968];
    assign PE_125_sub_b = PE_125_sub_data_sel[1] ? 32'h0000_0000 : data_i[4031:4000];
    assign PE_126_sub_b = PE_126_sub_data_sel[1] ? 32'h0000_0000 : data_i[4063:4032];
    assign PE_127_sub_b = PE_127_sub_data_sel[1] ? 32'h0000_0000 : data_i[4095:4064];	
	
	// sub_res_o, Latency = 12
	// mul_res_o, Latency = 12 + 9 = 21
	
Distance_Calc_Element inst_PE_0 (
    .clk_i(clk_i),	
	.sub_a_i(PE_0_sub_a),
	.sub_b_i(PE_0_sub_b),
	.mul_coef_i(non_prin_coef[31:0]),
    .mul_data_sel_i(PE_0_mul_data_sel),
	.sub_res_o(PE_0_sub_res),	
	.mul_res_o(PE_0_mul_res)
    );

Distance_Calc_Element inst_PE_1 (
    .clk_i(clk_i),	
	.sub_a_i(PE_1_sub_a),
	.sub_b_i(PE_1_sub_b),
	.mul_coef_i(non_prin_coef[63:32]),
    .mul_data_sel_i(PE_1_mul_data_sel),	
	.sub_res_o(PE_1_sub_res),	
	.mul_res_o(PE_1_mul_res)
    );

Distance_Calc_Element inst_PE_2 (
    .clk_i(clk_i),	
	.sub_a_i(PE_2_sub_a),
	.sub_b_i(PE_2_sub_b),
	.mul_coef_i(non_prin_coef[95:64]),
    .mul_data_sel_i(PE_2_mul_data_sel),
	.sub_res_o(PE_2_sub_res),	
	.mul_res_o(PE_2_mul_res)
    );

Distance_Calc_Element inst_PE_3 (
    .clk_i(clk_i),	
	.sub_a_i(PE_3_sub_a),
	.sub_b_i(PE_3_sub_b),
	.mul_coef_i(non_prin_coef[127:96]),
    .mul_data_sel_i(PE_3_mul_data_sel),
	.sub_res_o(PE_3_sub_res),
	.mul_res_o(PE_3_mul_res)
    );

Distance_Calc_Element inst_PE_4 (
    .clk_i(clk_i),	
	.sub_a_i(PE_4_sub_a),
	.sub_b_i(PE_4_sub_b),
	.mul_coef_i(non_prin_coef[159:128]),
    .mul_data_sel_i(PE_4_mul_data_sel),
	.sub_res_o(PE_4_sub_res),
	.mul_res_o(PE_4_mul_res)
    );

Distance_Calc_Element inst_PE_5 (
    .clk_i(clk_i),	
	.sub_a_i(PE_5_sub_a),
	.sub_b_i(PE_5_sub_b),
	.mul_coef_i(non_prin_coef[191:160]),
    .mul_data_sel_i(PE_5_mul_data_sel),
	.sub_res_o(PE_5_sub_res),
	.mul_res_o(PE_5_mul_res)
    );
	
Distance_Calc_Element inst_PE_6 (
    .clk_i(clk_i),	
	.sub_a_i(PE_6_sub_a),
	.sub_b_i(PE_6_sub_b),
	.mul_coef_i(non_prin_coef[223:192]),
    .mul_data_sel_i(PE_6_mul_data_sel),
	.sub_res_o(PE_6_sub_res),
	.mul_res_o(PE_6_mul_res)
    );

Distance_Calc_Element inst_PE_7 (
    .clk_i(clk_i),	
	.sub_a_i(PE_7_sub_a),
	.sub_b_i(PE_7_sub_b),
	.mul_coef_i(non_prin_coef[255:224]),
    .mul_data_sel_i(PE_7_mul_data_sel),
	.sub_res_o(PE_7_sub_res),
	.mul_res_o(PE_7_mul_res)
    );

Distance_Calc_Element inst_PE_8 (
    .clk_i(clk_i),	
	.sub_a_i(PE_8_sub_a),
	.sub_b_i(PE_8_sub_b),
	.mul_coef_i(non_prin_coef[287:256]),
    .mul_data_sel_i(PE_8_mul_data_sel),
	.sub_res_o(PE_8_sub_res),
	.mul_res_o(PE_8_mul_res)
    );

Distance_Calc_Element inst_PE_9 (
    .clk_i(clk_i),	
	.sub_a_i(PE_9_sub_a),
	.sub_b_i(PE_9_sub_b),
	.mul_coef_i(non_prin_coef[319:288]),
    .mul_data_sel_i(PE_9_mul_data_sel),
	.sub_res_o(PE_9_sub_res),
	.mul_res_o(PE_9_mul_res)
    );	

Distance_Calc_Element inst_PE_10 (
    .clk_i(clk_i),	
	.sub_a_i(PE_10_sub_a),
	.sub_b_i(PE_10_sub_b),
	.mul_coef_i(non_prin_coef[351:320]),
    .mul_data_sel_i(PE_10_mul_data_sel),
	.sub_res_o(PE_10_sub_res),
	.mul_res_o(PE_10_mul_res)
    );

Distance_Calc_Element inst_PE_11 (
    .clk_i(clk_i),	
	.sub_a_i(PE_11_sub_a),
	.sub_b_i(PE_11_sub_b),
	.mul_coef_i(non_prin_coef[383:352]),
    .mul_data_sel_i(PE_11_mul_data_sel),
	.sub_res_o(PE_11_sub_res),
	.mul_res_o(PE_11_mul_res)
    );

Distance_Calc_Element inst_PE_12 (
    .clk_i(clk_i),	
	.sub_a_i(PE_12_sub_a),
	.sub_b_i(PE_12_sub_b),
	.mul_coef_i(non_prin_coef[415:384]),
    .mul_data_sel_i(PE_12_mul_data_sel),
	.sub_res_o(PE_12_sub_res),
	.mul_res_o(PE_12_mul_res)
    );

Distance_Calc_Element inst_PE_13 (
    .clk_i(clk_i),	
	.sub_a_i(PE_13_sub_a),
	.sub_b_i(PE_13_sub_b),
	.mul_coef_i(non_prin_coef[447:416]),
    .mul_data_sel_i(PE_13_mul_data_sel),
	.sub_res_o(PE_13_sub_res),
	.mul_res_o(PE_13_mul_res)
    );

Distance_Calc_Element inst_PE_14 (
    .clk_i(clk_i),	
	.sub_a_i(PE_14_sub_a),
	.sub_b_i(PE_14_sub_b),
	.mul_coef_i(non_prin_coef[479:448]),
    .mul_data_sel_i(PE_14_mul_data_sel),
	.sub_res_o(PE_14_sub_res),
	.mul_res_o(PE_14_mul_res)
    );

Distance_Calc_Element inst_PE_15 (
    .clk_i(clk_i),	
	.sub_a_i(PE_15_sub_a),
	.sub_b_i(PE_15_sub_b),
	.mul_coef_i(non_prin_coef[511:480]),
    .mul_data_sel_i(PE_15_mul_data_sel),
	.sub_res_o(PE_15_sub_res),
	.mul_res_o(PE_15_mul_res)
    );
	
Distance_Calc_Element inst_PE_16 (
    .clk_i(clk_i),	
	.sub_a_i(PE_16_sub_a),
	.sub_b_i(PE_16_sub_b),
	.mul_coef_i(non_prin_coef[543:512]),
    .mul_data_sel_i(PE_16_mul_data_sel),
	.sub_res_o(PE_16_sub_res),
	.mul_res_o(PE_16_mul_res)
    );

Distance_Calc_Element inst_PE_17 (
    .clk_i(clk_i),	
	.sub_a_i(PE_17_sub_a),
	.sub_b_i(PE_17_sub_b),
	.mul_coef_i(non_prin_coef[575:544]),
    .mul_data_sel_i(PE_17_mul_data_sel),
	.sub_res_o(PE_17_sub_res),
	.mul_res_o(PE_17_mul_res)
    );

Distance_Calc_Element inst_PE_18 (
    .clk_i(clk_i),	
	.sub_a_i(PE_18_sub_a),
	.sub_b_i(PE_18_sub_b),
	.mul_coef_i(non_prin_coef[607:576]),
    .mul_data_sel_i(PE_18_mul_data_sel),
	.sub_res_o(PE_18_sub_res),
	.mul_res_o(PE_18_mul_res)
    );

Distance_Calc_Element inst_PE_19 (
    .clk_i(clk_i),	
	.sub_a_i(PE_19_sub_a),
	.sub_b_i(PE_19_sub_b),
	.mul_coef_i(non_prin_coef[639:608]),
    .mul_data_sel_i(PE_19_mul_data_sel),
	.sub_res_o(PE_19_sub_res),
	.mul_res_o(PE_19_mul_res)
    );	

Distance_Calc_Element inst_PE_20 (
    .clk_i(clk_i),	
	.sub_a_i(PE_20_sub_a),
	.sub_b_i(PE_20_sub_b),
	.mul_coef_i(non_prin_coef[671:640]),
    .mul_data_sel_i(PE_20_mul_data_sel),
	.sub_res_o(PE_20_sub_res),
	.mul_res_o(PE_20_mul_res)
    );

Distance_Calc_Element inst_PE_21 (
    .clk_i(clk_i),	
	.sub_a_i(PE_21_sub_a),
	.sub_b_i(PE_21_sub_b),
	.mul_coef_i(non_prin_coef[703:672]),
    .mul_data_sel_i(PE_21_mul_data_sel),
	.sub_res_o(PE_21_sub_res),
	.mul_res_o(PE_21_mul_res)
    );

Distance_Calc_Element inst_PE_22 (
    .clk_i(clk_i),	
	.sub_a_i(PE_22_sub_a),
	.sub_b_i(PE_22_sub_b),
	.mul_coef_i(non_prin_coef[735:704]),
    .mul_data_sel_i(PE_22_mul_data_sel),
	.sub_res_o(PE_22_sub_res),
	.mul_res_o(PE_22_mul_res)
    );

Distance_Calc_Element inst_PE_23 (
    .clk_i(clk_i),	
	.sub_a_i(PE_23_sub_a),
	.sub_b_i(PE_23_sub_b),
	.mul_coef_i(non_prin_coef[767:736]),
    .mul_data_sel_i(PE_23_mul_data_sel),
	.sub_res_o(PE_23_sub_res),
	.mul_res_o(PE_23_mul_res)
    );

Distance_Calc_Element inst_PE_24 (
    .clk_i(clk_i),	
	.sub_a_i(PE_24_sub_a),
	.sub_b_i(PE_24_sub_b),
	.mul_coef_i(non_prin_coef[799:768]),
    .mul_data_sel_i(PE_24_mul_data_sel),
	.sub_res_o(PE_24_sub_res),
	.mul_res_o(PE_24_mul_res)
    );

Distance_Calc_Element inst_PE_25 (
    .clk_i(clk_i),	
	.sub_a_i(PE_25_sub_a),
	.sub_b_i(PE_25_sub_b),
	.mul_coef_i(non_prin_coef[831:800]),
    .mul_data_sel_i(PE_25_mul_data_sel),
	.sub_res_o(PE_25_sub_res),
	.mul_res_o(PE_25_mul_res)
    );
	
Distance_Calc_Element inst_PE_26 (
    .clk_i(clk_i),	
	.sub_a_i(PE_26_sub_a),
	.sub_b_i(PE_26_sub_b),
	.mul_coef_i(non_prin_coef[863:832]),
    .mul_data_sel_i(PE_26_mul_data_sel),
	.sub_res_o(PE_26_sub_res),
	.mul_res_o(PE_26_mul_res)
    );

Distance_Calc_Element inst_PE_27 (
    .clk_i(clk_i),	
	.sub_a_i(PE_27_sub_a),
	.sub_b_i(PE_27_sub_b),
	.mul_coef_i(non_prin_coef[895:864]),
    .mul_data_sel_i(PE_27_mul_data_sel),
	.sub_res_o(PE_27_sub_res),
	.mul_res_o(PE_27_mul_res)
    );

Distance_Calc_Element inst_PE_28 (
    .clk_i(clk_i),	
	.sub_a_i(PE_28_sub_a),
	.sub_b_i(PE_28_sub_b),
	.mul_coef_i(non_prin_coef[927:896]),
    .mul_data_sel_i(PE_28_mul_data_sel),
	.sub_res_o(PE_28_sub_res),
	.mul_res_o(PE_28_mul_res)
    );

Distance_Calc_Element inst_PE_29 (
    .clk_i(clk_i),	
	.sub_a_i(PE_29_sub_a),
	.sub_b_i(PE_29_sub_b),
	.mul_coef_i(non_prin_coef[959:928]),
    .mul_data_sel_i(PE_29_mul_data_sel),
	.sub_res_o(PE_29_sub_res),
	.mul_res_o(PE_29_mul_res)
    );	
	
Distance_Calc_Element inst_PE_30 (
    .clk_i(clk_i),	
	.sub_a_i(PE_30_sub_a),
	.sub_b_i(PE_30_sub_b),
	.mul_coef_i(non_prin_coef[991:960]),
    .mul_data_sel_i(PE_30_mul_data_sel),
	.sub_res_o(PE_30_sub_res),
	.mul_res_o(PE_30_mul_res)
    );

Distance_Calc_Element inst_PE_31 (
    .clk_i(clk_i),	
	.sub_a_i(PE_31_sub_a),
	.sub_b_i(PE_31_sub_b),
	.mul_coef_i(non_prin_coef[1023:992]),
    .mul_data_sel_i(PE_31_mul_data_sel),
	.sub_res_o(PE_31_sub_res),
	.mul_res_o(PE_31_mul_res)
    );

Distance_Calc_Element inst_PE_32 (
    .clk_i(clk_i),	
	.sub_a_i(PE_32_sub_a),
	.sub_b_i(PE_32_sub_b),
	.mul_coef_i(non_prin_coef[1055:1024]),
    .mul_data_sel_i(PE_32_mul_data_sel),
	.sub_res_o(PE_32_sub_res),
	.mul_res_o(PE_32_mul_res)
    );

Distance_Calc_Element inst_PE_33 (
    .clk_i(clk_i),	
	.sub_a_i(PE_33_sub_a),
	.sub_b_i(PE_33_sub_b),
	.mul_coef_i(non_prin_coef[1087:1056]),
    .mul_data_sel_i(PE_33_mul_data_sel),
	.sub_res_o(PE_33_sub_res),
	.mul_res_o(PE_33_mul_res)
    );

Distance_Calc_Element inst_PE_34 (
    .clk_i(clk_i),	
	.sub_a_i(PE_34_sub_a),
	.sub_b_i(PE_34_sub_b),
	.mul_coef_i(non_prin_coef[1119:1088]),
    .mul_data_sel_i(PE_34_mul_data_sel),
	.sub_res_o(PE_34_sub_res),
	.mul_res_o(PE_34_mul_res)
    );

Distance_Calc_Element inst_PE_35 (
    .clk_i(clk_i),	
	.sub_a_i(PE_35_sub_a),
	.sub_b_i(PE_35_sub_b),
	.mul_coef_i(non_prin_coef[1151:1120]),
    .mul_data_sel_i(PE_35_mul_data_sel),
	.sub_res_o(PE_35_sub_res),
	.mul_res_o(PE_35_mul_res)
    );
	
Distance_Calc_Element inst_PE_36 (
    .clk_i(clk_i),	
	.sub_a_i(PE_36_sub_a),
	.sub_b_i(PE_36_sub_b),
	.mul_coef_i(non_prin_coef[1183:1152]),
    .mul_data_sel_i(PE_36_mul_data_sel),
	.sub_res_o(PE_36_sub_res),
	.mul_res_o(PE_36_mul_res)
    );

Distance_Calc_Element inst_PE_37 (
    .clk_i(clk_i),	
	.sub_a_i(PE_37_sub_a),
	.sub_b_i(PE_37_sub_b),
	.mul_coef_i(non_prin_coef[1215:1184]),
    .mul_data_sel_i(PE_37_mul_data_sel),
	.sub_res_o(PE_37_sub_res),
	.mul_res_o(PE_37_mul_res)
    );

Distance_Calc_Element inst_PE_38 (
    .clk_i(clk_i),	
	.sub_a_i(PE_38_sub_a),
	.sub_b_i(PE_38_sub_b),
	.mul_coef_i(non_prin_coef[1247:1216]),
    .mul_data_sel_i(PE_38_mul_data_sel),
	.sub_res_o(PE_38_sub_res),
	.mul_res_o(PE_38_mul_res)
    );

Distance_Calc_Element inst_PE_39 (
    .clk_i(clk_i),	
	.sub_a_i(PE_39_sub_a),
	.sub_b_i(PE_39_sub_b),
	.mul_coef_i(non_prin_coef[1279:1248]),
    .mul_data_sel_i(PE_39_mul_data_sel),
	.sub_res_o(PE_39_sub_res),
	.mul_res_o(PE_39_mul_res)
    );	

Distance_Calc_Element inst_PE_40 (
    .clk_i(clk_i),	
	.sub_a_i(PE_40_sub_a),
	.sub_b_i(PE_40_sub_b),
	.mul_coef_i(non_prin_coef[1311:1280]),
    .mul_data_sel_i(PE_40_mul_data_sel),
	.sub_res_o(PE_40_sub_res),
	.mul_res_o(PE_40_mul_res)
    );

Distance_Calc_Element inst_PE_41 (
    .clk_i(clk_i),	
	.sub_a_i(PE_41_sub_a),
	.sub_b_i(PE_41_sub_b),
	.mul_coef_i(non_prin_coef[1343:1312]),
    .mul_data_sel_i(PE_41_mul_data_sel),
	.sub_res_o(PE_41_sub_res),
	.mul_res_o(PE_41_mul_res)
    );

Distance_Calc_Element inst_PE_42 (
    .clk_i(clk_i),	
	.sub_a_i(PE_42_sub_a),
	.sub_b_i(PE_42_sub_b),
	.mul_coef_i(non_prin_coef[1375:1344]),
    .mul_data_sel_i(PE_42_mul_data_sel),
	.sub_res_o(PE_42_sub_res),
	.mul_res_o(PE_42_mul_res)
    );

Distance_Calc_Element inst_PE_43 (
    .clk_i(clk_i),	
	.sub_a_i(PE_43_sub_a),
	.sub_b_i(PE_43_sub_b),
	.mul_coef_i(non_prin_coef[1407:1376]),
    .mul_data_sel_i(PE_43_mul_data_sel),
	.sub_res_o(PE_43_sub_res),
	.mul_res_o(PE_43_mul_res)
    );

Distance_Calc_Element inst_PE_44 (
    .clk_i(clk_i),	
	.sub_a_i(PE_44_sub_a),
	.sub_b_i(PE_44_sub_b),
	.mul_coef_i(non_prin_coef[1439:1408]),
    .mul_data_sel_i(PE_44_mul_data_sel),
	.sub_res_o(PE_44_sub_res),
	.mul_res_o(PE_44_mul_res)
    );

Distance_Calc_Element inst_PE_45 (
    .clk_i(clk_i),	
	.sub_a_i(PE_45_sub_a),
	.sub_b_i(PE_45_sub_b),
	.mul_coef_i(non_prin_coef[1471:1440]),
    .mul_data_sel_i(PE_45_mul_data_sel),
	.sub_res_o(PE_45_sub_res),
	.mul_res_o(PE_45_mul_res)
    );
	
Distance_Calc_Element inst_PE_46 (
    .clk_i(clk_i),	
	.sub_a_i(PE_46_sub_a),
	.sub_b_i(PE_46_sub_b),
	.mul_coef_i(non_prin_coef[1503:1472]),
    .mul_data_sel_i(PE_46_mul_data_sel),
	.sub_res_o(PE_46_sub_res),
	.mul_res_o(PE_46_mul_res)
    );

Distance_Calc_Element inst_PE_47 (
    .clk_i(clk_i),	
	.sub_a_i(PE_47_sub_a),
	.sub_b_i(PE_47_sub_b),
	.mul_coef_i(non_prin_coef[1535:1504]),
    .mul_data_sel_i(PE_47_mul_data_sel),
	.sub_res_o(PE_47_sub_res),
	.mul_res_o(PE_47_mul_res)
    );

Distance_Calc_Element inst_PE_48 (
    .clk_i(clk_i),	
	.sub_a_i(PE_48_sub_a),
	.sub_b_i(PE_48_sub_b),
	.mul_coef_i(non_prin_coef[1567:1536]),
    .mul_data_sel_i(PE_48_mul_data_sel),
	.sub_res_o(PE_48_sub_res),
	.mul_res_o(PE_48_mul_res)
    );

Distance_Calc_Element inst_PE_49 (
    .clk_i(clk_i),	
	.sub_a_i(PE_49_sub_a),
	.sub_b_i(PE_49_sub_b),
	.mul_coef_i(non_prin_coef[1599:1568]),
    .mul_data_sel_i(PE_49_mul_data_sel),
	.sub_res_o(PE_49_sub_res),
	.mul_res_o(PE_49_mul_res)
    );	

Distance_Calc_Element inst_PE_50 (
    .clk_i(clk_i),	
	.sub_a_i(PE_50_sub_a),
	.sub_b_i(PE_50_sub_b),
	.mul_coef_i(non_prin_coef[1631:1600]),
    .mul_data_sel_i(PE_50_mul_data_sel),
	.sub_res_o(PE_50_sub_res),
	.mul_res_o(PE_50_mul_res)
    );

Distance_Calc_Element inst_PE_51 (
    .clk_i(clk_i),	
	.sub_a_i(PE_51_sub_a),
	.sub_b_i(PE_51_sub_b),
	.mul_coef_i(non_prin_coef[1663:1632]),
    .mul_data_sel_i(PE_51_mul_data_sel),
	.sub_res_o(PE_51_sub_res),
	.mul_res_o(PE_51_mul_res)
    );

Distance_Calc_Element inst_PE_52 (
    .clk_i(clk_i),	
	.sub_a_i(PE_52_sub_a),
	.sub_b_i(PE_52_sub_b),
	.mul_coef_i(non_prin_coef[1695:1664]),
    .mul_data_sel_i(PE_52_mul_data_sel),
	.sub_res_o(PE_52_sub_res),
	.mul_res_o(PE_52_mul_res)
    );

Distance_Calc_Element inst_PE_53 (
    .clk_i(clk_i),	
	.sub_a_i(PE_53_sub_a),
	.sub_b_i(PE_53_sub_b),
	.mul_coef_i(non_prin_coef[1727:1696]),
    .mul_data_sel_i(PE_53_mul_data_sel),
	.sub_res_o(PE_53_sub_res),
	.mul_res_o(PE_53_mul_res)
    );

Distance_Calc_Element inst_PE_54 (
    .clk_i(clk_i),	
	.sub_a_i(PE_54_sub_a),
	.sub_b_i(PE_54_sub_b),
	.mul_coef_i(non_prin_coef[1759:1728]),
    .mul_data_sel_i(PE_54_mul_data_sel),
	.sub_res_o(PE_54_sub_res),
	.mul_res_o(PE_54_mul_res)
    );

Distance_Calc_Element inst_PE_55 (
    .clk_i(clk_i),	
	.sub_a_i(PE_55_sub_a),
	.sub_b_i(PE_55_sub_b),
	.mul_coef_i(non_prin_coef[1791:1760]),
    .mul_data_sel_i(PE_55_mul_data_sel),
	.sub_res_o(PE_55_sub_res),
	.mul_res_o(PE_55_mul_res)
    );
	
Distance_Calc_Element inst_PE_56 (
    .clk_i(clk_i),	
	.sub_a_i(PE_56_sub_a),
	.sub_b_i(PE_56_sub_b),
	.mul_coef_i(non_prin_coef[1823:1792]),
    .mul_data_sel_i(PE_56_mul_data_sel),
	.sub_res_o(PE_56_sub_res),
	.mul_res_o(PE_56_mul_res)
    );

Distance_Calc_Element inst_PE_57 (
    .clk_i(clk_i),	
	.sub_a_i(PE_57_sub_a),
	.sub_b_i(PE_57_sub_b),
	.mul_coef_i(non_prin_coef[1855:1824]),
    .mul_data_sel_i(PE_57_mul_data_sel),
	.sub_res_o(PE_57_sub_res),
	.mul_res_o(PE_57_mul_res)
    );

Distance_Calc_Element inst_PE_58 (
    .clk_i(clk_i),	
	.sub_a_i(PE_58_sub_a),
	.sub_b_i(PE_58_sub_b),
	.mul_coef_i(non_prin_coef[1887:1856]),
    .mul_data_sel_i(PE_58_mul_data_sel),
	.sub_res_o(PE_58_sub_res),
	.mul_res_o(PE_58_mul_res)
    );

Distance_Calc_Element inst_PE_59 (
    .clk_i(clk_i),	
	.sub_a_i(PE_59_sub_a),
	.sub_b_i(PE_59_sub_b),
	.mul_coef_i(non_prin_coef[1919:1888]),
    .mul_data_sel_i(PE_59_mul_data_sel),
	.sub_res_o(PE_59_sub_res),
	.mul_res_o(PE_59_mul_res)
    );		

Distance_Calc_Element inst_PE_60 (
    .clk_i(clk_i),	
	.sub_a_i(PE_60_sub_a),
	.sub_b_i(PE_60_sub_b),
	.mul_coef_i(non_prin_coef[1951:1920]),
    .mul_data_sel_i(PE_60_mul_data_sel),
	.sub_res_o(PE_60_sub_res),
	.mul_res_o(PE_60_mul_res)
    );

Distance_Calc_Element inst_PE_61 (
    .clk_i(clk_i),	
	.sub_a_i(PE_61_sub_a),
	.sub_b_i(PE_61_sub_b),
	.mul_coef_i(non_prin_coef[1983:1952]),
    .mul_data_sel_i(PE_61_mul_data_sel),
	.sub_res_o(PE_61_sub_res),
	.mul_res_o(PE_61_mul_res)
    );

Distance_Calc_Element inst_PE_62 (
    .clk_i(clk_i),	
	.sub_a_i(PE_62_sub_a),
	.sub_b_i(PE_62_sub_b),
	.mul_coef_i(non_prin_coef[2015:1984]),
    .mul_data_sel_i(PE_62_mul_data_sel),
	.sub_res_o(PE_62_sub_res),
	.mul_res_o(PE_62_mul_res)
    );

Distance_Calc_Element inst_PE_63 (
    .clk_i(clk_i),	
	.sub_a_i(PE_63_sub_a),
	.sub_b_i(PE_63_sub_b),
	.mul_coef_i(non_prin_coef[2047:2016]),
    .mul_data_sel_i(PE_63_mul_data_sel),
	.sub_res_o(PE_63_sub_res),
	.mul_res_o(PE_63_mul_res)
    );

Distance_Calc_Element inst_PE_64 (
    .clk_i(clk_i),	
	.sub_a_i(PE_64_sub_a),
	.sub_b_i(PE_64_sub_b),
	.mul_coef_i(non_prin_coef[2079:2048]),
    .mul_data_sel_i(PE_64_mul_data_sel),
	.sub_res_o(PE_64_sub_res),
	.mul_res_o(PE_64_mul_res)
    );

Distance_Calc_Element inst_PE_65 (
    .clk_i(clk_i),	
	.sub_a_i(PE_65_sub_a),
	.sub_b_i(PE_65_sub_b),
	.mul_coef_i(non_prin_coef[2111:2080]),
    .mul_data_sel_i(PE_65_mul_data_sel),
	.sub_res_o(PE_65_sub_res),
	.mul_res_o(PE_65_mul_res)
    );
	
Distance_Calc_Element inst_PE_66 (
    .clk_i(clk_i),	
	.sub_a_i(PE_66_sub_a),
	.sub_b_i(PE_66_sub_b),
	.mul_coef_i(non_prin_coef[2143:2112]),
    .mul_data_sel_i(PE_66_mul_data_sel),
	.sub_res_o(PE_66_sub_res),
	.mul_res_o(PE_66_mul_res)
    );

Distance_Calc_Element inst_PE_67 (
    .clk_i(clk_i),	
	.sub_a_i(PE_67_sub_a),
	.sub_b_i(PE_67_sub_b),
	.mul_coef_i(non_prin_coef[2175:2144]),
    .mul_data_sel_i(PE_67_mul_data_sel),
	.sub_res_o(PE_67_sub_res),
	.mul_res_o(PE_67_mul_res)
    );

Distance_Calc_Element inst_PE_68 (
    .clk_i(clk_i),	
	.sub_a_i(PE_68_sub_a),
	.sub_b_i(PE_68_sub_b),
	.mul_coef_i(non_prin_coef[2207:2176]),
    .mul_data_sel_i(PE_68_mul_data_sel),
	.sub_res_o(PE_68_sub_res),
	.mul_res_o(PE_68_mul_res)
    );

Distance_Calc_Element inst_PE_69 (
    .clk_i(clk_i),	
	.sub_a_i(PE_69_sub_a),
	.sub_b_i(PE_69_sub_b),
	.mul_coef_i(non_prin_coef[2239:2208]),
    .mul_data_sel_i(PE_69_mul_data_sel),
	.sub_res_o(PE_69_sub_res),
	.mul_res_o(PE_69_mul_res)
    );	

Distance_Calc_Element inst_PE_70 (
    .clk_i(clk_i),	
	.sub_a_i(PE_70_sub_a),
	.sub_b_i(PE_70_sub_b),
	.mul_coef_i(non_prin_coef[2271:2240]),
    .mul_data_sel_i(PE_70_mul_data_sel),
	.sub_res_o(PE_70_sub_res),
	.mul_res_o(PE_70_mul_res)
    );

Distance_Calc_Element inst_PE_71 (
    .clk_i(clk_i),	
	.sub_a_i(PE_71_sub_a),
	.sub_b_i(PE_71_sub_b),
	.mul_coef_i(non_prin_coef[2303:2272]),
    .mul_data_sel_i(PE_71_mul_data_sel),
	.sub_res_o(PE_71_sub_res),
	.mul_res_o(PE_71_mul_res)
    );

Distance_Calc_Element inst_PE_72 (
    .clk_i(clk_i),	
	.sub_a_i(PE_72_sub_a),
	.sub_b_i(PE_72_sub_b),
	.mul_coef_i(non_prin_coef[2335:2304]),
    .mul_data_sel_i(PE_72_mul_data_sel),
	.sub_res_o(PE_72_sub_res),
	.mul_res_o(PE_72_mul_res)
    );

Distance_Calc_Element inst_PE_73 (
    .clk_i(clk_i),	
	.sub_a_i(PE_73_sub_a),
	.sub_b_i(PE_73_sub_b),
	.mul_coef_i(non_prin_coef[2367:2336]),
    .mul_data_sel_i(PE_73_mul_data_sel),
	.sub_res_o(PE_73_sub_res),
	.mul_res_o(PE_73_mul_res)
    );

Distance_Calc_Element inst_PE_74 (
    .clk_i(clk_i),	
	.sub_a_i(PE_74_sub_a),
	.sub_b_i(PE_74_sub_b),
	.mul_coef_i(non_prin_coef[2399:2368]),
    .mul_data_sel_i(PE_74_mul_data_sel),
	.sub_res_o(PE_74_sub_res),
	.mul_res_o(PE_74_mul_res)
    );

Distance_Calc_Element inst_PE_75 (
    .clk_i(clk_i),	
	.sub_a_i(PE_75_sub_a),
	.sub_b_i(PE_75_sub_b),
	.mul_coef_i(non_prin_coef[2431:2400]),
    .mul_data_sel_i(PE_75_mul_data_sel),
	.sub_res_o(PE_75_sub_res),
	.mul_res_o(PE_75_mul_res)
    );
	
Distance_Calc_Element inst_PE_76 (
    .clk_i(clk_i),	
	.sub_a_i(PE_76_sub_a),
	.sub_b_i(PE_76_sub_b),
	.mul_coef_i(non_prin_coef[2463:2432]),
    .mul_data_sel_i(PE_76_mul_data_sel),
	.sub_res_o(PE_76_sub_res),
	.mul_res_o(PE_76_mul_res)
    );

Distance_Calc_Element inst_PE_77 (
    .clk_i(clk_i),	
	.sub_a_i(PE_77_sub_a),
	.sub_b_i(PE_77_sub_b),
	.mul_coef_i(non_prin_coef[2495:2464]),
    .mul_data_sel_i(PE_77_mul_data_sel),
	.sub_res_o(PE_77_sub_res),
	.mul_res_o(PE_77_mul_res)
    );

Distance_Calc_Element inst_PE_78 (
    .clk_i(clk_i),	
	.sub_a_i(PE_78_sub_a),
	.sub_b_i(PE_78_sub_b),
	.mul_coef_i(non_prin_coef[2527:2496]),
    .mul_data_sel_i(PE_78_mul_data_sel),
	.sub_res_o(PE_78_sub_res),
	.mul_res_o(PE_78_mul_res)
    );

Distance_Calc_Element inst_PE_79 (
    .clk_i(clk_i),	
	.sub_a_i(PE_79_sub_a),
	.sub_b_i(PE_79_sub_b),
	.mul_coef_i(non_prin_coef[2559:2528]),
    .mul_data_sel_i(PE_79_mul_data_sel),
	.sub_res_o(PE_79_sub_res),
	.mul_res_o(PE_79_mul_res)
    );	

Distance_Calc_Element inst_PE_80 (
    .clk_i(clk_i),	
	.sub_a_i(PE_80_sub_a),
	.sub_b_i(PE_80_sub_b),
	.mul_coef_i(non_prin_coef[2591:2560]),
    .mul_data_sel_i(PE_80_mul_data_sel),
	.sub_res_o(PE_80_sub_res),
	.mul_res_o(PE_80_mul_res)
    );

Distance_Calc_Element inst_PE_81 (
    .clk_i(clk_i),	
	.sub_a_i(PE_81_sub_a),
	.sub_b_i(PE_81_sub_b),
	.mul_coef_i(non_prin_coef[2623:2592]),
    .mul_data_sel_i(PE_81_mul_data_sel),
	.sub_res_o(PE_81_sub_res),
	.mul_res_o(PE_81_mul_res)
    );

Distance_Calc_Element inst_PE_82 (
    .clk_i(clk_i),	
	.sub_a_i(PE_82_sub_a),
	.sub_b_i(PE_82_sub_b),
	.mul_coef_i(non_prin_coef[2655:2624]),
    .mul_data_sel_i(PE_82_mul_data_sel),
	.sub_res_o(PE_82_sub_res),
	.mul_res_o(PE_82_mul_res)
    );

Distance_Calc_Element inst_PE_83 (
    .clk_i(clk_i),	
	.sub_a_i(PE_83_sub_a),
	.sub_b_i(PE_83_sub_b),
	.mul_coef_i(non_prin_coef[2687:2656]),
    .mul_data_sel_i(PE_83_mul_data_sel),
	.sub_res_o(PE_83_sub_res),
	.mul_res_o(PE_83_mul_res)
    );

Distance_Calc_Element inst_PE_84 (
    .clk_i(clk_i),	
	.sub_a_i(PE_84_sub_a),
	.sub_b_i(PE_84_sub_b),
	.mul_coef_i(non_prin_coef[2719:2688]),
    .mul_data_sel_i(PE_84_mul_data_sel),
	.sub_res_o(PE_84_sub_res),
	.mul_res_o(PE_84_mul_res)
    );

Distance_Calc_Element inst_PE_85 (
    .clk_i(clk_i),	
	.sub_a_i(PE_85_sub_a),
	.sub_b_i(PE_85_sub_b),
	.mul_coef_i(non_prin_coef[2751:2720]),
    .mul_data_sel_i(PE_85_mul_data_sel),
	.sub_res_o(PE_85_sub_res),
	.mul_res_o(PE_85_mul_res)
    );
	
Distance_Calc_Element inst_PE_86 (
    .clk_i(clk_i),	
	.sub_a_i(PE_86_sub_a),
	.sub_b_i(PE_86_sub_b),
	.mul_coef_i(non_prin_coef[2783:2752]),
    .mul_data_sel_i(PE_86_mul_data_sel),
	.sub_res_o(PE_86_sub_res),
	.mul_res_o(PE_86_mul_res)
    );

Distance_Calc_Element inst_PE_87 (
    .clk_i(clk_i),	
	.sub_a_i(PE_87_sub_a),
	.sub_b_i(PE_87_sub_b),
	.mul_coef_i(non_prin_coef[2815:2784]),
    .mul_data_sel_i(PE_87_mul_data_sel),
	.sub_res_o(PE_87_sub_res),
	.mul_res_o(PE_87_mul_res)
    );

Distance_Calc_Element inst_PE_88 (
    .clk_i(clk_i),	
	.sub_a_i(PE_88_sub_a),
	.sub_b_i(PE_88_sub_b),
	.mul_coef_i(non_prin_coef[2847:2816]),
    .mul_data_sel_i(PE_88_mul_data_sel),
	.sub_res_o(PE_88_sub_res),
	.mul_res_o(PE_88_mul_res)
    );

Distance_Calc_Element inst_PE_89 (
    .clk_i(clk_i),	
	.sub_a_i(PE_89_sub_a),
	.sub_b_i(PE_89_sub_b),
	.mul_coef_i(non_prin_coef[2879:2848]),
    .mul_data_sel_i(PE_89_mul_data_sel),
	.sub_res_o(PE_89_sub_res),
	.mul_res_o(PE_89_mul_res)
    );	
	
Distance_Calc_Element inst_PE_90 (
    .clk_i(clk_i),	
	.sub_a_i(PE_90_sub_a),
	.sub_b_i(PE_90_sub_b),
	.mul_coef_i(non_prin_coef[2911:2880]),
    .mul_data_sel_i(PE_90_mul_data_sel),
	.sub_res_o(PE_90_sub_res),
	.mul_res_o(PE_90_mul_res)
    );

Distance_Calc_Element inst_PE_91 (
    .clk_i(clk_i),	
	.sub_a_i(PE_91_sub_a),
	.sub_b_i(PE_91_sub_b),
	.mul_coef_i(non_prin_coef[2943:2912]),
    .mul_data_sel_i(PE_91_mul_data_sel),
	.sub_res_o(PE_91_sub_res),
	.mul_res_o(PE_91_mul_res)
    );

Distance_Calc_Element inst_PE_92 (
    .clk_i(clk_i),	
	.sub_a_i(PE_92_sub_a),
	.sub_b_i(PE_92_sub_b),
	.mul_coef_i(non_prin_coef[2975:2944]),
    .mul_data_sel_i(PE_92_mul_data_sel),
	.sub_res_o(PE_92_sub_res),
	.mul_res_o(PE_92_mul_res)
    );

Distance_Calc_Element inst_PE_93 (
    .clk_i(clk_i),	
	.sub_a_i(PE_93_sub_a),
	.sub_b_i(PE_93_sub_b),
	.mul_coef_i(non_prin_coef[3007:2976]),
    .mul_data_sel_i(PE_93_mul_data_sel),
	.sub_res_o(PE_93_sub_res),
	.mul_res_o(PE_93_mul_res)
    );

Distance_Calc_Element inst_PE_94 (
    .clk_i(clk_i),	
	.sub_a_i(PE_94_sub_a),
	.sub_b_i(PE_94_sub_b),
	.mul_coef_i(non_prin_coef[3039:3008]),
    .mul_data_sel_i(PE_94_mul_data_sel),
	.sub_res_o(PE_94_sub_res),
	.mul_res_o(PE_94_mul_res)
    );

Distance_Calc_Element inst_PE_95 (
    .clk_i(clk_i),	
	.sub_a_i(PE_95_sub_a),
	.sub_b_i(PE_95_sub_b),
	.mul_coef_i(non_prin_coef[3071:3040]),
    .mul_data_sel_i(PE_95_mul_data_sel),
	.sub_res_o(PE_95_sub_res),
	.mul_res_o(PE_95_mul_res)
    );
	
Distance_Calc_Element inst_PE_96 (
    .clk_i(clk_i),	
	.sub_a_i(PE_96_sub_a),
	.sub_b_i(PE_96_sub_b),
	.mul_coef_i(non_prin_coef[3103:3072]),
    .mul_data_sel_i(PE_96_mul_data_sel),
	.sub_res_o(PE_96_sub_res),
	.mul_res_o(PE_96_mul_res)
    );

Distance_Calc_Element inst_PE_97 (
    .clk_i(clk_i),	
	.sub_a_i(PE_97_sub_a),
	.sub_b_i(PE_97_sub_b),
	.mul_coef_i(non_prin_coef[3135:3104]),
    .mul_data_sel_i(PE_97_mul_data_sel),
	.sub_res_o(PE_97_sub_res),
	.mul_res_o(PE_97_mul_res)
    );

Distance_Calc_Element inst_PE_98 (
    .clk_i(clk_i),	
	.sub_a_i(PE_98_sub_a),
	.sub_b_i(PE_98_sub_b),
	.mul_coef_i(non_prin_coef[3167:3136]),
    .mul_data_sel_i(PE_98_mul_data_sel),
	.sub_res_o(PE_98_sub_res),
	.mul_res_o(PE_98_mul_res)
    );

Distance_Calc_Element inst_PE_99 (
    .clk_i(clk_i),	
	.sub_a_i(PE_99_sub_a),
	.sub_b_i(PE_99_sub_b),
	.mul_coef_i(non_prin_coef[3199:3168]),
    .mul_data_sel_i(PE_99_mul_data_sel),
	.sub_res_o(PE_99_sub_res),
	.mul_res_o(PE_99_mul_res)
    );	

Distance_Calc_Element inst_PE_100 (
    .clk_i(clk_i),	
	.sub_a_i(PE_100_sub_a),
	.sub_b_i(PE_100_sub_b),
	.mul_coef_i(non_prin_coef[3231:3200]),
    .mul_data_sel_i(PE_100_mul_data_sel),
	.sub_res_o(PE_100_sub_res),
	.mul_res_o(PE_100_mul_res)
    );

Distance_Calc_Element inst_PE_101 (
    .clk_i(clk_i),	
	.sub_a_i(PE_101_sub_a),
	.sub_b_i(PE_101_sub_b),
	.mul_coef_i(non_prin_coef[3263:3232]),
    .mul_data_sel_i(PE_101_mul_data_sel),
	.sub_res_o(PE_101_sub_res),
	.mul_res_o(PE_101_mul_res)
    );

Distance_Calc_Element inst_PE_102 (
    .clk_i(clk_i),	
	.sub_a_i(PE_102_sub_a),
	.sub_b_i(PE_102_sub_b),
	.mul_coef_i(non_prin_coef[3295:3264]),
    .mul_data_sel_i(PE_102_mul_data_sel),
	.sub_res_o(PE_102_sub_res),
	.mul_res_o(PE_102_mul_res)
    );

Distance_Calc_Element inst_PE_103 (
    .clk_i(clk_i),	
	.sub_a_i(PE_103_sub_a),
	.sub_b_i(PE_103_sub_b),
	.mul_coef_i(non_prin_coef[3327:3296]),
    .mul_data_sel_i(PE_103_mul_data_sel),
	.sub_res_o(PE_103_sub_res),
	.mul_res_o(PE_103_mul_res)
    );

Distance_Calc_Element inst_PE_104 (
    .clk_i(clk_i),	
	.sub_a_i(PE_104_sub_a),
	.sub_b_i(PE_104_sub_b),
	.mul_coef_i(non_prin_coef[3359:3328]),
    .mul_data_sel_i(PE_104_mul_data_sel),
	.sub_res_o(PE_104_sub_res),
	.mul_res_o(PE_104_mul_res)
    );

Distance_Calc_Element inst_PE_105 (
    .clk_i(clk_i),	
	.sub_a_i(PE_105_sub_a),
	.sub_b_i(PE_105_sub_b),
	.mul_coef_i(non_prin_coef[3391:3360]),
    .mul_data_sel_i(PE_105_mul_data_sel),
	.sub_res_o(PE_105_sub_res),
	.mul_res_o(PE_105_mul_res)
    );
	
Distance_Calc_Element inst_PE_106 (
    .clk_i(clk_i),	
	.sub_a_i(PE_106_sub_a),
	.sub_b_i(PE_106_sub_b),
	.mul_coef_i(non_prin_coef[3423:3392]),
    .mul_data_sel_i(PE_106_mul_data_sel),
	.sub_res_o(PE_106_sub_res),
	.mul_res_o(PE_106_mul_res)
    );

Distance_Calc_Element inst_PE_107 (
    .clk_i(clk_i),	
	.sub_a_i(PE_107_sub_a),
	.sub_b_i(PE_107_sub_b),
	.mul_coef_i(non_prin_coef[3455:3424]),
    .mul_data_sel_i(PE_107_mul_data_sel),
	.sub_res_o(PE_107_sub_res),
	.mul_res_o(PE_107_mul_res)
    );

Distance_Calc_Element inst_PE_108 (
    .clk_i(clk_i),	
	.sub_a_i(PE_108_sub_a),
	.sub_b_i(PE_108_sub_b),
	.mul_coef_i(non_prin_coef[3487:3456]),
    .mul_data_sel_i(PE_108_mul_data_sel),
	.sub_res_o(PE_108_sub_res),
	.mul_res_o(PE_108_mul_res)
    );

Distance_Calc_Element inst_PE_109 (
    .clk_i(clk_i),	
	.sub_a_i(PE_109_sub_a),
	.sub_b_i(PE_109_sub_b),
	.mul_coef_i(non_prin_coef[3519:3488]),
    .mul_data_sel_i(PE_109_mul_data_sel),
	.sub_res_o(PE_109_sub_res),
	.mul_res_o(PE_109_mul_res)
    );	

Distance_Calc_Element inst_PE_110 (
    .clk_i(clk_i),	
	.sub_a_i(PE_110_sub_a),
	.sub_b_i(PE_110_sub_b),
	.mul_coef_i(non_prin_coef[3551:3520]),
    .mul_data_sel_i(PE_110_mul_data_sel),
	.sub_res_o(PE_110_sub_res),
	.mul_res_o(PE_110_mul_res)
    );

Distance_Calc_Element inst_PE_111 (
    .clk_i(clk_i),	
	.sub_a_i(PE_111_sub_a),
	.sub_b_i(PE_111_sub_b),
	.mul_coef_i(non_prin_coef[3583:3552]),
    .mul_data_sel_i(PE_111_mul_data_sel),
	.sub_res_o(PE_111_sub_res),
	.mul_res_o(PE_111_mul_res)
    );

Distance_Calc_Element inst_PE_112 (
    .clk_i(clk_i),	
	.sub_a_i(PE_112_sub_a),
	.sub_b_i(PE_112_sub_b),
	.mul_coef_i(non_prin_coef[3615:3584]),
    .mul_data_sel_i(PE_112_mul_data_sel),
	.sub_res_o(PE_112_sub_res),
	.mul_res_o(PE_112_mul_res)
    );

Distance_Calc_Element inst_PE_113 (
    .clk_i(clk_i),	
	.sub_a_i(PE_113_sub_a),
	.sub_b_i(PE_113_sub_b),
	.mul_coef_i(non_prin_coef[3647:3616]),
    .mul_data_sel_i(PE_113_mul_data_sel),
	.sub_res_o(PE_113_sub_res),
	.mul_res_o(PE_113_mul_res)
    );

Distance_Calc_Element inst_PE_114 (
    .clk_i(clk_i),	
	.sub_a_i(PE_114_sub_a),
	.sub_b_i(PE_114_sub_b),
	.mul_coef_i(non_prin_coef[3679:3648]),
    .mul_data_sel_i(PE_114_mul_data_sel),
	.sub_res_o(PE_114_sub_res),
	.mul_res_o(PE_114_mul_res)
    );

Distance_Calc_Element inst_PE_115 (
    .clk_i(clk_i),	
	.sub_a_i(PE_115_sub_a),
	.sub_b_i(PE_115_sub_b),
	.mul_coef_i(non_prin_coef[3711:3680]),
    .mul_data_sel_i(PE_115_mul_data_sel),
	.sub_res_o(PE_115_sub_res),
	.mul_res_o(PE_115_mul_res)
    );
	
Distance_Calc_Element inst_PE_116 (
    .clk_i(clk_i),	
	.sub_a_i(PE_116_sub_a),
	.sub_b_i(PE_116_sub_b),
	.mul_coef_i(non_prin_coef[3743:3712]),
    .mul_data_sel_i(PE_116_mul_data_sel),
	.sub_res_o(PE_116_sub_res),
	.mul_res_o(PE_116_mul_res)
    );

Distance_Calc_Element inst_PE_117 (
    .clk_i(clk_i),	
	.sub_a_i(PE_117_sub_a),
	.sub_b_i(PE_117_sub_b),
	.mul_coef_i(non_prin_coef[3775:3744]),
    .mul_data_sel_i(PE_117_mul_data_sel),
	.sub_res_o(PE_117_sub_res),
	.mul_res_o(PE_117_mul_res)
    );

Distance_Calc_Element inst_PE_118 (
    .clk_i(clk_i),	
	.sub_a_i(PE_118_sub_a),
	.sub_b_i(PE_118_sub_b),
	.mul_coef_i(non_prin_coef[3807:3776]),
    .mul_data_sel_i(PE_118_mul_data_sel),
	.sub_res_o(PE_118_sub_res),
	.mul_res_o(PE_118_mul_res)
    );

Distance_Calc_Element inst_PE_119 (
    .clk_i(clk_i),	
	.sub_a_i(PE_119_sub_a),
	.sub_b_i(PE_119_sub_b),
	.mul_coef_i(non_prin_coef[3839:3808]),
    .mul_data_sel_i(PE_119_mul_data_sel),
	.sub_res_o(PE_119_sub_res),
	.mul_res_o(PE_119_mul_res)
    );	

Distance_Calc_Element inst_PE_120 (
    .clk_i(clk_i),	
	.sub_a_i(PE_120_sub_a),
	.sub_b_i(PE_120_sub_b),
	.mul_coef_i(non_prin_coef[3871:3840]),
    .mul_data_sel_i(PE_120_mul_data_sel),
	.sub_res_o(PE_120_sub_res),
	.mul_res_o(PE_120_mul_res)
    );

Distance_Calc_Element inst_PE_121 (
    .clk_i(clk_i),	
	.sub_a_i(PE_121_sub_a),
	.sub_b_i(PE_121_sub_b),
	.mul_coef_i(non_prin_coef[3903:3872]),
    .mul_data_sel_i(PE_121_mul_data_sel),
	.sub_res_o(PE_121_sub_res),
	.mul_res_o(PE_121_mul_res)
    );

Distance_Calc_Element inst_PE_122 (
    .clk_i(clk_i),	
	.sub_a_i(PE_122_sub_a),
	.sub_b_i(PE_122_sub_b),
	.mul_coef_i(non_prin_coef[3935:3904]),
    .mul_data_sel_i(PE_122_mul_data_sel),
	.sub_res_o(PE_122_sub_res),
	.mul_res_o(PE_122_mul_res)
    );

Distance_Calc_Element inst_PE_123 (
    .clk_i(clk_i),	
	.sub_a_i(PE_123_sub_a),
	.sub_b_i(PE_123_sub_b),
	.mul_coef_i(non_prin_coef[3967:3936]),
    .mul_data_sel_i(PE_123_mul_data_sel),
	.sub_res_o(PE_123_sub_res),
	.mul_res_o(PE_123_mul_res)
    );

Distance_Calc_Element inst_PE_124 (
    .clk_i(clk_i),	
	.sub_a_i(PE_124_sub_a),
	.sub_b_i(PE_124_sub_b),
	.mul_coef_i(non_prin_coef[3999:3968]),
    .mul_data_sel_i(PE_124_mul_data_sel),
	.sub_res_o(PE_124_sub_res),
	.mul_res_o(PE_124_mul_res)
    );

Distance_Calc_Element inst_PE_125 (
    .clk_i(clk_i),	
	.sub_a_i(PE_125_sub_a),
	.sub_b_i(PE_125_sub_b),
	.mul_coef_i(non_prin_coef[4031:4000]),
    .mul_data_sel_i(PE_125_mul_data_sel),
	.sub_res_o(PE_125_sub_res),
	.mul_res_o(PE_125_mul_res)
    );
	
Distance_Calc_Element inst_PE_126 (
    .clk_i(clk_i),	
	.sub_a_i(PE_126_sub_a),
	.sub_b_i(PE_126_sub_b),
	.mul_coef_i(non_prin_coef[4063:4032]),
    .mul_data_sel_i(PE_126_mul_data_sel),
	.sub_res_o(PE_126_sub_res),
	.mul_res_o(PE_126_mul_res)
    );

Distance_Calc_Element inst_PE_127 (
    .clk_i(clk_i),	
	.sub_a_i(PE_127_sub_a),
	.sub_b_i(PE_127_sub_b),
	.mul_coef_i(non_prin_coef[4095:4064]),
    .mul_data_sel_i(PE_127_mul_data_sel),
	.sub_res_o(PE_127_sub_res),
	.mul_res_o(PE_127_mul_res)
    );

    // Read latency = 2
Non_Prin_Coef_RAM_wrapper inst_non_prin_coef (
    .BRAM_PORTA_0_addr(5'b0_0000),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(4096'h0),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(1'b0),
    .BRAM_PORTB_0_addr(Non_prin_coef_rd_addr_i),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(non_prin_coef),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

DLY_21_1b inst_qr_Sq_fifo_wr_en_dly_21 (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(qr_Sq_fifo_wr_en_i),	 
	.out_o(qr_Sq_fifo_wr_en_dly_21)
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) qr_Sq_fifo_rd_en_dly_1_inst (
      .Q(qr_Sq_fifo_rd_en_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(qr_Sq_fifo_rd_en_i)       // Data input
   );

	assign qr_Sq_fifo_wr_en = {qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
	                           qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
	                           qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
	                           qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
	                           qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,
							   qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21,qr_Sq_fifo_wr_en_dly_21};
							   
	assign qr_Sq_fifo_rd_en = {qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
	                           qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
	                           qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,
							   qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i,qr_Sq_fifo_rd_en_i};

    // Latency = 7
Float_to_fixed_24b inst_quant_query_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_0_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_0)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_1_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_1)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_2_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_2)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_3_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_3)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_4_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_4)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_5_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_5)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_6_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_6)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_7_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_7)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_8_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_8)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_9_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_9)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_10_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_10)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_11_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_11)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_12_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_12)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_13_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_13)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_14_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_14)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_15_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_15)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_16_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_16)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_17_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_17)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_18_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_18)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_19_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_19)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_20_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_20)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_21_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_21)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_22_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_22)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_23_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_23)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_24_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_24)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_25_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_25)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_26_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_26)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_27_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_27)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_28_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_28)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_29_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_29)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_30_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_30)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_31_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_31)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_32_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_32)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_33_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_33)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_34_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_34)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_35_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_35)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_36_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_36)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_37_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_37)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_38_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_38)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_39_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_39)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_40_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_40)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_41_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_41)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_42_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_42)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_43_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_43)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_44_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_44)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_45_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_45)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_46_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_46)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_47_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_47)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_48_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_48)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_49_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_49)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_50_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_50)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_51_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_51)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_52_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_52)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_53_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_53)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_54_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_54)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_55_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_55)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_56_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_56)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_57_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_57)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_58_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_58)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_59_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_59)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_60_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_60)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_61_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_61)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_62_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_62)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_63_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_63)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_64 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_64_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_64)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_65 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_65_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_65)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_66 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_66_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_66)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_67 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_67_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_67)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_68 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_68_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_68)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_69 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_69_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_69)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_70 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_70_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_70)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_71 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_71_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_71)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_72 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_72_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_72)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_73 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_73_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_73)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_74 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_74_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_74)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_75 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_75_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_75)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_76 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_76_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_76)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_77 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_77_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_77)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_78 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_78_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_78)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_79 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_79_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_79)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_80 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_80_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_80)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_81 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_81_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_81)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_82 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_82_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_82)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_83 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_83_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_83)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_84 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_84_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_84)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_85 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_85_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_85)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_86 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_86_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_86)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_87 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_87_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_87)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_88 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_88_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_88)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_89 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_89_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_89)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_90 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_90_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_90)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_91 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_91_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_91)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_92 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_92_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_92)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_93 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_93_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_93)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_94 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_94_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_94)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_95 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_95_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_95)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_96 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_96_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_96)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_97 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_97_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_97)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_98 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_98_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_98)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_99 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_99_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_99)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_100 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_100_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_100)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_101 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_101_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_101)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_102 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_102_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_102)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_103 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_103_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_103)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_104 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_104_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_104)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_105 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_105_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_105)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_106 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_106_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_106)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_107 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_107_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_107)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_108 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_108_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_108)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_109 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_109_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_109)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_110 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_110_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_110)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_111 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_111_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_111)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_112 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_112_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_112)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_113 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_113_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_113)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_114 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_114_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_114)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_115 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_115_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_115)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_116 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_116_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_116)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_117 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_117_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_117)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_118 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_118_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_118)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_119 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_119_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_119)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_120 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_120_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_120)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_121 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_121_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_121)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_122 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_122_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_122)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_123 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_123_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_123)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_124 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_124_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_124)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_125 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_125_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_125)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_126 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_126_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_126)    // output wire [23 : 0] m_axis_result_tdata
    );
Float_to_fixed_24b inst_quant_query_127 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(PE_127_sub_res),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(quant_query_127)    // output wire [23 : 0] m_axis_result_tdata
    );

DLY_19_1b inst_quant_query_wr_en (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(data_vld_i & coef_gen_i & (PE_mul_data_sel_i == 2'b01)),
	.out_o(quant_query_wr_en)
    );

	assign query_fifo_wr_en = {quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
	                           quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
	                           quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
	                           quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
	                           quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,
							   quant_query_wr_en,quant_query_wr_en,quant_query_wr_en,quant_query_wr_en};
							   
	assign query_fifo_0_rd_en = {quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
	                           quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
	                           quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,
							   quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i,quant_query_rd_en_i};

FIFO_D64_B24_wrapper inst_buffered_quant_query_0 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[23:0]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_0),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[0]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_1 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[47:24]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_1),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[1]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_2 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[71:48]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[2]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_2),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[2]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_3 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[95:72]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[3]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_3),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[3]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_4 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[119:96]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[4]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_4),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[4]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_5 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[143:120]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[5]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_5),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[5]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_6 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[167:144]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[6]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_6),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[6]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_7 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[191:168]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[7]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_7),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[7]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_8 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[215:192]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[8]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_8),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[8]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_9 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[239:216]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[9]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_9),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[9]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_10 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[263:240]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[10]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_10),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[10]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_11 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[287:264]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[11]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_11),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[11]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_12 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[311:288]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[12]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_12),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[12]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_13 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[335:312]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[13]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_13),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[13]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_14 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[359:336]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[14]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_14),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[14]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_15 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[383:360]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[15]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_15),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[15]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_16 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[407:384]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[16]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_16),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[16]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_17 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[431:408]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[17]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_17),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[17]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_18 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[455:432]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[18]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_18),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[18]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_19 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[479:456]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[19]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_19),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[19]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_20 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[503:480]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[20]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_20),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[20]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_21 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[527:504]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[21]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_21),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[21]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_22 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[551:528]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[22]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_22),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[22]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_23 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[575:552]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[23]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_23),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[23]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_24 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[599:576]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[24]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_24),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[24]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_25 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[623:600]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[25]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_25),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[25]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_26 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[647:624]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[26]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_26),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[26]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_27 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[671:648]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[27]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_27),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[27]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_28 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[695:672]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[28]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_28),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[28]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_29 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[719:696]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[29]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_29),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[29]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_30 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[743:720]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[30]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_30),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[30]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_31 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[767:744]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[31]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_31),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[31]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_32 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[791:768]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[32]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_32),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[32]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_33 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[815:792]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[33]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_33),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[33]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_34 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[839:816]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[34]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_34),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[34]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_35 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[863:840]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[35]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_35),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[35]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_36 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[887:864]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[36]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_36),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[36]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_37 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[911:888]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[37]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_37),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[37]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_38 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[935:912]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[38]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_38),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[38]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_39 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[959:936]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[39]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_39),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[39]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_40 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[983:960]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[40]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_40),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[40]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_41 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1007:984]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[41]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_41),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[41]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_42 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1031:1008]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[42]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_42),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[42]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_43 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1055:1032]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[43]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_43),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[43]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_44 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1079:1056]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[44]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_44),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[44]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_45 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1103:1080]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[45]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_45),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[45]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_46 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1127:1104]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[46]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_46),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[46]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_47 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1151:1128]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[47]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_47),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[47]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_48 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1175:1152]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[48]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_48),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[48]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_49 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1199:1176]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[49]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_49),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[49]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_50 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1223:1200]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[50]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_50),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[50]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_51 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1247:1224]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[51]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_51),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[51]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_52 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1271:1248]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[52]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_52),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[52]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_53 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1295:1272]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[53]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_53),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[53]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_54 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1319:1296]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[54]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_54),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[54]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_55 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1343:1320]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[55]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_55),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[55]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_56 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1367:1344]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[56]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_56),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[56]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_57 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1391:1368]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[57]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_57),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[57]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_58 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1415:1392]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[58]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_58),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[58]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_59 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1439:1416]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[59]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_59),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[59]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_60 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1463:1440]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[60]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_60),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[60]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_61 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1487:1464]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[61]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_61),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[61]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_62 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1511:1488]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[62]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_62),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[62]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_63 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1535:1512]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[63]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_63),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[63]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_64 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1559:1536]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[64]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_64),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[64]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_65 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1583:1560]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[65]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_65),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[65]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_66 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1607:1584]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[66]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_66),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[66]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_67 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1631:1608]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[67]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_67),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[67]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_68 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1655:1632]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[68]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_68),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[68]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_69 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1679:1656]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[69]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_69),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[69]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_70 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1703:1680]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[70]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_70),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[70]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_71 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1727:1704]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[71]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_71),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[71]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_72 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1751:1728]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[72]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_72),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[72]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_73 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1775:1752]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[73]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_73),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[73]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_74 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1799:1776]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[74]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_74),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[74]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_75 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1823:1800]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[75]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_75),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[75]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_76 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1847:1824]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[76]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_76),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[76]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_77 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1871:1848]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[77]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_77),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[77]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_78 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1895:1872]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[78]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_78),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[78]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_79 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1919:1896]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[79]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_79),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[79]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_80 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1943:1920]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[80]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_80),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[80]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_81 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1967:1944]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[81]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_81),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[81]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_82 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[1991:1968]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[82]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_82),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[82]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_83 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2015:1992]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[83]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_83),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[83]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_84 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2039:2016]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[84]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_84),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[84]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_85 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2063:2040]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[85]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_85),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[85]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_86 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2087:2064]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[86]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_86),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[86]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_87 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2111:2088]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[87]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_87),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[87]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_88 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2135:2112]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[88]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_88),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[88]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_89 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2159:2136]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[89]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_89),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[89]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_90 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2183:2160]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[90]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_90),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[90]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_91 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2207:2184]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[91]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_91),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[91]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_92 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2231:2208]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[92]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_92),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[92]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_93 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2255:2232]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[93]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_93),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[93]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_94 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2279:2256]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[94]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_94),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[94]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_95 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2303:2280]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[95]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_95),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[95]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_96 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2327:2304]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[96]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_96),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[96]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_97 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2351:2328]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[97]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_97),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[97]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_98 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2375:2352]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[98]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_98),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[98]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_99 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2399:2376]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[99]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_99),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[99]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_100 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2423:2400]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[100]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_100),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[100]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_101 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2447:2424]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[101]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_101),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[101]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_102 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2471:2448]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[102]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_102),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[102]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_103 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2495:2472]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[103]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_103),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[103]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_104 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2519:2496]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[104]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_104),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[104]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_105 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2543:2520]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[105]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_105),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[105]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_106 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2567:2544]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[106]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_106),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[106]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_107 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2591:2568]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[107]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_107),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[107]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_108 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2615:2592]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[108]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_108),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[108]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_109 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2639:2616]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[109]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_109),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[109]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_110 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2663:2640]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[110]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_110),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[110]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_111 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2687:2664]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[111]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_111),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[111]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_112 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2711:2688]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[112]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_112),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[112]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_113 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2735:2712]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[113]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_113),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[113]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_114 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2759:2736]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[114]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_114),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[114]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_115 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2783:2760]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[115]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_115),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[115]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_116 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2807:2784]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[116]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_116),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[116]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_117 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2831:2808]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[117]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_117),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[117]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_118 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2855:2832]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[118]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_118),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[118]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_119 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2879:2856]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[119]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_119),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[119]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_120 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2903:2880]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[120]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_120),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[120]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_121 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2927:2904]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[121]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_121),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[121]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_122 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2951:2928]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[122]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_122),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[122]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_123 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2975:2952]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[123]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_123),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[123]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_124 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[2999:2976]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[124]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_124),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[124]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_125 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[3023:3000]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[125]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_125),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[125]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_126 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[3047:3024]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[126]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_126),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[126]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B24_wrapper inst_buffered_quant_query_127 (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(quant_query_o[3071:3048]),
    .FIFO_READ_0_rd_en(query_fifo_0_rd_en[127]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(quant_query_127),
    .FIFO_WRITE_0_wr_en(query_fifo_wr_en[127]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

DLY_12_10b inst_abs_qd_sub_c_wr_addr (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({data_id_i[4:0],data_dim_num_i}),
	.out_o(abs_qd_sub_c_wr_addr)
    );

DLY_12_1b inst_abs_qd_sub_c_wr_en (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(data_vld_i & coef_gen_i & (PE_mul_data_sel_i == 2'b01)),
	.out_o(abs_qd_sub_c_wr_en)
    );

    assign abs_qd_sub_c_0_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_1_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_2_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_3_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_4_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_5_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_6_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_7_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_8_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_9_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_10_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_11_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_12_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_13_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_14_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_15_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_16_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_17_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_18_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_19_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_20_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_21_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_22_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_23_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_24_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_25_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_26_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_27_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_28_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_29_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_30_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_31_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_32_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_33_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_34_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_35_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_36_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_37_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_38_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_39_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_40_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_41_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_42_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_43_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_44_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_45_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_46_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_47_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_48_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_49_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_50_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_51_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_52_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_53_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_54_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_55_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_56_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_57_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_58_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_59_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_60_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_61_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_62_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_63_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_64_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_65_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_66_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_67_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_68_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_69_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_70_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_71_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_72_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_73_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_74_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_75_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_76_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_77_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_78_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_79_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_80_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_81_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_82_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_83_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_84_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_85_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_86_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_87_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_88_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_89_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_90_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_91_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_92_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_93_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_94_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_95_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_96_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_97_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_98_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_99_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_100_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_101_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_102_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_103_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_104_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_105_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_106_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_107_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_108_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_109_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_110_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_111_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_112_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_113_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_114_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_115_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_116_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_117_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_118_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_119_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_120_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_121_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_122_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_123_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_124_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_125_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_126_wr_addr = abs_qd_sub_c_wr_addr;
    assign abs_qd_sub_c_127_wr_addr = abs_qd_sub_c_wr_addr;	

    assign abs_qd_sub_c_0_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_1_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_2_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_3_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_4_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_5_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_6_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_7_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_8_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_9_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_10_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_11_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_12_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_13_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_14_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_15_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_16_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_17_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_18_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_19_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_20_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_21_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_22_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_23_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_24_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_25_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_26_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_27_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_28_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_29_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_30_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_31_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_32_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_33_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_34_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_35_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_36_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_37_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_38_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_39_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_40_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_41_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_42_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_43_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_44_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_45_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_46_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_47_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_48_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_49_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_50_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_51_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_52_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_53_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_54_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_55_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_56_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_57_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_58_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_59_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_60_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_61_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_62_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_63_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_64_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_65_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_66_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_67_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_68_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_69_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_70_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_71_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_72_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_73_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_74_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_75_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_76_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_77_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_78_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_79_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_80_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_81_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_82_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_83_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_84_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_85_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_86_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_87_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_88_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_89_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_90_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_91_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_92_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_93_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_94_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_95_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_96_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_97_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_98_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_99_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_100_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_101_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_102_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_103_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_104_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_105_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_106_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_107_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_108_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_109_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_110_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_111_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_112_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_113_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_114_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_115_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_116_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_117_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_118_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_119_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_120_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_121_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_122_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_123_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_124_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_125_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_126_rd_addr = abs_qd_sub_c_rd_addr;
    assign abs_qd_sub_c_127_rd_addr = abs_qd_sub_c_rd_addr;	

	assign abs_qd_sub_c_fifo_wr_en = {abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
	                                  abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
	                                  abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
	                                  abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
	                                  abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,
							          abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en,abs_qd_sub_c_wr_en};
							   
	assign abs_qd_sub_c_fifo_rd_en = {abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
	                                  abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
	                                  abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,
							          abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en,abs_qd_sub_c_rd_en};

    // Latency = 2
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_0 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_0_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_0_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[0]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_0_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_0),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[0]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_1 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_1_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_1_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[1]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_1_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_1),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[1]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_2 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_2_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_2_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[2]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_2_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_2),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[2]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_3 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_3_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_3_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[3]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_3_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_3),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[3]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_4 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_4_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_4_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[4]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_4_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_4),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[4]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_5 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_5_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_5_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[5]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_5_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_5),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[5]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_6 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_6_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_6_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[6]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_6_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_6),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[6]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_7 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_7_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_7_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[7]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_7_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_7),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[7]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_8 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_8_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_8_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[8]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_8_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_8),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[8]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_9 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_9_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_9_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[9]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_9_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_9),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[9]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_10 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_10_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_10_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[10]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_10_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_10),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[10]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_11 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_11_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_11_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[11]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_11_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_11),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[11]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_12 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_12_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_12_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[12]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_12_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_12),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[12]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_13 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_13_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_13_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[13]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_13_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_13),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[13]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_14 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_14_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_14_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[14]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_14_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_14),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[14]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_15 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_15_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_15_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[15]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_15_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_15),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[15]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_16 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_16_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_16_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[16]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_16_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_16),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[16]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_17 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_17_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_17_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[17]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_17_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_17),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[17]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_18 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_18_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_18_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[18]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_18_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_18),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[18]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_19 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_19_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_19_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[19]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_19_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_19),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[19]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_20 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_20_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_20_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[20]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_20_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_20),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[20]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_21 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_21_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_21_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[21]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_21_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_21),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[21]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_22 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_22_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_22_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[22]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_22_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_22),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[22]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_23 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_23_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_23_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[23]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_23_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_23),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[23]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_24 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_24_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_24_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[24]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_24_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_24),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[24]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_25 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_25_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_25_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[25]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_25_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_25),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[25]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_26 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_26_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_26_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[26]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_26_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_26),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[26]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_27 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_27_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_27_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[27]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_27_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_27),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[27]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_28 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_28_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_28_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[28]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_28_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_28),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[28]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_29 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_29_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_29_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[29]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_29_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_29),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[29]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_30 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_30_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_30_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[30]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_30_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_30),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[30]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_31 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_31_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_31_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[31]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_31_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_31),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[31]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_32 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_32_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_32_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[32]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_32_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_32),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[32]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_33 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_33_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_33_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[33]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_33_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_33),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[33]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_34 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_34_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_34_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[34]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_34_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_34),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[34]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_35 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_35_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_35_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[35]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_35_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_35),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[35]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_36 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_36_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_36_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[36]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_36_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_36),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[36]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_37 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_37_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_37_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[37]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_37_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_37),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[37]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_38 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_38_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_38_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[38]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_38_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_38),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[38]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_39 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_39_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_39_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[39]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_39_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_39),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[39]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_40 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_40_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_40_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[40]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_40_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_40),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[40]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_41 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_41_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_41_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[41]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_41_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_41),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[41]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_42 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_42_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_42_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[42]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_42_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_42),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[42]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_43 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_43_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_43_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[43]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_43_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_43),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[43]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_44 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_44_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_44_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[44]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_44_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_44),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[44]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_45 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_45_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_45_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[45]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_45_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_45),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[45]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_46 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_46_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_46_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[46]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_46_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_46),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[46]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_47 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_47_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_47_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[47]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_47_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_47),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[47]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_48 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_48_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_48_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[48]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_48_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_48),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[48]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_49 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_49_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_49_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[49]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_49_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_49),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[49]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_50 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_50_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_50_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[50]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_50_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_50),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[50]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_51 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_51_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_51_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[51]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_51_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_51),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[51]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_52 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_52_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_52_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[52]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_52_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_52),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[52]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_53 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_53_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_53_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[53]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_53_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_53),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[53]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_54 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_54_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_54_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[54]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_54_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_54),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[54]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_55 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_55_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_55_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[55]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_55_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_55),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[55]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_56 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_56_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_56_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[56]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_56_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_56),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[56]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_57 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_57_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_57_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[57]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_57_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_57),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[57]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_58 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_58_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_58_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[58]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_58_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_58),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[58]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_59 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_59_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_59_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[59]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_59_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_59),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[59]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_60 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_60_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_60_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[60]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_60_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_60),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[60]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_61 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_61_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_61_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[61]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_61_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_61),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[61]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_62 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_62_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_62_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[62]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_62_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_62),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[62]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_63 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_63_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_63_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[63]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_63_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_63),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[63]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_64 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_64_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_64_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[64]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_64_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_64),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[64]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_65 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_65_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_65_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[65]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_65_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_65),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[65]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_66 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_66_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_66_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[66]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_66_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_66),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[66]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_67 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_67_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_67_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[67]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_67_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_67),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[67]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_68 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_68_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_68_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[68]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_68_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_68),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[68]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_69 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_69_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_69_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[69]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_69_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_69),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[69]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_70 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_70_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_70_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[70]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_70_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_70),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[70]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_71 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_71_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_71_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[71]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_71_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_71),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[71]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_72 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_72_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_72_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[72]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_72_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_72),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[72]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_73 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_73_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_73_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[73]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_73_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_73),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[73]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_74 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_74_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_74_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[74]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_74_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_74),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[74]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_75 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_75_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_75_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[75]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_75_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_75),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[75]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_76 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_76_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_76_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[76]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_76_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_76),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[76]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_77 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_77_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_77_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[77]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_77_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_77),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[77]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_78 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_78_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_78_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[78]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_78_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_78),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[78]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_79 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_79_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_79_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[79]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_79_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_79),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[79]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_80 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_80_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_80_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[80]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_80_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_80),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[80]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_81 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_81_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_81_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[81]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_81_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_81),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[81]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_82 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_82_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_82_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[82]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_82_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_82),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[82]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_83 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_83_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_83_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[83]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_83_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_83),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[83]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_84 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_84_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_84_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[84]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_84_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_84),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[84]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_85 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_85_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_85_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[85]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_85_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_85),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[85]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_86 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_86_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_86_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[86]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_86_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_86),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[86]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_87 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_87_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_87_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[87]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_87_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_87),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[87]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_88 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_88_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_88_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[88]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_88_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_88),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[88]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_89 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_89_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_89_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[89]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_89_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_89),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[89]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_90 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_90_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_90_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[90]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_90_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_90),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[90]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_91 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_91_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_91_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[91]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_91_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_91),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[91]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_92 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_92_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_92_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[92]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_92_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_92),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[92]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_93 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_93_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_93_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[93]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_93_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_93),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[93]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_94 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_94_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_94_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[94]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_94_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_94),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[94]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_95 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_95_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_95_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[95]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_95_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_95),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[95]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_96 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_96_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_96_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[96]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_96_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_96),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[96]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_97 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_97_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_97_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[97]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_97_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_97),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[97]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_98 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_98_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_98_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[98]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_98_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_98),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[98]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_99 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_99_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_99_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[99]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_99_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_99),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[99]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_100 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_100_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_100_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[100]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_100_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_100),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[100]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_101 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_101_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_101_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[101]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_101_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_101),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[101]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_102 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_102_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_102_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[102]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_102_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_102),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[102]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_103 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_103_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_103_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[103]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_103_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_103),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[103]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_104 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_104_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_104_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[104]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_104_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_104),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[104]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_105 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_105_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_105_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[105]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_105_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_105),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[105]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_106 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_106_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_106_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[106]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_106_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_106),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[106]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_107 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_107_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_107_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[107]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_107_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_107),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[107]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_108 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_108_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_108_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[108]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_108_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_108),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[108]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_109 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_109_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_109_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[109]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_109_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_109),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[109]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_110 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_110_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_110_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[110]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_110_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_110),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[110]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_111 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_111_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_111_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[111]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_111_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_111),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[111]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_112 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_112_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_112_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[112]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_112_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_112),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[112]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_113 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_113_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_113_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[113]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_113_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_113),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[113]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_114 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_114_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_114_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[114]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_114_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_114),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[114]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_115 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_115_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_115_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[115]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_115_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_115),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[115]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_116 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_116_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_116_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[116]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_116_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_116),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[116]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_117 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_117_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_117_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[117]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_117_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_117),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[117]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_118 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_118_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_118_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[118]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_118_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_118),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[118]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_119 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_119_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_119_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[119]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_119_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_119),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[119]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);		
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_120 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_120_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_120_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[120]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_120_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_120),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[120]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_121 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_121_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_121_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[121]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_121_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_121),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[121]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_122 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_122_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_122_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[122]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_122_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_122),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[122]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_123 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_123_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_123_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[123]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_123_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_123),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[123]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_124 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_124_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_124_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[124]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_124_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_124),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[124]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_125 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_125_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_125_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[125]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_125_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_125),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[125]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_126 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_126_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_126_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[126]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_126_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_126),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[126]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
BRAM_D1k_B32_wrapper inst_abs_qd_sub_c_127 (
    .BRAM_PORTA_0_addr(abs_qd_sub_c_127_wr_addr),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din({1'b0,PE_127_sub_res[30:0]}),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(abs_qd_sub_c_fifo_wr_en[127]),
    .BRAM_PORTB_0_addr(abs_qd_sub_c_127_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(abs_qd_sub_c_127),
    .BRAM_PORTB_0_en(abs_qd_sub_c_fifo_rd_en[127]),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);	

FIFO_D64_B32_wrapper inst_qr_0_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_0_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_0_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[0]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_1_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_1_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_1_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[1]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_2_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_2_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[2]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_2_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[2]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_3_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_3_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[3]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_3_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[3]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_4_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_4_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[4]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_4_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[4]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_5_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_5_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[5]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_5_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[5]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_6_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_6_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[6]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_6_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[6]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_7_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_7_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[7]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_7_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[7]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_8_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_8_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[8]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_8_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[8]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_9_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_9_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[9]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_9_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[9]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_10_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_10_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[10]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_10_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[10]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_11_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_11_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[11]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_11_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[11]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_12_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_12_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[12]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_12_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[12]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_13_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_13_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[13]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_13_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[13]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_14_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_14_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[14]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_14_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[14]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_15_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_15_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[15]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_15_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[15]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_16_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_16_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[16]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_16_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[16]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_17_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_17_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[17]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_17_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[17]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_18_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_18_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[18]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_18_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[18]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_19_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_19_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[19]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_19_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[19]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_20_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_20_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[20]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_20_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[20]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_21_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_21_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[21]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_21_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[21]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_22_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_22_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[22]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_22_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[22]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_23_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_23_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[23]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_23_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[23]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_24_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_24_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[24]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_24_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[24]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_25_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_25_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[25]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_25_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[25]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_26_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_26_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[26]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_26_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[26]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_27_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_27_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[27]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_27_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[27]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_28_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_28_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[28]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_28_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[28]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_29_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_29_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[29]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_29_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[29]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_30_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_30_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[30]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_30_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[30]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_31_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_31_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[31]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_31_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[31]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_32_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_32_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[32]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_32_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[32]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_33_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_33_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[33]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_33_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[33]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_34_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_34_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[34]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_34_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[34]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_35_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_35_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[35]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_35_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[35]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_36_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_36_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[36]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_36_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[36]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_37_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_37_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[37]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_37_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[37]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_38_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_38_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[38]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_38_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[38]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_39_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_39_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[39]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_39_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[39]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_40_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_40_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[40]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_40_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[40]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_41_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_41_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[41]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_41_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[41]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_42_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_42_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[42]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_42_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[42]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_43_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_43_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[43]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_43_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[43]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_44_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_44_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[44]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_44_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[44]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_45_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_45_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[45]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_45_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[45]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_46_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_46_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[46]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_46_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[46]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_47_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_47_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[47]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_47_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[47]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_48_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_48_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[48]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_48_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[48]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_49_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_49_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[49]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_49_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[49]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_50_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_50_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[50]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_50_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[50]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_51_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_51_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[51]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_51_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[51]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_52_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_52_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[52]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_52_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[52]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_53_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_53_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[53]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_53_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[53]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_54_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_54_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[54]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_54_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[54]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_55_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_55_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[55]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_55_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[55]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_56_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_56_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[56]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_56_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[56]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_57_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_57_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[57]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_57_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[57]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_58_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_58_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[58]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_58_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[58]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_59_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_59_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[59]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_59_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[59]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_60_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_60_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[60]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_60_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[60]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_61_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_61_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[61]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_61_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[61]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_62_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_62_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[62]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_62_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[62]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_63_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_63_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[63]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_63_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[63]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_64_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_64_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[64]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_64_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[64]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_65_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_65_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[65]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_65_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[65]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_66_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_66_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[66]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_66_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[66]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_67_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_67_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[67]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_67_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[67]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_68_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_68_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[68]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_68_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[68]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_69_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_69_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[69]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_69_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[69]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_70_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_70_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[70]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_70_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[70]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_71_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_71_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[71]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_71_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[71]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_72_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_72_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[72]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_72_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[72]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_73_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_73_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[73]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_73_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[73]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_74_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_74_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[74]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_74_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[74]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_75_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_75_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[75]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_75_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[75]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_76_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_76_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[76]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_76_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[76]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_77_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_77_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[77]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_77_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[77]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_78_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_78_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[78]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_78_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[78]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_79_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_79_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[79]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_79_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[79]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_80_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_80_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[80]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_80_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[80]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_81_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_81_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[81]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_81_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[81]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_82_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_82_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[82]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_82_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[82]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_83_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_83_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[83]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_83_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[83]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_84_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_84_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[84]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_84_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[84]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_85_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_85_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[85]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_85_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[85]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_86_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_86_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[86]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_86_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[86]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_87_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_87_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[87]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_87_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[87]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_88_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_88_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[88]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_88_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[88]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_89_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_89_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[89]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_89_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[89]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_90_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_90_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[90]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_90_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[90]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_91_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_91_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[91]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_91_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[91]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_92_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_92_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[92]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_92_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[92]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_93_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_93_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[93]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_93_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[93]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_94_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_94_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[94]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_94_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[94]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_95_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_95_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[95]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_95_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[95]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_96_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_96_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[96]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_96_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[96]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_97_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_97_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[97]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_97_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[97]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_98_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_98_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[98]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_98_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[98]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_99_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_99_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[99]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_99_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[99]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_100_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_100_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[100]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_100_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[100]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_101_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_101_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[101]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_101_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[101]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_102_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_102_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[102]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_102_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[102]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_103_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_103_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[103]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_103_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[103]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_104_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_104_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[104]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_104_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[104]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_105_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_105_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[105]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_105_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[105]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_106_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_106_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[106]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_106_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[106]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_107_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_107_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[107]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_107_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[107]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_108_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_108_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[108]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_108_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[108]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_109_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_109_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[109]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_109_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[109]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);		
FIFO_D64_B32_wrapper inst_qr_110_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_110_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[110]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_110_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[110]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_111_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_111_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[111]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_111_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[111]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_112_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_112_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[112]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_112_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[112]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_113_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_113_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[113]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_113_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[113]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_114_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_114_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[114]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_114_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[114]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_115_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_115_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[115]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_115_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[115]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_116_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_116_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[116]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_116_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[116]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_117_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_117_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[117]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_117_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[117]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_118_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_118_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[118]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_118_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[118]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32_wrapper inst_qr_119_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_119_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[119]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_119_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[119]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);			
FIFO_D64_B32_wrapper inst_qr_120_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_120_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[120]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_120_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[120]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_121_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_121_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[121]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_121_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[121]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_122_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_122_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[122]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_122_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[122]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_123_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_123_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[123]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_123_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[123]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_124_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_124_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[124]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_124_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[124]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_125_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_125_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[125]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_125_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[125]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_126_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_126_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[126]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_126_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[126]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32_wrapper inst_qr_127_Sq (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(qr_127_Sq),
    .FIFO_READ_0_rd_en(qr_Sq_fifo_rd_en[127]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(PE_127_mul_res),
    .FIFO_WRITE_0_wr_en(qr_Sq_fifo_wr_en[127]),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// Latency = 12	* 7 = 84
	
L1_Floating_Add_Array inst_L1_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(PE_0_mul_res),
	.add_0_b_i(PE_1_mul_res),
	.add_1_a_i(PE_2_mul_res),
	.add_1_b_i(PE_3_mul_res),
	.add_2_a_i(PE_4_mul_res),
	.add_2_b_i(PE_5_mul_res),
	.add_3_a_i(PE_6_mul_res),
	.add_3_b_i(PE_7_mul_res),
	.add_4_a_i(PE_8_mul_res),
	.add_4_b_i(PE_9_mul_res),
	.add_5_a_i(PE_10_mul_res),
	.add_5_b_i(PE_11_mul_res),	
	.add_6_a_i(PE_12_mul_res),
	.add_6_b_i(PE_13_mul_res),	
	.add_7_a_i(PE_14_mul_res),
	.add_7_b_i(PE_15_mul_res),
	.add_8_a_i(PE_16_mul_res),
	.add_8_b_i(PE_17_mul_res),	
	.add_9_a_i(PE_18_mul_res),
	.add_9_b_i(PE_19_mul_res),		
	.add_10_a_i(PE_20_mul_res),
	.add_10_b_i(PE_21_mul_res),
	.add_11_a_i(PE_22_mul_res),
	.add_11_b_i(PE_23_mul_res),
	.add_12_a_i(PE_24_mul_res),
	.add_12_b_i(PE_25_mul_res),
	.add_13_a_i(PE_26_mul_res),
	.add_13_b_i(PE_27_mul_res),
	.add_14_a_i(PE_28_mul_res),
	.add_14_b_i(PE_29_mul_res),
	.add_15_a_i(PE_30_mul_res),
	.add_15_b_i(PE_31_mul_res),	
	.add_16_a_i(PE_32_mul_res),
	.add_16_b_i(PE_33_mul_res),	
	.add_17_a_i(PE_34_mul_res),
	.add_17_b_i(PE_35_mul_res),
	.add_18_a_i(PE_36_mul_res),
	.add_18_b_i(PE_37_mul_res),	
	.add_19_a_i(PE_38_mul_res),
	.add_19_b_i(PE_39_mul_res),		
	.add_20_a_i(PE_40_mul_res),
	.add_20_b_i(PE_41_mul_res),
	.add_21_a_i(PE_42_mul_res),
	.add_21_b_i(PE_43_mul_res),
	.add_22_a_i(PE_44_mul_res),
	.add_22_b_i(PE_45_mul_res),
	.add_23_a_i(PE_46_mul_res),
	.add_23_b_i(PE_47_mul_res),
	.add_24_a_i(PE_48_mul_res),
	.add_24_b_i(PE_49_mul_res),
	.add_25_a_i(PE_50_mul_res),
	.add_25_b_i(PE_51_mul_res),	
	.add_26_a_i(PE_52_mul_res),
	.add_26_b_i(PE_53_mul_res),	
	.add_27_a_i(PE_54_mul_res),
	.add_27_b_i(PE_55_mul_res),
	.add_28_a_i(PE_56_mul_res),
	.add_28_b_i(PE_57_mul_res),	
	.add_29_a_i(PE_58_mul_res),
	.add_29_b_i(PE_59_mul_res),		
	.add_30_a_i(PE_60_mul_res),
	.add_30_b_i(PE_61_mul_res),
	.add_31_a_i(PE_62_mul_res),
	.add_31_b_i(PE_63_mul_res),
	.add_32_a_i(PE_64_mul_res),
	.add_32_b_i(PE_65_mul_res),
	.add_33_a_i(PE_66_mul_res),
	.add_33_b_i(PE_67_mul_res),
	.add_34_a_i(PE_68_mul_res),
	.add_34_b_i(PE_69_mul_res),
	.add_35_a_i(PE_70_mul_res),
	.add_35_b_i(PE_71_mul_res),	
	.add_36_a_i(PE_72_mul_res),
	.add_36_b_i(PE_73_mul_res),	
	.add_37_a_i(PE_74_mul_res),
	.add_37_b_i(PE_75_mul_res),
	.add_38_a_i(PE_76_mul_res),
	.add_38_b_i(PE_77_mul_res),	
	.add_39_a_i(PE_78_mul_res),
	.add_39_b_i(PE_79_mul_res),		
	.add_40_a_i(PE_80_mul_res),
	.add_40_b_i(PE_81_mul_res),
	.add_41_a_i(PE_82_mul_res),
	.add_41_b_i(PE_83_mul_res),
	.add_42_a_i(PE_84_mul_res),
	.add_42_b_i(PE_85_mul_res),
	.add_43_a_i(PE_86_mul_res),
	.add_43_b_i(PE_87_mul_res),
	.add_44_a_i(PE_88_mul_res),
	.add_44_b_i(PE_89_mul_res),
	.add_45_a_i(PE_90_mul_res),
	.add_45_b_i(PE_91_mul_res),	
	.add_46_a_i(PE_92_mul_res),
	.add_46_b_i(PE_93_mul_res),	
	.add_47_a_i(PE_94_mul_res),
	.add_47_b_i(PE_95_mul_res),
	.add_48_a_i(PE_96_mul_res),
	.add_48_b_i(PE_97_mul_res),	
	.add_49_a_i(PE_98_mul_res),
	.add_49_b_i(PE_99_mul_res),		
	.add_50_a_i(PE_100_mul_res),
	.add_50_b_i(PE_101_mul_res),
	.add_51_a_i(PE_102_mul_res),
	.add_51_b_i(PE_103_mul_res),
	.add_52_a_i(PE_104_mul_res),
	.add_52_b_i(PE_105_mul_res),
	.add_53_a_i(PE_106_mul_res),
	.add_53_b_i(PE_107_mul_res),
	.add_54_a_i(PE_108_mul_res),
	.add_54_b_i(PE_109_mul_res),
	.add_55_a_i(PE_110_mul_res),
	.add_55_b_i(PE_111_mul_res),	
	.add_56_a_i(PE_112_mul_res),
	.add_56_b_i(PE_113_mul_res),	
	.add_57_a_i(PE_114_mul_res),
	.add_57_b_i(PE_115_mul_res),
	.add_58_a_i(PE_116_mul_res),
	.add_58_b_i(PE_117_mul_res),	
	.add_59_a_i(PE_118_mul_res),
	.add_59_b_i(PE_119_mul_res),			
	.add_60_a_i(PE_120_mul_res),
	.add_60_b_i(PE_121_mul_res),
	.add_61_a_i(PE_122_mul_res),
	.add_61_b_i(PE_123_mul_res),
	.add_62_a_i(PE_124_mul_res),
	.add_62_b_i(PE_125_mul_res),
	.add_63_a_i(PE_126_mul_res),
	.add_63_b_i(PE_127_mul_res),
	.add_0_res_o(L1_add_0_res),
	.add_1_res_o(L1_add_1_res),
	.add_2_res_o(L1_add_2_res),
	.add_3_res_o(L1_add_3_res),
	.add_4_res_o(L1_add_4_res),
	.add_5_res_o(L1_add_5_res),
	.add_6_res_o(L1_add_6_res),
	.add_7_res_o(L1_add_7_res),
	.add_8_res_o(L1_add_8_res),
	.add_9_res_o(L1_add_9_res),	
	.add_10_res_o(L1_add_10_res),
	.add_11_res_o(L1_add_11_res),
	.add_12_res_o(L1_add_12_res),
	.add_13_res_o(L1_add_13_res),
	.add_14_res_o(L1_add_14_res),
	.add_15_res_o(L1_add_15_res),
	.add_16_res_o(L1_add_16_res),
	.add_17_res_o(L1_add_17_res),
	.add_18_res_o(L1_add_18_res),
	.add_19_res_o(L1_add_19_res),	
	.add_20_res_o(L1_add_20_res),
	.add_21_res_o(L1_add_21_res),
	.add_22_res_o(L1_add_22_res),
	.add_23_res_o(L1_add_23_res),
	.add_24_res_o(L1_add_24_res),
	.add_25_res_o(L1_add_25_res),
	.add_26_res_o(L1_add_26_res),
	.add_27_res_o(L1_add_27_res),
	.add_28_res_o(L1_add_28_res),
	.add_29_res_o(L1_add_29_res),	
	.add_30_res_o(L1_add_30_res),
	.add_31_res_o(L1_add_31_res),
	.add_32_res_o(L1_add_32_res),
	.add_33_res_o(L1_add_33_res),
	.add_34_res_o(L1_add_34_res),
	.add_35_res_o(L1_add_35_res),
	.add_36_res_o(L1_add_36_res),
	.add_37_res_o(L1_add_37_res),
	.add_38_res_o(L1_add_38_res),
	.add_39_res_o(L1_add_39_res),
	.add_40_res_o(L1_add_40_res),
	.add_41_res_o(L1_add_41_res),
	.add_42_res_o(L1_add_42_res),
	.add_43_res_o(L1_add_43_res),
	.add_44_res_o(L1_add_44_res),
	.add_45_res_o(L1_add_45_res),
	.add_46_res_o(L1_add_46_res),
	.add_47_res_o(L1_add_47_res),
	.add_48_res_o(L1_add_48_res),
	.add_49_res_o(L1_add_49_res),
	.add_50_res_o(L1_add_50_res),
	.add_51_res_o(L1_add_51_res),
	.add_52_res_o(L1_add_52_res),
	.add_53_res_o(L1_add_53_res),
	.add_54_res_o(L1_add_54_res),
	.add_55_res_o(L1_add_55_res),
	.add_56_res_o(L1_add_56_res),
	.add_57_res_o(L1_add_57_res),
	.add_58_res_o(L1_add_58_res),
	.add_59_res_o(L1_add_59_res),
	.add_60_res_o(L1_add_60_res),
	.add_61_res_o(L1_add_61_res),
	.add_62_res_o(L1_add_62_res),
	.add_63_res_o(L1_add_63_res)
    );

L2_Floating_Add_Array inst_L2_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(L1_add_0_res),
	.add_0_b_i(L1_add_1_res),
	.add_1_a_i(L1_add_2_res),
	.add_1_b_i(L1_add_3_res),
	.add_2_a_i(L1_add_4_res),
	.add_2_b_i(L1_add_5_res),
	.add_3_a_i(L1_add_6_res),
	.add_3_b_i(L1_add_7_res),
	.add_4_a_i(L1_add_8_res),
	.add_4_b_i(L1_add_9_res),
	.add_5_a_i(L1_add_10_res),
	.add_5_b_i(L1_add_11_res),	
	.add_6_a_i(L1_add_12_res),
	.add_6_b_i(L1_add_13_res),	
	.add_7_a_i(L1_add_14_res),
	.add_7_b_i(L1_add_15_res),
	.add_8_a_i(L1_add_16_res),
	.add_8_b_i(L1_add_17_res),	
	.add_9_a_i(L1_add_18_res),
	.add_9_b_i(L1_add_19_res),		
	.add_10_a_i(L1_add_20_res),
	.add_10_b_i(L1_add_21_res),
	.add_11_a_i(L1_add_22_res),
	.add_11_b_i(L1_add_23_res),
	.add_12_a_i(L1_add_24_res),
	.add_12_b_i(L1_add_25_res),
	.add_13_a_i(L1_add_26_res),
	.add_13_b_i(L1_add_27_res),
	.add_14_a_i(L1_add_28_res),
	.add_14_b_i(L1_add_29_res),
	.add_15_a_i(L1_add_30_res),
	.add_15_b_i(L1_add_31_res),	
	.add_16_a_i(L1_add_32_res),
	.add_16_b_i(L1_add_33_res),	
	.add_17_a_i(L1_add_34_res),
	.add_17_b_i(L1_add_35_res),
	.add_18_a_i(L1_add_36_res),
	.add_18_b_i(L1_add_37_res),	
	.add_19_a_i(L1_add_38_res),
	.add_19_b_i(L1_add_39_res),		
	.add_20_a_i(L1_add_40_res),
	.add_20_b_i(L1_add_41_res),
	.add_21_a_i(L1_add_42_res),
	.add_21_b_i(L1_add_43_res),
	.add_22_a_i(L1_add_44_res),
	.add_22_b_i(L1_add_45_res),
	.add_23_a_i(L1_add_46_res),
	.add_23_b_i(L1_add_47_res),
	.add_24_a_i(L1_add_48_res),
	.add_24_b_i(L1_add_49_res),
	.add_25_a_i(L1_add_50_res),
	.add_25_b_i(L1_add_51_res),	
	.add_26_a_i(L1_add_52_res),
	.add_26_b_i(L1_add_53_res),	
	.add_27_a_i(L1_add_54_res),
	.add_27_b_i(L1_add_55_res),
	.add_28_a_i(L1_add_56_res),
	.add_28_b_i(L1_add_57_res),	
	.add_29_a_i(L1_add_58_res),
	.add_29_b_i(L1_add_59_res),		
	.add_30_a_i(L1_add_60_res),
	.add_30_b_i(L1_add_61_res),
	.add_31_a_i(L1_add_62_res),
	.add_31_b_i(L1_add_63_res),
	.add_0_res_o(L2_add_0_res),
	.add_1_res_o(L2_add_1_res),
	.add_2_res_o(L2_add_2_res),
	.add_3_res_o(L2_add_3_res),
	.add_4_res_o(L2_add_4_res),
	.add_5_res_o(L2_add_5_res),
	.add_6_res_o(L2_add_6_res),
	.add_7_res_o(L2_add_7_res),
	.add_8_res_o(L2_add_8_res),
	.add_9_res_o(L2_add_9_res),	
	.add_10_res_o(L2_add_10_res),
	.add_11_res_o(L2_add_11_res),
	.add_12_res_o(L2_add_12_res),
	.add_13_res_o(L2_add_13_res),
	.add_14_res_o(L2_add_14_res),
	.add_15_res_o(L2_add_15_res),
	.add_16_res_o(L2_add_16_res),
	.add_17_res_o(L2_add_17_res),
	.add_18_res_o(L2_add_18_res),
	.add_19_res_o(L2_add_19_res),	
	.add_20_res_o(L2_add_20_res),
	.add_21_res_o(L2_add_21_res),
	.add_22_res_o(L2_add_22_res),
	.add_23_res_o(L2_add_23_res),
	.add_24_res_o(L2_add_24_res),
	.add_25_res_o(L2_add_25_res),
	.add_26_res_o(L2_add_26_res),
	.add_27_res_o(L2_add_27_res),
	.add_28_res_o(L2_add_28_res),
	.add_29_res_o(L2_add_29_res),	
	.add_30_res_o(L2_add_30_res),
	.add_31_res_o(L2_add_31_res)
    );

L3_Floating_Add_Array inst_L3_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(L2_add_0_res),
	.add_0_b_i(L2_add_1_res),
	.add_1_a_i(L2_add_2_res),
	.add_1_b_i(L2_add_3_res),
	.add_2_a_i(L2_add_4_res),
	.add_2_b_i(L2_add_5_res),
	.add_3_a_i(L2_add_6_res),
	.add_3_b_i(L2_add_7_res),
	.add_4_a_i(L2_add_8_res),
	.add_4_b_i(L2_add_9_res),
	.add_5_a_i(L2_add_10_res),
	.add_5_b_i(L2_add_11_res),	
	.add_6_a_i(L2_add_12_res),
	.add_6_b_i(L2_add_13_res),	
	.add_7_a_i(L2_add_14_res),
	.add_7_b_i(L2_add_15_res),
	.add_8_a_i(L2_add_16_res),
	.add_8_b_i(L2_add_17_res),	
	.add_9_a_i(L2_add_18_res),
	.add_9_b_i(L2_add_19_res),		
	.add_10_a_i(L2_add_20_res),
	.add_10_b_i(L2_add_21_res),
	.add_11_a_i(L2_add_22_res),
	.add_11_b_i(L2_add_23_res),
	.add_12_a_i(L2_add_24_res),
	.add_12_b_i(L2_add_25_res),
	.add_13_a_i(L2_add_26_res),
	.add_13_b_i(L2_add_27_res),
	.add_14_a_i(L2_add_28_res),
	.add_14_b_i(L2_add_29_res),
	.add_15_a_i(L2_add_30_res),
	.add_15_b_i(L2_add_31_res),	
	.add_0_res_o(L3_add_0_res),
	.add_1_res_o(L3_add_1_res),
	.add_2_res_o(L3_add_2_res),
	.add_3_res_o(L3_add_3_res),
	.add_4_res_o(L3_add_4_res),
	.add_5_res_o(L3_add_5_res),
	.add_6_res_o(L3_add_6_res),
	.add_7_res_o(L3_add_7_res),
	.add_8_res_o(L3_add_8_res),
	.add_9_res_o(L3_add_9_res),	
	.add_10_res_o(L3_add_10_res),
	.add_11_res_o(L3_add_11_res),
	.add_12_res_o(L3_add_12_res),
	.add_13_res_o(L3_add_13_res),
	.add_14_res_o(L3_add_14_res),
	.add_15_res_o(L3_add_15_res)
    );

L4_Floating_Add_Array inst_L4_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(L3_add_0_res),
	.add_0_b_i(L3_add_1_res),
	.add_1_a_i(L3_add_2_res),
	.add_1_b_i(L3_add_3_res),
	.add_2_a_i(L3_add_4_res),
	.add_2_b_i(L3_add_5_res),
	.add_3_a_i(L3_add_6_res),
	.add_3_b_i(L3_add_7_res),
	.add_4_a_i(L3_add_8_res),
	.add_4_b_i(L3_add_9_res),
	.add_5_a_i(L3_add_10_res),
	.add_5_b_i(L3_add_11_res),	
	.add_6_a_i(L3_add_12_res),
	.add_6_b_i(L3_add_13_res),	
	.add_7_a_i(L3_add_14_res),
	.add_7_b_i(L3_add_15_res),
	.add_0_res_o(L4_add_0_res),
	.add_1_res_o(L4_add_1_res),
	.add_2_res_o(L4_add_2_res),
	.add_3_res_o(L4_add_3_res),
	.add_4_res_o(L4_add_4_res),
	.add_5_res_o(L4_add_5_res),
	.add_6_res_o(L4_add_6_res),
	.add_7_res_o(L4_add_7_res)
    );

L5_Floating_Add_Array inst_L5_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(L4_add_0_res),
	.add_0_b_i(L4_add_1_res),
	.add_1_a_i(L4_add_2_res),
	.add_1_b_i(L4_add_3_res),
	.add_2_a_i(L4_add_4_res),
	.add_2_b_i(L4_add_5_res),
	.add_3_a_i(L4_add_6_res),
	.add_3_b_i(L4_add_7_res),
	.add_0_res_o(L5_add_0_res),
	.add_1_res_o(L5_add_1_res),
	.add_2_res_o(L5_add_2_res),
	.add_3_res_o(L5_add_3_res)
    );

L6_Floating_Add_Array inst_L6_Floating_Add_Array (
    .clk_i(clk_i),	
	.add_0_a_i(L5_add_0_res),
	.add_0_b_i(L5_add_1_res),
	.add_1_a_i(L5_add_2_res),
	.add_1_b_i(L5_add_3_res),
	.add_0_res_o(L6_add_0_res),
	.add_1_res_o(L6_add_1_res)
    );

Floating_Add inst_L7_Floating_Add_Array (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(L6_add_0_res),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(L6_add_1_res),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(L7_add_res)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_104_1b inst_data_sof_dly_104 (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(data_sof_i),	 
	.out_o(data_sof_dly_104)
    );

Mux_2I1O_32b_dly inst_Mux_2I1O_32b_dly (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_0_i(L8_add_res_dly_3),
	.in_1_i(32'h0000_0000),	 
	.out_o(L8_b_data),
	.sel_i(data_sof_dly_104)
    );

    //Floating_Add Latency = 12

Floating_Add inst_L8_Floating_Add_Array (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(L7_add_res),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(L8_b_data),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(L8_add_res)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_3_32b inst_DLY_3_32b (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(L8_add_res),	 
	.out_o(L8_add_res_dly_3)
    );

DLY_1_32b inst_Euc_dist_out (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(L8_add_res_dly_3),	 
	.out_o(Euc_dist_o)
    );

DLY_121_1b inst_Euc_dist_vld_out (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(data_vld_i & data_eof_i & (~coef_gen_i)),	 
	.out_o(Euc_dist_vld_o)
    );

DLY_121_16b inst_cluster_id_out (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(data_id_i),	 
	.out_o(cluster_id_o)
    );

//////////////////////////////////////////////////////////////////////////////

	wire   [31:0] pre_cmptd_coef_0;
	wire   [31:0] pre_cmptd_coef_1;
	wire   [31:0] pre_cmptd_coef_2;
	wire   [31:0] pre_cmptd_coef_3;
	wire   [31:0] pre_cmptd_coef_4;

	wire   [31:0] pre_cmptd_coef_0_out;

    wire   [31:0] pre_cmptd_coef_2_copy;

	wire   pre_cmptd_coef_0_wr;
	wire   pre_cmptd_coef_1_wr;
	wire   pre_cmptd_coef_2_wr;
	wire   pre_cmptd_coef_3_wr;
	wire   pre_cmptd_coef_4_wr;

    wire   pre_cmptd_coef_2_copy_rd;

    wire   [31:0] sqr_pre_cmptd_coef_2;
	wire   [31:0] sqr_pre_cmptd_coef_2_out;
	wire   sqr_pre_cmptd_coef_2_wr;
	
    wire   [31:0] sum_of_qd_sub_c;
    wire   [31:0] sum_of_qd_sub_c_out;	
	wire   sum_of_qd_sub_c_wr;

	wire   [31:0] max_abs_qd_sub_c;
	wire   [31:0] max_abs_qd_sub_c_out;	
	wire   max_abs_qd_sub_c_wr;

    wire   sqr_pre_cmptd_coef_2_rd;
	wire   sum_of_qd_sub_c_rd;
	wire   max_abs_qd_sub_c_rd;

	wire   [31:0] sqr_pre_cmptd_coef_2_mul_8191;	
	wire   [31:0] max_abs_qd_sub_c_out_dly_9;
	
	wire   [31:0] non_prin_Euc_dist_sub_epsilon;
	wire   [31:0] non_prin_Euc_dist_sub_epsilon_dly_2;
	
	wire   pre_cmptd_coef_2_fifo_empty;
	
    // (1) ||q_d - c||^2 <-> coef_2

DLY_1_32b inst_pre_cmptd_coef_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(L8_add_res_dly_3),	 
	.out_o(pre_cmptd_coef_2)
    );

DLY_121_1b inst_pre_cmptd_coef_2_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(data_vld_i & data_eof_i & coef_gen_i & (PE_mul_data_sel_i == 2'b00)),	 
	.out_o(pre_cmptd_coef_2_wr)
    );

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_2_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_2_o),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_2),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_2_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_2_out_copy (
    .FIFO_READ_0_empty(pre_cmptd_coef_2_fifo_empty),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_2_copy),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_2_copy_rd),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_2),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_2_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (1) ||q_d - c||
    // Latency = 29
Floating_Sqr inst_sqr_pre_cmptd_coef_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(L8_add_res_dly_3),              // input wire [31 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(sqr_pre_cmptd_coef_2)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_28_1b inst_sqr_pre_cmptd_coef_2_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(pre_cmptd_coef_2_wr),	 
	.out_o(sqr_pre_cmptd_coef_2_wr)
    );

FIFO_D64_B32_wrapper inst_sqr_pre_cmptd_coef_2_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(sqr_pre_cmptd_coef_2_out),
    .FIFO_READ_0_rd_en(sqr_pre_cmptd_coef_2_rd),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(sqr_pre_cmptd_coef_2),
    .FIFO_WRITE_0_wr_en(sqr_pre_cmptd_coef_2_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (2) sum(q_d - c)

DLY_1_32b inst_sum_of_qd_sub_c (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(L8_add_res_dly_3),	 
	.out_o(sum_of_qd_sub_c)
    );

DLY_121_1b inst_sum_of_qd_sub_c_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(data_vld_i & data_eof_i & coef_gen_i & (PE_mul_data_sel_i == 2'b01)),	 
	.out_o(sum_of_qd_sub_c_wr)
    );

FIFO_D64_B32_wrapper inst_sum_of_qd_sub_c_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(sum_of_qd_sub_c_out),
    .FIFO_READ_0_rd_en(sum_of_qd_sub_c_rd),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(sum_of_qd_sub_c),
    .FIFO_WRITE_0_wr_en(sum_of_qd_sub_c_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (3) max(|q_d - c|)

    wire   [4:0] nprobe_num_cnt;
	wire   [4:0] nprobe_num_cnt_thr;

    assign nprobe_num_cnt_thr = 5'h1E;   // 30

    wire   nprobe_num_cnt_en;
	wire   nprobe_num_cnt_clr;
    wire   nprobe_num_cnt_is_thr;

    wire   [4:0] prin_dim_cnt;
	wire   [4:0] prin_dim_cnt_thr;

    assign prin_dim_cnt_thr = 5'h0;   // 127/128?

    wire   prin_dim_cnt_en;
	wire   prin_dim_cnt_clr;
    wire   prin_dim_cnt_is_thr;

    wire   max_din_vld;
	wire   max_din_sof;
	wire   max_din_eof;

    wire   max_din_vld_dly_1;
	wire   max_din_sof_dly_1;
	wire   max_din_eof_dly_1;

    wire   max_din_vld_dly_2;
	wire   max_din_sof_dly_2;
	wire   max_din_eof_dly_2;
	
	wire   find_max;

    wire   non_prin_Euc_dist_sub_epsilon_ce;
	
	wire   [4:0] all_comp_cnt_thr;//if DIM = 384, then all_comp_cnt_thr = 2
	wire   [4:0] prin_comp_cnt_thr;//if DIM = 384, principal component = 256, then prin_comp_cnt_thr = 1
	wire   query_all_prin_comp;
	
cnt_5b inst_nprobe_num_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(nprobe_num_cnt_en),      // input wire CE
    .SCLR(nprobe_num_cnt_clr),  // input wire SCLR
    .Q(nprobe_num_cnt)        // output wire [4 : 0] Q
    );

cnt_5b inst_prin_dim_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(prin_dim_cnt_en),      // input wire CE
    .SCLR(prin_dim_cnt_clr | (prin_dim_cnt_en & prin_dim_cnt_is_thr)),  // input wire SCLR
    .Q(prin_dim_cnt)        // output wire [4 : 0] Q
    );

	assign nprobe_num_cnt_is_thr = (nprobe_num_cnt == nprobe_num_cnt_thr);
    assign prin_dim_cnt_is_thr = (prin_dim_cnt == prin_dim_cnt_thr);

	assign nprobe_num_cnt_en = ((prin_dim_cnt == prin_dim_cnt_thr) & prin_dim_cnt_en);
	
    assign abs_qd_sub_c_rd_addr = {nprobe_num_cnt,prin_dim_cnt};

max_abs_ctrl inst_max_abs_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.max_abs_en_i(max_abs_en_i),
	.nprobe_num_cnt_is_thr_i(nprobe_num_cnt_is_thr),	
	.find_max_i(find_max),
	.nprobe_num_cnt_clr_o(nprobe_num_cnt_clr),
	.prin_dim_cnt_clr_o(prin_dim_cnt_clr),
	.prin_dim_cnt_en_o(prin_dim_cnt_en),
	.abs_qd_sub_c_rd_en_o(abs_qd_sub_c_rd_en),
    .sqr_pre_cmptd_coef_2_rd_o(sqr_pre_cmptd_coef_2_rd),
	.sum_of_qd_sub_c_rd_o(sum_of_qd_sub_c_rd),	
	.max_abs_qd_sub_c_rd_o(max_abs_qd_sub_c_rd),	
	.max_abs_end_o(max_abs_end_o)
    );

    assign max_din_vld = abs_qd_sub_c_rd_en;
    assign max_din_sof = (prin_dim_cnt == 5'b0_0000);
    assign max_din_eof = prin_dim_cnt_is_thr;
	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_vld_dly_1_inst (
      .Q(max_din_vld_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_vld)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_vld_dly_2_inst (
      .Q(max_din_vld_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_vld_dly_1)       // Data input
   );	

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_sof_dly_1_inst (
      .Q(max_din_sof_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_sof)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_sof_dly_2_inst (
      .Q(max_din_sof_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_sof_dly_1)       // Data input
   );	

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_eof_dly_1_inst (
      .Q(max_din_eof_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_eof)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) max_din_eof_dly_2_inst (
      .Q(max_din_eof_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(max_din_eof_dly_1)       // Data input
   );	
   
Max_floating_point inst_max_abs_qd_sub_c (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.din_0_i(abs_qd_sub_c_0),
	.din_1_i(abs_qd_sub_c_1),
	.din_2_i(abs_qd_sub_c_2),
	.din_3_i(abs_qd_sub_c_3),
	.din_4_i(abs_qd_sub_c_4),
	.din_5_i(abs_qd_sub_c_5),
	.din_6_i(abs_qd_sub_c_6),
	.din_7_i(abs_qd_sub_c_7),
	.din_8_i(abs_qd_sub_c_8),
	.din_9_i(abs_qd_sub_c_9),
	.din_10_i(abs_qd_sub_c_10),
	.din_11_i(abs_qd_sub_c_11),
	.din_12_i(abs_qd_sub_c_12),
	.din_13_i(abs_qd_sub_c_13),
	.din_14_i(abs_qd_sub_c_14),
	.din_15_i(abs_qd_sub_c_15),
	.din_16_i(abs_qd_sub_c_16),
	.din_17_i(abs_qd_sub_c_17),
	.din_18_i(abs_qd_sub_c_18),
	.din_19_i(abs_qd_sub_c_19),
	.din_20_i(abs_qd_sub_c_20),
	.din_21_i(abs_qd_sub_c_21),
	.din_22_i(abs_qd_sub_c_22),
	.din_23_i(abs_qd_sub_c_23),
	.din_24_i(abs_qd_sub_c_24),
	.din_25_i(abs_qd_sub_c_25),
	.din_26_i(abs_qd_sub_c_26),
	.din_27_i(abs_qd_sub_c_27),
	.din_28_i(abs_qd_sub_c_28),
	.din_29_i(abs_qd_sub_c_29),
	.din_30_i(abs_qd_sub_c_30),
	.din_31_i(abs_qd_sub_c_31),
	.din_32_i(abs_qd_sub_c_32),
	.din_33_i(abs_qd_sub_c_33),
	.din_34_i(abs_qd_sub_c_34),
	.din_35_i(abs_qd_sub_c_35),
	.din_36_i(abs_qd_sub_c_36),
	.din_37_i(abs_qd_sub_c_37),
	.din_38_i(abs_qd_sub_c_38),
	.din_39_i(abs_qd_sub_c_39),
	.din_40_i(abs_qd_sub_c_40),
	.din_41_i(abs_qd_sub_c_41),
	.din_42_i(abs_qd_sub_c_42),
	.din_43_i(abs_qd_sub_c_43),
	.din_44_i(abs_qd_sub_c_44),
	.din_45_i(abs_qd_sub_c_45),
	.din_46_i(abs_qd_sub_c_46),
	.din_47_i(abs_qd_sub_c_47),
	.din_48_i(abs_qd_sub_c_48),
	.din_49_i(abs_qd_sub_c_49),
	.din_50_i(abs_qd_sub_c_50),
	.din_51_i(abs_qd_sub_c_51),
	.din_52_i(abs_qd_sub_c_52),
	.din_53_i(abs_qd_sub_c_53),
	.din_54_i(abs_qd_sub_c_54),
	.din_55_i(abs_qd_sub_c_55),
	.din_56_i(abs_qd_sub_c_56),
	.din_57_i(abs_qd_sub_c_57),
	.din_58_i(abs_qd_sub_c_58),
	.din_59_i(abs_qd_sub_c_59),
	.din_60_i(abs_qd_sub_c_60),
	.din_61_i(abs_qd_sub_c_61),
	.din_62_i(abs_qd_sub_c_62),
	.din_63_i(abs_qd_sub_c_63),
	.din_64_i(abs_qd_sub_c_64),
	.din_65_i(abs_qd_sub_c_65),
	.din_66_i(abs_qd_sub_c_66),
	.din_67_i(abs_qd_sub_c_67),
	.din_68_i(abs_qd_sub_c_68),
	.din_69_i(abs_qd_sub_c_69),
	.din_70_i(abs_qd_sub_c_70),
	.din_71_i(abs_qd_sub_c_71),
	.din_72_i(abs_qd_sub_c_72),
	.din_73_i(abs_qd_sub_c_73),
	.din_74_i(abs_qd_sub_c_74),
	.din_75_i(abs_qd_sub_c_75),
	.din_76_i(abs_qd_sub_c_76),
	.din_77_i(abs_qd_sub_c_77),
	.din_78_i(abs_qd_sub_c_78),
	.din_79_i(abs_qd_sub_c_79),
	.din_80_i(abs_qd_sub_c_80),
	.din_81_i(abs_qd_sub_c_81),
	.din_82_i(abs_qd_sub_c_82),
	.din_83_i(abs_qd_sub_c_83),
	.din_84_i(abs_qd_sub_c_84),
	.din_85_i(abs_qd_sub_c_85),
	.din_86_i(abs_qd_sub_c_86),
	.din_87_i(abs_qd_sub_c_87),
	.din_88_i(abs_qd_sub_c_88),
	.din_89_i(abs_qd_sub_c_89),
	.din_90_i(abs_qd_sub_c_90),
	.din_91_i(abs_qd_sub_c_91),
	.din_92_i(abs_qd_sub_c_92),
	.din_93_i(abs_qd_sub_c_93),
	.din_94_i(abs_qd_sub_c_94),
	.din_95_i(abs_qd_sub_c_95),
	.din_96_i(abs_qd_sub_c_96),
	.din_97_i(abs_qd_sub_c_97),
	.din_98_i(abs_qd_sub_c_98),
	.din_99_i(abs_qd_sub_c_99),
	.din_100_i(abs_qd_sub_c_100),
	.din_101_i(abs_qd_sub_c_101),
	.din_102_i(abs_qd_sub_c_102),
	.din_103_i(abs_qd_sub_c_103),
	.din_104_i(abs_qd_sub_c_104),
	.din_105_i(abs_qd_sub_c_105),
	.din_106_i(abs_qd_sub_c_106),
	.din_107_i(abs_qd_sub_c_107),
	.din_108_i(abs_qd_sub_c_108),
	.din_109_i(abs_qd_sub_c_109),
	.din_110_i(abs_qd_sub_c_110),
	.din_111_i(abs_qd_sub_c_111),
	.din_112_i(abs_qd_sub_c_112),
	.din_113_i(abs_qd_sub_c_113),
	.din_114_i(abs_qd_sub_c_114),
	.din_115_i(abs_qd_sub_c_115),
	.din_116_i(abs_qd_sub_c_116),
	.din_117_i(abs_qd_sub_c_117),
	.din_118_i(abs_qd_sub_c_118),
	.din_119_i(abs_qd_sub_c_119),
	.din_120_i(abs_qd_sub_c_120),
	.din_121_i(abs_qd_sub_c_121),
	.din_122_i(abs_qd_sub_c_122),
	.din_123_i(abs_qd_sub_c_123),
	.din_124_i(abs_qd_sub_c_124),
	.din_125_i(abs_qd_sub_c_125),
	.din_126_i(abs_qd_sub_c_126),
	.din_127_i(abs_qd_sub_c_127),
    .din_vld_i(max_din_vld_dly_2),
    .din_sof_i(max_din_sof_dly_2),
	.din_eof_i(max_din_eof_dly_2),
	.find_max_o(find_max),	
    .dout_o(max_abs_qd_sub_c),
    .dout_vld_o(max_abs_qd_sub_c_wr)	
    );

FIFO_D64_B32_wrapper inst_max_abs_qd_sub_c_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(max_abs_qd_sub_c_out),
    .FIFO_READ_0_rd_en(max_abs_qd_sub_c_rd),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(max_abs_qd_sub_c),
    .FIFO_WRITE_0_wr_en(max_abs_qd_sub_c_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (3) ||q_d - c|| * 8191 / max(|q_d - c|) <-> coef_3
	
	// Latency = 9
Floating_Mul inst_sqr_pre_cmptd_coef_2_mul_8191 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(sqr_pre_cmptd_coef_2_out),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(32'h45FF_F800),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(sqr_pre_cmptd_coef_2_mul_8191)    // output wire [31 : 0] m_axis_result_tdata
    );	

DLY_9_32b inst_max_abs_qd_sub_c_out_dly_9 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(max_abs_qd_sub_c_out),
	.out_o(max_abs_qd_sub_c_out_dly_9)
    );

    // Latency = 29
Floating_Div inst_pre_cmptd_coef_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(sqr_pre_cmptd_coef_2_mul_8191),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(max_abs_qd_sub_c_out_dly_9),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(pre_cmptd_coef_3)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_39_1b inst_pre_cmptd_coef_3_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(max_abs_qd_sub_c_rd),	 
	.out_o(pre_cmptd_coef_3_wr)
    );

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_3_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_3_o),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_3),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_3_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

    // (3) ||q_d - c|| * const_bound - 0.5 * sum(q_d - c) <-> coef_1
	// const_bound = 0.58

	// Latency = 22
coef_1_gen inst_inst_pre_cmptd_coef_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_a_i(sqr_pre_cmptd_coef_2_out),
	.din_b_i(sum_of_qd_sub_c_out),
	.dout_o(pre_cmptd_coef_1)
    );

DLY_23_1b inst_pre_cmptd_coef_1_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(sqr_pre_cmptd_coef_2_rd),	 
	.out_o(pre_cmptd_coef_1_wr)
    );

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_1_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_1_o),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_1),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_1_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (3) (0.5 - (2^(B-1))) * sum(q_d - c) <-> coef_4
    // B = 9, (0.5 - (2^(B-1))) = -255.5

	// Latency = 9	
Floating_Mul inst_pre_cmptd_coef_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(sum_of_qd_sub_c_out),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(32'hC37F_8000),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(pre_cmptd_coef_4)    // output wire [31 : 0] m_axis_result_tdata
    );

DLY_10_1b inst_pre_cmptd_coef_4_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(sum_of_qd_sub_c_rd),	 
	.out_o(pre_cmptd_coef_4_wr)
    );

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_4_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_4_o),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_4),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_4_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	// (4) ||q_r||^2

	// (5) ||q_r||^2 - epsilon_d = sum((1 - m * sigma^2) * q_r^2), m = 5, epsilon_d = m * sum(q_r^2 * sigma^2)

DLY_1_32b inst_non_prin_Euc_dist_sub_epsilon (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(L8_add_res_dly_3),	 
	.out_o(non_prin_Euc_dist_sub_epsilon)
    );

DLY_121_1b inst_non_prin_Euc_dist_sub_epsilon_ce (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(qr_Sq_fifo_rd_en_dly_1 & data_eof_i),	 
	.out_o(non_prin_Euc_dist_sub_epsilon_ce)
    );

DLY_2_32b inst_non_prin_Euc_dist_sub_epsilon_dly_2 (
    .clk_i(clk_i),
	.ce_i(non_prin_Euc_dist_sub_epsilon_ce),	 
	.in_i(non_prin_Euc_dist_sub_epsilon),	 
	.out_o(non_prin_Euc_dist_sub_epsilon_dly_2)
    );
	
    // (5) ||q_d - c||^2 + ||q_r||^2 - epsilon_d <-> coef_0

coef_0_gen_ctrl inst_coef_0_gen_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.gen_en_i(non_prin_Euc_dist_sub_epsilon_ce),
	.fifo_empty_i(pre_cmptd_coef_2_fifo_empty),
	.fifo_rd_en_o(pre_cmptd_coef_2_copy_rd)
    );

	// Latency = 12	
Floating_Add inst_pre_cmptd_coef_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(pre_cmptd_coef_2_copy),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(non_prin_Euc_dist_sub_epsilon_dly_2),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(pre_cmptd_coef_0)    // output wire [31 : 0] m_axis_result_tdata
    );	

DLY_13_1b inst_pre_cmptd_coef_0_wr (
    .clk_i(clk_i),
	.ce_i(1'b1),	 
	.in_i(pre_cmptd_coef_2_copy_rd),	 
	.out_o(pre_cmptd_coef_0_wr)
    );

FIFO_D64_B32_wrapper inst_pre_cmptd_coef_0_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(pre_cmptd_coef_0_out),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_0),
    .FIFO_WRITE_0_wr_en(pre_cmptd_coef_0_wr),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

FIFO_D64_B16_wrapper inst_selected_cluster_id_out (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(selected_cluster_id_o),
    .FIFO_READ_0_rd_en(pre_cmptd_coef_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(selected_cluster_id_i),
    .FIFO_WRITE_0_wr_en(selected_cluster_id_vld_i),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

	assign query_all_prin_comp = (all_comp_cnt_thr == prin_comp_cnt_thr);
    assign pre_cmptd_coef_0_o = query_all_prin_comp ? pre_cmptd_coef_2_o : pre_cmptd_coef_0_out;
	
endmodule
