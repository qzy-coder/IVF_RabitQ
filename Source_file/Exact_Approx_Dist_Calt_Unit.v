`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/01 14:15:52
// Design Name: 
// Module Name: Exact_Approx_Dist_Calt_Unit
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
module Exact_Approx_Dist_Calt_Unit(
    clk_i,
	rst_i,

    mode_i,//2'b00 <-> exact_dist, 2'b01 <-> approx_dist, 2'b10 <-> exact_dist after filtering
	
    cluster_ID_i,
	
	vec_base_ID_clr_i,
	vec_base_ID_ce_i,
	
    quant_query_0_i,// short code
	
	short_vld_i,
	short_sof_i,
	short_eof_i,
	
    vec_0_short_i,
    vec_1_short_i,
    vec_2_short_i,
    vec_3_short_i,    
	vec_4_short_i,
    vec_5_short_i,
    vec_6_short_i,
    vec_7_short_i,
    vec_8_short_i,
    vec_9_short_i,	
    vec_10_short_i,
    vec_11_short_i,
    vec_12_short_i,
    vec_13_short_i,    
	vec_14_short_i,
    vec_15_short_i,
    vec_16_short_i,
    vec_17_short_i,
    vec_18_short_i,
    vec_19_short_i,	
    vec_20_short_i,
    vec_21_short_i,
    vec_22_short_i,
    vec_23_short_i,    
	vec_24_short_i,
    vec_25_short_i,
    vec_26_short_i,
    vec_27_short_i,
    vec_28_short_i,
    vec_29_short_i,	
    vec_30_short_i,
    vec_31_short_i,
    vec_32_short_i,
    vec_33_short_i,    
	vec_34_short_i,
    vec_35_short_i,
    vec_36_short_i,
    vec_37_short_i,
    vec_38_short_i,
    vec_39_short_i,	
    vec_40_short_i,
    vec_41_short_i,
    vec_42_short_i,
    vec_43_short_i,    
	vec_44_short_i,
    vec_45_short_i,
    vec_46_short_i,
    vec_47_short_i,
    vec_48_short_i,
    vec_49_short_i,	
    vec_50_short_i,
    vec_51_short_i,
    vec_52_short_i,
    vec_53_short_i,    
	vec_54_short_i,
    vec_55_short_i,
    vec_56_short_i,
    vec_57_short_i,
    vec_58_short_i,
    vec_59_short_i,	
    vec_60_short_i,
    vec_61_short_i,
    vec_62_short_i,
    vec_63_short_i, 

    quant_query_1_i,// long code

	long_vld_i,
	long_sof_i,
	long_eof_i,

    vec_0_long_i,
    vec_1_long_i,
    vec_2_long_i,
    vec_3_long_i,    
	vec_4_long_i,
    vec_5_long_i,
    vec_6_long_i,
    vec_7_long_i,
    vec_8_long_i,
    vec_9_long_i,	
    vec_10_long_i,
    vec_11_long_i,
    vec_12_long_i,
    vec_13_long_i,    
	vec_14_long_i,
    vec_15_long_i,
    vec_16_long_i,
    vec_17_long_i,
    vec_18_long_i,
    vec_19_long_i,	
    vec_20_long_i,
    vec_21_long_i,
    vec_22_long_i,
    vec_23_long_i,    
	vec_24_long_i,
    vec_25_long_i,
    vec_26_long_i,
    vec_27_long_i,
    vec_28_long_i,
    vec_29_long_i,	
    vec_30_long_i,
    vec_31_long_i,
    vec_32_long_i,
    vec_33_long_i,    
	vec_34_long_i,
    vec_35_long_i,
    vec_36_long_i,
    vec_37_long_i,
    vec_38_long_i,
    vec_39_long_i,	
    vec_40_long_i,
    vec_41_long_i,
    vec_42_long_i,
    vec_43_long_i,    
	vec_44_long_i,
    vec_45_long_i,
    vec_46_long_i,
    vec_47_long_i,
    vec_48_long_i,
    vec_49_long_i,	
    vec_50_long_i,
    vec_51_long_i,
    vec_52_long_i,
    vec_53_long_i,    
	vec_54_long_i,
    vec_55_long_i,
    vec_56_long_i,
    vec_57_long_i,
    vec_58_long_i,
    vec_59_long_i,	
    vec_60_long_i,
    vec_61_long_i,
    vec_62_long_i,
    vec_63_long_i, 

    factor_vld_i,

    vec_0_factor_i,
    vec_1_factor_i,
    vec_2_factor_i,
    vec_3_factor_i,
    vec_4_factor_i,
    vec_5_factor_i,
    vec_6_factor_i,
    vec_7_factor_i,
    vec_8_factor_i,
    vec_9_factor_i,
    vec_10_factor_i,
    vec_11_factor_i,
    vec_12_factor_i,
    vec_13_factor_i,
    vec_14_factor_i,
    vec_15_factor_i,
    vec_16_factor_i,
    vec_17_factor_i,
    vec_18_factor_i,
    vec_19_factor_i,
    vec_20_factor_i,
    vec_21_factor_i,
    vec_22_factor_i,
    vec_23_factor_i,
    vec_24_factor_i,
    vec_25_factor_i,
    vec_26_factor_i,
    vec_27_factor_i,
    vec_28_factor_i,
    vec_29_factor_i,
    vec_30_factor_i,
    vec_31_factor_i,
    vec_32_factor_i,
    vec_33_factor_i,
    vec_34_factor_i,
    vec_35_factor_i,
    vec_36_factor_i,
    vec_37_factor_i,
    vec_38_factor_i,
    vec_39_factor_i,
    vec_40_factor_i,
    vec_41_factor_i,
    vec_42_factor_i,
    vec_43_factor_i,
    vec_44_factor_i,
    vec_45_factor_i,
    vec_46_factor_i,
    vec_47_factor_i,
    vec_48_factor_i,
    vec_49_factor_i,
    vec_50_factor_i,
    vec_51_factor_i,
    vec_52_factor_i,
    vec_53_factor_i,
    vec_54_factor_i,
    vec_55_factor_i,
    vec_56_factor_i,
    vec_57_factor_i,
    vec_58_factor_i,
    vec_59_factor_i,
    vec_60_factor_i,
    vec_61_factor_i,
    vec_62_factor_i,
    vec_63_factor_i,
	
	pre_cmptd_coef_0_i,
	pre_cmptd_coef_1_i,
	pre_cmptd_coef_2_i,
	pre_cmptd_coef_3_i,
	pre_cmptd_coef_4_i,

    filtered_vec_ID_vld_i,
	
    filtered_vec_0_ID_i, 
    filtered_vec_1_ID_i, 
    filtered_vec_2_ID_i, 
    filtered_vec_3_ID_i, 
    filtered_vec_4_ID_i, 
    filtered_vec_5_ID_i, 
    filtered_vec_6_ID_i, 
    filtered_vec_7_ID_i, 
    filtered_vec_8_ID_i, 
    filtered_vec_9_ID_i, 
    filtered_vec_10_ID_i, 
    filtered_vec_11_ID_i, 
    filtered_vec_12_ID_i, 
    filtered_vec_13_ID_i, 
    filtered_vec_14_ID_i, 
    filtered_vec_15_ID_i, 
    filtered_vec_16_ID_i, 
    filtered_vec_17_ID_i, 
    filtered_vec_18_ID_i, 
    filtered_vec_19_ID_i, 
    filtered_vec_20_ID_i, 
    filtered_vec_21_ID_i, 
    filtered_vec_22_ID_i, 
    filtered_vec_23_ID_i, 
    filtered_vec_24_ID_i, 
    filtered_vec_25_ID_i, 
    filtered_vec_26_ID_i, 
    filtered_vec_27_ID_i, 
    filtered_vec_28_ID_i, 
    filtered_vec_29_ID_i, 
    filtered_vec_30_ID_i, 
    filtered_vec_31_ID_i, 
    filtered_vec_32_ID_i, 
    filtered_vec_33_ID_i, 
    filtered_vec_34_ID_i, 
    filtered_vec_35_ID_i, 
    filtered_vec_36_ID_i, 
    filtered_vec_37_ID_i, 
    filtered_vec_38_ID_i, 
    filtered_vec_39_ID_i, 
    filtered_vec_40_ID_i, 
    filtered_vec_41_ID_i, 
    filtered_vec_42_ID_i, 
    filtered_vec_43_ID_i, 
    filtered_vec_44_ID_i, 
    filtered_vec_45_ID_i, 
    filtered_vec_46_ID_i, 
    filtered_vec_47_ID_i, 
    filtered_vec_48_ID_i, 
    filtered_vec_49_ID_i, 
    filtered_vec_50_ID_i, 
    filtered_vec_51_ID_i, 
    filtered_vec_52_ID_i, 
    filtered_vec_53_ID_i, 
    filtered_vec_54_ID_i, 
    filtered_vec_55_ID_i, 
    filtered_vec_56_ID_i, 
    filtered_vec_57_ID_i, 
    filtered_vec_58_ID_i, 
    filtered_vec_59_ID_i, 
    filtered_vec_60_ID_i, 
    filtered_vec_61_ID_i, 
    filtered_vec_62_ID_i, 
    filtered_vec_63_ID_i,

    filtered_vec_factor_vld_i, 
	
    filtered_vec_0_factor_i, 
    filtered_vec_1_factor_i, 
    filtered_vec_2_factor_i, 
    filtered_vec_3_factor_i, 
    filtered_vec_4_factor_i, 
    filtered_vec_5_factor_i, 
    filtered_vec_6_factor_i, 
    filtered_vec_7_factor_i, 
    filtered_vec_8_factor_i, 
    filtered_vec_9_factor_i, 
    filtered_vec_10_factor_i, 
    filtered_vec_11_factor_i, 
    filtered_vec_12_factor_i, 
    filtered_vec_13_factor_i, 
    filtered_vec_14_factor_i, 
    filtered_vec_15_factor_i, 
    filtered_vec_16_factor_i, 
    filtered_vec_17_factor_i, 
    filtered_vec_18_factor_i, 
    filtered_vec_19_factor_i, 
    filtered_vec_20_factor_i, 
    filtered_vec_21_factor_i, 
    filtered_vec_22_factor_i, 
    filtered_vec_23_factor_i, 
    filtered_vec_24_factor_i, 
    filtered_vec_25_factor_i, 
    filtered_vec_26_factor_i, 
    filtered_vec_27_factor_i, 
    filtered_vec_28_factor_i, 
    filtered_vec_29_factor_i, 
    filtered_vec_30_factor_i, 
    filtered_vec_31_factor_i, 
    filtered_vec_32_factor_i, 
    filtered_vec_33_factor_i, 
    filtered_vec_34_factor_i, 
    filtered_vec_35_factor_i, 
    filtered_vec_36_factor_i, 
    filtered_vec_37_factor_i, 
    filtered_vec_38_factor_i, 
    filtered_vec_39_factor_i, 
    filtered_vec_40_factor_i, 
    filtered_vec_41_factor_i, 
    filtered_vec_42_factor_i, 
    filtered_vec_43_factor_i, 
    filtered_vec_44_factor_i, 
    filtered_vec_45_factor_i, 
    filtered_vec_46_factor_i, 
    filtered_vec_47_factor_i, 
    filtered_vec_48_factor_i, 
    filtered_vec_49_factor_i, 
    filtered_vec_50_factor_i, 
    filtered_vec_51_factor_i, 
    filtered_vec_52_factor_i, 
    filtered_vec_53_factor_i, 
    filtered_vec_54_factor_i, 
    filtered_vec_55_factor_i, 
    filtered_vec_56_factor_i, 
    filtered_vec_57_factor_i, 
    filtered_vec_58_factor_i, 
    filtered_vec_59_factor_i, 
    filtered_vec_60_factor_i, 
    filtered_vec_61_factor_i, 
    filtered_vec_62_factor_i, 
    filtered_vec_63_factor_i, 

    filtered_short_code_dot_prod_vld_i,
	
    filtered_short_code_dot_prod_0_i, 
    filtered_short_code_dot_prod_1_i, 
    filtered_short_code_dot_prod_2_i, 
    filtered_short_code_dot_prod_3_i, 
    filtered_short_code_dot_prod_4_i, 
    filtered_short_code_dot_prod_5_i, 
    filtered_short_code_dot_prod_6_i, 
    filtered_short_code_dot_prod_7_i, 
    filtered_short_code_dot_prod_8_i, 
    filtered_short_code_dot_prod_9_i, 
    filtered_short_code_dot_prod_10_i, 
    filtered_short_code_dot_prod_11_i, 
    filtered_short_code_dot_prod_12_i, 
    filtered_short_code_dot_prod_13_i, 
    filtered_short_code_dot_prod_14_i, 
    filtered_short_code_dot_prod_15_i, 
    filtered_short_code_dot_prod_16_i, 
    filtered_short_code_dot_prod_17_i, 
    filtered_short_code_dot_prod_18_i, 
    filtered_short_code_dot_prod_19_i, 
    filtered_short_code_dot_prod_20_i, 
    filtered_short_code_dot_prod_21_i, 
    filtered_short_code_dot_prod_22_i, 
    filtered_short_code_dot_prod_23_i, 
    filtered_short_code_dot_prod_24_i, 
    filtered_short_code_dot_prod_25_i, 
    filtered_short_code_dot_prod_26_i, 
    filtered_short_code_dot_prod_27_i, 
    filtered_short_code_dot_prod_28_i, 
    filtered_short_code_dot_prod_29_i, 
    filtered_short_code_dot_prod_30_i, 
    filtered_short_code_dot_prod_31_i, 
    filtered_short_code_dot_prod_32_i, 
    filtered_short_code_dot_prod_33_i, 
    filtered_short_code_dot_prod_34_i, 
    filtered_short_code_dot_prod_35_i, 
    filtered_short_code_dot_prod_36_i, 
    filtered_short_code_dot_prod_37_i, 
    filtered_short_code_dot_prod_38_i, 
    filtered_short_code_dot_prod_39_i, 
    filtered_short_code_dot_prod_40_i, 
    filtered_short_code_dot_prod_41_i, 
    filtered_short_code_dot_prod_42_i, 
    filtered_short_code_dot_prod_43_i, 
    filtered_short_code_dot_prod_44_i, 
    filtered_short_code_dot_prod_45_i, 
    filtered_short_code_dot_prod_46_i, 
    filtered_short_code_dot_prod_47_i, 
    filtered_short_code_dot_prod_48_i, 
    filtered_short_code_dot_prod_49_i, 
    filtered_short_code_dot_prod_50_i, 
    filtered_short_code_dot_prod_51_i, 
    filtered_short_code_dot_prod_52_i, 
    filtered_short_code_dot_prod_53_i, 
    filtered_short_code_dot_prod_54_i, 
    filtered_short_code_dot_prod_55_i, 
    filtered_short_code_dot_prod_56_i, 
    filtered_short_code_dot_prod_57_i, 
    filtered_short_code_dot_prod_58_i, 
    filtered_short_code_dot_prod_59_i, 
    filtered_short_code_dot_prod_60_i, 
    filtered_short_code_dot_prod_61_i, 
    filtered_short_code_dot_prod_62_i, 
    filtered_short_code_dot_prod_63_i, 	

    filtered_pre_cmptd_coef_vld_i, 
	
    filtered_pre_cmptd_coef_0_i, 
    filtered_pre_cmptd_coef_1_i, 
    filtered_pre_cmptd_coef_2_i, 
    filtered_pre_cmptd_coef_3_i, 
    filtered_pre_cmptd_coef_4_i, 
    filtered_pre_cmptd_coef_5_i, 
    filtered_pre_cmptd_coef_6_i, 
    filtered_pre_cmptd_coef_7_i, 
    filtered_pre_cmptd_coef_8_i, 
    filtered_pre_cmptd_coef_9_i, 
    filtered_pre_cmptd_coef_10_i, 
    filtered_pre_cmptd_coef_11_i, 
    filtered_pre_cmptd_coef_12_i, 
    filtered_pre_cmptd_coef_13_i, 
    filtered_pre_cmptd_coef_14_i, 
    filtered_pre_cmptd_coef_15_i, 
    filtered_pre_cmptd_coef_16_i, 
    filtered_pre_cmptd_coef_17_i, 
    filtered_pre_cmptd_coef_18_i, 
    filtered_pre_cmptd_coef_19_i, 
    filtered_pre_cmptd_coef_20_i, 
    filtered_pre_cmptd_coef_21_i, 
    filtered_pre_cmptd_coef_22_i, 
    filtered_pre_cmptd_coef_23_i, 
    filtered_pre_cmptd_coef_24_i, 
    filtered_pre_cmptd_coef_25_i, 
    filtered_pre_cmptd_coef_26_i, 
    filtered_pre_cmptd_coef_27_i, 
    filtered_pre_cmptd_coef_28_i, 
    filtered_pre_cmptd_coef_29_i, 
    filtered_pre_cmptd_coef_30_i, 
    filtered_pre_cmptd_coef_31_i, 
    filtered_pre_cmptd_coef_32_i, 
    filtered_pre_cmptd_coef_33_i, 
    filtered_pre_cmptd_coef_34_i, 
    filtered_pre_cmptd_coef_35_i, 
    filtered_pre_cmptd_coef_36_i, 
    filtered_pre_cmptd_coef_37_i, 
    filtered_pre_cmptd_coef_38_i, 
    filtered_pre_cmptd_coef_39_i, 
    filtered_pre_cmptd_coef_40_i, 
    filtered_pre_cmptd_coef_41_i, 
    filtered_pre_cmptd_coef_42_i, 
    filtered_pre_cmptd_coef_43_i, 
    filtered_pre_cmptd_coef_44_i, 
    filtered_pre_cmptd_coef_45_i, 
    filtered_pre_cmptd_coef_46_i, 
    filtered_pre_cmptd_coef_47_i, 
    filtered_pre_cmptd_coef_48_i, 
    filtered_pre_cmptd_coef_49_i, 
    filtered_pre_cmptd_coef_50_i, 
    filtered_pre_cmptd_coef_51_i, 
    filtered_pre_cmptd_coef_52_i, 
    filtered_pre_cmptd_coef_53_i, 
    filtered_pre_cmptd_coef_54_i, 
    filtered_pre_cmptd_coef_55_i, 
    filtered_pre_cmptd_coef_56_i, 
    filtered_pre_cmptd_coef_57_i, 
    filtered_pre_cmptd_coef_58_i, 
    filtered_pre_cmptd_coef_59_i, 
    filtered_pre_cmptd_coef_60_i, 
    filtered_pre_cmptd_coef_61_i, 
    filtered_pre_cmptd_coef_62_i, 
    filtered_pre_cmptd_coef_63_i, 
	filtered_data_rd_end_o,
	
	approx_dist_rd_en_i,
	
    saved_vec_0_ID_o, 
    saved_vec_1_ID_o, 
    saved_vec_2_ID_o, 
    saved_vec_3_ID_o, 
    saved_vec_4_ID_o, 
    saved_vec_5_ID_o, 
    saved_vec_6_ID_o, 
    saved_vec_7_ID_o, 
    saved_vec_8_ID_o, 
    saved_vec_9_ID_o, 
    saved_vec_10_ID_o, 
    saved_vec_11_ID_o, 
    saved_vec_12_ID_o, 
    saved_vec_13_ID_o, 
    saved_vec_14_ID_o, 
    saved_vec_15_ID_o, 
    saved_vec_16_ID_o, 
    saved_vec_17_ID_o, 
    saved_vec_18_ID_o, 
    saved_vec_19_ID_o, 
    saved_vec_20_ID_o, 
    saved_vec_21_ID_o, 
    saved_vec_22_ID_o, 
    saved_vec_23_ID_o, 
    saved_vec_24_ID_o, 
    saved_vec_25_ID_o, 
    saved_vec_26_ID_o, 
    saved_vec_27_ID_o, 
    saved_vec_28_ID_o, 
    saved_vec_29_ID_o, 
    saved_vec_30_ID_o, 
    saved_vec_31_ID_o, 
    saved_vec_32_ID_o, 
    saved_vec_33_ID_o, 
    saved_vec_34_ID_o, 
    saved_vec_35_ID_o, 
    saved_vec_36_ID_o, 
    saved_vec_37_ID_o, 
    saved_vec_38_ID_o, 
    saved_vec_39_ID_o, 
    saved_vec_40_ID_o, 
    saved_vec_41_ID_o, 
    saved_vec_42_ID_o, 
    saved_vec_43_ID_o, 
    saved_vec_44_ID_o, 
    saved_vec_45_ID_o, 
    saved_vec_46_ID_o, 
    saved_vec_47_ID_o, 
    saved_vec_48_ID_o, 
    saved_vec_49_ID_o, 
    saved_vec_50_ID_o, 
    saved_vec_51_ID_o, 
    saved_vec_52_ID_o, 
    saved_vec_53_ID_o, 
    saved_vec_54_ID_o, 
    saved_vec_55_ID_o, 
    saved_vec_56_ID_o, 
    saved_vec_57_ID_o, 
    saved_vec_58_ID_o, 
    saved_vec_59_ID_o, 
    saved_vec_60_ID_o, 
    saved_vec_61_ID_o, 
    saved_vec_62_ID_o, 
    saved_vec_63_ID_o,

    saved_vec_0_factor_o,// factor 2 and factor 3 
    saved_vec_1_factor_o, 
    saved_vec_2_factor_o, 
    saved_vec_3_factor_o, 
    saved_vec_4_factor_o, 
    saved_vec_5_factor_o, 
    saved_vec_6_factor_o, 
    saved_vec_7_factor_o, 
    saved_vec_8_factor_o, 
    saved_vec_9_factor_o, 
    saved_vec_10_factor_o, 
    saved_vec_11_factor_o, 
    saved_vec_12_factor_o, 
    saved_vec_13_factor_o, 
    saved_vec_14_factor_o, 
    saved_vec_15_factor_o, 
    saved_vec_16_factor_o, 
    saved_vec_17_factor_o, 
    saved_vec_18_factor_o, 
    saved_vec_19_factor_o, 
    saved_vec_20_factor_o, 
    saved_vec_21_factor_o, 
    saved_vec_22_factor_o, 
    saved_vec_23_factor_o, 
    saved_vec_24_factor_o, 
    saved_vec_25_factor_o, 
    saved_vec_26_factor_o, 
    saved_vec_27_factor_o, 
    saved_vec_28_factor_o, 
    saved_vec_29_factor_o, 
    saved_vec_30_factor_o, 
    saved_vec_31_factor_o, 
    saved_vec_32_factor_o, 
    saved_vec_33_factor_o, 
    saved_vec_34_factor_o, 
    saved_vec_35_factor_o, 
    saved_vec_36_factor_o, 
    saved_vec_37_factor_o, 
    saved_vec_38_factor_o, 
    saved_vec_39_factor_o, 
    saved_vec_40_factor_o, 
    saved_vec_41_factor_o, 
    saved_vec_42_factor_o, 
    saved_vec_43_factor_o, 
    saved_vec_44_factor_o, 
    saved_vec_45_factor_o, 
    saved_vec_46_factor_o, 
    saved_vec_47_factor_o, 
    saved_vec_48_factor_o, 
    saved_vec_49_factor_o, 
    saved_vec_50_factor_o, 
    saved_vec_51_factor_o, 
    saved_vec_52_factor_o, 
    saved_vec_53_factor_o, 
    saved_vec_54_factor_o, 
    saved_vec_55_factor_o, 
    saved_vec_56_factor_o, 
    saved_vec_57_factor_o, 
    saved_vec_58_factor_o, 
    saved_vec_59_factor_o, 
    saved_vec_60_factor_o, 
    saved_vec_61_factor_o, 
    saved_vec_62_factor_o, 
    saved_vec_63_factor_o, 

    saved_short_code_dot_prod_0_o, 
    saved_short_code_dot_prod_1_o, 
    saved_short_code_dot_prod_2_o, 
    saved_short_code_dot_prod_3_o, 
    saved_short_code_dot_prod_4_o, 
    saved_short_code_dot_prod_5_o, 
    saved_short_code_dot_prod_6_o, 
    saved_short_code_dot_prod_7_o, 
    saved_short_code_dot_prod_8_o, 
    saved_short_code_dot_prod_9_o, 
    saved_short_code_dot_prod_10_o, 
    saved_short_code_dot_prod_11_o, 
    saved_short_code_dot_prod_12_o, 
    saved_short_code_dot_prod_13_o, 
    saved_short_code_dot_prod_14_o, 
    saved_short_code_dot_prod_15_o, 
    saved_short_code_dot_prod_16_o, 
    saved_short_code_dot_prod_17_o, 
    saved_short_code_dot_prod_18_o, 
    saved_short_code_dot_prod_19_o, 
    saved_short_code_dot_prod_20_o, 
    saved_short_code_dot_prod_21_o, 
    saved_short_code_dot_prod_22_o, 
    saved_short_code_dot_prod_23_o, 
    saved_short_code_dot_prod_24_o, 
    saved_short_code_dot_prod_25_o, 
    saved_short_code_dot_prod_26_o, 
    saved_short_code_dot_prod_27_o, 
    saved_short_code_dot_prod_28_o, 
    saved_short_code_dot_prod_29_o, 
    saved_short_code_dot_prod_30_o, 
    saved_short_code_dot_prod_31_o, 
    saved_short_code_dot_prod_32_o, 
    saved_short_code_dot_prod_33_o, 
    saved_short_code_dot_prod_34_o, 
    saved_short_code_dot_prod_35_o, 
    saved_short_code_dot_prod_36_o, 
    saved_short_code_dot_prod_37_o, 
    saved_short_code_dot_prod_38_o, 
    saved_short_code_dot_prod_39_o, 
    saved_short_code_dot_prod_40_o, 
    saved_short_code_dot_prod_41_o, 
    saved_short_code_dot_prod_42_o, 
    saved_short_code_dot_prod_43_o, 
    saved_short_code_dot_prod_44_o, 
    saved_short_code_dot_prod_45_o, 
    saved_short_code_dot_prod_46_o, 
    saved_short_code_dot_prod_47_o, 
    saved_short_code_dot_prod_48_o, 
    saved_short_code_dot_prod_49_o, 
    saved_short_code_dot_prod_50_o, 
    saved_short_code_dot_prod_51_o, 
    saved_short_code_dot_prod_52_o, 
    saved_short_code_dot_prod_53_o, 
    saved_short_code_dot_prod_54_o, 
    saved_short_code_dot_prod_55_o, 
    saved_short_code_dot_prod_56_o, 
    saved_short_code_dot_prod_57_o, 
    saved_short_code_dot_prod_58_o, 
    saved_short_code_dot_prod_59_o, 
    saved_short_code_dot_prod_60_o, 
    saved_short_code_dot_prod_61_o, 
    saved_short_code_dot_prod_62_o, 
    saved_short_code_dot_prod_63_o,

    saved_pre_cmptd_coef_0_o, 
    saved_pre_cmptd_coef_1_o, 
    saved_pre_cmptd_coef_2_o, 
    saved_pre_cmptd_coef_3_o, 
    saved_pre_cmptd_coef_4_o, 
    saved_pre_cmptd_coef_5_o, 
    saved_pre_cmptd_coef_6_o, 
    saved_pre_cmptd_coef_7_o, 
    saved_pre_cmptd_coef_8_o, 
    saved_pre_cmptd_coef_9_o, 
    saved_pre_cmptd_coef_10_o, 
    saved_pre_cmptd_coef_11_o, 
    saved_pre_cmptd_coef_12_o, 
    saved_pre_cmptd_coef_13_o, 
    saved_pre_cmptd_coef_14_o, 
    saved_pre_cmptd_coef_15_o, 
    saved_pre_cmptd_coef_16_o, 
    saved_pre_cmptd_coef_17_o, 
    saved_pre_cmptd_coef_18_o, 
    saved_pre_cmptd_coef_19_o, 
    saved_pre_cmptd_coef_20_o, 
    saved_pre_cmptd_coef_21_o, 
    saved_pre_cmptd_coef_22_o, 
    saved_pre_cmptd_coef_23_o, 
    saved_pre_cmptd_coef_24_o, 
    saved_pre_cmptd_coef_25_o, 
    saved_pre_cmptd_coef_26_o, 
    saved_pre_cmptd_coef_27_o, 
    saved_pre_cmptd_coef_28_o, 
    saved_pre_cmptd_coef_29_o, 
    saved_pre_cmptd_coef_30_o, 
    saved_pre_cmptd_coef_31_o, 
    saved_pre_cmptd_coef_32_o, 
    saved_pre_cmptd_coef_33_o, 
    saved_pre_cmptd_coef_34_o, 
    saved_pre_cmptd_coef_35_o, 
    saved_pre_cmptd_coef_36_o, 
    saved_pre_cmptd_coef_37_o, 
    saved_pre_cmptd_coef_38_o, 
    saved_pre_cmptd_coef_39_o, 
    saved_pre_cmptd_coef_40_o, 
    saved_pre_cmptd_coef_41_o, 
    saved_pre_cmptd_coef_42_o, 
    saved_pre_cmptd_coef_43_o, 
    saved_pre_cmptd_coef_44_o, 
    saved_pre_cmptd_coef_45_o, 
    saved_pre_cmptd_coef_46_o, 
    saved_pre_cmptd_coef_47_o, 
    saved_pre_cmptd_coef_48_o, 
    saved_pre_cmptd_coef_49_o, 
    saved_pre_cmptd_coef_50_o, 
    saved_pre_cmptd_coef_51_o, 
    saved_pre_cmptd_coef_52_o, 
    saved_pre_cmptd_coef_53_o, 
    saved_pre_cmptd_coef_54_o, 
    saved_pre_cmptd_coef_55_o, 
    saved_pre_cmptd_coef_56_o, 
    saved_pre_cmptd_coef_57_o, 
    saved_pre_cmptd_coef_58_o, 
    saved_pre_cmptd_coef_59_o, 
    saved_pre_cmptd_coef_60_o, 
    saved_pre_cmptd_coef_61_o, 
    saved_pre_cmptd_coef_62_o, 
    saved_pre_cmptd_coef_63_o, 

    approx_dist_fifo_empty_o,
	approx_dist_vld_o,
	
	approx_dist_0_o,
	approx_dist_1_o,
	approx_dist_2_o,
	approx_dist_3_o,
	approx_dist_4_o,
	approx_dist_5_o,
	approx_dist_6_o,
	approx_dist_7_o,
	approx_dist_8_o,
	approx_dist_9_o,	
	approx_dist_10_o,
	approx_dist_11_o,
	approx_dist_12_o,
	approx_dist_13_o,
	approx_dist_14_o,
	approx_dist_15_o,
	approx_dist_16_o,
	approx_dist_17_o,
	approx_dist_18_o,
	approx_dist_19_o,
	approx_dist_20_o,
	approx_dist_21_o,
	approx_dist_22_o,
	approx_dist_23_o,
	approx_dist_24_o,
	approx_dist_25_o,
	approx_dist_26_o,
	approx_dist_27_o,
	approx_dist_28_o,
	approx_dist_29_o,
	approx_dist_30_o,
	approx_dist_31_o,
	approx_dist_32_o,
	approx_dist_33_o,
	approx_dist_34_o,
	approx_dist_35_o,
	approx_dist_36_o,
	approx_dist_37_o,
	approx_dist_38_o,
	approx_dist_39_o,
	approx_dist_40_o,
	approx_dist_41_o,
	approx_dist_42_o,
	approx_dist_43_o,
	approx_dist_44_o,
	approx_dist_45_o,
	approx_dist_46_o,
	approx_dist_47_o,
	approx_dist_48_o,
	approx_dist_49_o,
	approx_dist_50_o,
	approx_dist_51_o,
	approx_dist_52_o,
	approx_dist_53_o,
	approx_dist_54_o,
	approx_dist_55_o,
	approx_dist_56_o,
	approx_dist_57_o,
	approx_dist_58_o,
	approx_dist_59_o,
	approx_dist_60_o,
	approx_dist_61_o,
	approx_dist_62_o,
	approx_dist_63_o,

    exact_dist_vld_o,
	
	exact_dist_0_o,
	exact_dist_1_o,
	exact_dist_2_o,
	exact_dist_3_o,
	exact_dist_4_o,
	exact_dist_5_o,
	exact_dist_6_o,
	exact_dist_7_o 	
    );

    input  clk_i;
	input  rst_i;

    input  [1:0] mode_i;
	
    input  [21:0] cluster_ID_i;//ID_index + ID, ID_index for HBM
	
	input  vec_base_ID_clr_i;
	input  vec_base_ID_ce_i;
	
    input  [3071:0] quant_query_0_i;// 128*24 short code

	input  short_vld_i;
	input  short_sof_i;
	input  short_eof_i;

    input  [127:0] vec_0_short_i;
    input  [127:0] vec_1_short_i;
    input  [127:0] vec_2_short_i;
    input  [127:0] vec_3_short_i;    
	input  [127:0] vec_4_short_i;
    input  [127:0] vec_5_short_i;
    input  [127:0] vec_6_short_i;
    input  [127:0] vec_7_short_i;
    input  [127:0] vec_8_short_i;
    input  [127:0] vec_9_short_i;	
    input  [127:0] vec_10_short_i;
    input  [127:0] vec_11_short_i;
    input  [127:0] vec_12_short_i;
    input  [127:0] vec_13_short_i;    
	input  [127:0] vec_14_short_i;
    input  [127:0] vec_15_short_i;
    input  [127:0] vec_16_short_i;
    input  [127:0] vec_17_short_i;
    input  [127:0] vec_18_short_i;
    input  [127:0] vec_19_short_i;	
    input  [127:0] vec_20_short_i;
    input  [127:0] vec_21_short_i;
    input  [127:0] vec_22_short_i;
    input  [127:0] vec_23_short_i;    
	input  [127:0] vec_24_short_i;
    input  [127:0] vec_25_short_i;
    input  [127:0] vec_26_short_i;
    input  [127:0] vec_27_short_i;
    input  [127:0] vec_28_short_i;
    input  [127:0] vec_29_short_i;	
    input  [127:0] vec_30_short_i;
    input  [127:0] vec_31_short_i;
    input  [127:0] vec_32_short_i;
    input  [127:0] vec_33_short_i;    
	input  [127:0] vec_34_short_i;
    input  [127:0] vec_35_short_i;
    input  [127:0] vec_36_short_i;
    input  [127:0] vec_37_short_i;
    input  [127:0] vec_38_short_i;
    input  [127:0] vec_39_short_i;	
    input  [127:0] vec_40_short_i;
    input  [127:0] vec_41_short_i;
    input  [127:0] vec_42_short_i;
    input  [127:0] vec_43_short_i;    
	input  [127:0] vec_44_short_i;
    input  [127:0] vec_45_short_i;
    input  [127:0] vec_46_short_i;
    input  [127:0] vec_47_short_i;
    input  [127:0] vec_48_short_i;
    input  [127:0] vec_49_short_i;	
    input  [127:0] vec_50_short_i;
    input  [127:0] vec_51_short_i;
    input  [127:0] vec_52_short_i;
    input  [127:0] vec_53_short_i;    
	input  [127:0] vec_54_short_i;
    input  [127:0] vec_55_short_i;
    input  [127:0] vec_56_short_i;
    input  [127:0] vec_57_short_i;
    input  [127:0] vec_58_short_i;
    input  [127:0] vec_59_short_i;	
    input  [127:0] vec_60_short_i;
    input  [127:0] vec_61_short_i;
    input  [127:0] vec_62_short_i;
    input  [127:0] vec_63_short_i; 

    input  [3071:0] quant_query_1_i;// 128*24 long code

	input  [63:0] long_vld_i;
	input  [63:0] long_sof_i;
	input  [63:0] long_eof_i;

    input  [127:0] vec_0_long_i;
    input  [127:0] vec_1_long_i;
    input  [127:0] vec_2_long_i;
    input  [127:0] vec_3_long_i;    
	input  [127:0] vec_4_long_i;
    input  [127:0] vec_5_long_i;
    input  [127:0] vec_6_long_i;
    input  [127:0] vec_7_long_i;
    input  [127:0] vec_8_long_i;
    input  [127:0] vec_9_long_i;	
    input  [127:0] vec_10_long_i;
    input  [127:0] vec_11_long_i;
    input  [127:0] vec_12_long_i;
    input  [127:0] vec_13_long_i;    
	input  [127:0] vec_14_long_i;
    input  [127:0] vec_15_long_i;
    input  [127:0] vec_16_long_i;
    input  [127:0] vec_17_long_i;
    input  [127:0] vec_18_long_i;
    input  [127:0] vec_19_long_i;	
    input  [127:0] vec_20_long_i;
    input  [127:0] vec_21_long_i;
    input  [127:0] vec_22_long_i;
    input  [127:0] vec_23_long_i;    
	input  [127:0] vec_24_long_i;
    input  [127:0] vec_25_long_i;
    input  [127:0] vec_26_long_i;
    input  [127:0] vec_27_long_i;
    input  [127:0] vec_28_long_i;
    input  [127:0] vec_29_long_i;	
    input  [127:0] vec_30_long_i;
    input  [127:0] vec_31_long_i;
    input  [127:0] vec_32_long_i;
    input  [127:0] vec_33_long_i;    
	input  [127:0] vec_34_long_i;
    input  [127:0] vec_35_long_i;
    input  [127:0] vec_36_long_i;
    input  [127:0] vec_37_long_i;
    input  [127:0] vec_38_long_i;
    input  [127:0] vec_39_long_i;	
    input  [127:0] vec_40_long_i;
    input  [127:0] vec_41_long_i;
    input  [127:0] vec_42_long_i;
    input  [127:0] vec_43_long_i;    
	input  [127:0] vec_44_long_i;
    input  [127:0] vec_45_long_i;
    input  [127:0] vec_46_long_i;
    input  [127:0] vec_47_long_i;
    input  [127:0] vec_48_long_i;
    input  [127:0] vec_49_long_i;	
    input  [127:0] vec_50_long_i;
    input  [127:0] vec_51_long_i;
    input  [127:0] vec_52_long_i;
    input  [127:0] vec_53_long_i;    
	input  [127:0] vec_54_long_i;
    input  [127:0] vec_55_long_i;
    input  [127:0] vec_56_long_i;
    input  [127:0] vec_57_long_i;
    input  [127:0] vec_58_long_i;
    input  [127:0] vec_59_long_i;	
    input  [127:0] vec_60_long_i;
    input  [127:0] vec_61_long_i;
    input  [127:0] vec_62_long_i;
    input  [127:0] vec_63_long_i; 

    // Approx Dist
    // factor_0: ||o_d - c||^2 + ||o_r||^2 - epsilon_r
	// factor_1: -5 / sqr(D) * ||o_d - c||
	
	// Exact Dist
	// factor_2: ||o_d - c||^2
	// factor_3: -ex_xip_norm

    input  factor_vld_i;

    input  [127:0] vec_0_factor_i;//{factor_3, factor_2, factor_1, factor_0}
    input  [127:0] vec_1_factor_i;
    input  [127:0] vec_2_factor_i;
    input  [127:0] vec_3_factor_i;    
	input  [127:0] vec_4_factor_i;
    input  [127:0] vec_5_factor_i;
    input  [127:0] vec_6_factor_i;
    input  [127:0] vec_7_factor_i;
    input  [127:0] vec_8_factor_i;
    input  [127:0] vec_9_factor_i;	
    input  [127:0] vec_10_factor_i;
    input  [127:0] vec_11_factor_i;
    input  [127:0] vec_12_factor_i;
    input  [127:0] vec_13_factor_i;    
	input  [127:0] vec_14_factor_i;
    input  [127:0] vec_15_factor_i;
    input  [127:0] vec_16_factor_i;
    input  [127:0] vec_17_factor_i;
    input  [127:0] vec_18_factor_i;
    input  [127:0] vec_19_factor_i;	
    input  [127:0] vec_20_factor_i;
    input  [127:0] vec_21_factor_i;
    input  [127:0] vec_22_factor_i;
    input  [127:0] vec_23_factor_i;    
	input  [127:0] vec_24_factor_i;
    input  [127:0] vec_25_factor_i;
    input  [127:0] vec_26_factor_i;
    input  [127:0] vec_27_factor_i;
    input  [127:0] vec_28_factor_i;
    input  [127:0] vec_29_factor_i;	
    input  [127:0] vec_30_factor_i;
    input  [127:0] vec_31_factor_i;
    input  [127:0] vec_32_factor_i;
    input  [127:0] vec_33_factor_i;    
	input  [127:0] vec_34_factor_i;
    input  [127:0] vec_35_factor_i;
    input  [127:0] vec_36_factor_i;
    input  [127:0] vec_37_factor_i;
    input  [127:0] vec_38_factor_i;
    input  [127:0] vec_39_factor_i;	
    input  [127:0] vec_40_factor_i;
    input  [127:0] vec_41_factor_i;
    input  [127:0] vec_42_factor_i;
    input  [127:0] vec_43_factor_i;    
	input  [127:0] vec_44_factor_i;
    input  [127:0] vec_45_factor_i;
    input  [127:0] vec_46_factor_i;
    input  [127:0] vec_47_factor_i;
    input  [127:0] vec_48_factor_i;
    input  [127:0] vec_49_factor_i;	
    input  [127:0] vec_50_factor_i;
    input  [127:0] vec_51_factor_i;
    input  [127:0] vec_52_factor_i;
    input  [127:0] vec_53_factor_i;    
	input  [127:0] vec_54_factor_i;
    input  [127:0] vec_55_factor_i;
    input  [127:0] vec_56_factor_i;
    input  [127:0] vec_57_factor_i;
    input  [127:0] vec_58_factor_i;
    input  [127:0] vec_59_factor_i;	
    input  [127:0] vec_60_factor_i;
    input  [127:0] vec_61_factor_i;
    input  [127:0] vec_62_factor_i;
    input  [127:0] vec_63_factor_i; 

    // Pre-computed in IVF
	
    // Approx Dist
    // coef_0: ||q_d - c||^2 + ||q_r||^2 - epsilon_d
	// coef_1: ||q_d - c|| * const_bound - 0.5 * sum(q_d - c)
	
	// Exact Dist
	// coef_2: ||q_d - c||^2
	// coef_3: ||q_d - c|| * 8191 / max(|q_d - c|)
	// coef_4: (0.5 - (2^(B-1))) * sum(q_d - c)

	input  [31:0] pre_cmptd_coef_0_i;
	input  [31:0] pre_cmptd_coef_1_i;
	
	input  [31:0] pre_cmptd_coef_2_i;
	input  [31:0] pre_cmptd_coef_3_i;
	input  [31:0] pre_cmptd_coef_4_i;

    input  [63:0] filtered_vec_ID_vld_i;
	
    input  [31:0] filtered_vec_0_ID_i; 
    input  [31:0] filtered_vec_1_ID_i; 
    input  [31:0] filtered_vec_2_ID_i; 
    input  [31:0] filtered_vec_3_ID_i; 
    input  [31:0] filtered_vec_4_ID_i; 
    input  [31:0] filtered_vec_5_ID_i; 
    input  [31:0] filtered_vec_6_ID_i; 
    input  [31:0] filtered_vec_7_ID_i; 
    input  [31:0] filtered_vec_8_ID_i; 
    input  [31:0] filtered_vec_9_ID_i; 
    input  [31:0] filtered_vec_10_ID_i; 
    input  [31:0] filtered_vec_11_ID_i; 
    input  [31:0] filtered_vec_12_ID_i; 
    input  [31:0] filtered_vec_13_ID_i; 
    input  [31:0] filtered_vec_14_ID_i; 
    input  [31:0] filtered_vec_15_ID_i; 
    input  [31:0] filtered_vec_16_ID_i; 
    input  [31:0] filtered_vec_17_ID_i; 
    input  [31:0] filtered_vec_18_ID_i; 
    input  [31:0] filtered_vec_19_ID_i; 
    input  [31:0] filtered_vec_20_ID_i; 
    input  [31:0] filtered_vec_21_ID_i; 
    input  [31:0] filtered_vec_22_ID_i; 
    input  [31:0] filtered_vec_23_ID_i; 
    input  [31:0] filtered_vec_24_ID_i; 
    input  [31:0] filtered_vec_25_ID_i; 
    input  [31:0] filtered_vec_26_ID_i; 
    input  [31:0] filtered_vec_27_ID_i; 
    input  [31:0] filtered_vec_28_ID_i; 
    input  [31:0] filtered_vec_29_ID_i; 
    input  [31:0] filtered_vec_30_ID_i; 
    input  [31:0] filtered_vec_31_ID_i; 
    input  [31:0] filtered_vec_32_ID_i; 
    input  [31:0] filtered_vec_33_ID_i; 
    input  [31:0] filtered_vec_34_ID_i; 
    input  [31:0] filtered_vec_35_ID_i; 
    input  [31:0] filtered_vec_36_ID_i; 
    input  [31:0] filtered_vec_37_ID_i; 
    input  [31:0] filtered_vec_38_ID_i; 
    input  [31:0] filtered_vec_39_ID_i; 
    input  [31:0] filtered_vec_40_ID_i; 
    input  [31:0] filtered_vec_41_ID_i; 
    input  [31:0] filtered_vec_42_ID_i; 
    input  [31:0] filtered_vec_43_ID_i; 
    input  [31:0] filtered_vec_44_ID_i; 
    input  [31:0] filtered_vec_45_ID_i; 
    input  [31:0] filtered_vec_46_ID_i; 
    input  [31:0] filtered_vec_47_ID_i; 
    input  [31:0] filtered_vec_48_ID_i; 
    input  [31:0] filtered_vec_49_ID_i; 
    input  [31:0] filtered_vec_50_ID_i; 
    input  [31:0] filtered_vec_51_ID_i; 
    input  [31:0] filtered_vec_52_ID_i; 
    input  [31:0] filtered_vec_53_ID_i; 
    input  [31:0] filtered_vec_54_ID_i; 
    input  [31:0] filtered_vec_55_ID_i; 
    input  [31:0] filtered_vec_56_ID_i; 
    input  [31:0] filtered_vec_57_ID_i; 
    input  [31:0] filtered_vec_58_ID_i; 
    input  [31:0] filtered_vec_59_ID_i; 
    input  [31:0] filtered_vec_60_ID_i; 
    input  [31:0] filtered_vec_61_ID_i; 
    input  [31:0] filtered_vec_62_ID_i; 
    input  [31:0] filtered_vec_63_ID_i;

    input  [63:0] filtered_vec_factor_vld_i; 
	
    input  [63:0] filtered_vec_0_factor_i; 
    input  [63:0] filtered_vec_1_factor_i; 
    input  [63:0] filtered_vec_2_factor_i; 
    input  [63:0] filtered_vec_3_factor_i; 
    input  [63:0] filtered_vec_4_factor_i; 
    input  [63:0] filtered_vec_5_factor_i; 
    input  [63:0] filtered_vec_6_factor_i; 
    input  [63:0] filtered_vec_7_factor_i; 
    input  [63:0] filtered_vec_8_factor_i; 
    input  [63:0] filtered_vec_9_factor_i; 
    input  [63:0] filtered_vec_10_factor_i; 
    input  [63:0] filtered_vec_11_factor_i; 
    input  [63:0] filtered_vec_12_factor_i; 
    input  [63:0] filtered_vec_13_factor_i; 
    input  [63:0] filtered_vec_14_factor_i; 
    input  [63:0] filtered_vec_15_factor_i; 
    input  [63:0] filtered_vec_16_factor_i; 
    input  [63:0] filtered_vec_17_factor_i; 
    input  [63:0] filtered_vec_18_factor_i; 
    input  [63:0] filtered_vec_19_factor_i; 
    input  [63:0] filtered_vec_20_factor_i; 
    input  [63:0] filtered_vec_21_factor_i; 
    input  [63:0] filtered_vec_22_factor_i; 
    input  [63:0] filtered_vec_23_factor_i; 
    input  [63:0] filtered_vec_24_factor_i; 
    input  [63:0] filtered_vec_25_factor_i; 
    input  [63:0] filtered_vec_26_factor_i; 
    input  [63:0] filtered_vec_27_factor_i; 
    input  [63:0] filtered_vec_28_factor_i; 
    input  [63:0] filtered_vec_29_factor_i; 
    input  [63:0] filtered_vec_30_factor_i; 
    input  [63:0] filtered_vec_31_factor_i; 
    input  [63:0] filtered_vec_32_factor_i; 
    input  [63:0] filtered_vec_33_factor_i; 
    input  [63:0] filtered_vec_34_factor_i; 
    input  [63:0] filtered_vec_35_factor_i; 
    input  [63:0] filtered_vec_36_factor_i; 
    input  [63:0] filtered_vec_37_factor_i; 
    input  [63:0] filtered_vec_38_factor_i; 
    input  [63:0] filtered_vec_39_factor_i; 
    input  [63:0] filtered_vec_40_factor_i; 
    input  [63:0] filtered_vec_41_factor_i; 
    input  [63:0] filtered_vec_42_factor_i; 
    input  [63:0] filtered_vec_43_factor_i; 
    input  [63:0] filtered_vec_44_factor_i; 
    input  [63:0] filtered_vec_45_factor_i; 
    input  [63:0] filtered_vec_46_factor_i; 
    input  [63:0] filtered_vec_47_factor_i; 
    input  [63:0] filtered_vec_48_factor_i; 
    input  [63:0] filtered_vec_49_factor_i; 
    input  [63:0] filtered_vec_50_factor_i; 
    input  [63:0] filtered_vec_51_factor_i; 
    input  [63:0] filtered_vec_52_factor_i; 
    input  [63:0] filtered_vec_53_factor_i; 
    input  [63:0] filtered_vec_54_factor_i; 
    input  [63:0] filtered_vec_55_factor_i; 
    input  [63:0] filtered_vec_56_factor_i; 
    input  [63:0] filtered_vec_57_factor_i; 
    input  [63:0] filtered_vec_58_factor_i; 
    input  [63:0] filtered_vec_59_factor_i; 
    input  [63:0] filtered_vec_60_factor_i; 
    input  [63:0] filtered_vec_61_factor_i; 
    input  [63:0] filtered_vec_62_factor_i; 
    input  [63:0] filtered_vec_63_factor_i; 

    input  [63:0] filtered_short_code_dot_prod_vld_i;
	
    input  [31:0] filtered_short_code_dot_prod_0_i; 
    input  [31:0] filtered_short_code_dot_prod_1_i; 
    input  [31:0] filtered_short_code_dot_prod_2_i; 
    input  [31:0] filtered_short_code_dot_prod_3_i; 
    input  [31:0] filtered_short_code_dot_prod_4_i; 
    input  [31:0] filtered_short_code_dot_prod_5_i; 
    input  [31:0] filtered_short_code_dot_prod_6_i; 
    input  [31:0] filtered_short_code_dot_prod_7_i; 
    input  [31:0] filtered_short_code_dot_prod_8_i; 
    input  [31:0] filtered_short_code_dot_prod_9_i; 
    input  [31:0] filtered_short_code_dot_prod_10_i; 
    input  [31:0] filtered_short_code_dot_prod_11_i; 
    input  [31:0] filtered_short_code_dot_prod_12_i; 
    input  [31:0] filtered_short_code_dot_prod_13_i; 
    input  [31:0] filtered_short_code_dot_prod_14_i; 
    input  [31:0] filtered_short_code_dot_prod_15_i; 
    input  [31:0] filtered_short_code_dot_prod_16_i; 
    input  [31:0] filtered_short_code_dot_prod_17_i; 
    input  [31:0] filtered_short_code_dot_prod_18_i; 
    input  [31:0] filtered_short_code_dot_prod_19_i; 
    input  [31:0] filtered_short_code_dot_prod_20_i; 
    input  [31:0] filtered_short_code_dot_prod_21_i; 
    input  [31:0] filtered_short_code_dot_prod_22_i; 
    input  [31:0] filtered_short_code_dot_prod_23_i; 
    input  [31:0] filtered_short_code_dot_prod_24_i; 
    input  [31:0] filtered_short_code_dot_prod_25_i; 
    input  [31:0] filtered_short_code_dot_prod_26_i; 
    input  [31:0] filtered_short_code_dot_prod_27_i; 
    input  [31:0] filtered_short_code_dot_prod_28_i; 
    input  [31:0] filtered_short_code_dot_prod_29_i; 
    input  [31:0] filtered_short_code_dot_prod_30_i; 
    input  [31:0] filtered_short_code_dot_prod_31_i; 
    input  [31:0] filtered_short_code_dot_prod_32_i; 
    input  [31:0] filtered_short_code_dot_prod_33_i; 
    input  [31:0] filtered_short_code_dot_prod_34_i; 
    input  [31:0] filtered_short_code_dot_prod_35_i; 
    input  [31:0] filtered_short_code_dot_prod_36_i; 
    input  [31:0] filtered_short_code_dot_prod_37_i; 
    input  [31:0] filtered_short_code_dot_prod_38_i; 
    input  [31:0] filtered_short_code_dot_prod_39_i; 
    input  [31:0] filtered_short_code_dot_prod_40_i; 
    input  [31:0] filtered_short_code_dot_prod_41_i; 
    input  [31:0] filtered_short_code_dot_prod_42_i; 
    input  [31:0] filtered_short_code_dot_prod_43_i; 
    input  [31:0] filtered_short_code_dot_prod_44_i; 
    input  [31:0] filtered_short_code_dot_prod_45_i; 
    input  [31:0] filtered_short_code_dot_prod_46_i; 
    input  [31:0] filtered_short_code_dot_prod_47_i; 
    input  [31:0] filtered_short_code_dot_prod_48_i; 
    input  [31:0] filtered_short_code_dot_prod_49_i; 
    input  [31:0] filtered_short_code_dot_prod_50_i; 
    input  [31:0] filtered_short_code_dot_prod_51_i; 
    input  [31:0] filtered_short_code_dot_prod_52_i; 
    input  [31:0] filtered_short_code_dot_prod_53_i; 
    input  [31:0] filtered_short_code_dot_prod_54_i; 
    input  [31:0] filtered_short_code_dot_prod_55_i; 
    input  [31:0] filtered_short_code_dot_prod_56_i; 
    input  [31:0] filtered_short_code_dot_prod_57_i; 
    input  [31:0] filtered_short_code_dot_prod_58_i; 
    input  [31:0] filtered_short_code_dot_prod_59_i; 
    input  [31:0] filtered_short_code_dot_prod_60_i; 
    input  [31:0] filtered_short_code_dot_prod_61_i; 
    input  [31:0] filtered_short_code_dot_prod_62_i; 
    input  [31:0] filtered_short_code_dot_prod_63_i; 	

    input  [63:0] filtered_pre_cmptd_coef_vld_i; 
	
    input  [95:0] filtered_pre_cmptd_coef_0_i; 
    input  [95:0] filtered_pre_cmptd_coef_1_i; 
    input  [95:0] filtered_pre_cmptd_coef_2_i; 
    input  [95:0] filtered_pre_cmptd_coef_3_i; 
    input  [95:0] filtered_pre_cmptd_coef_4_i; 
    input  [95:0] filtered_pre_cmptd_coef_5_i; 
    input  [95:0] filtered_pre_cmptd_coef_6_i; 
    input  [95:0] filtered_pre_cmptd_coef_7_i; 
    input  [95:0] filtered_pre_cmptd_coef_8_i; 
    input  [95:0] filtered_pre_cmptd_coef_9_i; 
    input  [95:0] filtered_pre_cmptd_coef_10_i; 
    input  [95:0] filtered_pre_cmptd_coef_11_i; 
    input  [95:0] filtered_pre_cmptd_coef_12_i; 
    input  [95:0] filtered_pre_cmptd_coef_13_i; 
    input  [95:0] filtered_pre_cmptd_coef_14_i; 
    input  [95:0] filtered_pre_cmptd_coef_15_i; 
    input  [95:0] filtered_pre_cmptd_coef_16_i; 
    input  [95:0] filtered_pre_cmptd_coef_17_i; 
    input  [95:0] filtered_pre_cmptd_coef_18_i; 
    input  [95:0] filtered_pre_cmptd_coef_19_i; 
    input  [95:0] filtered_pre_cmptd_coef_20_i; 
    input  [95:0] filtered_pre_cmptd_coef_21_i; 
    input  [95:0] filtered_pre_cmptd_coef_22_i; 
    input  [95:0] filtered_pre_cmptd_coef_23_i; 
    input  [95:0] filtered_pre_cmptd_coef_24_i; 
    input  [95:0] filtered_pre_cmptd_coef_25_i; 
    input  [95:0] filtered_pre_cmptd_coef_26_i; 
    input  [95:0] filtered_pre_cmptd_coef_27_i; 
    input  [95:0] filtered_pre_cmptd_coef_28_i; 
    input  [95:0] filtered_pre_cmptd_coef_29_i; 
    input  [95:0] filtered_pre_cmptd_coef_30_i; 
    input  [95:0] filtered_pre_cmptd_coef_31_i; 
    input  [95:0] filtered_pre_cmptd_coef_32_i; 
    input  [95:0] filtered_pre_cmptd_coef_33_i; 
    input  [95:0] filtered_pre_cmptd_coef_34_i; 
    input  [95:0] filtered_pre_cmptd_coef_35_i; 
    input  [95:0] filtered_pre_cmptd_coef_36_i; 
    input  [95:0] filtered_pre_cmptd_coef_37_i; 
    input  [95:0] filtered_pre_cmptd_coef_38_i; 
    input  [95:0] filtered_pre_cmptd_coef_39_i; 
    input  [95:0] filtered_pre_cmptd_coef_40_i; 
    input  [95:0] filtered_pre_cmptd_coef_41_i; 
    input  [95:0] filtered_pre_cmptd_coef_42_i; 
    input  [95:0] filtered_pre_cmptd_coef_43_i; 
    input  [95:0] filtered_pre_cmptd_coef_44_i; 
    input  [95:0] filtered_pre_cmptd_coef_45_i; 
    input  [95:0] filtered_pre_cmptd_coef_46_i; 
    input  [95:0] filtered_pre_cmptd_coef_47_i; 
    input  [95:0] filtered_pre_cmptd_coef_48_i; 
    input  [95:0] filtered_pre_cmptd_coef_49_i; 
    input  [95:0] filtered_pre_cmptd_coef_50_i; 
    input  [95:0] filtered_pre_cmptd_coef_51_i; 
    input  [95:0] filtered_pre_cmptd_coef_52_i; 
    input  [95:0] filtered_pre_cmptd_coef_53_i; 
    input  [95:0] filtered_pre_cmptd_coef_54_i; 
    input  [95:0] filtered_pre_cmptd_coef_55_i; 
    input  [95:0] filtered_pre_cmptd_coef_56_i; 
    input  [95:0] filtered_pre_cmptd_coef_57_i; 
    input  [95:0] filtered_pre_cmptd_coef_58_i; 
    input  [95:0] filtered_pre_cmptd_coef_59_i; 
    input  [95:0] filtered_pre_cmptd_coef_60_i; 
    input  [95:0] filtered_pre_cmptd_coef_61_i; 
    input  [95:0] filtered_pre_cmptd_coef_62_i; 
    input  [95:0] filtered_pre_cmptd_coef_63_i; 
    output filtered_data_rd_end_o;

    input  approx_dist_rd_en_i;

    output [31:0] saved_vec_0_ID_o; 
    output [31:0] saved_vec_1_ID_o; 
    output [31:0] saved_vec_2_ID_o; 
    output [31:0] saved_vec_3_ID_o; 
    output [31:0] saved_vec_4_ID_o; 
    output [31:0] saved_vec_5_ID_o; 
    output [31:0] saved_vec_6_ID_o; 
    output [31:0] saved_vec_7_ID_o; 
    output [31:0] saved_vec_8_ID_o; 
    output [31:0] saved_vec_9_ID_o; 
    output [31:0] saved_vec_10_ID_o; 
    output [31:0] saved_vec_11_ID_o; 
    output [31:0] saved_vec_12_ID_o; 
    output [31:0] saved_vec_13_ID_o; 
    output [31:0] saved_vec_14_ID_o; 
    output [31:0] saved_vec_15_ID_o; 
    output [31:0] saved_vec_16_ID_o; 
    output [31:0] saved_vec_17_ID_o; 
    output [31:0] saved_vec_18_ID_o; 
    output [31:0] saved_vec_19_ID_o; 
    output [31:0] saved_vec_20_ID_o; 
    output [31:0] saved_vec_21_ID_o; 
    output [31:0] saved_vec_22_ID_o; 
    output [31:0] saved_vec_23_ID_o; 
    output [31:0] saved_vec_24_ID_o; 
    output [31:0] saved_vec_25_ID_o; 
    output [31:0] saved_vec_26_ID_o; 
    output [31:0] saved_vec_27_ID_o; 
    output [31:0] saved_vec_28_ID_o; 
    output [31:0] saved_vec_29_ID_o; 
    output [31:0] saved_vec_30_ID_o; 
    output [31:0] saved_vec_31_ID_o; 
    output [31:0] saved_vec_32_ID_o; 
    output [31:0] saved_vec_33_ID_o; 
    output [31:0] saved_vec_34_ID_o; 
    output [31:0] saved_vec_35_ID_o; 
    output [31:0] saved_vec_36_ID_o; 
    output [31:0] saved_vec_37_ID_o; 
    output [31:0] saved_vec_38_ID_o; 
    output [31:0] saved_vec_39_ID_o; 
    output [31:0] saved_vec_40_ID_o; 
    output [31:0] saved_vec_41_ID_o; 
    output [31:0] saved_vec_42_ID_o; 
    output [31:0] saved_vec_43_ID_o; 
    output [31:0] saved_vec_44_ID_o; 
    output [31:0] saved_vec_45_ID_o; 
    output [31:0] saved_vec_46_ID_o; 
    output [31:0] saved_vec_47_ID_o; 
    output [31:0] saved_vec_48_ID_o; 
    output [31:0] saved_vec_49_ID_o; 
    output [31:0] saved_vec_50_ID_o; 
    output [31:0] saved_vec_51_ID_o; 
    output [31:0] saved_vec_52_ID_o; 
    output [31:0] saved_vec_53_ID_o; 
    output [31:0] saved_vec_54_ID_o; 
    output [31:0] saved_vec_55_ID_o; 
    output [31:0] saved_vec_56_ID_o; 
    output [31:0] saved_vec_57_ID_o; 
    output [31:0] saved_vec_58_ID_o; 
    output [31:0] saved_vec_59_ID_o; 
    output [31:0] saved_vec_60_ID_o; 
    output [31:0] saved_vec_61_ID_o; 
    output [31:0] saved_vec_62_ID_o; 
    output [31:0] saved_vec_63_ID_o;

    output [63:0] saved_vec_0_factor_o; 
    output [63:0] saved_vec_1_factor_o; 
    output [63:0] saved_vec_2_factor_o; 
    output [63:0] saved_vec_3_factor_o; 
    output [63:0] saved_vec_4_factor_o; 
    output [63:0] saved_vec_5_factor_o; 
    output [63:0] saved_vec_6_factor_o; 
    output [63:0] saved_vec_7_factor_o; 
    output [63:0] saved_vec_8_factor_o; 
    output [63:0] saved_vec_9_factor_o; 
    output [63:0] saved_vec_10_factor_o; 
    output [63:0] saved_vec_11_factor_o; 
    output [63:0] saved_vec_12_factor_o; 
    output [63:0] saved_vec_13_factor_o; 
    output [63:0] saved_vec_14_factor_o; 
    output [63:0] saved_vec_15_factor_o; 
    output [63:0] saved_vec_16_factor_o; 
    output [63:0] saved_vec_17_factor_o; 
    output [63:0] saved_vec_18_factor_o; 
    output [63:0] saved_vec_19_factor_o; 
    output [63:0] saved_vec_20_factor_o; 
    output [63:0] saved_vec_21_factor_o; 
    output [63:0] saved_vec_22_factor_o; 
    output [63:0] saved_vec_23_factor_o; 
    output [63:0] saved_vec_24_factor_o; 
    output [63:0] saved_vec_25_factor_o; 
    output [63:0] saved_vec_26_factor_o; 
    output [63:0] saved_vec_27_factor_o; 
    output [63:0] saved_vec_28_factor_o; 
    output [63:0] saved_vec_29_factor_o; 
    output [63:0] saved_vec_30_factor_o; 
    output [63:0] saved_vec_31_factor_o; 
    output [63:0] saved_vec_32_factor_o; 
    output [63:0] saved_vec_33_factor_o; 
    output [63:0] saved_vec_34_factor_o; 
    output [63:0] saved_vec_35_factor_o; 
    output [63:0] saved_vec_36_factor_o; 
    output [63:0] saved_vec_37_factor_o; 
    output [63:0] saved_vec_38_factor_o; 
    output [63:0] saved_vec_39_factor_o; 
    output [63:0] saved_vec_40_factor_o; 
    output [63:0] saved_vec_41_factor_o; 
    output [63:0] saved_vec_42_factor_o; 
    output [63:0] saved_vec_43_factor_o; 
    output [63:0] saved_vec_44_factor_o; 
    output [63:0] saved_vec_45_factor_o; 
    output [63:0] saved_vec_46_factor_o; 
    output [63:0] saved_vec_47_factor_o; 
    output [63:0] saved_vec_48_factor_o; 
    output [63:0] saved_vec_49_factor_o; 
    output [63:0] saved_vec_50_factor_o; 
    output [63:0] saved_vec_51_factor_o; 
    output [63:0] saved_vec_52_factor_o; 
    output [63:0] saved_vec_53_factor_o; 
    output [63:0] saved_vec_54_factor_o; 
    output [63:0] saved_vec_55_factor_o; 
    output [63:0] saved_vec_56_factor_o; 
    output [63:0] saved_vec_57_factor_o; 
    output [63:0] saved_vec_58_factor_o; 
    output [63:0] saved_vec_59_factor_o; 
    output [63:0] saved_vec_60_factor_o; 
    output [63:0] saved_vec_61_factor_o; 
    output [63:0] saved_vec_62_factor_o; 
    output [63:0] saved_vec_63_factor_o; 

    output [31:0] saved_short_code_dot_prod_0_o; 
    output [31:0] saved_short_code_dot_prod_1_o; 
    output [31:0] saved_short_code_dot_prod_2_o; 
    output [31:0] saved_short_code_dot_prod_3_o; 
    output [31:0] saved_short_code_dot_prod_4_o; 
    output [31:0] saved_short_code_dot_prod_5_o; 
    output [31:0] saved_short_code_dot_prod_6_o; 
    output [31:0] saved_short_code_dot_prod_7_o; 
    output [31:0] saved_short_code_dot_prod_8_o; 
    output [31:0] saved_short_code_dot_prod_9_o; 
    output [31:0] saved_short_code_dot_prod_10_o; 
    output [31:0] saved_short_code_dot_prod_11_o; 
    output [31:0] saved_short_code_dot_prod_12_o; 
    output [31:0] saved_short_code_dot_prod_13_o; 
    output [31:0] saved_short_code_dot_prod_14_o; 
    output [31:0] saved_short_code_dot_prod_15_o; 
    output [31:0] saved_short_code_dot_prod_16_o; 
    output [31:0] saved_short_code_dot_prod_17_o; 
    output [31:0] saved_short_code_dot_prod_18_o; 
    output [31:0] saved_short_code_dot_prod_19_o; 
    output [31:0] saved_short_code_dot_prod_20_o; 
    output [31:0] saved_short_code_dot_prod_21_o; 
    output [31:0] saved_short_code_dot_prod_22_o; 
    output [31:0] saved_short_code_dot_prod_23_o; 
    output [31:0] saved_short_code_dot_prod_24_o; 
    output [31:0] saved_short_code_dot_prod_25_o; 
    output [31:0] saved_short_code_dot_prod_26_o; 
    output [31:0] saved_short_code_dot_prod_27_o; 
    output [31:0] saved_short_code_dot_prod_28_o; 
    output [31:0] saved_short_code_dot_prod_29_o; 
    output [31:0] saved_short_code_dot_prod_30_o; 
    output [31:0] saved_short_code_dot_prod_31_o; 
    output [31:0] saved_short_code_dot_prod_32_o; 
    output [31:0] saved_short_code_dot_prod_33_o; 
    output [31:0] saved_short_code_dot_prod_34_o; 
    output [31:0] saved_short_code_dot_prod_35_o; 
    output [31:0] saved_short_code_dot_prod_36_o; 
    output [31:0] saved_short_code_dot_prod_37_o; 
    output [31:0] saved_short_code_dot_prod_38_o; 
    output [31:0] saved_short_code_dot_prod_39_o; 
    output [31:0] saved_short_code_dot_prod_40_o; 
    output [31:0] saved_short_code_dot_prod_41_o; 
    output [31:0] saved_short_code_dot_prod_42_o; 
    output [31:0] saved_short_code_dot_prod_43_o; 
    output [31:0] saved_short_code_dot_prod_44_o; 
    output [31:0] saved_short_code_dot_prod_45_o; 
    output [31:0] saved_short_code_dot_prod_46_o; 
    output [31:0] saved_short_code_dot_prod_47_o; 
    output [31:0] saved_short_code_dot_prod_48_o; 
    output [31:0] saved_short_code_dot_prod_49_o; 
    output [31:0] saved_short_code_dot_prod_50_o; 
    output [31:0] saved_short_code_dot_prod_51_o; 
    output [31:0] saved_short_code_dot_prod_52_o; 
    output [31:0] saved_short_code_dot_prod_53_o; 
    output [31:0] saved_short_code_dot_prod_54_o; 
    output [31:0] saved_short_code_dot_prod_55_o; 
    output [31:0] saved_short_code_dot_prod_56_o; 
    output [31:0] saved_short_code_dot_prod_57_o; 
    output [31:0] saved_short_code_dot_prod_58_o; 
    output [31:0] saved_short_code_dot_prod_59_o; 
    output [31:0] saved_short_code_dot_prod_60_o; 
    output [31:0] saved_short_code_dot_prod_61_o; 
    output [31:0] saved_short_code_dot_prod_62_o; 
    output [31:0] saved_short_code_dot_prod_63_o; 

    output [95:0] saved_pre_cmptd_coef_0_o; 
    output [95:0] saved_pre_cmptd_coef_1_o; 
    output [95:0] saved_pre_cmptd_coef_2_o; 
    output [95:0] saved_pre_cmptd_coef_3_o; 
    output [95:0] saved_pre_cmptd_coef_4_o; 
    output [95:0] saved_pre_cmptd_coef_5_o; 
    output [95:0] saved_pre_cmptd_coef_6_o; 
    output [95:0] saved_pre_cmptd_coef_7_o; 
    output [95:0] saved_pre_cmptd_coef_8_o; 
    output [95:0] saved_pre_cmptd_coef_9_o; 
    output [95:0] saved_pre_cmptd_coef_10_o; 
    output [95:0] saved_pre_cmptd_coef_11_o; 
    output [95:0] saved_pre_cmptd_coef_12_o; 
    output [95:0] saved_pre_cmptd_coef_13_o; 
    output [95:0] saved_pre_cmptd_coef_14_o; 
    output [95:0] saved_pre_cmptd_coef_15_o; 
    output [95:0] saved_pre_cmptd_coef_16_o; 
    output [95:0] saved_pre_cmptd_coef_17_o; 
    output [95:0] saved_pre_cmptd_coef_18_o; 
    output [95:0] saved_pre_cmptd_coef_19_o; 
    output [95:0] saved_pre_cmptd_coef_20_o; 
    output [95:0] saved_pre_cmptd_coef_21_o; 
    output [95:0] saved_pre_cmptd_coef_22_o; 
    output [95:0] saved_pre_cmptd_coef_23_o; 
    output [95:0] saved_pre_cmptd_coef_24_o; 
    output [95:0] saved_pre_cmptd_coef_25_o; 
    output [95:0] saved_pre_cmptd_coef_26_o; 
    output [95:0] saved_pre_cmptd_coef_27_o; 
    output [95:0] saved_pre_cmptd_coef_28_o; 
    output [95:0] saved_pre_cmptd_coef_29_o; 
    output [95:0] saved_pre_cmptd_coef_30_o; 
    output [95:0] saved_pre_cmptd_coef_31_o; 
    output [95:0] saved_pre_cmptd_coef_32_o; 
    output [95:0] saved_pre_cmptd_coef_33_o; 
    output [95:0] saved_pre_cmptd_coef_34_o; 
    output [95:0] saved_pre_cmptd_coef_35_o; 
    output [95:0] saved_pre_cmptd_coef_36_o; 
    output [95:0] saved_pre_cmptd_coef_37_o; 
    output [95:0] saved_pre_cmptd_coef_38_o; 
    output [95:0] saved_pre_cmptd_coef_39_o; 
    output [95:0] saved_pre_cmptd_coef_40_o; 
    output [95:0] saved_pre_cmptd_coef_41_o; 
    output [95:0] saved_pre_cmptd_coef_42_o; 
    output [95:0] saved_pre_cmptd_coef_43_o; 
    output [95:0] saved_pre_cmptd_coef_44_o; 
    output [95:0] saved_pre_cmptd_coef_45_o; 
    output [95:0] saved_pre_cmptd_coef_46_o; 
    output [95:0] saved_pre_cmptd_coef_47_o; 
    output [95:0] saved_pre_cmptd_coef_48_o; 
    output [95:0] saved_pre_cmptd_coef_49_o; 
    output [95:0] saved_pre_cmptd_coef_50_o; 
    output [95:0] saved_pre_cmptd_coef_51_o; 
    output [95:0] saved_pre_cmptd_coef_52_o; 
    output [95:0] saved_pre_cmptd_coef_53_o; 
    output [95:0] saved_pre_cmptd_coef_54_o; 
    output [95:0] saved_pre_cmptd_coef_55_o; 
    output [95:0] saved_pre_cmptd_coef_56_o; 
    output [95:0] saved_pre_cmptd_coef_57_o; 
    output [95:0] saved_pre_cmptd_coef_58_o; 
    output [95:0] saved_pre_cmptd_coef_59_o; 
    output [95:0] saved_pre_cmptd_coef_60_o; 
    output [95:0] saved_pre_cmptd_coef_61_o; 
    output [95:0] saved_pre_cmptd_coef_62_o; 
    output [95:0] saved_pre_cmptd_coef_63_o; 

    output approx_dist_fifo_empty_o;
    output approx_dist_vld_o;
	
	output [31:0] approx_dist_0_o;
	output [31:0] approx_dist_1_o;
	output [31:0] approx_dist_2_o;
	output [31:0] approx_dist_3_o;
	output [31:0] approx_dist_4_o;
	output [31:0] approx_dist_5_o;
	output [31:0] approx_dist_6_o;
	output [31:0] approx_dist_7_o;
	output [31:0] approx_dist_8_o;
	output [31:0] approx_dist_9_o;	
	output [31:0] approx_dist_10_o;
	output [31:0] approx_dist_11_o;
	output [31:0] approx_dist_12_o;
	output [31:0] approx_dist_13_o;
	output [31:0] approx_dist_14_o;
	output [31:0] approx_dist_15_o;
	output [31:0] approx_dist_16_o;
	output [31:0] approx_dist_17_o;
	output [31:0] approx_dist_18_o;
	output [31:0] approx_dist_19_o;
	output [31:0] approx_dist_20_o;
	output [31:0] approx_dist_21_o;
	output [31:0] approx_dist_22_o;
	output [31:0] approx_dist_23_o;
	output [31:0] approx_dist_24_o;
	output [31:0] approx_dist_25_o;
	output [31:0] approx_dist_26_o;
	output [31:0] approx_dist_27_o;
	output [31:0] approx_dist_28_o;
	output [31:0] approx_dist_29_o;
	output [31:0] approx_dist_30_o;
	output [31:0] approx_dist_31_o;
	output [31:0] approx_dist_32_o;
	output [31:0] approx_dist_33_o;
	output [31:0] approx_dist_34_o;
	output [31:0] approx_dist_35_o;
	output [31:0] approx_dist_36_o;
	output [31:0] approx_dist_37_o;
	output [31:0] approx_dist_38_o;
	output [31:0] approx_dist_39_o;
	output [31:0] approx_dist_40_o;
	output [31:0] approx_dist_41_o;
	output [31:0] approx_dist_42_o;
	output [31:0] approx_dist_43_o;
	output [31:0] approx_dist_44_o;
	output [31:0] approx_dist_45_o;
	output [31:0] approx_dist_46_o;
	output [31:0] approx_dist_47_o;
	output [31:0] approx_dist_48_o;
	output [31:0] approx_dist_49_o;
	output [31:0] approx_dist_50_o;
	output [31:0] approx_dist_51_o;
	output [31:0] approx_dist_52_o;
	output [31:0] approx_dist_53_o;
	output [31:0] approx_dist_54_o;
	output [31:0] approx_dist_55_o;
	output [31:0] approx_dist_56_o;
	output [31:0] approx_dist_57_o;
	output [31:0] approx_dist_58_o;
	output [31:0] approx_dist_59_o;
	output [31:0] approx_dist_60_o;
	output [31:0] approx_dist_61_o;
	output [31:0] approx_dist_62_o;
	output [31:0] approx_dist_63_o;	

    output [7:0]  exact_dist_vld_o;
	
	output [63:0] exact_dist_0_o;
	output [63:0] exact_dist_1_o;
	output [63:0] exact_dist_2_o;
	output [63:0] exact_dist_3_o;
	output [63:0] exact_dist_4_o;
	output [63:0] exact_dist_5_o;
	output [63:0] exact_dist_6_o;
	output [63:0] exact_dist_7_o; 	

	wire   short_vld_dly_8;
	wire   short_sof_dly_8;
	wire   short_eof_dly_8;

	wire   short_vld_dly_9;
	wire   short_eof_dly_9;

	wire   short_vld_dly_16;
	wire   short_eof_dly_16;

	wire   short_vld_dly_17;
	wire   short_eof_dly_17;

    wire   short_vld_eof_dly_49;

	wire   [63:0] long_vld_dly_20;
	wire   [63:0] long_sof_dly_20;
	wire   [63:0] long_eof_dly_20;

	wire   [63:0] long_vld_dly_28;
	wire   [63:0] long_eof_dly_28;

    wire   [31:0] pre_cmptd_coef_0_dly_17;
    wire   [31:0] pre_cmptd_coef_1_dly_17;

    wire   [30:0] short_code_partial_dot_prod_0;
    wire   [30:0] short_code_partial_dot_prod_1;
    wire   [30:0] short_code_partial_dot_prod_2;
    wire   [30:0] short_code_partial_dot_prod_3;
    wire   [30:0] short_code_partial_dot_prod_4;
    wire   [30:0] short_code_partial_dot_prod_5;
    wire   [30:0] short_code_partial_dot_prod_6;
    wire   [30:0] short_code_partial_dot_prod_7;
    wire   [30:0] short_code_partial_dot_prod_8;
    wire   [30:0] short_code_partial_dot_prod_9;
    wire   [30:0] short_code_partial_dot_prod_10;
    wire   [30:0] short_code_partial_dot_prod_11;
    wire   [30:0] short_code_partial_dot_prod_12;
    wire   [30:0] short_code_partial_dot_prod_13;
    wire   [30:0] short_code_partial_dot_prod_14;
    wire   [30:0] short_code_partial_dot_prod_15;
    wire   [30:0] short_code_partial_dot_prod_16;
    wire   [30:0] short_code_partial_dot_prod_17;
    wire   [30:0] short_code_partial_dot_prod_18;
    wire   [30:0] short_code_partial_dot_prod_19;
    wire   [30:0] short_code_partial_dot_prod_20;
    wire   [30:0] short_code_partial_dot_prod_21;
    wire   [30:0] short_code_partial_dot_prod_22;
    wire   [30:0] short_code_partial_dot_prod_23;
    wire   [30:0] short_code_partial_dot_prod_24;
    wire   [30:0] short_code_partial_dot_prod_25;
    wire   [30:0] short_code_partial_dot_prod_26;
    wire   [30:0] short_code_partial_dot_prod_27;
    wire   [30:0] short_code_partial_dot_prod_28;
    wire   [30:0] short_code_partial_dot_prod_29;
    wire   [30:0] short_code_partial_dot_prod_30;
    wire   [30:0] short_code_partial_dot_prod_31;
    wire   [30:0] short_code_partial_dot_prod_32;
    wire   [30:0] short_code_partial_dot_prod_33;
    wire   [30:0] short_code_partial_dot_prod_34;
    wire   [30:0] short_code_partial_dot_prod_35;
    wire   [30:0] short_code_partial_dot_prod_36;
    wire   [30:0] short_code_partial_dot_prod_37;
    wire   [30:0] short_code_partial_dot_prod_38;
    wire   [30:0] short_code_partial_dot_prod_39;	
    wire   [30:0] short_code_partial_dot_prod_40;
    wire   [30:0] short_code_partial_dot_prod_41;
    wire   [30:0] short_code_partial_dot_prod_42;
    wire   [30:0] short_code_partial_dot_prod_43;
    wire   [30:0] short_code_partial_dot_prod_44;
    wire   [30:0] short_code_partial_dot_prod_45;
    wire   [30:0] short_code_partial_dot_prod_46;
    wire   [30:0] short_code_partial_dot_prod_47;
    wire   [30:0] short_code_partial_dot_prod_48;
    wire   [30:0] short_code_partial_dot_prod_49;
    wire   [30:0] short_code_partial_dot_prod_50;
    wire   [30:0] short_code_partial_dot_prod_51;
    wire   [30:0] short_code_partial_dot_prod_52;
    wire   [30:0] short_code_partial_dot_prod_53;
    wire   [30:0] short_code_partial_dot_prod_54;
    wire   [30:0] short_code_partial_dot_prod_55;
    wire   [30:0] short_code_partial_dot_prod_56;
    wire   [30:0] short_code_partial_dot_prod_57;
    wire   [30:0] short_code_partial_dot_prod_58;
    wire   [30:0] short_code_partial_dot_prod_59;
    wire   [30:0] short_code_partial_dot_prod_60;
    wire   [30:0] short_code_partial_dot_prod_61;
    wire   [30:0] short_code_partial_dot_prod_62;
    wire   [30:0] short_code_partial_dot_prod_63;
	
    wire   [37:0] long_code_partial_dot_prod_0;
    wire   [37:0] long_code_partial_dot_prod_1;
    wire   [37:0] long_code_partial_dot_prod_2;
    wire   [37:0] long_code_partial_dot_prod_3;
    wire   [37:0] long_code_partial_dot_prod_4;
    wire   [37:0] long_code_partial_dot_prod_5;
    wire   [37:0] long_code_partial_dot_prod_6;
    wire   [37:0] long_code_partial_dot_prod_7;
    wire   [37:0] long_code_partial_dot_prod_8;
    wire   [37:0] long_code_partial_dot_prod_9;
    wire   [37:0] long_code_partial_dot_prod_10;
    wire   [37:0] long_code_partial_dot_prod_11;
    wire   [37:0] long_code_partial_dot_prod_12;
    wire   [37:0] long_code_partial_dot_prod_13;
    wire   [37:0] long_code_partial_dot_prod_14;
    wire   [37:0] long_code_partial_dot_prod_15;
    wire   [37:0] long_code_partial_dot_prod_16;
    wire   [37:0] long_code_partial_dot_prod_17;
    wire   [37:0] long_code_partial_dot_prod_18;
    wire   [37:0] long_code_partial_dot_prod_19;
    wire   [37:0] long_code_partial_dot_prod_20;
    wire   [37:0] long_code_partial_dot_prod_21;
    wire   [37:0] long_code_partial_dot_prod_22;
    wire   [37:0] long_code_partial_dot_prod_23;
    wire   [37:0] long_code_partial_dot_prod_24;
    wire   [37:0] long_code_partial_dot_prod_25;
    wire   [37:0] long_code_partial_dot_prod_26;
    wire   [37:0] long_code_partial_dot_prod_27;
    wire   [37:0] long_code_partial_dot_prod_28;
    wire   [37:0] long_code_partial_dot_prod_29;
    wire   [37:0] long_code_partial_dot_prod_30;
    wire   [37:0] long_code_partial_dot_prod_31;
    wire   [37:0] long_code_partial_dot_prod_32;
    wire   [37:0] long_code_partial_dot_prod_33;
    wire   [37:0] long_code_partial_dot_prod_34;
    wire   [37:0] long_code_partial_dot_prod_35;
    wire   [37:0] long_code_partial_dot_prod_36;
    wire   [37:0] long_code_partial_dot_prod_37;
    wire   [37:0] long_code_partial_dot_prod_38;
    wire   [37:0] long_code_partial_dot_prod_39;
    wire   [37:0] long_code_partial_dot_prod_40;
    wire   [37:0] long_code_partial_dot_prod_41;
    wire   [37:0] long_code_partial_dot_prod_42;
    wire   [37:0] long_code_partial_dot_prod_43;
    wire   [37:0] long_code_partial_dot_prod_44;
    wire   [37:0] long_code_partial_dot_prod_45;
    wire   [37:0] long_code_partial_dot_prod_46;
    wire   [37:0] long_code_partial_dot_prod_47;
    wire   [37:0] long_code_partial_dot_prod_48;
    wire   [37:0] long_code_partial_dot_prod_49;
    wire   [37:0] long_code_partial_dot_prod_50;
    wire   [37:0] long_code_partial_dot_prod_51;
    wire   [37:0] long_code_partial_dot_prod_52;
    wire   [37:0] long_code_partial_dot_prod_53;
    wire   [37:0] long_code_partial_dot_prod_54;
    wire   [37:0] long_code_partial_dot_prod_55;
    wire   [37:0] long_code_partial_dot_prod_56;
    wire   [37:0] long_code_partial_dot_prod_57;
    wire   [37:0] long_code_partial_dot_prod_58;
    wire   [37:0] long_code_partial_dot_prod_59;
    wire   [37:0] long_code_partial_dot_prod_60;
    wire   [37:0] long_code_partial_dot_prod_61;
    wire   [37:0] long_code_partial_dot_prod_62;
    wire   [37:0] long_code_partial_dot_prod_63;
	
    wire   [39:0] short_code_dot_prod_0;
    wire   [39:0] short_code_dot_prod_1;
    wire   [39:0] short_code_dot_prod_2;
    wire   [39:0] short_code_dot_prod_3;
    wire   [39:0] short_code_dot_prod_4;
    wire   [39:0] short_code_dot_prod_5;
    wire   [39:0] short_code_dot_prod_6;
    wire   [39:0] short_code_dot_prod_7;
    wire   [39:0] short_code_dot_prod_8;
    wire   [39:0] short_code_dot_prod_9;
    wire   [39:0] short_code_dot_prod_10;
    wire   [39:0] short_code_dot_prod_11;
    wire   [39:0] short_code_dot_prod_12;
    wire   [39:0] short_code_dot_prod_13;
    wire   [39:0] short_code_dot_prod_14;
    wire   [39:0] short_code_dot_prod_15;
    wire   [39:0] short_code_dot_prod_16;
    wire   [39:0] short_code_dot_prod_17;
    wire   [39:0] short_code_dot_prod_18;
    wire   [39:0] short_code_dot_prod_19;
    wire   [39:0] short_code_dot_prod_20;
    wire   [39:0] short_code_dot_prod_21;
    wire   [39:0] short_code_dot_prod_22;
    wire   [39:0] short_code_dot_prod_23;
    wire   [39:0] short_code_dot_prod_24;
    wire   [39:0] short_code_dot_prod_25;
    wire   [39:0] short_code_dot_prod_26;
    wire   [39:0] short_code_dot_prod_27;
    wire   [39:0] short_code_dot_prod_28;
    wire   [39:0] short_code_dot_prod_29;
    wire   [39:0] short_code_dot_prod_30;
    wire   [39:0] short_code_dot_prod_31;
    wire   [39:0] short_code_dot_prod_32;
    wire   [39:0] short_code_dot_prod_33;
    wire   [39:0] short_code_dot_prod_34;
    wire   [39:0] short_code_dot_prod_35;
    wire   [39:0] short_code_dot_prod_36;
    wire   [39:0] short_code_dot_prod_37;
    wire   [39:0] short_code_dot_prod_38;
    wire   [39:0] short_code_dot_prod_39;
    wire   [39:0] short_code_dot_prod_40;
    wire   [39:0] short_code_dot_prod_41;
    wire   [39:0] short_code_dot_prod_42;
    wire   [39:0] short_code_dot_prod_43;
    wire   [39:0] short_code_dot_prod_44;
    wire   [39:0] short_code_dot_prod_45;
    wire   [39:0] short_code_dot_prod_46;
    wire   [39:0] short_code_dot_prod_47;
    wire   [39:0] short_code_dot_prod_48;
    wire   [39:0] short_code_dot_prod_49;
    wire   [39:0] short_code_dot_prod_50;
    wire   [39:0] short_code_dot_prod_51;
    wire   [39:0] short_code_dot_prod_52;
    wire   [39:0] short_code_dot_prod_53;
    wire   [39:0] short_code_dot_prod_54;
    wire   [39:0] short_code_dot_prod_55;
    wire   [39:0] short_code_dot_prod_56;
    wire   [39:0] short_code_dot_prod_57;
    wire   [39:0] short_code_dot_prod_58;
    wire   [39:0] short_code_dot_prod_59;
    wire   [39:0] short_code_dot_prod_60;
    wire   [39:0] short_code_dot_prod_61;
    wire   [39:0] short_code_dot_prod_62;
    wire   [39:0] short_code_dot_prod_63;
	
	wire   [47:0] long_code_dot_prod_0;
	wire   [47:0] long_code_dot_prod_1;
	wire   [47:0] long_code_dot_prod_2;
	wire   [47:0] long_code_dot_prod_3;
	wire   [47:0] long_code_dot_prod_4;
	wire   [47:0] long_code_dot_prod_5;
	wire   [47:0] long_code_dot_prod_6;
	wire   [47:0] long_code_dot_prod_7;
	wire   [47:0] long_code_dot_prod_8;
	wire   [47:0] long_code_dot_prod_9;
	wire   [47:0] long_code_dot_prod_10;
	wire   [47:0] long_code_dot_prod_11;
	wire   [47:0] long_code_dot_prod_12;
	wire   [47:0] long_code_dot_prod_13;
	wire   [47:0] long_code_dot_prod_14;
	wire   [47:0] long_code_dot_prod_15;
	wire   [47:0] long_code_dot_prod_16;
	wire   [47:0] long_code_dot_prod_17;
	wire   [47:0] long_code_dot_prod_18;
	wire   [47:0] long_code_dot_prod_19;
	wire   [47:0] long_code_dot_prod_20;
	wire   [47:0] long_code_dot_prod_21;
	wire   [47:0] long_code_dot_prod_22;
	wire   [47:0] long_code_dot_prod_23;
	wire   [47:0] long_code_dot_prod_24;
	wire   [47:0] long_code_dot_prod_25;
	wire   [47:0] long_code_dot_prod_26;
	wire   [47:0] long_code_dot_prod_27;
	wire   [47:0] long_code_dot_prod_28;
	wire   [47:0] long_code_dot_prod_29;
	wire   [47:0] long_code_dot_prod_30;
	wire   [47:0] long_code_dot_prod_31;
	wire   [47:0] long_code_dot_prod_32;
	wire   [47:0] long_code_dot_prod_33;
	wire   [47:0] long_code_dot_prod_34;
	wire   [47:0] long_code_dot_prod_35;
	wire   [47:0] long_code_dot_prod_36;
	wire   [47:0] long_code_dot_prod_37;
	wire   [47:0] long_code_dot_prod_38;
	wire   [47:0] long_code_dot_prod_39;
	wire   [47:0] long_code_dot_prod_40;
	wire   [47:0] long_code_dot_prod_41;
	wire   [47:0] long_code_dot_prod_42;
	wire   [47:0] long_code_dot_prod_43;
	wire   [47:0] long_code_dot_prod_44;
	wire   [47:0] long_code_dot_prod_45;
	wire   [47:0] long_code_dot_prod_46;
	wire   [47:0] long_code_dot_prod_47;
	wire   [47:0] long_code_dot_prod_48;
	wire   [47:0] long_code_dot_prod_49;
	wire   [47:0] long_code_dot_prod_50;
	wire   [47:0] long_code_dot_prod_51;
	wire   [47:0] long_code_dot_prod_52;
	wire   [47:0] long_code_dot_prod_53;
	wire   [47:0] long_code_dot_prod_54;
	wire   [47:0] long_code_dot_prod_55;
	wire   [47:0] long_code_dot_prod_56;
	wire   [47:0] long_code_dot_prod_57;
	wire   [47:0] long_code_dot_prod_58;
	wire   [47:0] long_code_dot_prod_59;
	wire   [47:0] long_code_dot_prod_60;
	wire   [47:0] long_code_dot_prod_61;
	wire   [47:0] long_code_dot_prod_62;
	wire   [47:0] long_code_dot_prod_63;
	
    wire   [31:0] float_short_code_dot_prod_0;
    wire   [31:0] float_short_code_dot_prod_1;
    wire   [31:0] float_short_code_dot_prod_2;
    wire   [31:0] float_short_code_dot_prod_3;
    wire   [31:0] float_short_code_dot_prod_4;
    wire   [31:0] float_short_code_dot_prod_5;
    wire   [31:0] float_short_code_dot_prod_6;
    wire   [31:0] float_short_code_dot_prod_7;
    wire   [31:0] float_short_code_dot_prod_8;
    wire   [31:0] float_short_code_dot_prod_9;
    wire   [31:0] float_short_code_dot_prod_10;
    wire   [31:0] float_short_code_dot_prod_11;
    wire   [31:0] float_short_code_dot_prod_12;
    wire   [31:0] float_short_code_dot_prod_13;
    wire   [31:0] float_short_code_dot_prod_14;
    wire   [31:0] float_short_code_dot_prod_15;
    wire   [31:0] float_short_code_dot_prod_16;
    wire   [31:0] float_short_code_dot_prod_17;
    wire   [31:0] float_short_code_dot_prod_18;
    wire   [31:0] float_short_code_dot_prod_19;
    wire   [31:0] float_short_code_dot_prod_20;
    wire   [31:0] float_short_code_dot_prod_21;
    wire   [31:0] float_short_code_dot_prod_22;
    wire   [31:0] float_short_code_dot_prod_23;
    wire   [31:0] float_short_code_dot_prod_24;
    wire   [31:0] float_short_code_dot_prod_25;
    wire   [31:0] float_short_code_dot_prod_26;
    wire   [31:0] float_short_code_dot_prod_27;
    wire   [31:0] float_short_code_dot_prod_28;
    wire   [31:0] float_short_code_dot_prod_29;
    wire   [31:0] float_short_code_dot_prod_30;
    wire   [31:0] float_short_code_dot_prod_31;
    wire   [31:0] float_short_code_dot_prod_32;
    wire   [31:0] float_short_code_dot_prod_33;
    wire   [31:0] float_short_code_dot_prod_34;
    wire   [31:0] float_short_code_dot_prod_35;
    wire   [31:0] float_short_code_dot_prod_36;
    wire   [31:0] float_short_code_dot_prod_37;
    wire   [31:0] float_short_code_dot_prod_38;
    wire   [31:0] float_short_code_dot_prod_39;
    wire   [31:0] float_short_code_dot_prod_40;
    wire   [31:0] float_short_code_dot_prod_41;
    wire   [31:0] float_short_code_dot_prod_42;
    wire   [31:0] float_short_code_dot_prod_43;
    wire   [31:0] float_short_code_dot_prod_44;
    wire   [31:0] float_short_code_dot_prod_45;
    wire   [31:0] float_short_code_dot_prod_46;
    wire   [31:0] float_short_code_dot_prod_47;
    wire   [31:0] float_short_code_dot_prod_48;
    wire   [31:0] float_short_code_dot_prod_49;
    wire   [31:0] float_short_code_dot_prod_50;
    wire   [31:0] float_short_code_dot_prod_51;
    wire   [31:0] float_short_code_dot_prod_52;
    wire   [31:0] float_short_code_dot_prod_53;
    wire   [31:0] float_short_code_dot_prod_54;
    wire   [31:0] float_short_code_dot_prod_55;
    wire   [31:0] float_short_code_dot_prod_56;
    wire   [31:0] float_short_code_dot_prod_57;
    wire   [31:0] float_short_code_dot_prod_58;
    wire   [31:0] float_short_code_dot_prod_59;
    wire   [31:0] float_short_code_dot_prod_60;
    wire   [31:0] float_short_code_dot_prod_61;
    wire   [31:0] float_short_code_dot_prod_62;
    wire   [31:0] float_short_code_dot_prod_63;

    wire   [31:0] float_short_code_dot_prod_0_mul_256;
    wire   [31:0] float_short_code_dot_prod_1_mul_256;
    wire   [31:0] float_short_code_dot_prod_2_mul_256;
    wire   [31:0] float_short_code_dot_prod_3_mul_256;
    wire   [31:0] float_short_code_dot_prod_4_mul_256;
    wire   [31:0] float_short_code_dot_prod_5_mul_256;
    wire   [31:0] float_short_code_dot_prod_6_mul_256;
    wire   [31:0] float_short_code_dot_prod_7_mul_256;
    wire   [31:0] float_short_code_dot_prod_8_mul_256;
    wire   [31:0] float_short_code_dot_prod_9_mul_256;
    wire   [31:0] float_short_code_dot_prod_10_mul_256;
    wire   [31:0] float_short_code_dot_prod_11_mul_256;
    wire   [31:0] float_short_code_dot_prod_12_mul_256;
    wire   [31:0] float_short_code_dot_prod_13_mul_256;
    wire   [31:0] float_short_code_dot_prod_14_mul_256;
    wire   [31:0] float_short_code_dot_prod_15_mul_256;
    wire   [31:0] float_short_code_dot_prod_16_mul_256;
    wire   [31:0] float_short_code_dot_prod_17_mul_256;
    wire   [31:0] float_short_code_dot_prod_18_mul_256;
    wire   [31:0] float_short_code_dot_prod_19_mul_256;
    wire   [31:0] float_short_code_dot_prod_20_mul_256;
    wire   [31:0] float_short_code_dot_prod_21_mul_256;
    wire   [31:0] float_short_code_dot_prod_22_mul_256;
    wire   [31:0] float_short_code_dot_prod_23_mul_256;
    wire   [31:0] float_short_code_dot_prod_24_mul_256;
    wire   [31:0] float_short_code_dot_prod_25_mul_256;
    wire   [31:0] float_short_code_dot_prod_26_mul_256;
    wire   [31:0] float_short_code_dot_prod_27_mul_256;
    wire   [31:0] float_short_code_dot_prod_28_mul_256;
    wire   [31:0] float_short_code_dot_prod_29_mul_256;
    wire   [31:0] float_short_code_dot_prod_30_mul_256;
    wire   [31:0] float_short_code_dot_prod_31_mul_256;
    wire   [31:0] float_short_code_dot_prod_32_mul_256;
    wire   [31:0] float_short_code_dot_prod_33_mul_256;
    wire   [31:0] float_short_code_dot_prod_34_mul_256;
    wire   [31:0] float_short_code_dot_prod_35_mul_256;
    wire   [31:0] float_short_code_dot_prod_36_mul_256;
    wire   [31:0] float_short_code_dot_prod_37_mul_256;
    wire   [31:0] float_short_code_dot_prod_38_mul_256;
    wire   [31:0] float_short_code_dot_prod_39_mul_256;
    wire   [31:0] float_short_code_dot_prod_40_mul_256;
    wire   [31:0] float_short_code_dot_prod_41_mul_256;
    wire   [31:0] float_short_code_dot_prod_42_mul_256;
    wire   [31:0] float_short_code_dot_prod_43_mul_256;
    wire   [31:0] float_short_code_dot_prod_44_mul_256;
    wire   [31:0] float_short_code_dot_prod_45_mul_256;
    wire   [31:0] float_short_code_dot_prod_46_mul_256;
    wire   [31:0] float_short_code_dot_prod_47_mul_256;
    wire   [31:0] float_short_code_dot_prod_48_mul_256;
    wire   [31:0] float_short_code_dot_prod_49_mul_256;
    wire   [31:0] float_short_code_dot_prod_50_mul_256;
    wire   [31:0] float_short_code_dot_prod_51_mul_256;
    wire   [31:0] float_short_code_dot_prod_52_mul_256;
    wire   [31:0] float_short_code_dot_prod_53_mul_256;
    wire   [31:0] float_short_code_dot_prod_54_mul_256;
    wire   [31:0] float_short_code_dot_prod_55_mul_256;
    wire   [31:0] float_short_code_dot_prod_56_mul_256;
    wire   [31:0] float_short_code_dot_prod_57_mul_256;
    wire   [31:0] float_short_code_dot_prod_58_mul_256;
    wire   [31:0] float_short_code_dot_prod_59_mul_256;
    wire   [31:0] float_short_code_dot_prod_60_mul_256;
    wire   [31:0] float_short_code_dot_prod_61_mul_256;
    wire   [31:0] float_short_code_dot_prod_62_mul_256;
    wire   [31:0] float_short_code_dot_prod_63_mul_256;

	wire   [31:0] float_long_code_dot_prod_0;
	wire   [31:0] float_long_code_dot_prod_1;
	wire   [31:0] float_long_code_dot_prod_2;
	wire   [31:0] float_long_code_dot_prod_3;
	wire   [31:0] float_long_code_dot_prod_4;
	wire   [31:0] float_long_code_dot_prod_5;
	wire   [31:0] float_long_code_dot_prod_6;
	wire   [31:0] float_long_code_dot_prod_7;
	wire   [31:0] float_long_code_dot_prod_8;
	wire   [31:0] float_long_code_dot_prod_9;
	wire   [31:0] float_long_code_dot_prod_10;
	wire   [31:0] float_long_code_dot_prod_11;
	wire   [31:0] float_long_code_dot_prod_12;
	wire   [31:0] float_long_code_dot_prod_13;
	wire   [31:0] float_long_code_dot_prod_14;
	wire   [31:0] float_long_code_dot_prod_15;
	wire   [31:0] float_long_code_dot_prod_16;
	wire   [31:0] float_long_code_dot_prod_17;
	wire   [31:0] float_long_code_dot_prod_18;
	wire   [31:0] float_long_code_dot_prod_19;
	wire   [31:0] float_long_code_dot_prod_20;
	wire   [31:0] float_long_code_dot_prod_21;
	wire   [31:0] float_long_code_dot_prod_22;
	wire   [31:0] float_long_code_dot_prod_23;
	wire   [31:0] float_long_code_dot_prod_24;
	wire   [31:0] float_long_code_dot_prod_25;
	wire   [31:0] float_long_code_dot_prod_26;
	wire   [31:0] float_long_code_dot_prod_27;
	wire   [31:0] float_long_code_dot_prod_28;
	wire   [31:0] float_long_code_dot_prod_29;
	wire   [31:0] float_long_code_dot_prod_30;
	wire   [31:0] float_long_code_dot_prod_31;
	wire   [31:0] float_long_code_dot_prod_32;
	wire   [31:0] float_long_code_dot_prod_33;
	wire   [31:0] float_long_code_dot_prod_34;
	wire   [31:0] float_long_code_dot_prod_35;
	wire   [31:0] float_long_code_dot_prod_36;
	wire   [31:0] float_long_code_dot_prod_37;
	wire   [31:0] float_long_code_dot_prod_38;
	wire   [31:0] float_long_code_dot_prod_39;
	wire   [31:0] float_long_code_dot_prod_40;
	wire   [31:0] float_long_code_dot_prod_41;
	wire   [31:0] float_long_code_dot_prod_42;
	wire   [31:0] float_long_code_dot_prod_43;
	wire   [31:0] float_long_code_dot_prod_44;
	wire   [31:0] float_long_code_dot_prod_45;
	wire   [31:0] float_long_code_dot_prod_46;
	wire   [31:0] float_long_code_dot_prod_47;
	wire   [31:0] float_long_code_dot_prod_48;
	wire   [31:0] float_long_code_dot_prod_49;
	wire   [31:0] float_long_code_dot_prod_50;
	wire   [31:0] float_long_code_dot_prod_51;
	wire   [31:0] float_long_code_dot_prod_52;
	wire   [31:0] float_long_code_dot_prod_53;
	wire   [31:0] float_long_code_dot_prod_54;
	wire   [31:0] float_long_code_dot_prod_55;
	wire   [31:0] float_long_code_dot_prod_56;
	wire   [31:0] float_long_code_dot_prod_57;
	wire   [31:0] float_long_code_dot_prod_58;
	wire   [31:0] float_long_code_dot_prod_59;
	wire   [31:0] float_long_code_dot_prod_60;
	wire   [31:0] float_long_code_dot_prod_61;
	wire   [31:0] float_long_code_dot_prod_62;
	wire   [31:0] float_long_code_dot_prod_63;

    wire   [9:0] vec_base_ID;
	wire   [9:0] vec_base_ID_dly_1;
    wire   [31:0] buffered_vec_ID;

    wire   buffered_vec_ID_rd_en;
	wire   buffered_vec_ID_wr_en;

    wire   [31:0] buffered_vec_0_ID;
    wire   [31:0] buffered_vec_1_ID;
    wire   [31:0] buffered_vec_2_ID;
    wire   [31:0] buffered_vec_3_ID;    
	wire   [31:0] buffered_vec_4_ID;
    wire   [31:0] buffered_vec_5_ID;
    wire   [31:0] buffered_vec_6_ID;
    wire   [31:0] buffered_vec_7_ID;
    wire   [31:0] buffered_vec_8_ID;
    wire   [31:0] buffered_vec_9_ID;	
    wire   [31:0] buffered_vec_10_ID;
    wire   [31:0] buffered_vec_11_ID;
    wire   [31:0] buffered_vec_12_ID;
    wire   [31:0] buffered_vec_13_ID;    
	wire   [31:0] buffered_vec_14_ID;
    wire   [31:0] buffered_vec_15_ID;
    wire   [31:0] buffered_vec_16_ID;
    wire   [31:0] buffered_vec_17_ID;
    wire   [31:0] buffered_vec_18_ID;
    wire   [31:0] buffered_vec_19_ID;	
    wire   [31:0] buffered_vec_20_ID;
    wire   [31:0] buffered_vec_21_ID;
    wire   [31:0] buffered_vec_22_ID;
    wire   [31:0] buffered_vec_23_ID;    
	wire   [31:0] buffered_vec_24_ID;
    wire   [31:0] buffered_vec_25_ID;
    wire   [31:0] buffered_vec_26_ID;
    wire   [31:0] buffered_vec_27_ID;
    wire   [31:0] buffered_vec_28_ID;
    wire   [31:0] buffered_vec_29_ID;	
    wire   [31:0] buffered_vec_30_ID;
    wire   [31:0] buffered_vec_31_ID;
    wire   [31:0] buffered_vec_32_ID;
    wire   [31:0] buffered_vec_33_ID;    
	wire   [31:0] buffered_vec_34_ID;
    wire   [31:0] buffered_vec_35_ID;
    wire   [31:0] buffered_vec_36_ID;
    wire   [31:0] buffered_vec_37_ID;
    wire   [31:0] buffered_vec_38_ID;
    wire   [31:0] buffered_vec_39_ID;	
    wire   [31:0] buffered_vec_40_ID;
    wire   [31:0] buffered_vec_41_ID;
    wire   [31:0] buffered_vec_42_ID;
    wire   [31:0] buffered_vec_43_ID;    
	wire   [31:0] buffered_vec_44_ID;
    wire   [31:0] buffered_vec_45_ID;
    wire   [31:0] buffered_vec_46_ID;
    wire   [31:0] buffered_vec_47_ID;
    wire   [31:0] buffered_vec_48_ID;
    wire   [31:0] buffered_vec_49_ID;	
    wire   [31:0] buffered_vec_50_ID;
    wire   [31:0] buffered_vec_51_ID;
    wire   [31:0] buffered_vec_52_ID;
    wire   [31:0] buffered_vec_53_ID;    
	wire   [31:0] buffered_vec_54_ID;
    wire   [31:0] buffered_vec_55_ID;
    wire   [31:0] buffered_vec_56_ID;
    wire   [31:0] buffered_vec_57_ID;
    wire   [31:0] buffered_vec_58_ID;
    wire   [31:0] buffered_vec_59_ID;	
    wire   [31:0] buffered_vec_60_ID;
    wire   [31:0] buffered_vec_61_ID;
    wire   [31:0] buffered_vec_62_ID;
    wire   [31:0] buffered_vec_63_ID; 

    wire   [1:0] buffered_vec_0_factor_rd_en;
    wire   [1:0] buffered_vec_1_factor_rd_en;
    wire   [1:0] buffered_vec_2_factor_rd_en;
    wire   [1:0] buffered_vec_3_factor_rd_en;    
	wire   [1:0] buffered_vec_4_factor_rd_en;
    wire   [1:0] buffered_vec_5_factor_rd_en;
    wire   [1:0] buffered_vec_6_factor_rd_en;
    wire   [1:0] buffered_vec_7_factor_rd_en;
    wire   [1:0] buffered_vec_8_factor_rd_en;
    wire   [1:0] buffered_vec_9_factor_rd_en;	
    wire   [1:0] buffered_vec_10_factor_rd_en;
    wire   [1:0] buffered_vec_11_factor_rd_en;
    wire   [1:0] buffered_vec_12_factor_rd_en;
    wire   [1:0] buffered_vec_13_factor_rd_en;    
	wire   [1:0] buffered_vec_14_factor_rd_en;
    wire   [1:0] buffered_vec_15_factor_rd_en;
    wire   [1:0] buffered_vec_16_factor_rd_en;
    wire   [1:0] buffered_vec_17_factor_rd_en;
    wire   [1:0] buffered_vec_18_factor_rd_en;
    wire   [1:0] buffered_vec_19_factor_rd_en;	
    wire   [1:0] buffered_vec_20_factor_rd_en;
    wire   [1:0] buffered_vec_21_factor_rd_en;
    wire   [1:0] buffered_vec_22_factor_rd_en;
    wire   [1:0] buffered_vec_23_factor_rd_en;    
	wire   [1:0] buffered_vec_24_factor_rd_en;
    wire   [1:0] buffered_vec_25_factor_rd_en;
    wire   [1:0] buffered_vec_26_factor_rd_en;
    wire   [1:0] buffered_vec_27_factor_rd_en;
    wire   [1:0] buffered_vec_28_factor_rd_en;
    wire   [1:0] buffered_vec_29_factor_rd_en;	
    wire   [1:0] buffered_vec_30_factor_rd_en;
    wire   [1:0] buffered_vec_31_factor_rd_en;
    wire   [1:0] buffered_vec_32_factor_rd_en;
    wire   [1:0] buffered_vec_33_factor_rd_en;    
	wire   [1:0] buffered_vec_34_factor_rd_en;
    wire   [1:0] buffered_vec_35_factor_rd_en;
    wire   [1:0] buffered_vec_36_factor_rd_en;
    wire   [1:0] buffered_vec_37_factor_rd_en;
    wire   [1:0] buffered_vec_38_factor_rd_en;
    wire   [1:0] buffered_vec_39_factor_rd_en;	
    wire   [1:0] buffered_vec_40_factor_rd_en;
    wire   [1:0] buffered_vec_41_factor_rd_en;
    wire   [1:0] buffered_vec_42_factor_rd_en;
    wire   [1:0] buffered_vec_43_factor_rd_en;    
	wire   [1:0] buffered_vec_44_factor_rd_en;
    wire   [1:0] buffered_vec_45_factor_rd_en;
    wire   [1:0] buffered_vec_46_factor_rd_en;
    wire   [1:0] buffered_vec_47_factor_rd_en;
    wire   [1:0] buffered_vec_48_factor_rd_en;
    wire   [1:0] buffered_vec_49_factor_rd_en;	
    wire   [1:0] buffered_vec_50_factor_rd_en;
    wire   [1:0] buffered_vec_51_factor_rd_en;
    wire   [1:0] buffered_vec_52_factor_rd_en;
    wire   [1:0] buffered_vec_53_factor_rd_en;    
	wire   [1:0] buffered_vec_54_factor_rd_en;
    wire   [1:0] buffered_vec_55_factor_rd_en;
    wire   [1:0] buffered_vec_56_factor_rd_en;
    wire   [1:0] buffered_vec_57_factor_rd_en;
    wire   [1:0] buffered_vec_58_factor_rd_en;
    wire   [1:0] buffered_vec_59_factor_rd_en;	
    wire   [1:0] buffered_vec_60_factor_rd_en;
    wire   [1:0] buffered_vec_61_factor_rd_en;
    wire   [1:0] buffered_vec_62_factor_rd_en;
    wire   [1:0] buffered_vec_63_factor_rd_en; 

    wire   [1:0] buffered_vec_0_factor_wr_en;
    wire   [1:0] buffered_vec_1_factor_wr_en;
    wire   [1:0] buffered_vec_2_factor_wr_en;
    wire   [1:0] buffered_vec_3_factor_wr_en;    
	wire   [1:0] buffered_vec_4_factor_wr_en;
    wire   [1:0] buffered_vec_5_factor_wr_en;
    wire   [1:0] buffered_vec_6_factor_wr_en;
    wire   [1:0] buffered_vec_7_factor_wr_en;
    wire   [1:0] buffered_vec_8_factor_wr_en;
    wire   [1:0] buffered_vec_9_factor_wr_en;	
    wire   [1:0] buffered_vec_10_factor_wr_en;
    wire   [1:0] buffered_vec_11_factor_wr_en;
    wire   [1:0] buffered_vec_12_factor_wr_en;
    wire   [1:0] buffered_vec_13_factor_wr_en;    
	wire   [1:0] buffered_vec_14_factor_wr_en;
    wire   [1:0] buffered_vec_15_factor_wr_en;
    wire   [1:0] buffered_vec_16_factor_wr_en;
    wire   [1:0] buffered_vec_17_factor_wr_en;
    wire   [1:0] buffered_vec_18_factor_wr_en;
    wire   [1:0] buffered_vec_19_factor_wr_en;	
    wire   [1:0] buffered_vec_20_factor_wr_en;
    wire   [1:0] buffered_vec_21_factor_wr_en;
    wire   [1:0] buffered_vec_22_factor_wr_en;
    wire   [1:0] buffered_vec_23_factor_wr_en;    
	wire   [1:0] buffered_vec_24_factor_wr_en;
    wire   [1:0] buffered_vec_25_factor_wr_en;
    wire   [1:0] buffered_vec_26_factor_wr_en;
    wire   [1:0] buffered_vec_27_factor_wr_en;
    wire   [1:0] buffered_vec_28_factor_wr_en;
    wire   [1:0] buffered_vec_29_factor_wr_en;	
    wire   [1:0] buffered_vec_30_factor_wr_en;
    wire   [1:0] buffered_vec_31_factor_wr_en;
    wire   [1:0] buffered_vec_32_factor_wr_en;
    wire   [1:0] buffered_vec_33_factor_wr_en;    
	wire   [1:0] buffered_vec_34_factor_wr_en;
    wire   [1:0] buffered_vec_35_factor_wr_en;
    wire   [1:0] buffered_vec_36_factor_wr_en;
    wire   [1:0] buffered_vec_37_factor_wr_en;
    wire   [1:0] buffered_vec_38_factor_wr_en;
    wire   [1:0] buffered_vec_39_factor_wr_en;	
    wire   [1:0] buffered_vec_40_factor_wr_en;
    wire   [1:0] buffered_vec_41_factor_wr_en;
    wire   [1:0] buffered_vec_42_factor_wr_en;
    wire   [1:0] buffered_vec_43_factor_wr_en;    
	wire   [1:0] buffered_vec_44_factor_wr_en;
    wire   [1:0] buffered_vec_45_factor_wr_en;
    wire   [1:0] buffered_vec_46_factor_wr_en;
    wire   [1:0] buffered_vec_47_factor_wr_en;
    wire   [1:0] buffered_vec_48_factor_wr_en;
    wire   [1:0] buffered_vec_49_factor_wr_en;	
    wire   [1:0] buffered_vec_50_factor_wr_en;
    wire   [1:0] buffered_vec_51_factor_wr_en;
    wire   [1:0] buffered_vec_52_factor_wr_en;
    wire   [1:0] buffered_vec_53_factor_wr_en;    
	wire   [1:0] buffered_vec_54_factor_wr_en;
    wire   [1:0] buffered_vec_55_factor_wr_en;
    wire   [1:0] buffered_vec_56_factor_wr_en;
    wire   [1:0] buffered_vec_57_factor_wr_en;
    wire   [1:0] buffered_vec_58_factor_wr_en;
    wire   [1:0] buffered_vec_59_factor_wr_en;	
    wire   [1:0] buffered_vec_60_factor_wr_en;
    wire   [1:0] buffered_vec_61_factor_wr_en;
    wire   [1:0] buffered_vec_62_factor_wr_en;
    wire   [1:0] buffered_vec_63_factor_wr_en; 

    wire   [127:0] buffered_vec_0_factor;//{factor_3, factor_2, factor_1, factor_0}
    wire   [127:0] buffered_vec_1_factor;
    wire   [127:0] buffered_vec_2_factor;
    wire   [127:0] buffered_vec_3_factor;    
	wire   [127:0] buffered_vec_4_factor;
    wire   [127:0] buffered_vec_5_factor;
    wire   [127:0] buffered_vec_6_factor;
    wire   [127:0] buffered_vec_7_factor;
    wire   [127:0] buffered_vec_8_factor;
    wire   [127:0] buffered_vec_9_factor;	
    wire   [127:0] buffered_vec_10_factor;
    wire   [127:0] buffered_vec_11_factor;
    wire   [127:0] buffered_vec_12_factor;
    wire   [127:0] buffered_vec_13_factor;    
	wire   [127:0] buffered_vec_14_factor;
    wire   [127:0] buffered_vec_15_factor;
    wire   [127:0] buffered_vec_16_factor;
    wire   [127:0] buffered_vec_17_factor;
    wire   [127:0] buffered_vec_18_factor;
    wire   [127:0] buffered_vec_19_factor;	
    wire   [127:0] buffered_vec_20_factor;
    wire   [127:0] buffered_vec_21_factor;
    wire   [127:0] buffered_vec_22_factor;
    wire   [127:0] buffered_vec_23_factor;    
	wire   [127:0] buffered_vec_24_factor;
    wire   [127:0] buffered_vec_25_factor;
    wire   [127:0] buffered_vec_26_factor;
    wire   [127:0] buffered_vec_27_factor;
    wire   [127:0] buffered_vec_28_factor;
    wire   [127:0] buffered_vec_29_factor;	
    wire   [127:0] buffered_vec_30_factor;
    wire   [127:0] buffered_vec_31_factor;
    wire   [127:0] buffered_vec_32_factor;
    wire   [127:0] buffered_vec_33_factor;    
	wire   [127:0] buffered_vec_34_factor;
    wire   [127:0] buffered_vec_35_factor;
    wire   [127:0] buffered_vec_36_factor;
    wire   [127:0] buffered_vec_37_factor;
    wire   [127:0] buffered_vec_38_factor;
    wire   [127:0] buffered_vec_39_factor;	
    wire   [127:0] buffered_vec_40_factor;
    wire   [127:0] buffered_vec_41_factor;
    wire   [127:0] buffered_vec_42_factor;
    wire   [127:0] buffered_vec_43_factor;    
	wire   [127:0] buffered_vec_44_factor;
    wire   [127:0] buffered_vec_45_factor;
    wire   [127:0] buffered_vec_46_factor;
    wire   [127:0] buffered_vec_47_factor;
    wire   [127:0] buffered_vec_48_factor;
    wire   [127:0] buffered_vec_49_factor;	
    wire   [127:0] buffered_vec_50_factor;
    wire   [127:0] buffered_vec_51_factor;
    wire   [127:0] buffered_vec_52_factor;
    wire   [127:0] buffered_vec_53_factor;    
	wire   [127:0] buffered_vec_54_factor;
    wire   [127:0] buffered_vec_55_factor;
    wire   [127:0] buffered_vec_56_factor;
    wire   [127:0] buffered_vec_57_factor;
    wire   [127:0] buffered_vec_58_factor;
    wire   [127:0] buffered_vec_59_factor;	
    wire   [127:0] buffered_vec_60_factor;
    wire   [127:0] buffered_vec_61_factor;
    wire   [127:0] buffered_vec_62_factor;
    wire   [127:0] buffered_vec_63_factor; 

    wire   float_short_code_dot_prod_mul_256_wr_en;
	
    wire   float_short_code_dot_prod_0_mul_256_wr_en;
    wire   float_short_code_dot_prod_1_mul_256_wr_en;
    wire   float_short_code_dot_prod_2_mul_256_wr_en;
    wire   float_short_code_dot_prod_3_mul_256_wr_en;
    wire   float_short_code_dot_prod_4_mul_256_wr_en;
    wire   float_short_code_dot_prod_5_mul_256_wr_en;
    wire   float_short_code_dot_prod_6_mul_256_wr_en;
    wire   float_short_code_dot_prod_7_mul_256_wr_en;
    wire   float_short_code_dot_prod_8_mul_256_wr_en;
    wire   float_short_code_dot_prod_9_mul_256_wr_en;
    wire   float_short_code_dot_prod_10_mul_256_wr_en;
    wire   float_short_code_dot_prod_11_mul_256_wr_en;
    wire   float_short_code_dot_prod_12_mul_256_wr_en;
    wire   float_short_code_dot_prod_13_mul_256_wr_en;
    wire   float_short_code_dot_prod_14_mul_256_wr_en;
    wire   float_short_code_dot_prod_15_mul_256_wr_en;
    wire   float_short_code_dot_prod_16_mul_256_wr_en;
    wire   float_short_code_dot_prod_17_mul_256_wr_en;
    wire   float_short_code_dot_prod_18_mul_256_wr_en;
    wire   float_short_code_dot_prod_19_mul_256_wr_en;
    wire   float_short_code_dot_prod_20_mul_256_wr_en;
    wire   float_short_code_dot_prod_21_mul_256_wr_en;
    wire   float_short_code_dot_prod_22_mul_256_wr_en;
    wire   float_short_code_dot_prod_23_mul_256_wr_en;
    wire   float_short_code_dot_prod_24_mul_256_wr_en;
    wire   float_short_code_dot_prod_25_mul_256_wr_en;
    wire   float_short_code_dot_prod_26_mul_256_wr_en;
    wire   float_short_code_dot_prod_27_mul_256_wr_en;
    wire   float_short_code_dot_prod_28_mul_256_wr_en;
    wire   float_short_code_dot_prod_29_mul_256_wr_en;
    wire   float_short_code_dot_prod_30_mul_256_wr_en;
    wire   float_short_code_dot_prod_31_mul_256_wr_en;
    wire   float_short_code_dot_prod_32_mul_256_wr_en;
    wire   float_short_code_dot_prod_33_mul_256_wr_en;
    wire   float_short_code_dot_prod_34_mul_256_wr_en;
    wire   float_short_code_dot_prod_35_mul_256_wr_en;
    wire   float_short_code_dot_prod_36_mul_256_wr_en;
    wire   float_short_code_dot_prod_37_mul_256_wr_en;
    wire   float_short_code_dot_prod_38_mul_256_wr_en;
    wire   float_short_code_dot_prod_39_mul_256_wr_en;
    wire   float_short_code_dot_prod_40_mul_256_wr_en;
    wire   float_short_code_dot_prod_41_mul_256_wr_en;
    wire   float_short_code_dot_prod_42_mul_256_wr_en;
    wire   float_short_code_dot_prod_43_mul_256_wr_en;
    wire   float_short_code_dot_prod_44_mul_256_wr_en;
    wire   float_short_code_dot_prod_45_mul_256_wr_en;
    wire   float_short_code_dot_prod_46_mul_256_wr_en;
    wire   float_short_code_dot_prod_47_mul_256_wr_en;
    wire   float_short_code_dot_prod_48_mul_256_wr_en;
    wire   float_short_code_dot_prod_49_mul_256_wr_en;
    wire   float_short_code_dot_prod_50_mul_256_wr_en;
    wire   float_short_code_dot_prod_51_mul_256_wr_en;
    wire   float_short_code_dot_prod_52_mul_256_wr_en;
    wire   float_short_code_dot_prod_53_mul_256_wr_en;
    wire   float_short_code_dot_prod_54_mul_256_wr_en;
    wire   float_short_code_dot_prod_55_mul_256_wr_en;
    wire   float_short_code_dot_prod_56_mul_256_wr_en;
    wire   float_short_code_dot_prod_57_mul_256_wr_en;
    wire   float_short_code_dot_prod_58_mul_256_wr_en;
    wire   float_short_code_dot_prod_59_mul_256_wr_en;
    wire   float_short_code_dot_prod_60_mul_256_wr_en;
    wire   float_short_code_dot_prod_61_mul_256_wr_en;
    wire   float_short_code_dot_prod_62_mul_256_wr_en;
    wire   float_short_code_dot_prod_63_mul_256_wr_en;

    wire   float_short_code_dot_prod_0_mul_256_rd_en;
    wire   float_short_code_dot_prod_1_mul_256_rd_en;
    wire   float_short_code_dot_prod_2_mul_256_rd_en;
    wire   float_short_code_dot_prod_3_mul_256_rd_en;
    wire   float_short_code_dot_prod_4_mul_256_rd_en;
    wire   float_short_code_dot_prod_5_mul_256_rd_en;
    wire   float_short_code_dot_prod_6_mul_256_rd_en;
    wire   float_short_code_dot_prod_7_mul_256_rd_en;
    wire   float_short_code_dot_prod_8_mul_256_rd_en;
    wire   float_short_code_dot_prod_9_mul_256_rd_en;
    wire   float_short_code_dot_prod_10_mul_256_rd_en;
    wire   float_short_code_dot_prod_11_mul_256_rd_en;
    wire   float_short_code_dot_prod_12_mul_256_rd_en;
    wire   float_short_code_dot_prod_13_mul_256_rd_en;
    wire   float_short_code_dot_prod_14_mul_256_rd_en;
    wire   float_short_code_dot_prod_15_mul_256_rd_en;
    wire   float_short_code_dot_prod_16_mul_256_rd_en;
    wire   float_short_code_dot_prod_17_mul_256_rd_en;
    wire   float_short_code_dot_prod_18_mul_256_rd_en;
    wire   float_short_code_dot_prod_19_mul_256_rd_en;
    wire   float_short_code_dot_prod_20_mul_256_rd_en;
    wire   float_short_code_dot_prod_21_mul_256_rd_en;
    wire   float_short_code_dot_prod_22_mul_256_rd_en;
    wire   float_short_code_dot_prod_23_mul_256_rd_en;
    wire   float_short_code_dot_prod_24_mul_256_rd_en;
    wire   float_short_code_dot_prod_25_mul_256_rd_en;
    wire   float_short_code_dot_prod_26_mul_256_rd_en;
    wire   float_short_code_dot_prod_27_mul_256_rd_en;
    wire   float_short_code_dot_prod_28_mul_256_rd_en;
    wire   float_short_code_dot_prod_29_mul_256_rd_en;
    wire   float_short_code_dot_prod_30_mul_256_rd_en;
    wire   float_short_code_dot_prod_31_mul_256_rd_en;
    wire   float_short_code_dot_prod_32_mul_256_rd_en;
    wire   float_short_code_dot_prod_33_mul_256_rd_en;
    wire   float_short_code_dot_prod_34_mul_256_rd_en;
    wire   float_short_code_dot_prod_35_mul_256_rd_en;
    wire   float_short_code_dot_prod_36_mul_256_rd_en;
    wire   float_short_code_dot_prod_37_mul_256_rd_en;
    wire   float_short_code_dot_prod_38_mul_256_rd_en;
    wire   float_short_code_dot_prod_39_mul_256_rd_en;
    wire   float_short_code_dot_prod_40_mul_256_rd_en;
    wire   float_short_code_dot_prod_41_mul_256_rd_en;
    wire   float_short_code_dot_prod_42_mul_256_rd_en;
    wire   float_short_code_dot_prod_43_mul_256_rd_en;
    wire   float_short_code_dot_prod_44_mul_256_rd_en;
    wire   float_short_code_dot_prod_45_mul_256_rd_en;
    wire   float_short_code_dot_prod_46_mul_256_rd_en;
    wire   float_short_code_dot_prod_47_mul_256_rd_en;
    wire   float_short_code_dot_prod_48_mul_256_rd_en;
    wire   float_short_code_dot_prod_49_mul_256_rd_en;
    wire   float_short_code_dot_prod_50_mul_256_rd_en;
    wire   float_short_code_dot_prod_51_mul_256_rd_en;
    wire   float_short_code_dot_prod_52_mul_256_rd_en;
    wire   float_short_code_dot_prod_53_mul_256_rd_en;
    wire   float_short_code_dot_prod_54_mul_256_rd_en;
    wire   float_short_code_dot_prod_55_mul_256_rd_en;
    wire   float_short_code_dot_prod_56_mul_256_rd_en;
    wire   float_short_code_dot_prod_57_mul_256_rd_en;
    wire   float_short_code_dot_prod_58_mul_256_rd_en;
    wire   float_short_code_dot_prod_59_mul_256_rd_en;
    wire   float_short_code_dot_prod_60_mul_256_rd_en;
    wire   float_short_code_dot_prod_61_mul_256_rd_en;
    wire   float_short_code_dot_prod_62_mul_256_rd_en;
    wire   float_short_code_dot_prod_63_mul_256_rd_en;
	
    wire   [31:0] buffered_short_code_dot_prod_0; 
    wire   [31:0] buffered_short_code_dot_prod_1; 
    wire   [31:0] buffered_short_code_dot_prod_2; 
    wire   [31:0] buffered_short_code_dot_prod_3; 
    wire   [31:0] buffered_short_code_dot_prod_4; 
    wire   [31:0] buffered_short_code_dot_prod_5; 
    wire   [31:0] buffered_short_code_dot_prod_6; 
    wire   [31:0] buffered_short_code_dot_prod_7; 
    wire   [31:0] buffered_short_code_dot_prod_8; 
    wire   [31:0] buffered_short_code_dot_prod_9; 
    wire   [31:0] buffered_short_code_dot_prod_10; 
    wire   [31:0] buffered_short_code_dot_prod_11; 
    wire   [31:0] buffered_short_code_dot_prod_12; 
    wire   [31:0] buffered_short_code_dot_prod_13; 
    wire   [31:0] buffered_short_code_dot_prod_14; 
    wire   [31:0] buffered_short_code_dot_prod_15; 
    wire   [31:0] buffered_short_code_dot_prod_16; 
    wire   [31:0] buffered_short_code_dot_prod_17; 
    wire   [31:0] buffered_short_code_dot_prod_18; 
    wire   [31:0] buffered_short_code_dot_prod_19; 
    wire   [31:0] buffered_short_code_dot_prod_20; 
    wire   [31:0] buffered_short_code_dot_prod_21; 
    wire   [31:0] buffered_short_code_dot_prod_22; 
    wire   [31:0] buffered_short_code_dot_prod_23; 
    wire   [31:0] buffered_short_code_dot_prod_24; 
    wire   [31:0] buffered_short_code_dot_prod_25; 
    wire   [31:0] buffered_short_code_dot_prod_26; 
    wire   [31:0] buffered_short_code_dot_prod_27; 
    wire   [31:0] buffered_short_code_dot_prod_28; 
    wire   [31:0] buffered_short_code_dot_prod_29; 
    wire   [31:0] buffered_short_code_dot_prod_30; 
    wire   [31:0] buffered_short_code_dot_prod_31; 
    wire   [31:0] buffered_short_code_dot_prod_32; 
    wire   [31:0] buffered_short_code_dot_prod_33; 
    wire   [31:0] buffered_short_code_dot_prod_34; 
    wire   [31:0] buffered_short_code_dot_prod_35; 
    wire   [31:0] buffered_short_code_dot_prod_36; 
    wire   [31:0] buffered_short_code_dot_prod_37; 
    wire   [31:0] buffered_short_code_dot_prod_38; 
    wire   [31:0] buffered_short_code_dot_prod_39; 
    wire   [31:0] buffered_short_code_dot_prod_40; 
    wire   [31:0] buffered_short_code_dot_prod_41; 
    wire   [31:0] buffered_short_code_dot_prod_42; 
    wire   [31:0] buffered_short_code_dot_prod_43; 
    wire   [31:0] buffered_short_code_dot_prod_44; 
    wire   [31:0] buffered_short_code_dot_prod_45; 
    wire   [31:0] buffered_short_code_dot_prod_46; 
    wire   [31:0] buffered_short_code_dot_prod_47; 
    wire   [31:0] buffered_short_code_dot_prod_48; 
    wire   [31:0] buffered_short_code_dot_prod_49; 
    wire   [31:0] buffered_short_code_dot_prod_50; 
    wire   [31:0] buffered_short_code_dot_prod_51; 
    wire   [31:0] buffered_short_code_dot_prod_52; 
    wire   [31:0] buffered_short_code_dot_prod_53; 
    wire   [31:0] buffered_short_code_dot_prod_54; 
    wire   [31:0] buffered_short_code_dot_prod_55; 
    wire   [31:0] buffered_short_code_dot_prod_56; 
    wire   [31:0] buffered_short_code_dot_prod_57; 
    wire   [31:0] buffered_short_code_dot_prod_58; 
    wire   [31:0] buffered_short_code_dot_prod_59; 
    wire   [31:0] buffered_short_code_dot_prod_60; 
    wire   [31:0] buffered_short_code_dot_prod_61; 
    wire   [31:0] buffered_short_code_dot_prod_62; 
    wire   [31:0] buffered_short_code_dot_prod_63; 

    wire   buffered_pre_cmptd_coef_wr_en;
	wire   buffered_pre_cmptd_coef_rd_en;

    wire   [31:0] buffered_pre_cmptd_coef_2;
    wire   [31:0] buffered_pre_cmptd_coef_3;
    wire   [31:0] buffered_pre_cmptd_coef_4;

    // ID + factor + short_code_dot_prod + coef = 32 + 64 + 32 + 96 = 224
    wire   filtered_fifo_0_rd_en; 
    wire   filtered_fifo_1_rd_en; 
    wire   filtered_fifo_2_rd_en; 
    wire   filtered_fifo_3_rd_en; 
    wire   filtered_fifo_4_rd_en; 
    wire   filtered_fifo_5_rd_en; 
    wire   filtered_fifo_6_rd_en; 
    wire   filtered_fifo_7_rd_en; 
    wire   filtered_fifo_8_rd_en; 
    wire   filtered_fifo_9_rd_en; 
    wire   filtered_fifo_10_rd_en; 
    wire   filtered_fifo_11_rd_en; 
    wire   filtered_fifo_12_rd_en; 
    wire   filtered_fifo_13_rd_en; 
    wire   filtered_fifo_14_rd_en; 
    wire   filtered_fifo_15_rd_en; 
    wire   filtered_fifo_16_rd_en; 
    wire   filtered_fifo_17_rd_en; 
    wire   filtered_fifo_18_rd_en; 
    wire   filtered_fifo_19_rd_en; 
    wire   filtered_fifo_20_rd_en; 
    wire   filtered_fifo_21_rd_en; 
    wire   filtered_fifo_22_rd_en; 
    wire   filtered_fifo_23_rd_en; 
    wire   filtered_fifo_24_rd_en; 
    wire   filtered_fifo_25_rd_en; 
    wire   filtered_fifo_26_rd_en; 
    wire   filtered_fifo_27_rd_en; 
    wire   filtered_fifo_28_rd_en; 
    wire   filtered_fifo_29_rd_en; 
    wire   filtered_fifo_30_rd_en; 
    wire   filtered_fifo_31_rd_en; 
    wire   filtered_fifo_32_rd_en; 
    wire   filtered_fifo_33_rd_en; 
    wire   filtered_fifo_34_rd_en; 
    wire   filtered_fifo_35_rd_en; 
    wire   filtered_fifo_36_rd_en; 
    wire   filtered_fifo_37_rd_en; 
    wire   filtered_fifo_38_rd_en; 
    wire   filtered_fifo_39_rd_en; 
    wire   filtered_fifo_40_rd_en; 
    wire   filtered_fifo_41_rd_en; 
    wire   filtered_fifo_42_rd_en; 
    wire   filtered_fifo_43_rd_en; 
    wire   filtered_fifo_44_rd_en; 
    wire   filtered_fifo_45_rd_en; 
    wire   filtered_fifo_46_rd_en; 
    wire   filtered_fifo_47_rd_en; 
    wire   filtered_fifo_48_rd_en; 
    wire   filtered_fifo_49_rd_en; 
    wire   filtered_fifo_50_rd_en; 
    wire   filtered_fifo_51_rd_en; 
    wire   filtered_fifo_52_rd_en; 
    wire   filtered_fifo_53_rd_en; 
    wire   filtered_fifo_54_rd_en; 
    wire   filtered_fifo_55_rd_en; 
    wire   filtered_fifo_56_rd_en; 
    wire   filtered_fifo_57_rd_en; 
    wire   filtered_fifo_58_rd_en; 
    wire   filtered_fifo_59_rd_en; 
    wire   filtered_fifo_60_rd_en; 
    wire   filtered_fifo_61_rd_en; 
    wire   filtered_fifo_62_rd_en; 
    wire   filtered_fifo_63_rd_en; 	
	
    wire   [31:0] filtered_vec_0_ID; 
    wire   [31:0] filtered_vec_1_ID; 
    wire   [31:0] filtered_vec_2_ID; 
    wire   [31:0] filtered_vec_3_ID; 
    wire   [31:0] filtered_vec_4_ID; 
    wire   [31:0] filtered_vec_5_ID; 
    wire   [31:0] filtered_vec_6_ID; 
    wire   [31:0] filtered_vec_7_ID; 
    wire   [31:0] filtered_vec_8_ID; 
    wire   [31:0] filtered_vec_9_ID; 
    wire   [31:0] filtered_vec_10_ID; 
    wire   [31:0] filtered_vec_11_ID; 
    wire   [31:0] filtered_vec_12_ID; 
    wire   [31:0] filtered_vec_13_ID; 
    wire   [31:0] filtered_vec_14_ID; 
    wire   [31:0] filtered_vec_15_ID; 
    wire   [31:0] filtered_vec_16_ID; 
    wire   [31:0] filtered_vec_17_ID; 
    wire   [31:0] filtered_vec_18_ID; 
    wire   [31:0] filtered_vec_19_ID; 
    wire   [31:0] filtered_vec_20_ID; 
    wire   [31:0] filtered_vec_21_ID; 
    wire   [31:0] filtered_vec_22_ID; 
    wire   [31:0] filtered_vec_23_ID; 
    wire   [31:0] filtered_vec_24_ID; 
    wire   [31:0] filtered_vec_25_ID; 
    wire   [31:0] filtered_vec_26_ID; 
    wire   [31:0] filtered_vec_27_ID; 
    wire   [31:0] filtered_vec_28_ID; 
    wire   [31:0] filtered_vec_29_ID; 
    wire   [31:0] filtered_vec_30_ID; 
    wire   [31:0] filtered_vec_31_ID; 
    wire   [31:0] filtered_vec_32_ID; 
    wire   [31:0] filtered_vec_33_ID; 
    wire   [31:0] filtered_vec_34_ID; 
    wire   [31:0] filtered_vec_35_ID; 
    wire   [31:0] filtered_vec_36_ID; 
    wire   [31:0] filtered_vec_37_ID; 
    wire   [31:0] filtered_vec_38_ID; 
    wire   [31:0] filtered_vec_39_ID; 
    wire   [31:0] filtered_vec_40_ID; 
    wire   [31:0] filtered_vec_41_ID; 
    wire   [31:0] filtered_vec_42_ID; 
    wire   [31:0] filtered_vec_43_ID; 
    wire   [31:0] filtered_vec_44_ID; 
    wire   [31:0] filtered_vec_45_ID; 
    wire   [31:0] filtered_vec_46_ID; 
    wire   [31:0] filtered_vec_47_ID; 
    wire   [31:0] filtered_vec_48_ID; 
    wire   [31:0] filtered_vec_49_ID; 
    wire   [31:0] filtered_vec_50_ID; 
    wire   [31:0] filtered_vec_51_ID; 
    wire   [31:0] filtered_vec_52_ID; 
    wire   [31:0] filtered_vec_53_ID; 
    wire   [31:0] filtered_vec_54_ID; 
    wire   [31:0] filtered_vec_55_ID; 
    wire   [31:0] filtered_vec_56_ID; 
    wire   [31:0] filtered_vec_57_ID; 
    wire   [31:0] filtered_vec_58_ID; 
    wire   [31:0] filtered_vec_59_ID; 
    wire   [31:0] filtered_vec_60_ID; 
    wire   [31:0] filtered_vec_61_ID; 
    wire   [31:0] filtered_vec_62_ID; 
    wire   [31:0] filtered_vec_63_ID;

    wire   [63:0] filtered_vec_0_factor; 
    wire   [63:0] filtered_vec_1_factor; 
    wire   [63:0] filtered_vec_2_factor; 
    wire   [63:0] filtered_vec_3_factor; 
    wire   [63:0] filtered_vec_4_factor; 
    wire   [63:0] filtered_vec_5_factor; 
    wire   [63:0] filtered_vec_6_factor; 
    wire   [63:0] filtered_vec_7_factor; 
    wire   [63:0] filtered_vec_8_factor; 
    wire   [63:0] filtered_vec_9_factor; 
    wire   [63:0] filtered_vec_10_factor; 
    wire   [63:0] filtered_vec_11_factor; 
    wire   [63:0] filtered_vec_12_factor; 
    wire   [63:0] filtered_vec_13_factor; 
    wire   [63:0] filtered_vec_14_factor; 
    wire   [63:0] filtered_vec_15_factor; 
    wire   [63:0] filtered_vec_16_factor; 
    wire   [63:0] filtered_vec_17_factor; 
    wire   [63:0] filtered_vec_18_factor; 
    wire   [63:0] filtered_vec_19_factor; 
    wire   [63:0] filtered_vec_20_factor; 
    wire   [63:0] filtered_vec_21_factor; 
    wire   [63:0] filtered_vec_22_factor; 
    wire   [63:0] filtered_vec_23_factor; 
    wire   [63:0] filtered_vec_24_factor; 
    wire   [63:0] filtered_vec_25_factor; 
    wire   [63:0] filtered_vec_26_factor; 
    wire   [63:0] filtered_vec_27_factor; 
    wire   [63:0] filtered_vec_28_factor; 
    wire   [63:0] filtered_vec_29_factor; 
    wire   [63:0] filtered_vec_30_factor; 
    wire   [63:0] filtered_vec_31_factor; 
    wire   [63:0] filtered_vec_32_factor; 
    wire   [63:0] filtered_vec_33_factor; 
    wire   [63:0] filtered_vec_34_factor; 
    wire   [63:0] filtered_vec_35_factor; 
    wire   [63:0] filtered_vec_36_factor; 
    wire   [63:0] filtered_vec_37_factor; 
    wire   [63:0] filtered_vec_38_factor; 
    wire   [63:0] filtered_vec_39_factor; 
    wire   [63:0] filtered_vec_40_factor; 
    wire   [63:0] filtered_vec_41_factor; 
    wire   [63:0] filtered_vec_42_factor; 
    wire   [63:0] filtered_vec_43_factor; 
    wire   [63:0] filtered_vec_44_factor; 
    wire   [63:0] filtered_vec_45_factor; 
    wire   [63:0] filtered_vec_46_factor; 
    wire   [63:0] filtered_vec_47_factor; 
    wire   [63:0] filtered_vec_48_factor; 
    wire   [63:0] filtered_vec_49_factor; 
    wire   [63:0] filtered_vec_50_factor; 
    wire   [63:0] filtered_vec_51_factor; 
    wire   [63:0] filtered_vec_52_factor; 
    wire   [63:0] filtered_vec_53_factor; 
    wire   [63:0] filtered_vec_54_factor; 
    wire   [63:0] filtered_vec_55_factor; 
    wire   [63:0] filtered_vec_56_factor; 
    wire   [63:0] filtered_vec_57_factor; 
    wire   [63:0] filtered_vec_58_factor; 
    wire   [63:0] filtered_vec_59_factor; 
    wire   [63:0] filtered_vec_60_factor; 
    wire   [63:0] filtered_vec_61_factor; 
    wire   [63:0] filtered_vec_62_factor; 
    wire   [63:0] filtered_vec_63_factor; 	

    wire   [31:0] filtered_short_code_dot_prod_0; 
    wire   [31:0] filtered_short_code_dot_prod_1; 
    wire   [31:0] filtered_short_code_dot_prod_2; 
    wire   [31:0] filtered_short_code_dot_prod_3; 
    wire   [31:0] filtered_short_code_dot_prod_4; 
    wire   [31:0] filtered_short_code_dot_prod_5; 
    wire   [31:0] filtered_short_code_dot_prod_6; 
    wire   [31:0] filtered_short_code_dot_prod_7; 
    wire   [31:0] filtered_short_code_dot_prod_8; 
    wire   [31:0] filtered_short_code_dot_prod_9; 
    wire   [31:0] filtered_short_code_dot_prod_10; 
    wire   [31:0] filtered_short_code_dot_prod_11; 
    wire   [31:0] filtered_short_code_dot_prod_12; 
    wire   [31:0] filtered_short_code_dot_prod_13; 
    wire   [31:0] filtered_short_code_dot_prod_14; 
    wire   [31:0] filtered_short_code_dot_prod_15; 
    wire   [31:0] filtered_short_code_dot_prod_16; 
    wire   [31:0] filtered_short_code_dot_prod_17; 
    wire   [31:0] filtered_short_code_dot_prod_18; 
    wire   [31:0] filtered_short_code_dot_prod_19; 
    wire   [31:0] filtered_short_code_dot_prod_20; 
    wire   [31:0] filtered_short_code_dot_prod_21; 
    wire   [31:0] filtered_short_code_dot_prod_22; 
    wire   [31:0] filtered_short_code_dot_prod_23; 
    wire   [31:0] filtered_short_code_dot_prod_24; 
    wire   [31:0] filtered_short_code_dot_prod_25; 
    wire   [31:0] filtered_short_code_dot_prod_26; 
    wire   [31:0] filtered_short_code_dot_prod_27; 
    wire   [31:0] filtered_short_code_dot_prod_28; 
    wire   [31:0] filtered_short_code_dot_prod_29; 
    wire   [31:0] filtered_short_code_dot_prod_30; 
    wire   [31:0] filtered_short_code_dot_prod_31; 
    wire   [31:0] filtered_short_code_dot_prod_32; 
    wire   [31:0] filtered_short_code_dot_prod_33; 
    wire   [31:0] filtered_short_code_dot_prod_34; 
    wire   [31:0] filtered_short_code_dot_prod_35; 
    wire   [31:0] filtered_short_code_dot_prod_36; 
    wire   [31:0] filtered_short_code_dot_prod_37; 
    wire   [31:0] filtered_short_code_dot_prod_38; 
    wire   [31:0] filtered_short_code_dot_prod_39; 
    wire   [31:0] filtered_short_code_dot_prod_40; 
    wire   [31:0] filtered_short_code_dot_prod_41; 
    wire   [31:0] filtered_short_code_dot_prod_42; 
    wire   [31:0] filtered_short_code_dot_prod_43; 
    wire   [31:0] filtered_short_code_dot_prod_44; 
    wire   [31:0] filtered_short_code_dot_prod_45; 
    wire   [31:0] filtered_short_code_dot_prod_46; 
    wire   [31:0] filtered_short_code_dot_prod_47; 
    wire   [31:0] filtered_short_code_dot_prod_48; 
    wire   [31:0] filtered_short_code_dot_prod_49; 
    wire   [31:0] filtered_short_code_dot_prod_50; 
    wire   [31:0] filtered_short_code_dot_prod_51; 
    wire   [31:0] filtered_short_code_dot_prod_52; 
    wire   [31:0] filtered_short_code_dot_prod_53; 
    wire   [31:0] filtered_short_code_dot_prod_54; 
    wire   [31:0] filtered_short_code_dot_prod_55; 
    wire   [31:0] filtered_short_code_dot_prod_56; 
    wire   [31:0] filtered_short_code_dot_prod_57; 
    wire   [31:0] filtered_short_code_dot_prod_58; 
    wire   [31:0] filtered_short_code_dot_prod_59; 
    wire   [31:0] filtered_short_code_dot_prod_60; 
    wire   [31:0] filtered_short_code_dot_prod_61; 
    wire   [31:0] filtered_short_code_dot_prod_62; 
    wire   [31:0] filtered_short_code_dot_prod_63; 	
    wire   [63:0] filtered_short_code_fifo_empty;

    wire   [95:0] filtered_pre_cmptd_coef_0; 
    wire   [95:0] filtered_pre_cmptd_coef_1; 
    wire   [95:0] filtered_pre_cmptd_coef_2; 
    wire   [95:0] filtered_pre_cmptd_coef_3; 
    wire   [95:0] filtered_pre_cmptd_coef_4; 
    wire   [95:0] filtered_pre_cmptd_coef_5; 
    wire   [95:0] filtered_pre_cmptd_coef_6; 
    wire   [95:0] filtered_pre_cmptd_coef_7; 
    wire   [95:0] filtered_pre_cmptd_coef_8; 
    wire   [95:0] filtered_pre_cmptd_coef_9; 
    wire   [95:0] filtered_pre_cmptd_coef_10; 
    wire   [95:0] filtered_pre_cmptd_coef_11; 
    wire   [95:0] filtered_pre_cmptd_coef_12; 
    wire   [95:0] filtered_pre_cmptd_coef_13; 
    wire   [95:0] filtered_pre_cmptd_coef_14; 
    wire   [95:0] filtered_pre_cmptd_coef_15; 
    wire   [95:0] filtered_pre_cmptd_coef_16; 
    wire   [95:0] filtered_pre_cmptd_coef_17; 
    wire   [95:0] filtered_pre_cmptd_coef_18; 
    wire   [95:0] filtered_pre_cmptd_coef_19; 
    wire   [95:0] filtered_pre_cmptd_coef_20; 
    wire   [95:0] filtered_pre_cmptd_coef_21; 
    wire   [95:0] filtered_pre_cmptd_coef_22; 
    wire   [95:0] filtered_pre_cmptd_coef_23; 
    wire   [95:0] filtered_pre_cmptd_coef_24; 
    wire   [95:0] filtered_pre_cmptd_coef_25; 
    wire   [95:0] filtered_pre_cmptd_coef_26; 
    wire   [95:0] filtered_pre_cmptd_coef_27; 
    wire   [95:0] filtered_pre_cmptd_coef_28; 
    wire   [95:0] filtered_pre_cmptd_coef_29; 
    wire   [95:0] filtered_pre_cmptd_coef_30; 
    wire   [95:0] filtered_pre_cmptd_coef_31; 
    wire   [95:0] filtered_pre_cmptd_coef_32; 
    wire   [95:0] filtered_pre_cmptd_coef_33; 
    wire   [95:0] filtered_pre_cmptd_coef_34; 
    wire   [95:0] filtered_pre_cmptd_coef_35; 
    wire   [95:0] filtered_pre_cmptd_coef_36; 
    wire   [95:0] filtered_pre_cmptd_coef_37; 
    wire   [95:0] filtered_pre_cmptd_coef_38; 
    wire   [95:0] filtered_pre_cmptd_coef_39; 
    wire   [95:0] filtered_pre_cmptd_coef_40; 
    wire   [95:0] filtered_pre_cmptd_coef_41; 
    wire   [95:0] filtered_pre_cmptd_coef_42; 
    wire   [95:0] filtered_pre_cmptd_coef_43; 
    wire   [95:0] filtered_pre_cmptd_coef_44; 
    wire   [95:0] filtered_pre_cmptd_coef_45; 
    wire   [95:0] filtered_pre_cmptd_coef_46; 
    wire   [95:0] filtered_pre_cmptd_coef_47; 
    wire   [95:0] filtered_pre_cmptd_coef_48; 
    wire   [95:0] filtered_pre_cmptd_coef_49; 
    wire   [95:0] filtered_pre_cmptd_coef_50; 
    wire   [95:0] filtered_pre_cmptd_coef_51; 
    wire   [95:0] filtered_pre_cmptd_coef_52; 
    wire   [95:0] filtered_pre_cmptd_coef_53; 
    wire   [95:0] filtered_pre_cmptd_coef_54; 
    wire   [95:0] filtered_pre_cmptd_coef_55; 
    wire   [95:0] filtered_pre_cmptd_coef_56; 
    wire   [95:0] filtered_pre_cmptd_coef_57; 
    wire   [95:0] filtered_pre_cmptd_coef_58; 
    wire   [95:0] filtered_pre_cmptd_coef_59; 
    wire   [95:0] filtered_pre_cmptd_coef_60; 
    wire   [95:0] filtered_pre_cmptd_coef_61; 
    wire   [95:0] filtered_pre_cmptd_coef_62; 
    wire   [95:0] filtered_pre_cmptd_coef_63; 

    wire   approx_dist_res_vld;

    wire   approx_dist_0_res_vld;
    wire   approx_dist_1_res_vld;
    wire   approx_dist_2_res_vld;
    wire   approx_dist_3_res_vld;
    wire   approx_dist_4_res_vld;
    wire   approx_dist_5_res_vld;
    wire   approx_dist_6_res_vld;
    wire   approx_dist_7_res_vld;
    wire   approx_dist_8_res_vld;
    wire   approx_dist_9_res_vld;
    wire   approx_dist_10_res_vld;
    wire   approx_dist_11_res_vld;
    wire   approx_dist_12_res_vld;
    wire   approx_dist_13_res_vld;
    wire   approx_dist_14_res_vld;
    wire   approx_dist_15_res_vld;
    wire   approx_dist_16_res_vld;
    wire   approx_dist_17_res_vld;
    wire   approx_dist_18_res_vld;
    wire   approx_dist_19_res_vld;
    wire   approx_dist_20_res_vld;
    wire   approx_dist_21_res_vld;
    wire   approx_dist_22_res_vld;
    wire   approx_dist_23_res_vld;
    wire   approx_dist_24_res_vld;
    wire   approx_dist_25_res_vld;
    wire   approx_dist_26_res_vld;
    wire   approx_dist_27_res_vld;
    wire   approx_dist_28_res_vld;
    wire   approx_dist_29_res_vld;
    wire   approx_dist_30_res_vld;
    wire   approx_dist_31_res_vld;
    wire   approx_dist_32_res_vld;
    wire   approx_dist_33_res_vld;
    wire   approx_dist_34_res_vld;
    wire   approx_dist_35_res_vld;
    wire   approx_dist_36_res_vld;
    wire   approx_dist_37_res_vld;
    wire   approx_dist_38_res_vld;
    wire   approx_dist_39_res_vld;
    wire   approx_dist_40_res_vld;
    wire   approx_dist_41_res_vld;
    wire   approx_dist_42_res_vld;
    wire   approx_dist_43_res_vld;
    wire   approx_dist_44_res_vld;
    wire   approx_dist_45_res_vld;
    wire   approx_dist_46_res_vld;
    wire   approx_dist_47_res_vld;
    wire   approx_dist_48_res_vld;
    wire   approx_dist_49_res_vld;
    wire   approx_dist_50_res_vld;
    wire   approx_dist_51_res_vld;
    wire   approx_dist_52_res_vld;
    wire   approx_dist_53_res_vld;
    wire   approx_dist_54_res_vld;
    wire   approx_dist_55_res_vld;
    wire   approx_dist_56_res_vld;
    wire   approx_dist_57_res_vld;
    wire   approx_dist_58_res_vld;
    wire   approx_dist_59_res_vld;
    wire   approx_dist_60_res_vld;
    wire   approx_dist_61_res_vld;
    wire   approx_dist_62_res_vld;
    wire   approx_dist_63_res_vld;

    wire   [31:0] approx_dist_0_res;
    wire   [31:0] approx_dist_1_res;
    wire   [31:0] approx_dist_2_res;
    wire   [31:0] approx_dist_3_res;
    wire   [31:0] approx_dist_4_res;
    wire   [31:0] approx_dist_5_res;
    wire   [31:0] approx_dist_6_res;
    wire   [31:0] approx_dist_7_res;
    wire   [31:0] approx_dist_8_res;
    wire   [31:0] approx_dist_9_res;
    wire   [31:0] approx_dist_10_res;
    wire   [31:0] approx_dist_11_res;
    wire   [31:0] approx_dist_12_res;
    wire   [31:0] approx_dist_13_res;
    wire   [31:0] approx_dist_14_res;
    wire   [31:0] approx_dist_15_res;
    wire   [31:0] approx_dist_16_res;
    wire   [31:0] approx_dist_17_res;
    wire   [31:0] approx_dist_18_res;
    wire   [31:0] approx_dist_19_res;
    wire   [31:0] approx_dist_20_res;
    wire   [31:0] approx_dist_21_res;
    wire   [31:0] approx_dist_22_res;
    wire   [31:0] approx_dist_23_res;
    wire   [31:0] approx_dist_24_res;
    wire   [31:0] approx_dist_25_res;
    wire   [31:0] approx_dist_26_res;
    wire   [31:0] approx_dist_27_res;
    wire   [31:0] approx_dist_28_res;
    wire   [31:0] approx_dist_29_res;
    wire   [31:0] approx_dist_30_res;
    wire   [31:0] approx_dist_31_res;
    wire   [31:0] approx_dist_32_res;
    wire   [31:0] approx_dist_33_res;
    wire   [31:0] approx_dist_34_res;
    wire   [31:0] approx_dist_35_res;
    wire   [31:0] approx_dist_36_res;
    wire   [31:0] approx_dist_37_res;
    wire   [31:0] approx_dist_38_res;
    wire   [31:0] approx_dist_39_res;
    wire   [31:0] approx_dist_40_res;
    wire   [31:0] approx_dist_41_res;
    wire   [31:0] approx_dist_42_res;
    wire   [31:0] approx_dist_43_res;
    wire   [31:0] approx_dist_44_res;
    wire   [31:0] approx_dist_45_res;
    wire   [31:0] approx_dist_46_res;
    wire   [31:0] approx_dist_47_res;
    wire   [31:0] approx_dist_48_res;
    wire   [31:0] approx_dist_49_res;
    wire   [31:0] approx_dist_50_res;
    wire   [31:0] approx_dist_51_res;
    wire   [31:0] approx_dist_52_res;
    wire   [31:0] approx_dist_53_res;
    wire   [31:0] approx_dist_54_res;
    wire   [31:0] approx_dist_55_res;
    wire   [31:0] approx_dist_56_res;
    wire   [31:0] approx_dist_57_res;
    wire   [31:0] approx_dist_58_res;
    wire   [31:0] approx_dist_59_res;
    wire   [31:0] approx_dist_60_res;
    wire   [31:0] approx_dist_61_res;
    wire   [31:0] approx_dist_62_res;
    wire   [31:0] approx_dist_63_res;

    wire   vec_sel_ce;
	wire   vec_sel_clr;
	wire   vec_sel_clr_dly_1;
	wire   vec_sel_clr_dly_2;
	wire   vec_sel_clr_dly_3;
	wire   vec_sel_clr_dly_4;
	wire   vec_sel_clr_dly_5;
	wire   vec_sel_clr_dly_6;
	wire   vec_sel_clr_dly_7;
	
    wire   [3:0] vec_sel;//

    wire   [63:0] exact_vec_factor_0;
    wire   [63:0] exact_vec_factor_1;
    wire   [63:0] exact_vec_factor_2;
    wire   [63:0] exact_vec_factor_3;
    wire   [63:0] exact_vec_factor_4;
    wire   [63:0] exact_vec_factor_5;
    wire   [63:0] exact_vec_factor_6;
    wire   [63:0] exact_vec_factor_7;
	
    wire   [31:0] exact_short_code_dot_prod_0; 
    wire   [31:0] exact_short_code_dot_prod_1; 
    wire   [31:0] exact_short_code_dot_prod_2; 
    wire   [31:0] exact_short_code_dot_prod_3; 
    wire   [31:0] exact_short_code_dot_prod_4; 
    wire   [31:0] exact_short_code_dot_prod_5; 
    wire   [31:0] exact_short_code_dot_prod_6; 
    wire   [31:0] exact_short_code_dot_prod_7; 

    wire   [31:0] exact_long_code_dot_prod_0; 
    wire   [31:0] exact_long_code_dot_prod_1; 
    wire   [31:0] exact_long_code_dot_prod_2; 
    wire   [31:0] exact_long_code_dot_prod_3; 
    wire   [31:0] exact_long_code_dot_prod_4; 
    wire   [31:0] exact_long_code_dot_prod_5; 
    wire   [31:0] exact_long_code_dot_prod_6; 
    wire   [31:0] exact_long_code_dot_prod_7; 

    wire   [95:0] exact_pre_cmptd_coef_0;
    wire   [95:0] exact_pre_cmptd_coef_1;
    wire   [95:0] exact_pre_cmptd_coef_2;
    wire   [95:0] exact_pre_cmptd_coef_3;
    wire   [95:0] exact_pre_cmptd_coef_4;
    wire   [95:0] exact_pre_cmptd_coef_5;
    wire   [95:0] exact_pre_cmptd_coef_6;
    wire   [95:0] exact_pre_cmptd_coef_7;
	
    wire   [31:0] exact_Dist_Calt_PE_0_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_0_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_0_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_1_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_1_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_1_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_2_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_2_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_2_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_3_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_3_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_3_coef_4;	
    wire   [31:0] exact_Dist_Calt_PE_4_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_4_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_4_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_5_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_5_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_5_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_6_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_6_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_6_coef_4;
    wire   [31:0] exact_Dist_Calt_PE_7_coef_2;
    wire   [31:0] exact_Dist_Calt_PE_7_coef_3;
    wire   [31:0] exact_Dist_Calt_PE_7_coef_4;

    wire   exact_dist_0_vld;
    wire   exact_dist_1_vld;
    wire   exact_dist_2_vld;
    wire   exact_dist_3_vld;
    wire   exact_dist_4_vld;
    wire   exact_dist_5_vld;
    wire   exact_dist_6_vld;
    wire   exact_dist_7_vld;
    wire   exact_dist_8_vld;
    wire   exact_dist_9_vld;
    wire   exact_dist_10_vld;
    wire   exact_dist_11_vld;
    wire   exact_dist_12_vld;
    wire   exact_dist_13_vld;
    wire   exact_dist_14_vld;
    wire   exact_dist_15_vld;
    wire   exact_dist_16_vld;
    wire   exact_dist_17_vld;
    wire   exact_dist_18_vld;
    wire   exact_dist_19_vld;
    wire   exact_dist_20_vld;
    wire   exact_dist_21_vld;
    wire   exact_dist_22_vld;
    wire   exact_dist_23_vld;
    wire   exact_dist_24_vld;
    wire   exact_dist_25_vld;
    wire   exact_dist_26_vld;
    wire   exact_dist_27_vld;
    wire   exact_dist_28_vld;
    wire   exact_dist_29_vld;
    wire   exact_dist_30_vld;
    wire   exact_dist_31_vld;
    wire   exact_dist_32_vld;
    wire   exact_dist_33_vld;
    wire   exact_dist_34_vld;
    wire   exact_dist_35_vld;
    wire   exact_dist_36_vld;
    wire   exact_dist_37_vld;
    wire   exact_dist_38_vld;
    wire   exact_dist_39_vld;
    wire   exact_dist_40_vld;
    wire   exact_dist_41_vld;
    wire   exact_dist_42_vld;
    wire   exact_dist_43_vld;
    wire   exact_dist_44_vld;
    wire   exact_dist_45_vld;
    wire   exact_dist_46_vld;
    wire   exact_dist_47_vld;
    wire   exact_dist_48_vld;
    wire   exact_dist_49_vld;
    wire   exact_dist_50_vld;
    wire   exact_dist_51_vld;
    wire   exact_dist_52_vld;
    wire   exact_dist_53_vld;
    wire   exact_dist_54_vld;
    wire   exact_dist_55_vld;
    wire   exact_dist_56_vld;
    wire   exact_dist_57_vld;
    wire   exact_dist_58_vld;
    wire   exact_dist_59_vld;	
    wire   exact_dist_60_vld;
    wire   exact_dist_61_vld;
    wire   exact_dist_62_vld;
    wire   exact_dist_63_vld;

    wire   exact_dist_mod0_vld;
    wire   exact_dist_mod1_vld;
    wire   exact_dist_mod2_vld;
    wire   exact_dist_mod3_vld;
    wire   exact_dist_mod4_vld;
    wire   exact_dist_mod5_vld;
    wire   exact_dist_mod6_vld;
    wire   exact_dist_mod7_vld;
	
    wire   [31:0] exact_vec_ID_0;
    wire   [31:0] exact_vec_ID_1;
    wire   [31:0] exact_vec_ID_2;
    wire   [31:0] exact_vec_ID_3;
    wire   [31:0] exact_vec_ID_4;
    wire   [31:0] exact_vec_ID_5;
    wire   [31:0] exact_vec_ID_6;
    wire   [31:0] exact_vec_ID_7;
	
DLY_8_3b inst_short_vld_sof_eof_dly_8 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({short_vld_i,short_sof_i,short_eof_i}),
	.out_o({short_vld_dly_8,short_sof_dly_8,short_eof_dly_8})
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) short_vld_dly_9_inst (
      .Q(short_vld_dly_9),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_vld_dly_8)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) short_eof_dly_9_inst (
      .Q(short_eof_dly_9),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_eof_dly_8)       // Data input
   );

DLY_7_2b inst_short_vld_eof_dly_16 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({short_vld_dly_9,short_eof_dly_9}),
	.out_o({short_vld_dly_16,short_eof_dly_16})
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) short_vld_dly_17_inst (
      .Q(short_vld_dly_17),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_vld_dly_16)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) short_eof_dly_17_inst (
      .Q(short_eof_dly_17),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_eof_dly_16)       // Data input
   );

DLY_20_64b inst_long_vld_dly_20 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_vld_i),
	.out_o(long_vld_dly_20)
    );
DLY_20_64b inst_long_sof_dly_20 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_sof_i),
	.out_o(long_sof_dly_20)
    );
DLY_20_64b inst_long_eof_dly_20 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_eof_i),
	.out_o(long_eof_dly_20)
    );

DLY_8_64b inst_long_vld_dly_28 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_vld_dly_20),
	.out_o(long_vld_dly_28)
    );
DLY_8_64b inst_long_eof_dly_28 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(long_eof_dly_20),
	.out_o(long_eof_dly_28)
    );

DLY_17_32b inst_pre_cmptd_coef_0_dly_17 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(pre_cmptd_coef_0_i),
	.out_o(pre_cmptd_coef_0_dly_17)
    );

DLY_17_32b inst_pre_cmptd_coef_1_dly_17 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(pre_cmptd_coef_1_i),
	.out_o(pre_cmptd_coef_1_dly_17)
    );
	
	// Latency = 8
dot_prod_1b_24b inst_short_code_partial_dot_prod_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_0_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_0)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_1_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_1)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_2_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_2)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_3_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_3)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_4_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_4)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_5_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_5)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_6_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_6)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_7_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_7)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_8 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_8_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_8)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_9 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_9_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_9)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_10 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_10_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_10)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_11 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_11_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_11)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_12 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_12_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_12)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_13 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_13_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_13)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_14 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_14_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_14)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_15 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_15_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_15)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_16 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_16_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_16)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_17 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_17_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_17)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_18 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_18_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_18)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_19 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_19_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_19)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_20 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_20_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_20)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_21 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_21_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_21)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_22 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_22_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_22)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_23 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_23_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_23)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_24 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_24_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_24)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_25 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_25_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_25)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_26 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_26_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_26)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_27 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_27_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_27)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_28 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_28_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_28)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_29 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_29_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_29)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_30 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_30_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_30)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_31 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_31_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_31)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_32 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_32_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_32)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_33 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_33_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_33)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_34 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_34_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_34)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_35 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_35_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_35)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_36 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_36_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_36)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_37 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_37_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_37)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_38 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_38_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_38)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_39 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_39_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_39)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_40 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_40_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_40)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_41 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_41_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_41)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_42 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_42_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_42)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_43 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_43_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_43)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_44 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_44_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_44)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_45 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_45_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_45)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_46 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_46_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_46)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_47 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_47_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_47)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_48 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_48_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_48)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_49 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_49_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_49)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_50 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_50_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_50)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_51 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_51_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_51)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_52 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_52_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_52)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_53 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_53_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_53)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_54 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_54_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_54)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_55 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_55_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_55)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_56 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_56_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_56)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_57 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_57_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_57)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_58 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_58_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_58)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_59 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_59_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_59)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_60 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_60_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_60)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_61 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_61_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_61)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_62 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_62_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_62)
    );
dot_prod_1b_24b inst_short_code_partial_dot_prod_63 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.short_code_i(vec_63_short_i),
	.quant_query_i(quant_query_0_i),
	.dot_prod_o(short_code_partial_dot_prod_63)
    );	

	// Latency = 20	
dot_prod_8b_24b inst_long_code_partial_dot_prod_0 (
    .clk_i(clk_i),
	.rst_i(rst_i),	
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),//if dim = 128, thr = 128/16 - 1
	.long_vld_i(long_vld_i[0]),
	.long_code_i(vec_0_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_0)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_1 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[1]),	
	.long_code_i(vec_1_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_1)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_2 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[2]),	
	.long_code_i(vec_2_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_2)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_3 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[3]),	
	.long_code_i(vec_3_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_3)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_4 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[4]),	
	.long_code_i(vec_4_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_4)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_5 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[5]),	
	.long_code_i(vec_5_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_5)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_6 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[6]),	
	.long_code_i(vec_6_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_6)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_7 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[7]),	
	.long_code_i(vec_7_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_7)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_8 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[8]),	
	.long_code_i(vec_8_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_8)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_9 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[9]),	
	.long_code_i(vec_9_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_9)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_10 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[10]),	
	.long_code_i(vec_10_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_10)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_11 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[11]),	
	.long_code_i(vec_11_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_11)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_12 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[12]),	
	.long_code_i(vec_12_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_12)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_13 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[13]),	
	.long_code_i(vec_13_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_13)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_14 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[14]),	
	.long_code_i(vec_14_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_14)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_15 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[15]),	
	.long_code_i(vec_15_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_15)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_16 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[16]),	
	.long_code_i(vec_16_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_16)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_17 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[17]),	
	.long_code_i(vec_17_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_17)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_18 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[18]),	
	.long_code_i(vec_18_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_18)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_19 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[19]),	
	.long_code_i(vec_19_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_19)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_20 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[20]),	
	.long_code_i(vec_20_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_20)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_21 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[21]),	
	.long_code_i(vec_21_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_21)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_22 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[22]),	
	.long_code_i(vec_22_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_22)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_23 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[23]),	
	.long_code_i(vec_23_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_23)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_24 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[24]),	
	.long_code_i(vec_24_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_24)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_25 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[25]),	
	.long_code_i(vec_25_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_25)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_26 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[26]),	
	.long_code_i(vec_26_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_26)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_27 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[27]),	
	.long_code_i(vec_27_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_27)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_28 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[28]),	
	.long_code_i(vec_28_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_28)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_29 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[29]),	
	.long_code_i(vec_29_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_29)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_30 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[30]),	
	.long_code_i(vec_30_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_30)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_31 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[31]),	
	.long_code_i(vec_31_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_31)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_32 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[32]),	
	.long_code_i(vec_32_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_32)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_33 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[33]),	
	.long_code_i(vec_33_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_33)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_34 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[34]),	
	.long_code_i(vec_34_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_34)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_35 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[35]),	
	.long_code_i(vec_35_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_35)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_36 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[36]),	
	.long_code_i(vec_36_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_36)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_37 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[37]),	
	.long_code_i(vec_37_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_37)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_38 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[38]),	
	.long_code_i(vec_38_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_38)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_39 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[39]),	
	.long_code_i(vec_39_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_39)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_40 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[40]),	
	.long_code_i(vec_40_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_40)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_41 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[41]),	
	.long_code_i(vec_41_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_41)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_42 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[42]),	
	.long_code_i(vec_42_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_42)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_43 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[43]),	
	.long_code_i(vec_43_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_43)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_44 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[44]),	
	.long_code_i(vec_44_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_44)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_45 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[45]),	
	.long_code_i(vec_45_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_45)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_46 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[46]),	
	.long_code_i(vec_46_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_46)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_47 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[47]),	
	.long_code_i(vec_47_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_47)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_48 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[48]),	
	.long_code_i(vec_48_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_48)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_49 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[49]),	
	.long_code_i(vec_49_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_49)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_50 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[50]),	
	.long_code_i(vec_50_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_50)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_51 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[51]),	
	.long_code_i(vec_51_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_51)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_52 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[52]),	
	.long_code_i(vec_52_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_52)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_53 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[53]),	
	.long_code_i(vec_53_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_53)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_54 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[54]),	
	.long_code_i(vec_54_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_54)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_55 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[55]),	
	.long_code_i(vec_55_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_55)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_56 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[56]),	
	.long_code_i(vec_56_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_56)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_57 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[57]),	
	.long_code_i(vec_57_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_57)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_58 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[58]),	
	.long_code_i(vec_58_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_58)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_59 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[59]),	
	.long_code_i(vec_59_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_59)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_60 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[60]),	
	.long_code_i(vec_60_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_60)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_61 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[61]),	
	.long_code_i(vec_61_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_61)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_62 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[62]),	
	.long_code_i(vec_62_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_62)	
    );
dot_prod_8b_24b inst_long_code_partial_dot_prod_63 (
    .clk_i(clk_i),
	.rst_i(rst_i),		
	.ce_i(1'b1),
	.cnt_thr_i(8'h07),
	.long_vld_i(long_vld_i[63]),	
	.long_code_i(vec_63_long_i),
	.quant_query_i(quant_query_1_i),
	.dot_prod_o(long_code_partial_dot_prod_63)	
    );

	// Latency = 1	
Accum_40b inst_Accum_40b_0 (
    .B({{9{short_code_partial_dot_prod_0[30]}},short_code_partial_dot_prod_0}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_0)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_1 (
    .B({{9{short_code_partial_dot_prod_1[30]}},short_code_partial_dot_prod_1}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_1)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_2 (
    .B({{9{short_code_partial_dot_prod_2[30]}},short_code_partial_dot_prod_2}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_2)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_3 (
    .B({{9{short_code_partial_dot_prod_3[30]}},short_code_partial_dot_prod_3}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_3)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_4 (
    .B({{9{short_code_partial_dot_prod_4[30]}},short_code_partial_dot_prod_4}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_4)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_5 (
    .B({{9{short_code_partial_dot_prod_5[30]}},short_code_partial_dot_prod_5}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_5)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_6 (
    .B({{9{short_code_partial_dot_prod_6[30]}},short_code_partial_dot_prod_6}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_6)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_7 (
    .B({{9{short_code_partial_dot_prod_7[30]}},short_code_partial_dot_prod_7}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_7)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_8 (
    .B({{9{short_code_partial_dot_prod_8[30]}},short_code_partial_dot_prod_8}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_8)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_9 (
    .B({{9{short_code_partial_dot_prod_9[30]}},short_code_partial_dot_prod_9}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_9)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_10 (
    .B({{9{short_code_partial_dot_prod_10[30]}},short_code_partial_dot_prod_10}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_10)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_11 (
    .B({{9{short_code_partial_dot_prod_11[30]}},short_code_partial_dot_prod_11}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_11)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_12 (
    .B({{9{short_code_partial_dot_prod_12[30]}},short_code_partial_dot_prod_12}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_12)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_13 (
    .B({{9{short_code_partial_dot_prod_13[30]}},short_code_partial_dot_prod_13}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_13)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_14 (
    .B({{9{short_code_partial_dot_prod_14[30]}},short_code_partial_dot_prod_14}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_14)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_15 (
    .B({{9{short_code_partial_dot_prod_15[30]}},short_code_partial_dot_prod_15}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_15)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_16 (
    .B({{9{short_code_partial_dot_prod_16[30]}},short_code_partial_dot_prod_16}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_16)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_17 (
    .B({{9{short_code_partial_dot_prod_17[30]}},short_code_partial_dot_prod_17}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_17)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_18 (
    .B({{9{short_code_partial_dot_prod_18[30]}},short_code_partial_dot_prod_18}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_18)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_19 (
    .B({{9{short_code_partial_dot_prod_19[30]}},short_code_partial_dot_prod_19}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_19)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_20 (
    .B({{9{short_code_partial_dot_prod_20[30]}},short_code_partial_dot_prod_20}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_20)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_21 (
    .B({{9{short_code_partial_dot_prod_21[30]}},short_code_partial_dot_prod_21}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_21)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_22 (
    .B({{9{short_code_partial_dot_prod_22[30]}},short_code_partial_dot_prod_22}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_22)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_23 (
    .B({{9{short_code_partial_dot_prod_23[30]}},short_code_partial_dot_prod_23}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_23)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_24 (
    .B({{9{short_code_partial_dot_prod_24[30]}},short_code_partial_dot_prod_24}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_24)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_25 (
    .B({{9{short_code_partial_dot_prod_25[30]}},short_code_partial_dot_prod_25}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_25)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_26 (
    .B({{9{short_code_partial_dot_prod_26[30]}},short_code_partial_dot_prod_26}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_26)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_27 (
    .B({{9{short_code_partial_dot_prod_27[30]}},short_code_partial_dot_prod_27}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_27)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_28 (
    .B({{9{short_code_partial_dot_prod_28[30]}},short_code_partial_dot_prod_28}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_28)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_29 (
    .B({{9{short_code_partial_dot_prod_29[30]}},short_code_partial_dot_prod_29}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_29)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_30 (
    .B({{9{short_code_partial_dot_prod_30[30]}},short_code_partial_dot_prod_30}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_30)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_31 (
    .B({{9{short_code_partial_dot_prod_31[30]}},short_code_partial_dot_prod_31}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_31)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_32 (
    .B({{9{short_code_partial_dot_prod_32[30]}},short_code_partial_dot_prod_32}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_32)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_33 (
    .B({{9{short_code_partial_dot_prod_33[30]}},short_code_partial_dot_prod_33}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_33)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_34 (
    .B({{9{short_code_partial_dot_prod_34[30]}},short_code_partial_dot_prod_34}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_34)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_35 (
    .B({{9{short_code_partial_dot_prod_35[30]}},short_code_partial_dot_prod_35}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_35)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_36 (
    .B({{9{short_code_partial_dot_prod_36[30]}},short_code_partial_dot_prod_36}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_36)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_37 (
    .B({{9{short_code_partial_dot_prod_37[30]}},short_code_partial_dot_prod_37}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_37)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_38 (
    .B({{9{short_code_partial_dot_prod_38[30]}},short_code_partial_dot_prod_38}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_38)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_39 (
    .B({{9{short_code_partial_dot_prod_39[30]}},short_code_partial_dot_prod_39}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_39)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_40 (
    .B({{9{short_code_partial_dot_prod_40[30]}},short_code_partial_dot_prod_40}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_40)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_41 (
    .B({{9{short_code_partial_dot_prod_41[30]}},short_code_partial_dot_prod_41}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_41)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_42 (
    .B({{9{short_code_partial_dot_prod_42[30]}},short_code_partial_dot_prod_42}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_42)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_43 (
    .B({{9{short_code_partial_dot_prod_43[30]}},short_code_partial_dot_prod_43}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_43)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_44 (
    .B({{9{short_code_partial_dot_prod_44[30]}},short_code_partial_dot_prod_44}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_44)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_45 (
    .B({{9{short_code_partial_dot_prod_45[30]}},short_code_partial_dot_prod_45}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_45)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_46 (
    .B({{9{short_code_partial_dot_prod_46[30]}},short_code_partial_dot_prod_46}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_46)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_47 (
    .B({{9{short_code_partial_dot_prod_47[30]}},short_code_partial_dot_prod_47}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_47)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_48 (
    .B({{9{short_code_partial_dot_prod_48[30]}},short_code_partial_dot_prod_48}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_48)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_49 (
    .B({{9{short_code_partial_dot_prod_49[30]}},short_code_partial_dot_prod_49}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_49)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_50 (
    .B({{9{short_code_partial_dot_prod_50[30]}},short_code_partial_dot_prod_50}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_50)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_51 (
    .B({{9{short_code_partial_dot_prod_51[30]}},short_code_partial_dot_prod_51}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_51)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_52 (
    .B({{9{short_code_partial_dot_prod_52[30]}},short_code_partial_dot_prod_52}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_52)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_53 (
    .B({{9{short_code_partial_dot_prod_53[30]}},short_code_partial_dot_prod_53}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_53)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_54 (
    .B({{9{short_code_partial_dot_prod_54[30]}},short_code_partial_dot_prod_54}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_54)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_55 (
    .B({{9{short_code_partial_dot_prod_55[30]}},short_code_partial_dot_prod_55}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_55)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_56 (
    .B({{9{short_code_partial_dot_prod_56[30]}},short_code_partial_dot_prod_56}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_56)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_57 (
    .B({{9{short_code_partial_dot_prod_57[30]}},short_code_partial_dot_prod_57}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_57)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_58 (
    .B({{9{short_code_partial_dot_prod_58[30]}},short_code_partial_dot_prod_58}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_58)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_59 (
    .B({{9{short_code_partial_dot_prod_59[30]}},short_code_partial_dot_prod_59}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_59)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_60 (
    .B({{9{short_code_partial_dot_prod_60[30]}},short_code_partial_dot_prod_60}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_60)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_61 (
    .B({{9{short_code_partial_dot_prod_61[30]}},short_code_partial_dot_prod_61}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_61)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_62 (
    .B({{9{short_code_partial_dot_prod_62[30]}},short_code_partial_dot_prod_62}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_62)            // output wire [39 : 0] Q
    );
Accum_40b inst_Accum_40b_63 (
    .B({{9{short_code_partial_dot_prod_63[30]}},short_code_partial_dot_prod_63}),            // input wire [39 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(short_vld_dly_8),          // input wire CE	
    .BYPASS(short_sof_dly_8),  // input wire BYPASS
    .Q(short_code_dot_prod_63)            // output wire [39 : 0] Q
    );
	
	// Latency = 1
Accum_48b inst_Accum_48b_0 (
    .B({{10{long_code_partial_dot_prod_0[37]}},long_code_partial_dot_prod_0}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[0]),          // input wire CE	
    .BYPASS(long_sof_dly_20[0]),  // input wire BYPASS
    .Q(long_code_dot_prod_0)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_1 (
    .B({{10{long_code_partial_dot_prod_1[37]}},long_code_partial_dot_prod_1}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[1]),          // input wire CE	
    .BYPASS(long_sof_dly_20[1]),  // input wire BYPASS
    .Q(long_code_dot_prod_1)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_2 (
    .B({{10{long_code_partial_dot_prod_2[37]}},long_code_partial_dot_prod_2}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[2]),          // input wire CE	
    .BYPASS(long_sof_dly_20[2]),  // input wire BYPASS
    .Q(long_code_dot_prod_2)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_3 (
    .B({{10{long_code_partial_dot_prod_3[37]}},long_code_partial_dot_prod_3}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[3]),          // input wire CE	
    .BYPASS(long_sof_dly_20[3]),  // input wire BYPASS
    .Q(long_code_dot_prod_3)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_4 (
    .B({{10{long_code_partial_dot_prod_4[37]}},long_code_partial_dot_prod_4}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[4]),          // input wire CE	
    .BYPASS(long_sof_dly_20[4]),  // input wire BYPASS
    .Q(long_code_dot_prod_4)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_5 (
    .B({{10{long_code_partial_dot_prod_5[37]}},long_code_partial_dot_prod_5}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[5]),          // input wire CE	
    .BYPASS(long_sof_dly_20[5]),  // input wire BYPASS
    .Q(long_code_dot_prod_5)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_6 (
    .B({{10{long_code_partial_dot_prod_6[37]}},long_code_partial_dot_prod_6}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[6]),          // input wire CE	
    .BYPASS(long_sof_dly_20[6]),  // input wire BYPASS
    .Q(long_code_dot_prod_6)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_7 (
    .B({{10{long_code_partial_dot_prod_7[37]}},long_code_partial_dot_prod_7}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[7]),          // input wire CE	
    .BYPASS(long_sof_dly_20[7]),  // input wire BYPASS
    .Q(long_code_dot_prod_7)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_8 (
    .B({{10{long_code_partial_dot_prod_8[37]}},long_code_partial_dot_prod_8}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[8]),          // input wire CE	
    .BYPASS(long_sof_dly_20[8]),  // input wire BYPASS
    .Q(long_code_dot_prod_8)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_9 (
    .B({{10{long_code_partial_dot_prod_9[37]}},long_code_partial_dot_prod_9}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[9]),          // input wire CE	
    .BYPASS(long_sof_dly_20[9]),  // input wire BYPASS
    .Q(long_code_dot_prod_9)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_10 (
    .B({{10{long_code_partial_dot_prod_10[37]}},long_code_partial_dot_prod_10}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[10]),          // input wire CE	
    .BYPASS(long_sof_dly_20[10]),  // input wire BYPASS
    .Q(long_code_dot_prod_10)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_11 (
    .B({{10{long_code_partial_dot_prod_11[37]}},long_code_partial_dot_prod_11}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[11]),          // input wire CE	
    .BYPASS(long_sof_dly_20[11]),  // input wire BYPASS
    .Q(long_code_dot_prod_11)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_12 (
    .B({{10{long_code_partial_dot_prod_12[37]}},long_code_partial_dot_prod_12}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[12]),          // input wire CE	
    .BYPASS(long_sof_dly_20[12]),  // input wire BYPASS
    .Q(long_code_dot_prod_12)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_13 (
    .B({{10{long_code_partial_dot_prod_13[37]}},long_code_partial_dot_prod_13}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[13]),          // input wire CE	
    .BYPASS(long_sof_dly_20[13]),  // input wire BYPASS
    .Q(long_code_dot_prod_13)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_14 (
    .B({{10{long_code_partial_dot_prod_14[37]}},long_code_partial_dot_prod_14}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[14]),          // input wire CE	
    .BYPASS(long_sof_dly_20[14]),  // input wire BYPASS
    .Q(long_code_dot_prod_14)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_15 (
    .B({{10{long_code_partial_dot_prod_15[37]}},long_code_partial_dot_prod_15}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[15]),          // input wire CE	
    .BYPASS(long_sof_dly_20[15]),  // input wire BYPASS
    .Q(long_code_dot_prod_15)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_16 (
    .B({{10{long_code_partial_dot_prod_16[37]}},long_code_partial_dot_prod_16}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[16]),          // input wire CE	
    .BYPASS(long_sof_dly_20[16]),  // input wire BYPASS
    .Q(long_code_dot_prod_16)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_17 (
    .B({{10{long_code_partial_dot_prod_17[37]}},long_code_partial_dot_prod_17}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[17]),          // input wire CE	
    .BYPASS(long_sof_dly_20[17]),  // input wire BYPASS
    .Q(long_code_dot_prod_17)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_18 (
    .B({{10{long_code_partial_dot_prod_18[37]}},long_code_partial_dot_prod_18}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[18]),          // input wire CE	
    .BYPASS(long_sof_dly_20[18]),  // input wire BYPASS
    .Q(long_code_dot_prod_18)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_19 (
    .B({{10{long_code_partial_dot_prod_19[37]}},long_code_partial_dot_prod_19}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[19]),          // input wire CE	
    .BYPASS(long_sof_dly_20[19]),  // input wire BYPASS
    .Q(long_code_dot_prod_19)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_20 (
    .B({{10{long_code_partial_dot_prod_20[37]}},long_code_partial_dot_prod_20}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[20]),          // input wire CE	
    .BYPASS(long_sof_dly_20[20]),  // input wire BYPASS
    .Q(long_code_dot_prod_20)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_21 (
    .B({{10{long_code_partial_dot_prod_21[37]}},long_code_partial_dot_prod_21}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[21]),          // input wire CE	
    .BYPASS(long_sof_dly_20[21]),  // input wire BYPASS
    .Q(long_code_dot_prod_21)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_22 (
    .B({{10{long_code_partial_dot_prod_22[37]}},long_code_partial_dot_prod_22}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[22]),          // input wire CE	
    .BYPASS(long_sof_dly_20[22]),  // input wire BYPASS
    .Q(long_code_dot_prod_22)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_23 (
    .B({{10{long_code_partial_dot_prod_23[37]}},long_code_partial_dot_prod_23}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[23]),          // input wire CE	
    .BYPASS(long_sof_dly_20[23]),  // input wire BYPASS
    .Q(long_code_dot_prod_23)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_24 (
    .B({{10{long_code_partial_dot_prod_24[37]}},long_code_partial_dot_prod_24}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[24]),          // input wire CE	
    .BYPASS(long_sof_dly_20[24]),  // input wire BYPASS
    .Q(long_code_dot_prod_24)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_25 (
    .B({{10{long_code_partial_dot_prod_25[37]}},long_code_partial_dot_prod_25}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[25]),          // input wire CE	
    .BYPASS(long_sof_dly_20[25]),  // input wire BYPASS
    .Q(long_code_dot_prod_25)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_26 (
    .B({{10{long_code_partial_dot_prod_26[37]}},long_code_partial_dot_prod_26}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[26]),          // input wire CE	
    .BYPASS(long_sof_dly_20[26]),  // input wire BYPASS
    .Q(long_code_dot_prod_26)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_27 (
    .B({{10{long_code_partial_dot_prod_27[37]}},long_code_partial_dot_prod_27}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[27]),          // input wire CE	
    .BYPASS(long_sof_dly_20[27]),  // input wire BYPASS
    .Q(long_code_dot_prod_27)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_28 (
    .B({{10{long_code_partial_dot_prod_28[37]}},long_code_partial_dot_prod_28}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[28]),          // input wire CE	
    .BYPASS(long_sof_dly_20[28]),  // input wire BYPASS
    .Q(long_code_dot_prod_28)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_29 (
    .B({{10{long_code_partial_dot_prod_29[37]}},long_code_partial_dot_prod_29}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[29]),          // input wire CE	
    .BYPASS(long_sof_dly_20[29]),  // input wire BYPASS
    .Q(long_code_dot_prod_29)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_30 (
    .B({{10{long_code_partial_dot_prod_30[37]}},long_code_partial_dot_prod_30}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[30]),          // input wire CE	
    .BYPASS(long_sof_dly_20[30]),  // input wire BYPASS
    .Q(long_code_dot_prod_30)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_31 (
    .B({{10{long_code_partial_dot_prod_31[37]}},long_code_partial_dot_prod_31}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[31]),          // input wire CE	
    .BYPASS(long_sof_dly_20[31]),  // input wire BYPASS
    .Q(long_code_dot_prod_31)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_32 (
    .B({{10{long_code_partial_dot_prod_32[37]}},long_code_partial_dot_prod_32}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[32]),          // input wire CE	
    .BYPASS(long_sof_dly_20[32]),  // input wire BYPASS
    .Q(long_code_dot_prod_32)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_33 (
    .B({{10{long_code_partial_dot_prod_33[37]}},long_code_partial_dot_prod_33}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[33]),          // input wire CE	
    .BYPASS(long_sof_dly_20[33]),  // input wire BYPASS
    .Q(long_code_dot_prod_33)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_34 (
    .B({{10{long_code_partial_dot_prod_34[37]}},long_code_partial_dot_prod_34}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[34]),          // input wire CE	
    .BYPASS(long_sof_dly_20[34]),  // input wire BYPASS
    .Q(long_code_dot_prod_34)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_35 (
    .B({{10{long_code_partial_dot_prod_35[37]}},long_code_partial_dot_prod_35}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[35]),          // input wire CE	
    .BYPASS(long_sof_dly_20[35]),  // input wire BYPASS
    .Q(long_code_dot_prod_35)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_36 (
    .B({{10{long_code_partial_dot_prod_36[37]}},long_code_partial_dot_prod_36}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[36]),          // input wire CE	
    .BYPASS(long_sof_dly_20[36]),  // input wire BYPASS
    .Q(long_code_dot_prod_36)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_37 (
    .B({{10{long_code_partial_dot_prod_37[37]}},long_code_partial_dot_prod_37}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[37]),          // input wire CE	
    .BYPASS(long_sof_dly_20[37]),  // input wire BYPASS
    .Q(long_code_dot_prod_37)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_38 (
    .B({{10{long_code_partial_dot_prod_38[37]}},long_code_partial_dot_prod_38}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[38]),          // input wire CE	
    .BYPASS(long_sof_dly_20[38]),  // input wire BYPASS
    .Q(long_code_dot_prod_38)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_39 (
    .B({{10{long_code_partial_dot_prod_39[37]}},long_code_partial_dot_prod_39}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[39]),          // input wire CE	
    .BYPASS(long_sof_dly_20[39]),  // input wire BYPASS
    .Q(long_code_dot_prod_39)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_40 (
    .B({{10{long_code_partial_dot_prod_40[37]}},long_code_partial_dot_prod_40}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[40]),          // input wire CE	
    .BYPASS(long_sof_dly_20[40]),  // input wire BYPASS
    .Q(long_code_dot_prod_40)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_41 (
    .B({{10{long_code_partial_dot_prod_41[37]}},long_code_partial_dot_prod_41}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[41]),          // input wire CE	
    .BYPASS(long_sof_dly_20[41]),  // input wire BYPASS
    .Q(long_code_dot_prod_41)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_42 (
    .B({{10{long_code_partial_dot_prod_42[37]}},long_code_partial_dot_prod_42}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[42]),          // input wire CE	
    .BYPASS(long_sof_dly_20[42]),  // input wire BYPASS
    .Q(long_code_dot_prod_42)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_43 (
    .B({{10{long_code_partial_dot_prod_43[37]}},long_code_partial_dot_prod_43}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[43]),          // input wire CE	
    .BYPASS(long_sof_dly_20[43]),  // input wire BYPASS
    .Q(long_code_dot_prod_43)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_44 (
    .B({{10{long_code_partial_dot_prod_44[37]}},long_code_partial_dot_prod_44}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[44]),          // input wire CE	
    .BYPASS(long_sof_dly_20[44]),  // input wire BYPASS
    .Q(long_code_dot_prod_44)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_45 (
    .B({{10{long_code_partial_dot_prod_45[37]}},long_code_partial_dot_prod_45}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[45]),          // input wire CE	
    .BYPASS(long_sof_dly_20[45]),  // input wire BYPASS
    .Q(long_code_dot_prod_45)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_46 (
    .B({{10{long_code_partial_dot_prod_46[37]}},long_code_partial_dot_prod_46}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[46]),          // input wire CE	
    .BYPASS(long_sof_dly_20[46]),  // input wire BYPASS
    .Q(long_code_dot_prod_46)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_47 (
    .B({{10{long_code_partial_dot_prod_47[37]}},long_code_partial_dot_prod_47}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[47]),          // input wire CE	
    .BYPASS(long_sof_dly_20[47]),  // input wire BYPASS
    .Q(long_code_dot_prod_47)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_48 (
    .B({{10{long_code_partial_dot_prod_48[37]}},long_code_partial_dot_prod_48}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[48]),          // input wire CE	
    .BYPASS(long_sof_dly_20[48]),  // input wire BYPASS
    .Q(long_code_dot_prod_48)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_49 (
    .B({{10{long_code_partial_dot_prod_49[37]}},long_code_partial_dot_prod_49}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[49]),          // input wire CE	
    .BYPASS(long_sof_dly_20[49]),  // input wire BYPASS
    .Q(long_code_dot_prod_49)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_50 (
    .B({{10{long_code_partial_dot_prod_50[37]}},long_code_partial_dot_prod_50}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[50]),          // input wire CE	
    .BYPASS(long_sof_dly_20[50]),  // input wire BYPASS
    .Q(long_code_dot_prod_50)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_51 (
    .B({{10{long_code_partial_dot_prod_51[37]}},long_code_partial_dot_prod_51}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[51]),          // input wire CE	
    .BYPASS(long_sof_dly_20[51]),  // input wire BYPASS
    .Q(long_code_dot_prod_51)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_52 (
    .B({{10{long_code_partial_dot_prod_52[37]}},long_code_partial_dot_prod_52}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[52]),          // input wire CE	
    .BYPASS(long_sof_dly_20[52]),  // input wire BYPASS
    .Q(long_code_dot_prod_52)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_53 (
    .B({{10{long_code_partial_dot_prod_53[37]}},long_code_partial_dot_prod_53}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[53]),          // input wire CE	
    .BYPASS(long_sof_dly_20[53]),  // input wire BYPASS
    .Q(long_code_dot_prod_53)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_54 (
    .B({{10{long_code_partial_dot_prod_54[37]}},long_code_partial_dot_prod_54}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[54]),          // input wire CE	
    .BYPASS(long_sof_dly_20[54]),  // input wire BYPASS
    .Q(long_code_dot_prod_54)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_55 (
    .B({{10{long_code_partial_dot_prod_55[37]}},long_code_partial_dot_prod_55}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[55]),          // input wire CE	
    .BYPASS(long_sof_dly_20[55]),  // input wire BYPASS
    .Q(long_code_dot_prod_55)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_56 (
    .B({{10{long_code_partial_dot_prod_56[37]}},long_code_partial_dot_prod_56}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[56]),          // input wire CE	
    .BYPASS(long_sof_dly_20[56]),  // input wire BYPASS
    .Q(long_code_dot_prod_56)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_57 (
    .B({{10{long_code_partial_dot_prod_57[37]}},long_code_partial_dot_prod_57}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[57]),          // input wire CE	
    .BYPASS(long_sof_dly_20[57]),  // input wire BYPASS
    .Q(long_code_dot_prod_57)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_58 (
    .B({{10{long_code_partial_dot_prod_58[37]}},long_code_partial_dot_prod_58}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[58]),          // input wire CE	
    .BYPASS(long_sof_dly_20[58]),  // input wire BYPASS
    .Q(long_code_dot_prod_58)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_59 (
    .B({{10{long_code_partial_dot_prod_59[37]}},long_code_partial_dot_prod_59}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[59]),          // input wire CE	
    .BYPASS(long_sof_dly_20[59]),  // input wire BYPASS
    .Q(long_code_dot_prod_59)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_60 (
    .B({{10{long_code_partial_dot_prod_60[37]}},long_code_partial_dot_prod_60}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[60]),          // input wire CE	
    .BYPASS(long_sof_dly_20[60]),  // input wire BYPASS
    .Q(long_code_dot_prod_60)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_61 (
    .B({{10{long_code_partial_dot_prod_61[37]}},long_code_partial_dot_prod_61}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[61]),          // input wire CE	
    .BYPASS(long_sof_dly_20[61]),  // input wire BYPASS
    .Q(long_code_dot_prod_61)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_62 (
    .B({{10{long_code_partial_dot_prod_62[37]}},long_code_partial_dot_prod_62}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[62]),          // input wire CE	
    .BYPASS(long_sof_dly_20[62]),  // input wire BYPASS
    .Q(long_code_dot_prod_62)            // output wire [47 : 0] Q
    );
Accum_48b inst_Accum_48b_63 (
    .B({{10{long_code_partial_dot_prod_63[37]}},long_code_partial_dot_prod_63}),            // input wire [47 : 0] B
    .CLK(clk_i),        // input wire CLK
    .CE(long_vld_dly_20[63]),          // input wire CE	
    .BYPASS(long_sof_dly_20[63]),  // input wire BYPASS
    .Q(long_code_dot_prod_63)            // output wire [47 : 0] Q
    );
	
	// Latency = 8
Fixed_to_float_40b inst_float_short_code_dot_prod_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_0),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_0)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_1),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_1)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_2),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_2)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_3),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_3)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_4),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_4)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_5),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_5)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_6),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_6)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_7),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_7)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_8),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_8)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_9),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_9)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_10),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_10)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_11),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_11)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_12),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_12)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_13),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_13)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_14),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_14)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_15),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_15)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_16),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_16)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_17),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_17)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_18),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_18)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_19),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_19)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_20),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_20)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_21),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_21)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_22),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_22)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_23),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_23)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_24),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_24)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_25),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_25)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_26),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_26)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_27),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_27)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_28),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_28)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_29),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_29)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_30),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_30)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_31),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_31)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_32),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_32)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_33),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_33)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_34),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_34)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_35),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_35)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_36),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_36)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_37),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_37)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_38),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_38)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_39),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_39)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_40),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_40)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_41),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_41)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_42),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_42)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_43),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_43)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_44),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_44)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_45),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_45)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_46),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_46)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_47),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_47)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_48),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_48)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_49),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_49)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_50),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_50)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_51),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_51)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_52),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_52)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_53),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_53)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_54),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_54)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_55),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_55)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_56),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_56)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_57),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_57)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_58),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_58)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_59),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_59)    // output wire [31 : 0] m_axis_result_tdata
    );	
Fixed_to_float_40b inst_float_short_code_dot_prod_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_60),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_60)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_61),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_61)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_62),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_62)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_40b inst_float_short_code_dot_prod_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(short_code_dot_prod_63),              // input wire [39 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_short_code_dot_prod_63)    // output wire [31 : 0] m_axis_result_tdata
    );

    // Latency = 1
floating_point_mul_256 inst_float_short_code_dot_prod_0_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_0),
	.dout_o(float_short_code_dot_prod_0_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_1_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_1),
	.dout_o(float_short_code_dot_prod_1_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_2_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_2),
	.dout_o(float_short_code_dot_prod_2_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_3_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_3),
	.dout_o(float_short_code_dot_prod_3_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_4_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_4),
	.dout_o(float_short_code_dot_prod_4_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_5_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_5),
	.dout_o(float_short_code_dot_prod_5_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_6_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_6),
	.dout_o(float_short_code_dot_prod_6_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_7_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_7),
	.dout_o(float_short_code_dot_prod_7_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_8_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_8),
	.dout_o(float_short_code_dot_prod_8_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_9_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_9),
	.dout_o(float_short_code_dot_prod_9_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_10_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_10),
	.dout_o(float_short_code_dot_prod_10_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_11_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_11),
	.dout_o(float_short_code_dot_prod_11_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_12_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_12),
	.dout_o(float_short_code_dot_prod_12_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_13_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_13),
	.dout_o(float_short_code_dot_prod_13_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_14_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_14),
	.dout_o(float_short_code_dot_prod_14_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_15_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_15),
	.dout_o(float_short_code_dot_prod_15_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_16_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_16),
	.dout_o(float_short_code_dot_prod_16_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_17_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_17),
	.dout_o(float_short_code_dot_prod_17_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_18_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_18),
	.dout_o(float_short_code_dot_prod_18_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_19_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_19),
	.dout_o(float_short_code_dot_prod_19_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_20_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_20),
	.dout_o(float_short_code_dot_prod_20_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_21_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_21),
	.dout_o(float_short_code_dot_prod_21_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_22_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_22),
	.dout_o(float_short_code_dot_prod_22_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_23_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_23),
	.dout_o(float_short_code_dot_prod_23_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_24_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_24),
	.dout_o(float_short_code_dot_prod_24_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_25_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_25),
	.dout_o(float_short_code_dot_prod_25_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_26_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_26),
	.dout_o(float_short_code_dot_prod_26_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_27_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_27),
	.dout_o(float_short_code_dot_prod_27_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_28_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_28),
	.dout_o(float_short_code_dot_prod_28_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_29_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_29),
	.dout_o(float_short_code_dot_prod_29_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_30_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_30),
	.dout_o(float_short_code_dot_prod_30_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_31_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_31),
	.dout_o(float_short_code_dot_prod_31_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_32_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_32),
	.dout_o(float_short_code_dot_prod_32_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_33_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_33),
	.dout_o(float_short_code_dot_prod_33_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_34_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_34),
	.dout_o(float_short_code_dot_prod_34_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_35_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_35),
	.dout_o(float_short_code_dot_prod_35_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_36_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_36),
	.dout_o(float_short_code_dot_prod_36_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_37_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_37),
	.dout_o(float_short_code_dot_prod_37_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_38_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_38),
	.dout_o(float_short_code_dot_prod_38_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_39_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_39),
	.dout_o(float_short_code_dot_prod_39_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_40_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_40),
	.dout_o(float_short_code_dot_prod_40_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_41_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_41),
	.dout_o(float_short_code_dot_prod_41_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_42_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_42),
	.dout_o(float_short_code_dot_prod_42_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_43_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_43),
	.dout_o(float_short_code_dot_prod_43_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_44_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_44),
	.dout_o(float_short_code_dot_prod_44_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_45_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_45),
	.dout_o(float_short_code_dot_prod_45_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_46_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_46),
	.dout_o(float_short_code_dot_prod_46_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_47_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_47),
	.dout_o(float_short_code_dot_prod_47_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_48_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_48),
	.dout_o(float_short_code_dot_prod_48_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_49_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_49),
	.dout_o(float_short_code_dot_prod_49_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_50_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_50),
	.dout_o(float_short_code_dot_prod_50_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_51_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_51),
	.dout_o(float_short_code_dot_prod_51_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_52_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_52),
	.dout_o(float_short_code_dot_prod_52_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_53_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_53),
	.dout_o(float_short_code_dot_prod_53_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_54_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_54),
	.dout_o(float_short_code_dot_prod_54_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_55_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_55),
	.dout_o(float_short_code_dot_prod_55_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_56_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_56),
	.dout_o(float_short_code_dot_prod_56_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_57_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_57),
	.dout_o(float_short_code_dot_prod_57_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_58_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_58),
	.dout_o(float_short_code_dot_prod_58_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_59_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_59),
	.dout_o(float_short_code_dot_prod_59_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_60_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_60),
	.dout_o(float_short_code_dot_prod_60_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_61_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_61),
	.dout_o(float_short_code_dot_prod_61_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_62_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_62),
	.dout_o(float_short_code_dot_prod_62_mul_256)
    );
floating_point_mul_256 inst_float_short_code_dot_prod_63_mul_256 (
    .clk_i(clk_i),
	.rst_i(1'b0),
	.din_i(float_short_code_dot_prod_63),
	.dout_o(float_short_code_dot_prod_63_mul_256)
    );

	// Latency = 8		
Fixed_to_float_48b inst_float_long_code_dot_prod_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_0),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_0)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_1),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_1)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_2),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_2)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_3),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_3)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_4),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_4)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_5),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_5)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_6),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_6)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_7),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_7)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_8),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_8)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_9),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_9)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_10),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_10)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_11),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_11)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_12),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_12)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_13),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_13)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_14),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_14)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_15),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_15)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_16),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_16)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_17),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_17)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_18),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_18)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_19),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_19)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_20),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_20)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_21),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_21)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_22),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_22)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_23),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_23)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_24),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_24)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_25),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_25)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_26),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_26)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_27),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_27)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_28),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_28)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_29),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_29)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_30),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_30)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_31),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_31)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_32),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_32)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_33),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_33)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_34),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_34)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_35),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_35)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_36),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_36)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_37),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_37)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_38),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_38)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_39),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_39)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_40),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_40)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_41),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_41)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_42),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_42)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_43),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_43)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_44),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_44)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_45),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_45)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_46),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_46)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_47),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_47)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_48),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_48)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_49),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_49)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_50),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_50)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_51),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_51)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_52),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_52)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_53),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_53)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_54),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_54)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_55),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_55)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_56),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_56)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_57),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_57)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_58),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_58)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_59),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_59)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_60),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_60)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_61),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_61)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_62),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_62)    // output wire [31 : 0] m_axis_result_tdata
    );
Fixed_to_float_48b inst_float_long_code_dot_prod_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(long_code_dot_prod_63),              // input wire [47 : 0] s_axis_a_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(float_long_code_dot_prod_63)    // output wire [31 : 0] m_axis_result_tdata
    );

cnt_10b inst_vec_base_ID (
    .CLK(clk_i),    // input wire CLK
    .CE(vec_base_ID_ce_i),      // input wire CE
    .SCLR(vec_base_ID_clr_i),  // input wire SCLR
    .Q(vec_base_ID)        // output wire [9 : 0] Q
    );

DLY_1_10b inst_vec_base_ID_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(vec_base_ID),
	.out_o(vec_base_ID_dly_1)
    );

FIFO_D1k_B32 inst_buffered_vec_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_ID),
    .FIFO_READ_0_rd_en(buffered_vec_ID_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({cluster_ID_i[15:0],vec_base_ID_dly_1,cluster_ID_i[22:16]}),
    .FIFO_WRITE_0_wr_en(buffered_vec_ID_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);

    assign buffered_vec_ID_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[0] & long_eof_dly_28[0])) | approx_dist_rd_en_i;
	assign buffered_vec_ID_wr_en = short_vld_i & short_eof_i;

    assign buffered_vec_0_ID = {buffered_vec_ID[31:6],6'b00_0000};
    assign buffered_vec_1_ID = {buffered_vec_ID[31:6],6'b00_0001};
    assign buffered_vec_2_ID = {buffered_vec_ID[31:6],6'b00_0010};
    assign buffered_vec_3_ID = {buffered_vec_ID[31:6],6'b00_0011};    
	assign buffered_vec_4_ID = {buffered_vec_ID[31:6],6'b00_0100};
    assign buffered_vec_5_ID = {buffered_vec_ID[31:6],6'b00_0101};
    assign buffered_vec_6_ID = {buffered_vec_ID[31:6],6'b00_0110};
    assign buffered_vec_7_ID = {buffered_vec_ID[31:6],6'b00_0111};
    assign buffered_vec_8_ID = {buffered_vec_ID[31:6],6'b00_1000};
    assign buffered_vec_9_ID = {buffered_vec_ID[31:6],6'b00_1001};	
    assign buffered_vec_10_ID = {buffered_vec_ID[31:6],6'b00_1010};
    assign buffered_vec_11_ID = {buffered_vec_ID[31:6],6'b00_1011};
    assign buffered_vec_12_ID = {buffered_vec_ID[31:6],6'b00_1100};
    assign buffered_vec_13_ID = {buffered_vec_ID[31:6],6'b00_1101};    
	assign buffered_vec_14_ID = {buffered_vec_ID[31:6],6'b00_1110};
    assign buffered_vec_15_ID = {buffered_vec_ID[31:6],6'b00_1111};
    assign buffered_vec_16_ID = {buffered_vec_ID[31:6],6'b01_0000};
    assign buffered_vec_17_ID = {buffered_vec_ID[31:6],6'b01_0001};
    assign buffered_vec_18_ID = {buffered_vec_ID[31:6],6'b01_0010};
    assign buffered_vec_19_ID = {buffered_vec_ID[31:6],6'b01_0011};	
    assign buffered_vec_20_ID = {buffered_vec_ID[31:6],6'b01_0100};
    assign buffered_vec_21_ID = {buffered_vec_ID[31:6],6'b01_0101};
    assign buffered_vec_22_ID = {buffered_vec_ID[31:6],6'b01_0110};
    assign buffered_vec_23_ID = {buffered_vec_ID[31:6],6'b01_0111};    
	assign buffered_vec_24_ID = {buffered_vec_ID[31:6],6'b01_1000};
    assign buffered_vec_25_ID = {buffered_vec_ID[31:6],6'b01_1001};
    assign buffered_vec_26_ID = {buffered_vec_ID[31:6],6'b01_1010};
    assign buffered_vec_27_ID = {buffered_vec_ID[31:6],6'b01_1011};
    assign buffered_vec_28_ID = {buffered_vec_ID[31:6],6'b01_1100};
    assign buffered_vec_29_ID = {buffered_vec_ID[31:6],6'b01_1101};	
    assign buffered_vec_30_ID = {buffered_vec_ID[31:6],6'b01_1110};
    assign buffered_vec_31_ID = {buffered_vec_ID[31:6],6'b01_1111};
    assign buffered_vec_32_ID = {buffered_vec_ID[31:6],6'b10_0000};
    assign buffered_vec_33_ID = {buffered_vec_ID[31:6],6'b10_0001};    
	assign buffered_vec_34_ID = {buffered_vec_ID[31:6],6'b10_0010};
    assign buffered_vec_35_ID = {buffered_vec_ID[31:6],6'b10_0011};
    assign buffered_vec_36_ID = {buffered_vec_ID[31:6],6'b10_0100};
    assign buffered_vec_37_ID = {buffered_vec_ID[31:6],6'b10_0101};
    assign buffered_vec_38_ID = {buffered_vec_ID[31:6],6'b10_0110};
    assign buffered_vec_39_ID = {buffered_vec_ID[31:6],6'b10_0111};	
    assign buffered_vec_40_ID = {buffered_vec_ID[31:6],6'b10_1000};
    assign buffered_vec_41_ID = {buffered_vec_ID[31:6],6'b10_1001};
    assign buffered_vec_42_ID = {buffered_vec_ID[31:6],6'b10_1010};
    assign buffered_vec_43_ID = {buffered_vec_ID[31:6],6'b10_1011};    
	assign buffered_vec_44_ID = {buffered_vec_ID[31:6],6'b10_1100};
    assign buffered_vec_45_ID = {buffered_vec_ID[31:6],6'b10_1101};
    assign buffered_vec_46_ID = {buffered_vec_ID[31:6],6'b10_1110};
    assign buffered_vec_47_ID = {buffered_vec_ID[31:6],6'b10_1111};
    assign buffered_vec_48_ID = {buffered_vec_ID[31:6],6'b11_0000};
    assign buffered_vec_49_ID = {buffered_vec_ID[31:6],6'b11_0001};	
    assign buffered_vec_50_ID = {buffered_vec_ID[31:6],6'b11_0010};
    assign buffered_vec_51_ID = {buffered_vec_ID[31:6],6'b11_0011};
    assign buffered_vec_52_ID = {buffered_vec_ID[31:6],6'b11_0100};
    assign buffered_vec_53_ID = {buffered_vec_ID[31:6],6'b11_0101};    
	assign buffered_vec_54_ID = {buffered_vec_ID[31:6],6'b11_0110};
    assign buffered_vec_55_ID = {buffered_vec_ID[31:6],6'b11_0111};
    assign buffered_vec_56_ID = {buffered_vec_ID[31:6],6'b11_1000};
    assign buffered_vec_57_ID = {buffered_vec_ID[31:6],6'b11_1001};
    assign buffered_vec_58_ID = {buffered_vec_ID[31:6],6'b11_1010};
    assign buffered_vec_59_ID = {buffered_vec_ID[31:6],6'b11_1011};	
    assign buffered_vec_60_ID = {buffered_vec_ID[31:6],6'b11_1100};
    assign buffered_vec_61_ID = {buffered_vec_ID[31:6],6'b11_1101};
    assign buffered_vec_62_ID = {buffered_vec_ID[31:6],6'b11_1110};
    assign buffered_vec_63_ID = {buffered_vec_ID[31:6],6'b11_1111}; 

FIFO_D1k_B64 inst_buffered_vec_0_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_0_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_0_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_0_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_0_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_0_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_0_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_0_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_0_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_0_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_1_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_1_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_1_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_1_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_1_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_1_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_1_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_1_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_1_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_1_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_2_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_2_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_2_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_2_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_2_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_2_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_2_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_2_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_2_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_2_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_3_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_3_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_3_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_3_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_3_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_3_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_3_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_3_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_3_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_3_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_4_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_4_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_4_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_4_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_4_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_4_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_4_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_4_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_4_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_4_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_5_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_5_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_5_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_5_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_5_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_5_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_5_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_5_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_5_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_5_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_6_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_6_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_6_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_6_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_6_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_6_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_6_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_6_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_6_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_6_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_7_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_7_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_7_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_7_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_7_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_7_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_7_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_7_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_7_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_7_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_8_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_8_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_8_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_8_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_8_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_8_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_8_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_8_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_8_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_8_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_9_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_9_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_9_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_9_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_9_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_9_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_9_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_9_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_9_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_9_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_10_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_10_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_10_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_10_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_10_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_10_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_10_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_10_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_10_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_10_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_11_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_11_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_11_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_11_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_11_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_11_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_11_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_11_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_11_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_11_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_12_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_12_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_12_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_12_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_12_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_12_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_12_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_12_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_12_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_12_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_13_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_13_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_13_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_13_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_13_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_13_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_13_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_13_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_13_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_13_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_14_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_14_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_14_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_14_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_14_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_14_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_14_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_14_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_14_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_14_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_15_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_15_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_15_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_15_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_15_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_15_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_15_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_15_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_15_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_15_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_16_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_16_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_16_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_16_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_16_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_16_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_16_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_16_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_16_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_16_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_17_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_17_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_17_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_17_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_17_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_17_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_17_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_17_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_17_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_17_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_18_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_18_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_18_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_18_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_18_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_18_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_18_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_18_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_18_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_18_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_19_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_19_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_19_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_19_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_19_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_19_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_19_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_19_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_19_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_19_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_20_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_20_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_20_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_20_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_20_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_20_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_20_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_20_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_20_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_20_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_21_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_21_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_21_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_21_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_21_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_21_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_21_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_21_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_21_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_21_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_22_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_22_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_22_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_22_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_22_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_22_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_22_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_22_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_22_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_22_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_23_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_23_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_23_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_23_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_23_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_23_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_23_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_23_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_23_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_23_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_24_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_24_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_23_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_24_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_24_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_24_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_24_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_24_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_24_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_24_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_25_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_25_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_25_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_25_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_25_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_25_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_25_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_25_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_25_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_25_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_26_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_26_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_26_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_26_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_26_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_26_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_26_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_26_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_26_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_26_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_27_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_27_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_27_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_27_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_27_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_27_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_27_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_27_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_27_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_27_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_28_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_28_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_28_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_28_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_28_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_28_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_28_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_28_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_28_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_28_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_29_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_29_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_29_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_29_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_29_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_29_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_29_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_29_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_29_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_29_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_30_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_30_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_30_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_30_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_30_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_30_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_30_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_30_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_30_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_30_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_31_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_31_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_31_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_31_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_31_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_31_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_31_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_31_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_31_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_31_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_32_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_32_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_32_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_32_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_32_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_32_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_32_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_32_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_32_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_32_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_33_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_33_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_33_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_33_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_33_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_33_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_33_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_33_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_33_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_33_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_34_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_34_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_34_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_34_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_34_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_34_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_34_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_34_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_34_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_34_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_35_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_35_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_35_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_35_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_35_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_35_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_35_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_35_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_35_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_35_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_36_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_36_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_36_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_36_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_36_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_36_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_36_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_36_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_36_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_36_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_37_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_37_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_37_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_37_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_37_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_37_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_37_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_37_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_37_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_37_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_38_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_38_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_38_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_38_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_38_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_38_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_38_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_38_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_38_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_38_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_39_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_39_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_39_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_39_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_39_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_39_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_39_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_39_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_39_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_39_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_40_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_40_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_40_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_40_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_40_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_40_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_40_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_40_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_40_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_40_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_41_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_41_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_41_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_41_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_41_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_41_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_41_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_41_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_41_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_41_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_42_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_42_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_42_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_42_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_42_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_42_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_42_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_42_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_42_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_42_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_43_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_43_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_43_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_43_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_43_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_43_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_43_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_43_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_43_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_43_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_44_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_44_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_44_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_44_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_44_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_44_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_44_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_44_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_44_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_44_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_45_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_45_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_45_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_45_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_45_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_45_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_45_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_45_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_45_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_45_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_46_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_46_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_46_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_46_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_46_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_46_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_46_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_46_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_46_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_46_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_47_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_47_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_47_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_47_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_47_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_47_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_47_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_47_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_47_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_47_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_48_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_48_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_48_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_48_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_48_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_48_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_48_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_48_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_48_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_48_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_49_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_49_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_49_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_49_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_49_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_49_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_49_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_49_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_49_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_49_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_50_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_50_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_50_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_50_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_50_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_50_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_50_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_50_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_50_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_50_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_51_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_51_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_51_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_51_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_51_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_51_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_51_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_51_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_51_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_51_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_52_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_52_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_52_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_52_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_52_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_52_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_52_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_52_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_52_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_52_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_53_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_53_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_53_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_53_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_53_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_53_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_53_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_53_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_53_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_53_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);		
FIFO_D1k_B64 inst_buffered_vec_54_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_54_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_54_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_54_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_54_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_54_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_54_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_54_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_54_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_54_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_55_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_55_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_55_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_55_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_55_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_55_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_55_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_55_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_55_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_55_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_56_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_56_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_56_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_56_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_56_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_56_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_56_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_56_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_56_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_56_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_57_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_57_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_57_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_57_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_57_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_57_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_57_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_57_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_57_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_57_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_58_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_58_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_58_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_58_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_58_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_58_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_58_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_58_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_58_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_58_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_59_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_59_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_59_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_59_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_59_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_59_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_59_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_59_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_59_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_59_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_60_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_60_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_60_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_60_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_60_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_60_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_60_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_60_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_60_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_60_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_61_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_61_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_61_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_61_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_61_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_61_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_61_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_61_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_61_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_61_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B64 inst_buffered_vec_62_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_62_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_62_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_62_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_62_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_62_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_62_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_62_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_62_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_62_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_63_factor_b63_to_b0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_63_factor[63:0]),
    .FIFO_READ_0_rd_en(buffered_vec_63_factor_rd_en[0]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_63_factor_i[63:0]),
    .FIFO_WRITE_0_wr_en(buffered_vec_63_factor_wr_en[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B64 inst_buffered_vec_63_factor_b127_to_b64 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_vec_63_factor[127:64]),
    .FIFO_READ_0_rd_en(buffered_vec_63_factor_rd_en[1]),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(vec_63_factor_i[127:64]),
    .FIFO_WRITE_0_wr_en(buffered_vec_63_factor_wr_en[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

    assign buffered_vec_0_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[0] & long_eof_dly_28[0])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_1_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[1] & long_eof_dly_28[1])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_2_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[2] & long_eof_dly_28[2])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_3_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[3] & long_eof_dly_28[3])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_4_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[4] & long_eof_dly_28[4])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_5_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[5] & long_eof_dly_28[5])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_6_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[6] & long_eof_dly_28[6])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_7_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[7] & long_eof_dly_28[7])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_8_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[8] & long_eof_dly_28[8])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_9_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[9] & long_eof_dly_28[9])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_10_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[10] & long_eof_dly_28[10])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_11_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[11] & long_eof_dly_28[11])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_12_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[12] & long_eof_dly_28[12])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_13_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[13] & long_eof_dly_28[13])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_14_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[14] & long_eof_dly_28[14])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_15_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[15] & long_eof_dly_28[15])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_16_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[16] & long_eof_dly_28[16])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_17_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[17] & long_eof_dly_28[17])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_18_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[18] & long_eof_dly_28[18])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_19_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[19] & long_eof_dly_28[19])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_20_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[20] & long_eof_dly_28[20])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_21_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[21] & long_eof_dly_28[21])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_22_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[22] & long_eof_dly_28[22])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_23_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[23] & long_eof_dly_28[23])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_24_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[24] & long_eof_dly_28[24])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_25_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[25] & long_eof_dly_28[25])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_26_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[26] & long_eof_dly_28[26])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_27_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[27] & long_eof_dly_28[27])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_28_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[28] & long_eof_dly_28[28])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_29_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[29] & long_eof_dly_28[29])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_30_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[30] & long_eof_dly_28[30])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_31_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[31] & long_eof_dly_28[31])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_32_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[32] & long_eof_dly_28[32])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_33_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[33] & long_eof_dly_28[33])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_34_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[34] & long_eof_dly_28[34])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_35_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[35] & long_eof_dly_28[35])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_36_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[36] & long_eof_dly_28[36])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_37_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[37] & long_eof_dly_28[37])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_38_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[38] & long_eof_dly_28[38])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_39_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[39] & long_eof_dly_28[39])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_40_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[40] & long_eof_dly_28[40])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_41_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[41] & long_eof_dly_28[41])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_42_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[42] & long_eof_dly_28[42])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_43_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[43] & long_eof_dly_28[43])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_44_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[44] & long_eof_dly_28[44])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_45_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[45] & long_eof_dly_28[45])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_46_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[46] & long_eof_dly_28[46])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_47_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[47] & long_eof_dly_28[47])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_48_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[48] & long_eof_dly_28[48])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_49_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[49] & long_eof_dly_28[49])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_50_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[50] & long_eof_dly_28[50])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_51_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[51] & long_eof_dly_28[51])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_52_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[52] & long_eof_dly_28[52])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_53_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[53] & long_eof_dly_28[53])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};    
	assign buffered_vec_54_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[54] & long_eof_dly_28[54])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_55_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[55] & long_eof_dly_28[55])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_56_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[56] & long_eof_dly_28[56])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_57_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[57] & long_eof_dly_28[57])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_58_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[58] & long_eof_dly_28[58])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_59_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[59] & long_eof_dly_28[59])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};	
    assign buffered_vec_60_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[60] & long_eof_dly_28[60])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_61_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[61] & long_eof_dly_28[61])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_62_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[62] & long_eof_dly_28[62])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))};
    assign buffered_vec_63_factor_rd_en = {((mode_i == 2'b00) & (long_vld_dly_28[63] & long_eof_dly_28[63])) | approx_dist_rd_en_i,((mode_i == 2'b01) & (short_vld_dly_16 & short_eof_dly_16))}; 

    assign buffered_vec_0_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_1_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_2_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_3_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_4_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_5_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_6_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_7_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_8_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_9_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};	
    assign buffered_vec_10_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_11_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_12_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_13_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_14_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_15_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_16_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_17_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_18_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_19_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};	
    assign buffered_vec_20_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_21_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_22_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_23_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_24_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_25_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_26_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_27_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_28_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_29_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};	
    assign buffered_vec_30_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_31_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_32_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_33_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_34_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_35_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_36_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_37_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_38_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_39_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};	
    assign buffered_vec_40_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_41_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_42_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_43_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_44_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_45_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_46_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_47_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_48_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_49_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_50_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_51_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_52_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_53_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};    
	assign buffered_vec_54_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_55_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_56_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_57_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_58_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_59_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};	
    assign buffered_vec_60_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_61_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_62_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)};
    assign buffered_vec_63_factor_wr_en = {factor_vld_i,factor_vld_i & (mode_i == 2'b01)}; 

FIFO_D4k_B32 inst_buffered_short_code_dot_prod_0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_0),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_0_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_0_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_0_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_1 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_1),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_1_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_1_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_1_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_2 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_2),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_2_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_2_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_2_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_3 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_3),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_3_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_3_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_3_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_4 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_4),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_4_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_4_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_4_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_5 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_5),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_5_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_5_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_5_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_6 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_6),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_6_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_6_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_6_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_7 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_7),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_7_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_7_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_7_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_8 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_8),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_8_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_8_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_8_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_9 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_9),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_9_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_9_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_9_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_10 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_10),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_10_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_10_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_10_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_11 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_11),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_11_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_11_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_11_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_12 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_12),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_12_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_12_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_12_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_13 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_13),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_13_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_13_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_13_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_14 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_14),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_14_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_14_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_14_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_15 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_15),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_15_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_15_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_15_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_16 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_16),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_16_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_16_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_16_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_17 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_17),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_17_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_17_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_17_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_18 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_18),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_18_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_18_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_18_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_19 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_19),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_19_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_19_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_19_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_20 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_20),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_20_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_20_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_20_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_21 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_21),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_21_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_21_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_21_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_22 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_22),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_22_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_22_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_22_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_23 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_23),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_23_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_23_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_23_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_24 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_24),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_24_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_24_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_24_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_25 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_25),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_25_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_25_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_25_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_26 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_26),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_26_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_26_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_26_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_27 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_27),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_27_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_27_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_27_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_28 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_28),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_28_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_28_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_28_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_29 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_29),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_29_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_29_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_29_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_30 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_30),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_30_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_30_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_30_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_31 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_31),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_31_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_31_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_31_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_32 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_32),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_32_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_32_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_32_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_33 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_33),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_33_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_33_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_33_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_34 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_34),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_34_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_34_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_34_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_35 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_35),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_35_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_35_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_35_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_36 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_36),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_36_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_36_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_36_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_37 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_37),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_37_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_37_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_37_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_38 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_38),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_38_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_38_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_38_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_39 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_39),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_39_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_39_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_39_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_40 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_40),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_40_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_40_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_40_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_41 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_41),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_41_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_41_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_41_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_42 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_42),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_42_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_42_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_42_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_43 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_43),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_43_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_43_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_43_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_44 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_44),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_44_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_44_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_44_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_45 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_45),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_45_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_45_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_45_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_46 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_46),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_46_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_46_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_46_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_47 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_47),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_47_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_47_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_47_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_48 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_48),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_48_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_48_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_48_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_49 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_49),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_49_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_49_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_49_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_50 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_50),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_50_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_50_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_50_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_51 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_51),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_51_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_51_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_51_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_52 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_52),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_52_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_52_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_52_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_53 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_53),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_53_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_53_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_53_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_54 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_54),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_54_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_54_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_54_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_55 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_55),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_55_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_55_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_55_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_56 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_56),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_56_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_56_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_56_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_57 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_57),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_57_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_57_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_57_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_58 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_58),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_58_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_58_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_58_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_59 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_59),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_59_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_59_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_59_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_60 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_60),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_60_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_60_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_60_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_61 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_61),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_61_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_61_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_61_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_62 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_62),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_62_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_62_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_62_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D4k_B32 inst_buffered_short_code_dot_prod_63 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_short_code_dot_prod_63),
    .FIFO_READ_0_rd_en(float_short_code_dot_prod_63_mul_256_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(float_short_code_dot_prod_63_mul_256),
    .FIFO_WRITE_0_wr_en(float_short_code_dot_prod_63_mul_256_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) float_short_code_dot_prod_mul_256_wr_en_inst (
      .Q(float_short_code_dot_prod_mul_256_wr_en),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_vld_dly_17 & short_eof_dly_17)       // Data input
   );

    assign float_short_code_dot_prod_0_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_1_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_2_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_3_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_4_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_5_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_6_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_7_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_8_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_9_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_10_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_11_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_12_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_13_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_14_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_15_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_16_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_17_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_18_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_19_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_20_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_21_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_22_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_23_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_24_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_25_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_26_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_27_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_28_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_29_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_30_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_31_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_32_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_33_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_34_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_35_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_36_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_37_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_38_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_39_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_40_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_41_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_42_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_43_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_44_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_45_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_46_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_47_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_48_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_49_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_50_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_51_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_52_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_53_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_54_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_55_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_56_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_57_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_58_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_59_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_60_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_61_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_62_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;
    assign float_short_code_dot_prod_63_mul_256_wr_en = float_short_code_dot_prod_mul_256_wr_en;

    assign float_short_code_dot_prod_0_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[0] & long_eof_dly_28[0])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_1_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[1] & long_eof_dly_28[1])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_2_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[2] & long_eof_dly_28[2])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_3_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[3] & long_eof_dly_28[3])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_4_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[4] & long_eof_dly_28[4])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_5_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[5] & long_eof_dly_28[5])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_6_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[6] & long_eof_dly_28[6])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_7_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[7] & long_eof_dly_28[7])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_8_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[8] & long_eof_dly_28[8])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_9_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[9] & long_eof_dly_28[9])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_10_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[10] & long_eof_dly_28[10])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_11_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[11] & long_eof_dly_28[11])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_12_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[12] & long_eof_dly_28[12])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_13_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[13] & long_eof_dly_28[13])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_14_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[14] & long_eof_dly_28[14])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_15_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[15] & long_eof_dly_28[15])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_16_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[16] & long_eof_dly_28[16])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_17_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[17] & long_eof_dly_28[17])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_18_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[18] & long_eof_dly_28[18])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_19_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[19] & long_eof_dly_28[19])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_20_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[20] & long_eof_dly_28[20])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_21_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[21] & long_eof_dly_28[21])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_22_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[22] & long_eof_dly_28[22])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_23_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[23] & long_eof_dly_28[23])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_24_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[24] & long_eof_dly_28[24])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_25_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[25] & long_eof_dly_28[25])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_26_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[26] & long_eof_dly_28[26])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_27_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[27] & long_eof_dly_28[27])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_28_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[28] & long_eof_dly_28[28])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_29_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[29] & long_eof_dly_28[29])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_30_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[30] & long_eof_dly_28[30])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_31_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[31] & long_eof_dly_28[31])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_32_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[32] & long_eof_dly_28[32])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_33_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[33] & long_eof_dly_28[33])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_34_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[34] & long_eof_dly_28[34])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_35_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[35] & long_eof_dly_28[35])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_36_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[36] & long_eof_dly_28[36])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_37_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[37] & long_eof_dly_28[37])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_38_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[38] & long_eof_dly_28[38])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_39_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[39] & long_eof_dly_28[39])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_40_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[40] & long_eof_dly_28[40])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_41_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[41] & long_eof_dly_28[41])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_42_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[42] & long_eof_dly_28[42])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_43_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[43] & long_eof_dly_28[43])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_44_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[44] & long_eof_dly_28[44])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_45_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[45] & long_eof_dly_28[45])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_46_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[46] & long_eof_dly_28[46])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_47_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[47] & long_eof_dly_28[47])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_48_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[48] & long_eof_dly_28[48])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_49_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[49] & long_eof_dly_28[49])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_50_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[50] & long_eof_dly_28[50])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_51_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[51] & long_eof_dly_28[51])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_52_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[52] & long_eof_dly_28[52])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_53_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[53] & long_eof_dly_28[53])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_54_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[54] & long_eof_dly_28[54])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_55_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[55] & long_eof_dly_28[55])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_56_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[56] & long_eof_dly_28[56])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_57_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[57] & long_eof_dly_28[57])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_58_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[58] & long_eof_dly_28[58])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_59_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[59] & long_eof_dly_28[59])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_60_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[60] & long_eof_dly_28[60])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_61_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[61] & long_eof_dly_28[61])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_62_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[62] & long_eof_dly_28[62])) | approx_dist_rd_en_i;
    assign float_short_code_dot_prod_63_mul_256_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[63] & long_eof_dly_28[63])) | approx_dist_rd_en_i;

FIFO_D1k_B32 inst_buffered_pre_cmptd_coef_2 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_pre_cmptd_coef_2),
    .FIFO_READ_0_rd_en(((mode_i == 2'b00) & (long_vld_dly_28[0] & long_eof_dly_28[0])) | approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_2_i),
    .FIFO_WRITE_0_wr_en(short_vld_i & short_eof_i),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_buffered_pre_cmptd_coef_3 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_pre_cmptd_coef_3),
    .FIFO_READ_0_rd_en(buffered_pre_cmptd_coef_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_3_i),
    .FIFO_WRITE_0_wr_en(buffered_pre_cmptd_coef_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_buffered_pre_cmptd_coef_4 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_pre_cmptd_coef_4),
    .FIFO_READ_0_rd_en(buffered_pre_cmptd_coef_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(pre_cmptd_coef_4_i),
    .FIFO_WRITE_0_wr_en(buffered_pre_cmptd_coef_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);

	assign buffered_pre_cmptd_coef_wr_en = short_vld_i & short_eof_i;
    assign buffered_pre_cmptd_coef_rd_en = ((mode_i == 2'b00) & (long_vld_dly_28[0] & long_eof_dly_28[0])) | approx_dist_rd_en_i;

FIFO_D64_B32 inst_filtered_vec_0_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_0_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_0_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_0_ID_i[31:6],6'b00_0000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_1_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_1_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_1_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_1_ID_i[31:6],6'b00_0001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_2_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_2_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_2_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_2_ID_i[31:6],6'b00_0010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[2]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_3_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_3_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_3_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_3_ID_i[31:6],6'b00_0011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[3]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_4_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_4_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_4_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_4_ID_i[31:6],6'b00_0100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[4]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_5_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_5_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_5_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_5_ID_i[31:6],6'b00_0101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[5]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_6_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_6_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_6_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_6_ID_i[31:6],6'b00_0110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[6]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_7_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_7_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_7_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_7_ID_i[31:6],6'b00_0111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[7]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_8_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_8_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_8_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_8_ID_i[31:6],6'b00_1000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[8]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_9_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_9_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_9_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_9_ID_i[31:6],6'b00_1001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[9]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_10_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_10_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_10_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_10_ID_i[31:6],6'b00_1010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[10]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_11_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_11_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_11_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_11_ID_i[31:6],6'b00_1011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[11]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_12_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_12_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_12_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_12_ID_i[31:6],6'b00_1100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[12]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_13_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_13_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_13_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_13_ID_i[31:6],6'b00_1101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[13]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_14_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_14_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_14_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_14_ID_i[31:6],6'b00_1110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[14]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_15_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_15_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_15_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_15_ID_i[31:6],6'b00_1111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[15]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_16_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_16_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_16_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_16_ID_i[31:6],6'b01_0000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[16]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_17_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_17_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_17_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_17_ID_i[31:6],6'b01_0001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[17]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_18_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_18_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_18_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_18_ID_i[31:6],6'b01_0010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[18]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_19_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_19_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_19_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_19_ID_i[31:6],6'b01_0011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[19]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_20_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_20_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_20_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_20_ID_i[31:6],6'b01_0100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[20]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_21_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_21_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_21_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_21_ID_i[31:6],6'b01_0101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[21]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_22_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_22_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_22_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_22_ID_i[31:6],6'b01_0110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[22]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_23_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_23_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_23_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_23_ID_i[31:6],6'b01_0111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[23]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_24_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_24_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_24_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_24_ID_i[31:6],6'b01_1000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[24]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_25_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_25_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_25_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_25_ID_i[31:6],6'b01_1001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[25]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_26_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_26_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_26_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_26_ID_i[31:6],6'b01_1010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[26]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_27_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_27_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_27_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_27_ID_i[31:6],6'b01_1011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[27]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_28_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_28_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_28_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_28_ID_i[31:6],6'b01_1100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[28]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_29_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_29_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_29_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_29_ID_i[31:6],6'b01_1101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[29]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_30_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_30_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_30_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_30_ID_i[31:6],6'b01_1110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[30]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_31_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_31_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_31_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_31_ID_i[31:6],6'b01_1111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[31]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_32_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_32_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_32_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_32_ID_i[31:6],6'b10_0000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[32]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_33_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_33_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_33_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_33_ID_i[31:6],6'b10_0001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[33]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_34_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_34_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_34_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_34_ID_i[31:6],6'b10_0010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[34]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_35_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_35_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_35_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_35_ID_i[31:6],6'b10_0011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[35]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_36_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_36_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_36_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_36_ID_i[31:6],6'b10_0100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[36]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_37_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_37_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_37_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_37_ID_i[31:6],6'b10_0101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[37]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_38_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_38_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_38_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_38_ID_i[31:6],6'b10_0110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[38]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_39_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_39_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_39_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_39_ID_i[31:6],6'b10_0111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[39]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_40_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_40_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_40_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_40_ID_i[31:6],6'b10_1000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[40]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_41_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_41_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_41_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_41_ID_i[31:6],6'b10_1001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[41]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_42_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_42_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_42_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_42_ID_i[31:6],6'b10_1010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[42]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_43_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_43_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_43_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_43_ID_i[31:6],6'b10_1011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[43]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_44_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_44_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_44_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_44_ID_i[31:6],6'b10_1100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[44]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_45_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_45_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_45_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_45_ID_i[31:6],6'b10_1101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[45]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_46_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_46_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_46_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_46_ID_i[31:6],6'b10_1110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[46]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_47_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_47_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_47_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_47_ID_i[31:6],6'b10_1111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[47]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_48_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_48_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_48_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_48_ID_i[31:6],6'b11_0000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[48]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_49_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_49_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_49_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_49_ID_i[31:6],6'b11_0001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[49]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_50_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_50_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_50_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_50_ID_i[31:6],6'b11_0010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[50]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_51_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_51_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_51_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_51_ID_i[31:6],6'b11_0011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[51]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_52_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_52_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_52_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_52_ID_i[31:6],6'b11_0100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[52]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_53_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_53_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_53_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_53_ID_i[31:6],6'b11_0101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[53]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_54_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_54_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_54_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_54_ID_i[31:6],6'b11_0110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[54]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_55_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_55_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_55_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_55_ID_i[31:6],6'b11_0111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[55]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_56_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_56_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_56_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_56_ID_i[31:6],6'b11_1000}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[56]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_57_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_57_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_57_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_57_ID_i[31:6],6'b11_1001}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[57]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_58_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_58_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_58_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_58_ID_i[31:6],6'b11_1010}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[58]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_59_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_59_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_59_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_59_ID_i[31:6],6'b11_1011}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[59]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_vec_60_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_60_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_60_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_60_ID_i[31:6],6'b11_1100}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[60]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_61_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_61_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_61_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_61_ID_i[31:6],6'b11_1101}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[61]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_62_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_62_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_62_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_62_ID_i[31:6],6'b11_1110}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[62]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_vec_63_ID (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_63_ID),
    .FIFO_READ_0_rd_en(filtered_fifo_63_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data({filtered_vec_63_ID_i[31:6],6'b11_1111}),
    .FIFO_WRITE_0_wr_en(filtered_vec_ID_vld_i[63]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

FIFO_D64_B64 inst_filtered_vec_0_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_0_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_0_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_0_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_1_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_1_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_1_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_1_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_2_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_2_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_2_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_2_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[2]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_3_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_3_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_3_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_3_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[3]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_4_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_4_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_4_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_4_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[4]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_5_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_5_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_5_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_5_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[5]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_6_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_6_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_6_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_6_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[6]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_7_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_7_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_7_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_7_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[7]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_8_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_8_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_8_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_8_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[8]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_9_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_9_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_9_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_9_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[9]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_10_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_10_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_10_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_10_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[10]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_11_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_11_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_11_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_11_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[11]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_12_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_12_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_12_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_12_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[12]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_13_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_13_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_13_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_13_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[13]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_14_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_14_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_14_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_14_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[14]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_15_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_15_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_15_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_15_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[15]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_16_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_16_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_16_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_16_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[16]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_17_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_17_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_17_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_17_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[17]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_18_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_18_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_18_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_18_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[18]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_19_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_19_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_19_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_19_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[19]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_20_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_20_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_20_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_20_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[20]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_21_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_21_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_21_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_21_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[21]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_22_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_22_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_22_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_22_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[22]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_23_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_23_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_23_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_23_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[23]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_24_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_24_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_24_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_24_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[24]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_25_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_25_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_25_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_25_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[25]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_26_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_26_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_26_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_26_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[26]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_27_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_27_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_27_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_27_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[27]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_28_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_28_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_28_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_28_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[28]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_29_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_29_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_29_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_29_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[29]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_30_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_30_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_30_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_30_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[30]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_31_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_31_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_31_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_31_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[31]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_32_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_32_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_32_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_32_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[32]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_33_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_33_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_33_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_33_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[33]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_34_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_34_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_34_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_34_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[34]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_35_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_35_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_35_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_35_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[35]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_36_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_36_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_36_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_36_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[36]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_37_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_37_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_37_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_37_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[37]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_38_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_38_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_38_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_38_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[38]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_39_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_39_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_39_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_39_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[39]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_40_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_40_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_40_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_40_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[40]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_41_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_41_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_41_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_41_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[41]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_42_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_42_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_42_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_42_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[42]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_43_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_43_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_43_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_43_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[43]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_44_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_44_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_44_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_44_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[44]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_45_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_45_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_45_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_45_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[45]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_46_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_46_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_46_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_46_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[46]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_47_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_47_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_47_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_47_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[47]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_48_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_48_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_48_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_48_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[48]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_49_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_49_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_49_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_49_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[49]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_50_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_50_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_50_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_50_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[50]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_51_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_51_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_51_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_51_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[51]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_52_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_52_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_52_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_52_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[52]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_53_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_53_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_53_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_53_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[53]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_54_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_54_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_54_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_54_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[54]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_55_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_55_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_55_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_55_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[55]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_56_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_56_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_56_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_56_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[56]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_57_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_57_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_57_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_57_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[57]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_58_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_58_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_58_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_58_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[58]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_59_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_59_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_59_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_59_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[59]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B64 inst_filtered_vec_60_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_60_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_60_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_60_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[60]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_61_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_61_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_61_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_61_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[61]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_62_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_62_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_62_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_62_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[62]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B64 inst_filtered_vec_63_factor (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_vec_63_factor),
    .FIFO_READ_0_rd_en(filtered_fifo_63_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_vec_63_factor_i),
    .FIFO_WRITE_0_wr_en(filtered_vec_factor_vld_i[63]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

FIFO_D64_B32 inst_filtered_short_code_dot_prod_0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[0]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_0),
    .FIFO_READ_0_rd_en(filtered_fifo_0_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_0_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_1 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[1]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_1),
    .FIFO_READ_0_rd_en(filtered_fifo_1_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_1_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_2 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[2]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_2),
    .FIFO_READ_0_rd_en(filtered_fifo_2_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_2_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[2]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_3 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[3]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_3),
    .FIFO_READ_0_rd_en(filtered_fifo_3_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_3_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[3]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_4 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[4]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_4),
    .FIFO_READ_0_rd_en(filtered_fifo_4_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_4_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[4]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_5 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[5]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_5),
    .FIFO_READ_0_rd_en(filtered_fifo_5_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_5_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[5]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_6 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[6]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_6),
    .FIFO_READ_0_rd_en(filtered_fifo_6_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_6_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[6]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_7 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[7]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_7),
    .FIFO_READ_0_rd_en(filtered_fifo_7_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_7_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[7]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_8 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[8]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_8),
    .FIFO_READ_0_rd_en(filtered_fifo_8_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_8_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[8]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_9 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[9]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_9),
    .FIFO_READ_0_rd_en(filtered_fifo_9_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_9_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[9]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_10 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[10]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_10),
    .FIFO_READ_0_rd_en(filtered_fifo_10_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_10_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[10]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_11 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[11]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_11),
    .FIFO_READ_0_rd_en(filtered_fifo_11_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_11_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[11]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_12 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[12]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_12),
    .FIFO_READ_0_rd_en(filtered_fifo_12_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_12_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[12]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_13 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[13]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_13),
    .FIFO_READ_0_rd_en(filtered_fifo_13_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_13_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[13]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_14 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[14]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_14),
    .FIFO_READ_0_rd_en(filtered_fifo_14_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_14_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[14]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_15 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[15]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_15),
    .FIFO_READ_0_rd_en(filtered_fifo_15_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_15_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[15]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_16 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[16]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_16),
    .FIFO_READ_0_rd_en(filtered_fifo_16_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_16_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[16]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_17 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[17]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_17),
    .FIFO_READ_0_rd_en(filtered_fifo_17_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_17_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[17]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_18 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[18]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_18),
    .FIFO_READ_0_rd_en(filtered_fifo_18_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_18_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[18]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_19 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[19]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_19),
    .FIFO_READ_0_rd_en(filtered_fifo_19_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_19_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[19]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_20 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[20]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_20),
    .FIFO_READ_0_rd_en(filtered_fifo_20_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_20_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[20]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_21 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[21]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_21),
    .FIFO_READ_0_rd_en(filtered_fifo_21_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_21_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[21]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_22 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[22]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_22),
    .FIFO_READ_0_rd_en(filtered_fifo_22_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_22_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[22]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_23 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[23]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_23),
    .FIFO_READ_0_rd_en(filtered_fifo_23_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_23_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[23]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_24 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[24]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_24),
    .FIFO_READ_0_rd_en(filtered_fifo_24_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_24_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[24]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_25 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[25]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_25),
    .FIFO_READ_0_rd_en(filtered_fifo_25_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_25_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[25]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_26 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[26]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_26),
    .FIFO_READ_0_rd_en(filtered_fifo_26_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_26_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[26]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_27 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[27]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_27),
    .FIFO_READ_0_rd_en(filtered_fifo_27_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_27_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[27]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_28 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[28]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_28),
    .FIFO_READ_0_rd_en(filtered_fifo_28_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_28_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[28]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_29 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[29]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_29),
    .FIFO_READ_0_rd_en(filtered_fifo_29_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_29_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[29]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_30 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[30]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_30),
    .FIFO_READ_0_rd_en(filtered_fifo_30_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_30_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[30]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_31 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[31]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_31),
    .FIFO_READ_0_rd_en(filtered_fifo_31_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_31_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[31]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_32 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[32]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_32),
    .FIFO_READ_0_rd_en(filtered_fifo_32_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_32_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[32]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_33 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[33]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_33),
    .FIFO_READ_0_rd_en(filtered_fifo_33_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_33_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[33]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_34 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[34]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_34),
    .FIFO_READ_0_rd_en(filtered_fifo_34_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_34_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[34]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_35 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[35]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_35),
    .FIFO_READ_0_rd_en(filtered_fifo_35_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_35_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[35]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_36 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[36]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_36),
    .FIFO_READ_0_rd_en(filtered_fifo_36_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_36_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[36]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_37 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[37]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_37),
    .FIFO_READ_0_rd_en(filtered_fifo_37_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_37_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[37]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_38 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[38]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_38),
    .FIFO_READ_0_rd_en(filtered_fifo_38_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_38_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[38]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_39 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[39]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_39),
    .FIFO_READ_0_rd_en(filtered_fifo_39_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_39_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[39]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_40 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[40]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_40),
    .FIFO_READ_0_rd_en(filtered_fifo_40_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_40_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[40]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_41 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[41]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_41),
    .FIFO_READ_0_rd_en(filtered_fifo_41_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_41_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[41]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_42 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[42]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_42),
    .FIFO_READ_0_rd_en(filtered_fifo_42_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_42_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[42]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_43 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[43]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_43),
    .FIFO_READ_0_rd_en(filtered_fifo_43_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_43_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[43]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_44 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[44]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_44),
    .FIFO_READ_0_rd_en(filtered_fifo_44_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_44_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[44]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_45 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[45]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_45),
    .FIFO_READ_0_rd_en(filtered_fifo_45_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_45_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[45]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_46 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[46]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_46),
    .FIFO_READ_0_rd_en(filtered_fifo_46_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_46_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[46]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_47 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[47]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_47),
    .FIFO_READ_0_rd_en(filtered_fifo_47_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_47_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[47]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_48 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[48]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_48),
    .FIFO_READ_0_rd_en(filtered_fifo_48_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_48_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[48]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_49 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[49]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_49),
    .FIFO_READ_0_rd_en(filtered_fifo_49_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_49_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[49]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_50 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[50]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_50),
    .FIFO_READ_0_rd_en(filtered_fifo_50_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_50_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[50]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_51 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[51]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_51),
    .FIFO_READ_0_rd_en(filtered_fifo_51_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_51_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[51]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_52 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[52]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_52),
    .FIFO_READ_0_rd_en(filtered_fifo_52_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_52_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[52]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_53 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[53]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_53),
    .FIFO_READ_0_rd_en(filtered_fifo_53_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_53_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[53]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_54 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[54]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_54),
    .FIFO_READ_0_rd_en(filtered_fifo_54_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_54_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[54]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_55 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[55]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_55),
    .FIFO_READ_0_rd_en(filtered_fifo_55_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_55_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[55]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_56 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[56]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_56),
    .FIFO_READ_0_rd_en(filtered_fifo_56_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_56_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[56]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_57 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[57]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_57),
    .FIFO_READ_0_rd_en(filtered_fifo_57_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_57_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[57]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_58 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[58]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_58),
    .FIFO_READ_0_rd_en(filtered_fifo_58_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_58_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[58]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_59 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[59]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_59),
    .FIFO_READ_0_rd_en(filtered_fifo_59_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_59_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[59]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B32 inst_filtered_short_code_dot_prod_60 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[60]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_60),
    .FIFO_READ_0_rd_en(filtered_fifo_60_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_60_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[60]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_61 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[61]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_61),
    .FIFO_READ_0_rd_en(filtered_fifo_61_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_61_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[61]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_62 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[62]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_62),
    .FIFO_READ_0_rd_en(filtered_fifo_62_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_62_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[62]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B32 inst_filtered_short_code_dot_prod_63 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(filtered_short_code_fifo_empty[63]),
    .FIFO_READ_0_rd_data(filtered_short_code_dot_prod_63),
    .FIFO_READ_0_rd_en(filtered_fifo_63_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_short_code_dot_prod_63_i),
    .FIFO_WRITE_0_wr_en(filtered_short_code_dot_prod_vld_i[63]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

    assign filtered_data_rd_end_o = & filtered_short_code_fifo_empty;

FIFO_D64_B96 inst_filtered_pre_cmptd_coef_0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_0),
    .FIFO_READ_0_rd_en(filtered_fifo_0_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_0_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[0]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_1 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_1),
    .FIFO_READ_0_rd_en(filtered_fifo_1_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_1_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[1]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_2 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_2),
    .FIFO_READ_0_rd_en(filtered_fifo_2_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_2_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[2]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_3 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_3),
    .FIFO_READ_0_rd_en(filtered_fifo_3_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_3_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[3]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_4 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_4),
    .FIFO_READ_0_rd_en(filtered_fifo_4_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_4_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[4]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_5 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_5),
    .FIFO_READ_0_rd_en(filtered_fifo_5_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_5_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[5]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_6 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_6),
    .FIFO_READ_0_rd_en(filtered_fifo_6_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_6_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[6]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_7 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_7),
    .FIFO_READ_0_rd_en(filtered_fifo_7_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_7_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[7]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_8 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_8),
    .FIFO_READ_0_rd_en(filtered_fifo_8_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_8_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[8]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_9 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_9),
    .FIFO_READ_0_rd_en(filtered_fifo_9_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_9_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[9]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_10 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_10),
    .FIFO_READ_0_rd_en(filtered_fifo_10_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_10_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[10]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_11 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_11),
    .FIFO_READ_0_rd_en(filtered_fifo_11_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_11_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[11]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_12 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_12),
    .FIFO_READ_0_rd_en(filtered_fifo_12_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_12_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[12]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_13 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_13),
    .FIFO_READ_0_rd_en(filtered_fifo_13_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_13_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[13]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_14 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_14),
    .FIFO_READ_0_rd_en(filtered_fifo_14_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_14_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[14]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_15 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_15),
    .FIFO_READ_0_rd_en(filtered_fifo_15_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_15_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[15]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_16 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_16),
    .FIFO_READ_0_rd_en(filtered_fifo_16_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_16_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[16]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_17 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_17),
    .FIFO_READ_0_rd_en(filtered_fifo_17_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_17_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[17]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_18 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_18),
    .FIFO_READ_0_rd_en(filtered_fifo_18_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_18_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[18]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_19 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_19),
    .FIFO_READ_0_rd_en(filtered_fifo_19_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_19_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[19]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_20 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_20),
    .FIFO_READ_0_rd_en(filtered_fifo_20_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_20_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[20]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_21 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_21),
    .FIFO_READ_0_rd_en(filtered_fifo_21_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_21_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[21]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_22 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_22),
    .FIFO_READ_0_rd_en(filtered_fifo_22_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_22_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[22]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_23 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_23),
    .FIFO_READ_0_rd_en(filtered_fifo_23_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_23_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[23]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_24 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_24),
    .FIFO_READ_0_rd_en(filtered_fifo_24_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_24_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[24]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_25 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_25),
    .FIFO_READ_0_rd_en(filtered_fifo_25_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_25_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[25]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_26 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_26),
    .FIFO_READ_0_rd_en(filtered_fifo_26_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_26_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[26]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_27 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_27),
    .FIFO_READ_0_rd_en(filtered_fifo_27_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_27_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[27]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_28 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_28),
    .FIFO_READ_0_rd_en(filtered_fifo_28_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_28_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[28]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_29 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_29),
    .FIFO_READ_0_rd_en(filtered_fifo_29_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_29_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[29]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_30 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_30),
    .FIFO_READ_0_rd_en(filtered_fifo_30_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_30_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[30]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_31 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_31),
    .FIFO_READ_0_rd_en(filtered_fifo_31_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_31_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[31]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_32 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_32),
    .FIFO_READ_0_rd_en(filtered_fifo_32_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_32_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[32]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_33 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_33),
    .FIFO_READ_0_rd_en(filtered_fifo_33_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_33_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[33]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_34 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_34),
    .FIFO_READ_0_rd_en(filtered_fifo_34_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_34_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[34]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_35 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_35),
    .FIFO_READ_0_rd_en(filtered_fifo_35_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_35_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[35]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_36 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_36),
    .FIFO_READ_0_rd_en(filtered_fifo_36_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_36_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[36]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_37 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_37),
    .FIFO_READ_0_rd_en(filtered_fifo_37_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_37_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[37]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_38 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_38),
    .FIFO_READ_0_rd_en(filtered_fifo_38_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_38_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[38]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_39 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_39),
    .FIFO_READ_0_rd_en(filtered_fifo_39_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_39_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[39]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_40 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_40),
    .FIFO_READ_0_rd_en(filtered_fifo_40_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_40_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[40]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_41 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_41),
    .FIFO_READ_0_rd_en(filtered_fifo_41_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_41_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[41]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_42 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_42),
    .FIFO_READ_0_rd_en(filtered_fifo_42_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_42_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[42]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_43 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_43),
    .FIFO_READ_0_rd_en(filtered_fifo_43_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_43_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[43]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_44 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_44),
    .FIFO_READ_0_rd_en(filtered_fifo_44_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_44_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[44]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_45 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_45),
    .FIFO_READ_0_rd_en(filtered_fifo_45_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_45_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[45]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_46 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_46),
    .FIFO_READ_0_rd_en(filtered_fifo_46_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_46_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[46]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_47 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_47),
    .FIFO_READ_0_rd_en(filtered_fifo_47_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_47_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[47]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_48 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_48),
    .FIFO_READ_0_rd_en(filtered_fifo_48_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_48_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[48]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_49 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_49),
    .FIFO_READ_0_rd_en(filtered_fifo_49_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_49_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[49]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_50 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_50),
    .FIFO_READ_0_rd_en(filtered_fifo_50_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_50_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[50]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_51 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_51),
    .FIFO_READ_0_rd_en(filtered_fifo_51_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_51_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[51]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_52 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_52),
    .FIFO_READ_0_rd_en(filtered_fifo_52_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_52_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[52]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_53 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_53),
    .FIFO_READ_0_rd_en(filtered_fifo_53_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_53_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[53]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_54 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_54),
    .FIFO_READ_0_rd_en(filtered_fifo_54_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_54_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[54]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_55 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_55),
    .FIFO_READ_0_rd_en(filtered_fifo_55_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_55_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[55]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_56 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_56),
    .FIFO_READ_0_rd_en(filtered_fifo_56_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_56_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[56]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_57 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_57),
    .FIFO_READ_0_rd_en(filtered_fifo_57_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_57_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[57]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_58 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_58),
    .FIFO_READ_0_rd_en(filtered_fifo_58_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_58_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[58]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_59 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_59),
    .FIFO_READ_0_rd_en(filtered_fifo_59_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_59_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[59]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_60 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_60),
    .FIFO_READ_0_rd_en(filtered_fifo_60_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_60_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[60]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_61 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_61),
    .FIFO_READ_0_rd_en(filtered_fifo_61_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_61_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[61]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_62 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_62),
    .FIFO_READ_0_rd_en(filtered_fifo_62_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_62_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[62]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D64_B96 inst_filtered_pre_cmptd_coef_63 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(filtered_pre_cmptd_coef_63),
    .FIFO_READ_0_rd_en(filtered_fifo_63_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(filtered_pre_cmptd_coef_63_i),
    .FIFO_WRITE_0_wr_en(filtered_pre_cmptd_coef_vld_i[63]),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

    assign filtered_fifo_0_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[0] & long_eof_dly_28[0]));
    assign filtered_fifo_1_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[1] & long_eof_dly_28[1]));
    assign filtered_fifo_2_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[2] & long_eof_dly_28[2]));
    assign filtered_fifo_3_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[3] & long_eof_dly_28[3]));
    assign filtered_fifo_4_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[4] & long_eof_dly_28[4]));
    assign filtered_fifo_5_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[5] & long_eof_dly_28[5]));
    assign filtered_fifo_6_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[6] & long_eof_dly_28[6]));
    assign filtered_fifo_7_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[7] & long_eof_dly_28[7]));
    assign filtered_fifo_8_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[8] & long_eof_dly_28[8]));
    assign filtered_fifo_9_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[9] & long_eof_dly_28[9]));
    assign filtered_fifo_10_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[10] & long_eof_dly_28[10]));
    assign filtered_fifo_11_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[11] & long_eof_dly_28[11]));
    assign filtered_fifo_12_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[12] & long_eof_dly_28[12]));
    assign filtered_fifo_13_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[13] & long_eof_dly_28[13]));
    assign filtered_fifo_14_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[14] & long_eof_dly_28[14]));
    assign filtered_fifo_15_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[15] & long_eof_dly_28[15]));
    assign filtered_fifo_16_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[16] & long_eof_dly_28[16]));
    assign filtered_fifo_17_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[17] & long_eof_dly_28[17]));
    assign filtered_fifo_18_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[18] & long_eof_dly_28[18]));
    assign filtered_fifo_19_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[19] & long_eof_dly_28[19]));
    assign filtered_fifo_20_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[20] & long_eof_dly_28[20]));
    assign filtered_fifo_21_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[21] & long_eof_dly_28[21]));
    assign filtered_fifo_22_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[22] & long_eof_dly_28[22]));
    assign filtered_fifo_23_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[23] & long_eof_dly_28[23]));
    assign filtered_fifo_24_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[24] & long_eof_dly_28[24]));
    assign filtered_fifo_25_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[25] & long_eof_dly_28[25]));
    assign filtered_fifo_26_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[26] & long_eof_dly_28[26]));
    assign filtered_fifo_27_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[27] & long_eof_dly_28[27]));
    assign filtered_fifo_28_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[28] & long_eof_dly_28[28]));
    assign filtered_fifo_29_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[29] & long_eof_dly_28[29]));
    assign filtered_fifo_30_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[30] & long_eof_dly_28[30]));
    assign filtered_fifo_31_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[31] & long_eof_dly_28[31]));
    assign filtered_fifo_32_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[32] & long_eof_dly_28[32]));
    assign filtered_fifo_33_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[33] & long_eof_dly_28[33]));
    assign filtered_fifo_34_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[34] & long_eof_dly_28[34]));
    assign filtered_fifo_35_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[35] & long_eof_dly_28[35]));
    assign filtered_fifo_36_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[36] & long_eof_dly_28[36]));
    assign filtered_fifo_37_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[37] & long_eof_dly_28[37]));
    assign filtered_fifo_38_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[38] & long_eof_dly_28[38]));
    assign filtered_fifo_39_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[39] & long_eof_dly_28[39]));
    assign filtered_fifo_40_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[40] & long_eof_dly_28[40]));
    assign filtered_fifo_41_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[41] & long_eof_dly_28[41]));
    assign filtered_fifo_42_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[42] & long_eof_dly_28[42]));
    assign filtered_fifo_43_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[43] & long_eof_dly_28[43]));
    assign filtered_fifo_44_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[44] & long_eof_dly_28[44]));
    assign filtered_fifo_45_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[45] & long_eof_dly_28[45]));
    assign filtered_fifo_46_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[46] & long_eof_dly_28[46]));
    assign filtered_fifo_47_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[47] & long_eof_dly_28[47]));
    assign filtered_fifo_48_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[48] & long_eof_dly_28[48]));
    assign filtered_fifo_49_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[49] & long_eof_dly_28[49]));
    assign filtered_fifo_50_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[50] & long_eof_dly_28[50]));
    assign filtered_fifo_51_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[51] & long_eof_dly_28[51]));
    assign filtered_fifo_52_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[52] & long_eof_dly_28[52]));
    assign filtered_fifo_53_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[53] & long_eof_dly_28[53]));
    assign filtered_fifo_54_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[54] & long_eof_dly_28[54]));
    assign filtered_fifo_55_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[55] & long_eof_dly_28[55]));
    assign filtered_fifo_56_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[56] & long_eof_dly_28[56]));
    assign filtered_fifo_57_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[57] & long_eof_dly_28[57]));
    assign filtered_fifo_58_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[58] & long_eof_dly_28[58]));
    assign filtered_fifo_59_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[59] & long_eof_dly_28[59]));
    assign filtered_fifo_60_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[60] & long_eof_dly_28[60]));
    assign filtered_fifo_61_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[61] & long_eof_dly_28[61]));
    assign filtered_fifo_62_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[62] & long_eof_dly_28[62]));
    assign filtered_fifo_63_rd_en = ((mode_i == 2'b10) & (long_vld_dly_28[63] & long_eof_dly_28[63]));

    assign saved_vec_0_ID_o = buffered_vec_ID; 
    assign saved_vec_1_ID_o = buffered_vec_ID; 
    assign saved_vec_2_ID_o = buffered_vec_ID; 
    assign saved_vec_3_ID_o = buffered_vec_ID; 
    assign saved_vec_4_ID_o = buffered_vec_ID; 
    assign saved_vec_5_ID_o = buffered_vec_ID; 
    assign saved_vec_6_ID_o = buffered_vec_ID; 
    assign saved_vec_7_ID_o = buffered_vec_ID; 
    assign saved_vec_8_ID_o = buffered_vec_ID; 
    assign saved_vec_9_ID_o = buffered_vec_ID; 
    assign saved_vec_10_ID_o = buffered_vec_ID; 
    assign saved_vec_11_ID_o = buffered_vec_ID; 
    assign saved_vec_12_ID_o = buffered_vec_ID; 
    assign saved_vec_13_ID_o = buffered_vec_ID; 
    assign saved_vec_14_ID_o = buffered_vec_ID; 
    assign saved_vec_15_ID_o = buffered_vec_ID; 
    assign saved_vec_16_ID_o = buffered_vec_ID; 
    assign saved_vec_17_ID_o = buffered_vec_ID; 
    assign saved_vec_18_ID_o = buffered_vec_ID; 
    assign saved_vec_19_ID_o = buffered_vec_ID; 
    assign saved_vec_20_ID_o = buffered_vec_ID; 
    assign saved_vec_21_ID_o = buffered_vec_ID; 
    assign saved_vec_22_ID_o = buffered_vec_ID; 
    assign saved_vec_23_ID_o = buffered_vec_ID; 
    assign saved_vec_24_ID_o = buffered_vec_ID; 
    assign saved_vec_25_ID_o = buffered_vec_ID; 
    assign saved_vec_26_ID_o = buffered_vec_ID; 
    assign saved_vec_27_ID_o = buffered_vec_ID; 
    assign saved_vec_28_ID_o = buffered_vec_ID; 
    assign saved_vec_29_ID_o = buffered_vec_ID; 
    assign saved_vec_30_ID_o = buffered_vec_ID; 
    assign saved_vec_31_ID_o = buffered_vec_ID; 
    assign saved_vec_32_ID_o = buffered_vec_ID; 
    assign saved_vec_33_ID_o = buffered_vec_ID; 
    assign saved_vec_34_ID_o = buffered_vec_ID; 
    assign saved_vec_35_ID_o = buffered_vec_ID; 
    assign saved_vec_36_ID_o = buffered_vec_ID; 
    assign saved_vec_37_ID_o = buffered_vec_ID; 
    assign saved_vec_38_ID_o = buffered_vec_ID; 
    assign saved_vec_39_ID_o = buffered_vec_ID; 
    assign saved_vec_40_ID_o = buffered_vec_ID; 
    assign saved_vec_41_ID_o = buffered_vec_ID; 
    assign saved_vec_42_ID_o = buffered_vec_ID; 
    assign saved_vec_43_ID_o = buffered_vec_ID; 
    assign saved_vec_44_ID_o = buffered_vec_ID; 
    assign saved_vec_45_ID_o = buffered_vec_ID; 
    assign saved_vec_46_ID_o = buffered_vec_ID; 
    assign saved_vec_47_ID_o = buffered_vec_ID; 
    assign saved_vec_48_ID_o = buffered_vec_ID; 
    assign saved_vec_49_ID_o = buffered_vec_ID; 
    assign saved_vec_50_ID_o = buffered_vec_ID; 
    assign saved_vec_51_ID_o = buffered_vec_ID; 
    assign saved_vec_52_ID_o = buffered_vec_ID; 
    assign saved_vec_53_ID_o = buffered_vec_ID; 
    assign saved_vec_54_ID_o = buffered_vec_ID; 
    assign saved_vec_55_ID_o = buffered_vec_ID; 
    assign saved_vec_56_ID_o = buffered_vec_ID; 
    assign saved_vec_57_ID_o = buffered_vec_ID; 
    assign saved_vec_58_ID_o = buffered_vec_ID; 
    assign saved_vec_59_ID_o = buffered_vec_ID; 
    assign saved_vec_60_ID_o = buffered_vec_ID; 
    assign saved_vec_61_ID_o = buffered_vec_ID; 
    assign saved_vec_62_ID_o = buffered_vec_ID; 
    assign saved_vec_63_ID_o = buffered_vec_ID;

    assign saved_vec_0_factor_o = buffered_vec_0_factor[127:64]; 
    assign saved_vec_1_factor_o = buffered_vec_1_factor[127:64]; 
    assign saved_vec_2_factor_o = buffered_vec_2_factor[127:64]; 
    assign saved_vec_3_factor_o = buffered_vec_3_factor[127:64]; 
    assign saved_vec_4_factor_o = buffered_vec_4_factor[127:64]; 
    assign saved_vec_5_factor_o = buffered_vec_5_factor[127:64]; 
    assign saved_vec_6_factor_o = buffered_vec_6_factor[127:64]; 
    assign saved_vec_7_factor_o = buffered_vec_7_factor[127:64]; 
    assign saved_vec_8_factor_o = buffered_vec_8_factor[127:64]; 
    assign saved_vec_9_factor_o = buffered_vec_9_factor[127:64]; 
    assign saved_vec_10_factor_o = buffered_vec_10_factor[127:64]; 
    assign saved_vec_11_factor_o = buffered_vec_11_factor[127:64]; 
    assign saved_vec_12_factor_o = buffered_vec_12_factor[127:64]; 
    assign saved_vec_13_factor_o = buffered_vec_13_factor[127:64]; 
    assign saved_vec_14_factor_o = buffered_vec_14_factor[127:64]; 
    assign saved_vec_15_factor_o = buffered_vec_15_factor[127:64]; 
    assign saved_vec_16_factor_o = buffered_vec_16_factor[127:64]; 
    assign saved_vec_17_factor_o = buffered_vec_17_factor[127:64]; 
    assign saved_vec_18_factor_o = buffered_vec_18_factor[127:64]; 
    assign saved_vec_19_factor_o = buffered_vec_19_factor[127:64]; 
    assign saved_vec_20_factor_o = buffered_vec_20_factor[127:64]; 
    assign saved_vec_21_factor_o = buffered_vec_21_factor[127:64]; 
    assign saved_vec_22_factor_o = buffered_vec_22_factor[127:64]; 
    assign saved_vec_23_factor_o = buffered_vec_23_factor[127:64]; 
    assign saved_vec_24_factor_o = buffered_vec_24_factor[127:64]; 
    assign saved_vec_25_factor_o = buffered_vec_25_factor[127:64]; 
    assign saved_vec_26_factor_o = buffered_vec_26_factor[127:64]; 
    assign saved_vec_27_factor_o = buffered_vec_27_factor[127:64]; 
    assign saved_vec_28_factor_o = buffered_vec_28_factor[127:64]; 
    assign saved_vec_29_factor_o = buffered_vec_29_factor[127:64]; 
    assign saved_vec_30_factor_o = buffered_vec_30_factor[127:64]; 
    assign saved_vec_31_factor_o = buffered_vec_31_factor[127:64]; 
    assign saved_vec_32_factor_o = buffered_vec_32_factor[127:64]; 
    assign saved_vec_33_factor_o = buffered_vec_33_factor[127:64]; 
    assign saved_vec_34_factor_o = buffered_vec_34_factor[127:64]; 
    assign saved_vec_35_factor_o = buffered_vec_35_factor[127:64]; 
    assign saved_vec_36_factor_o = buffered_vec_36_factor[127:64]; 
    assign saved_vec_37_factor_o = buffered_vec_37_factor[127:64]; 
    assign saved_vec_38_factor_o = buffered_vec_38_factor[127:64]; 
    assign saved_vec_39_factor_o = buffered_vec_39_factor[127:64]; 
    assign saved_vec_40_factor_o = buffered_vec_40_factor[127:64]; 
    assign saved_vec_41_factor_o = buffered_vec_41_factor[127:64]; 
    assign saved_vec_42_factor_o = buffered_vec_42_factor[127:64]; 
    assign saved_vec_43_factor_o = buffered_vec_43_factor[127:64]; 
    assign saved_vec_44_factor_o = buffered_vec_44_factor[127:64]; 
    assign saved_vec_45_factor_o = buffered_vec_45_factor[127:64]; 
    assign saved_vec_46_factor_o = buffered_vec_46_factor[127:64]; 
    assign saved_vec_47_factor_o = buffered_vec_47_factor[127:64]; 
    assign saved_vec_48_factor_o = buffered_vec_48_factor[127:64]; 
    assign saved_vec_49_factor_o = buffered_vec_49_factor[127:64]; 
    assign saved_vec_50_factor_o = buffered_vec_50_factor[127:64]; 
    assign saved_vec_51_factor_o = buffered_vec_51_factor[127:64]; 
    assign saved_vec_52_factor_o = buffered_vec_52_factor[127:64]; 
    assign saved_vec_53_factor_o = buffered_vec_53_factor[127:64]; 
    assign saved_vec_54_factor_o = buffered_vec_54_factor[127:64]; 
    assign saved_vec_55_factor_o = buffered_vec_55_factor[127:64]; 
    assign saved_vec_56_factor_o = buffered_vec_56_factor[127:64]; 
    assign saved_vec_57_factor_o = buffered_vec_57_factor[127:64]; 
    assign saved_vec_58_factor_o = buffered_vec_58_factor[127:64]; 
    assign saved_vec_59_factor_o = buffered_vec_59_factor[127:64]; 
    assign saved_vec_60_factor_o = buffered_vec_60_factor[127:64]; 
    assign saved_vec_61_factor_o = buffered_vec_61_factor[127:64]; 
    assign saved_vec_62_factor_o = buffered_vec_62_factor[127:64]; 
    assign saved_vec_63_factor_o = buffered_vec_63_factor[127:64]; 

    assign saved_short_code_dot_prod_0_o = buffered_short_code_dot_prod_0; 
    assign saved_short_code_dot_prod_1_o = buffered_short_code_dot_prod_1; 
    assign saved_short_code_dot_prod_2_o = buffered_short_code_dot_prod_2; 
    assign saved_short_code_dot_prod_3_o = buffered_short_code_dot_prod_3; 
    assign saved_short_code_dot_prod_4_o = buffered_short_code_dot_prod_4; 
    assign saved_short_code_dot_prod_5_o = buffered_short_code_dot_prod_5; 
    assign saved_short_code_dot_prod_6_o = buffered_short_code_dot_prod_6; 
    assign saved_short_code_dot_prod_7_o = buffered_short_code_dot_prod_7; 
    assign saved_short_code_dot_prod_8_o = buffered_short_code_dot_prod_8; 
    assign saved_short_code_dot_prod_9_o = buffered_short_code_dot_prod_9; 
    assign saved_short_code_dot_prod_10_o = buffered_short_code_dot_prod_10; 
    assign saved_short_code_dot_prod_11_o = buffered_short_code_dot_prod_11; 
    assign saved_short_code_dot_prod_12_o = buffered_short_code_dot_prod_12; 
    assign saved_short_code_dot_prod_13_o = buffered_short_code_dot_prod_13; 
    assign saved_short_code_dot_prod_14_o = buffered_short_code_dot_prod_14; 
    assign saved_short_code_dot_prod_15_o = buffered_short_code_dot_prod_15; 
    assign saved_short_code_dot_prod_16_o = buffered_short_code_dot_prod_16; 
    assign saved_short_code_dot_prod_17_o = buffered_short_code_dot_prod_17; 
    assign saved_short_code_dot_prod_18_o = buffered_short_code_dot_prod_18; 
    assign saved_short_code_dot_prod_19_o = buffered_short_code_dot_prod_19; 
    assign saved_short_code_dot_prod_20_o = buffered_short_code_dot_prod_20; 
    assign saved_short_code_dot_prod_21_o = buffered_short_code_dot_prod_21; 
    assign saved_short_code_dot_prod_22_o = buffered_short_code_dot_prod_22; 
    assign saved_short_code_dot_prod_23_o = buffered_short_code_dot_prod_23; 
    assign saved_short_code_dot_prod_24_o = buffered_short_code_dot_prod_24; 
    assign saved_short_code_dot_prod_25_o = buffered_short_code_dot_prod_25; 
    assign saved_short_code_dot_prod_26_o = buffered_short_code_dot_prod_26; 
    assign saved_short_code_dot_prod_27_o = buffered_short_code_dot_prod_27; 
    assign saved_short_code_dot_prod_28_o = buffered_short_code_dot_prod_28; 
    assign saved_short_code_dot_prod_29_o = buffered_short_code_dot_prod_29; 
    assign saved_short_code_dot_prod_30_o = buffered_short_code_dot_prod_30; 
    assign saved_short_code_dot_prod_31_o = buffered_short_code_dot_prod_31; 
    assign saved_short_code_dot_prod_32_o = buffered_short_code_dot_prod_32; 
    assign saved_short_code_dot_prod_33_o = buffered_short_code_dot_prod_33; 
    assign saved_short_code_dot_prod_34_o = buffered_short_code_dot_prod_34; 
    assign saved_short_code_dot_prod_35_o = buffered_short_code_dot_prod_35; 
    assign saved_short_code_dot_prod_36_o = buffered_short_code_dot_prod_36; 
    assign saved_short_code_dot_prod_37_o = buffered_short_code_dot_prod_37; 
    assign saved_short_code_dot_prod_38_o = buffered_short_code_dot_prod_38; 
    assign saved_short_code_dot_prod_39_o = buffered_short_code_dot_prod_39; 
    assign saved_short_code_dot_prod_40_o = buffered_short_code_dot_prod_40; 
    assign saved_short_code_dot_prod_41_o = buffered_short_code_dot_prod_41; 
    assign saved_short_code_dot_prod_42_o = buffered_short_code_dot_prod_42; 
    assign saved_short_code_dot_prod_43_o = buffered_short_code_dot_prod_43; 
    assign saved_short_code_dot_prod_44_o = buffered_short_code_dot_prod_44; 
    assign saved_short_code_dot_prod_45_o = buffered_short_code_dot_prod_45; 
    assign saved_short_code_dot_prod_46_o = buffered_short_code_dot_prod_46; 
    assign saved_short_code_dot_prod_47_o = buffered_short_code_dot_prod_47; 
    assign saved_short_code_dot_prod_48_o = buffered_short_code_dot_prod_48; 
    assign saved_short_code_dot_prod_49_o = buffered_short_code_dot_prod_49; 
    assign saved_short_code_dot_prod_50_o = buffered_short_code_dot_prod_50; 
    assign saved_short_code_dot_prod_51_o = buffered_short_code_dot_prod_51; 
    assign saved_short_code_dot_prod_52_o = buffered_short_code_dot_prod_52; 
    assign saved_short_code_dot_prod_53_o = buffered_short_code_dot_prod_53; 
    assign saved_short_code_dot_prod_54_o = buffered_short_code_dot_prod_54; 
    assign saved_short_code_dot_prod_55_o = buffered_short_code_dot_prod_55; 
    assign saved_short_code_dot_prod_56_o = buffered_short_code_dot_prod_56; 
    assign saved_short_code_dot_prod_57_o = buffered_short_code_dot_prod_57; 
    assign saved_short_code_dot_prod_58_o = buffered_short_code_dot_prod_58; 
    assign saved_short_code_dot_prod_59_o = buffered_short_code_dot_prod_59; 
    assign saved_short_code_dot_prod_60_o = buffered_short_code_dot_prod_60; 
    assign saved_short_code_dot_prod_61_o = buffered_short_code_dot_prod_61; 
    assign saved_short_code_dot_prod_62_o = buffered_short_code_dot_prod_62; 
    assign saved_short_code_dot_prod_63_o = buffered_short_code_dot_prod_63; 

    assign saved_pre_cmptd_coef_0_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_1_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_2_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_3_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_4_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_5_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_6_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_7_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_8_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_9_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_10_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_11_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_12_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_13_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_14_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_15_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_16_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_17_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_18_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_19_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_20_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_21_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_22_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_23_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_24_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_25_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_26_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_27_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_28_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_29_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_30_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_31_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_32_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_33_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_34_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_35_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_36_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_37_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_38_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_39_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_40_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_41_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_42_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_43_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_44_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_45_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_46_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_47_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_48_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_49_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_50_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_51_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_52_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_53_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_54_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_55_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_56_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_57_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_58_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_59_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_60_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_61_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_62_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2}; 
    assign saved_pre_cmptd_coef_63_o = {buffered_pre_cmptd_coef_4,buffered_pre_cmptd_coef_3,buffered_pre_cmptd_coef_2};
	
    // Latency = 12 + 9 + 12 = 33	
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_0 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_0_factor[31:0]),
	.vec_factor_1_i(buffered_vec_0_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_0),
	.approx_dist_o(approx_dist_0_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_1 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_1_factor[31:0]),
	.vec_factor_1_i(buffered_vec_1_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_1),
	.approx_dist_o(approx_dist_1_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_2 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_2_factor[31:0]),
	.vec_factor_1_i(buffered_vec_2_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_2),
	.approx_dist_o(approx_dist_2_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_3 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_3_factor[31:0]),
	.vec_factor_1_i(buffered_vec_3_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_3),
	.approx_dist_o(approx_dist_3_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_4 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_4_factor[31:0]),
	.vec_factor_1_i(buffered_vec_4_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_4),
	.approx_dist_o(approx_dist_4_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_5 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_5_factor[31:0]),
	.vec_factor_1_i(buffered_vec_5_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_5),
	.approx_dist_o(approx_dist_5_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_6 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_6_factor[31:0]),
	.vec_factor_1_i(buffered_vec_6_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_6),
	.approx_dist_o(approx_dist_6_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_7 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_7_factor[31:0]),
	.vec_factor_1_i(buffered_vec_7_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_7),
	.approx_dist_o(approx_dist_7_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_8 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_8_factor[31:0]),
	.vec_factor_1_i(buffered_vec_8_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_8),
	.approx_dist_o(approx_dist_8_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_9 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_9_factor[31:0]),
	.vec_factor_1_i(buffered_vec_9_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_9),
	.approx_dist_o(approx_dist_9_res)
    );	
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_10 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_10_factor[31:0]),
	.vec_factor_1_i(buffered_vec_10_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_10),
	.approx_dist_o(approx_dist_10_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_11 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_11_factor[31:0]),
	.vec_factor_1_i(buffered_vec_11_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_11),
	.approx_dist_o(approx_dist_11_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_12 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_12_factor[31:0]),
	.vec_factor_1_i(buffered_vec_12_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_12),
	.approx_dist_o(approx_dist_12_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_13 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_13_factor[31:0]),
	.vec_factor_1_i(buffered_vec_13_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_13),
	.approx_dist_o(approx_dist_13_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_14 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_14_factor[31:0]),
	.vec_factor_1_i(buffered_vec_14_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_14),
	.approx_dist_o(approx_dist_14_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_15 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_15_factor[31:0]),
	.vec_factor_1_i(buffered_vec_15_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_15),
	.approx_dist_o(approx_dist_15_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_16 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_16_factor[31:0]),
	.vec_factor_1_i(buffered_vec_16_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_16),
	.approx_dist_o(approx_dist_16_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_17 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_17_factor[31:0]),
	.vec_factor_1_i(buffered_vec_17_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_17),
	.approx_dist_o(approx_dist_17_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_18 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_18_factor[31:0]),
	.vec_factor_1_i(buffered_vec_18_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_18),
	.approx_dist_o(approx_dist_18_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_19 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_19_factor[31:0]),
	.vec_factor_1_i(buffered_vec_19_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_19),
	.approx_dist_o(approx_dist_19_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_20 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_20_factor[31:0]),
	.vec_factor_1_i(buffered_vec_20_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_20),
	.approx_dist_o(approx_dist_20_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_21 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_21_factor[31:0]),
	.vec_factor_1_i(buffered_vec_21_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_21),
	.approx_dist_o(approx_dist_21_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_22 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_22_factor[31:0]),
	.vec_factor_1_i(buffered_vec_22_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_22),
	.approx_dist_o(approx_dist_22_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_23 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_23_factor[31:0]),
	.vec_factor_1_i(buffered_vec_23_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_23),
	.approx_dist_o(approx_dist_23_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_24 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_24_factor[31:0]),
	.vec_factor_1_i(buffered_vec_24_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_24),
	.approx_dist_o(approx_dist_24_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_25 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_25_factor[31:0]),
	.vec_factor_1_i(buffered_vec_25_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_25),
	.approx_dist_o(approx_dist_25_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_26 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_26_factor[31:0]),
	.vec_factor_1_i(buffered_vec_26_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_26),
	.approx_dist_o(approx_dist_26_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_27 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_27_factor[31:0]),
	.vec_factor_1_i(buffered_vec_27_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_27),
	.approx_dist_o(approx_dist_27_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_28 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_28_factor[31:0]),
	.vec_factor_1_i(buffered_vec_28_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_28),
	.approx_dist_o(approx_dist_28_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_29 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_29_factor[31:0]),
	.vec_factor_1_i(buffered_vec_29_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_29),
	.approx_dist_o(approx_dist_29_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_30 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_30_factor[31:0]),
	.vec_factor_1_i(buffered_vec_30_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_30),
	.approx_dist_o(approx_dist_30_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_31 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_31_factor[31:0]),
	.vec_factor_1_i(buffered_vec_31_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_31),
	.approx_dist_o(approx_dist_31_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_32 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_32_factor[31:0]),
	.vec_factor_1_i(buffered_vec_32_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_32),
	.approx_dist_o(approx_dist_32_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_33 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_33_factor[31:0]),
	.vec_factor_1_i(buffered_vec_33_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_33),
	.approx_dist_o(approx_dist_33_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_34 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_34_factor[31:0]),
	.vec_factor_1_i(buffered_vec_34_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_34),
	.approx_dist_o(approx_dist_34_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_35 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_35_factor[31:0]),
	.vec_factor_1_i(buffered_vec_35_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_35),
	.approx_dist_o(approx_dist_35_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_36 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_36_factor[31:0]),
	.vec_factor_1_i(buffered_vec_36_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_36),
	.approx_dist_o(approx_dist_36_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_37 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_37_factor[31:0]),
	.vec_factor_1_i(buffered_vec_37_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_37),
	.approx_dist_o(approx_dist_37_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_38 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_38_factor[31:0]),
	.vec_factor_1_i(buffered_vec_38_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_38),
	.approx_dist_o(approx_dist_38_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_39 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_39_factor[31:0]),
	.vec_factor_1_i(buffered_vec_39_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_39),
	.approx_dist_o(approx_dist_39_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_40 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_40_factor[31:0]),
	.vec_factor_1_i(buffered_vec_40_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_40),
	.approx_dist_o(approx_dist_40_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_41 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_41_factor[31:0]),
	.vec_factor_1_i(buffered_vec_41_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_41),
	.approx_dist_o(approx_dist_41_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_42 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_42_factor[31:0]),
	.vec_factor_1_i(buffered_vec_42_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_42),
	.approx_dist_o(approx_dist_42_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_43 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_43_factor[31:0]),
	.vec_factor_1_i(buffered_vec_43_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_43),
	.approx_dist_o(approx_dist_43_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_44 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_44_factor[31:0]),
	.vec_factor_1_i(buffered_vec_44_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_44),
	.approx_dist_o(approx_dist_44_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_45 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_45_factor[31:0]),
	.vec_factor_1_i(buffered_vec_45_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_45),
	.approx_dist_o(approx_dist_45_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_46 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_46_factor[31:0]),
	.vec_factor_1_i(buffered_vec_46_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_46),
	.approx_dist_o(approx_dist_46_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_47 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_47_factor[31:0]),
	.vec_factor_1_i(buffered_vec_47_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_47),
	.approx_dist_o(approx_dist_47_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_48 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_48_factor[31:0]),
	.vec_factor_1_i(buffered_vec_48_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_48),
	.approx_dist_o(approx_dist_48_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_49 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_49_factor[31:0]),
	.vec_factor_1_i(buffered_vec_49_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_49),
	.approx_dist_o(approx_dist_49_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_50 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_50_factor[31:0]),
	.vec_factor_1_i(buffered_vec_50_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_50),
	.approx_dist_o(approx_dist_50_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_51 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_51_factor[31:0]),
	.vec_factor_1_i(buffered_vec_51_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_51),
	.approx_dist_o(approx_dist_51_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_52 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_52_factor[31:0]),
	.vec_factor_1_i(buffered_vec_52_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_52),
	.approx_dist_o(approx_dist_52_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_53 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_53_factor[31:0]),
	.vec_factor_1_i(buffered_vec_53_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_53),
	.approx_dist_o(approx_dist_53_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_54 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_54_factor[31:0]),
	.vec_factor_1_i(buffered_vec_54_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_54),
	.approx_dist_o(approx_dist_54_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_55 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_55_factor[31:0]),
	.vec_factor_1_i(buffered_vec_55_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_55),
	.approx_dist_o(approx_dist_55_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_56 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_56_factor[31:0]),
	.vec_factor_1_i(buffered_vec_56_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_56),
	.approx_dist_o(approx_dist_56_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_57 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_57_factor[31:0]),
	.vec_factor_1_i(buffered_vec_57_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_57),
	.approx_dist_o(approx_dist_57_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_58 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_58_factor[31:0]),
	.vec_factor_1_i(buffered_vec_58_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_58),
	.approx_dist_o(approx_dist_58_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_59 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_59_factor[31:0]),
	.vec_factor_1_i(buffered_vec_59_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_59),
	.approx_dist_o(approx_dist_59_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_60 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_60_factor[31:0]),
	.vec_factor_1_i(buffered_vec_60_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_60),
	.approx_dist_o(approx_dist_60_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_61 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_61_factor[31:0]),
	.vec_factor_1_i(buffered_vec_61_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_61),
	.approx_dist_o(approx_dist_61_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_62 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_62_factor[31:0]),
	.vec_factor_1_i(buffered_vec_62_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_62),
	.approx_dist_o(approx_dist_62_res)
    );
Approx_Dist_Calt_PE inst_Approx_Dist_Calt_PE_63 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_0_i(buffered_vec_63_factor[31:0]),
	.vec_factor_1_i(buffered_vec_63_factor[63:32]),
	.coef_0_i(pre_cmptd_coef_0_dly_17),
	.coef_1_i(pre_cmptd_coef_1_dly_17),
	.dot_prod_i(float_short_code_dot_prod_63),
	.approx_dist_o(approx_dist_63_res)
    );	

DLY_33_1b inst_short_vld_eof_dly_49 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(short_vld_dly_16 & short_eof_dly_16),
	.out_o(short_vld_eof_dly_49)
    );
	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) approx_dist_res_vld_inst (
      .Q(approx_dist_res_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(short_vld_eof_dly_49 & (mode_i == 2'b01))       // Data input
   );	

    assign approx_dist_0_res_vld = approx_dist_res_vld;
    assign approx_dist_1_res_vld = approx_dist_res_vld;
    assign approx_dist_2_res_vld = approx_dist_res_vld;
    assign approx_dist_3_res_vld = approx_dist_res_vld;
    assign approx_dist_4_res_vld = approx_dist_res_vld;
    assign approx_dist_5_res_vld = approx_dist_res_vld;
    assign approx_dist_6_res_vld = approx_dist_res_vld;
    assign approx_dist_7_res_vld = approx_dist_res_vld;
    assign approx_dist_8_res_vld = approx_dist_res_vld;
    assign approx_dist_9_res_vld = approx_dist_res_vld;
    assign approx_dist_10_res_vld = approx_dist_res_vld;
    assign approx_dist_11_res_vld = approx_dist_res_vld;
    assign approx_dist_12_res_vld = approx_dist_res_vld;
    assign approx_dist_13_res_vld = approx_dist_res_vld;
    assign approx_dist_14_res_vld = approx_dist_res_vld;
    assign approx_dist_15_res_vld = approx_dist_res_vld;
    assign approx_dist_16_res_vld = approx_dist_res_vld;
    assign approx_dist_17_res_vld = approx_dist_res_vld;
    assign approx_dist_18_res_vld = approx_dist_res_vld;
    assign approx_dist_19_res_vld = approx_dist_res_vld;
    assign approx_dist_20_res_vld = approx_dist_res_vld;
    assign approx_dist_21_res_vld = approx_dist_res_vld;
    assign approx_dist_22_res_vld = approx_dist_res_vld;
    assign approx_dist_23_res_vld = approx_dist_res_vld;
    assign approx_dist_24_res_vld = approx_dist_res_vld;
    assign approx_dist_25_res_vld = approx_dist_res_vld;
    assign approx_dist_26_res_vld = approx_dist_res_vld;
    assign approx_dist_27_res_vld = approx_dist_res_vld;
    assign approx_dist_28_res_vld = approx_dist_res_vld;
    assign approx_dist_29_res_vld = approx_dist_res_vld;
    assign approx_dist_30_res_vld = approx_dist_res_vld;
    assign approx_dist_31_res_vld = approx_dist_res_vld;
    assign approx_dist_32_res_vld = approx_dist_res_vld;
    assign approx_dist_33_res_vld = approx_dist_res_vld;
    assign approx_dist_34_res_vld = approx_dist_res_vld;
    assign approx_dist_35_res_vld = approx_dist_res_vld;
    assign approx_dist_36_res_vld = approx_dist_res_vld;
    assign approx_dist_37_res_vld = approx_dist_res_vld;
    assign approx_dist_38_res_vld = approx_dist_res_vld;
    assign approx_dist_39_res_vld = approx_dist_res_vld;
    assign approx_dist_40_res_vld = approx_dist_res_vld;
    assign approx_dist_41_res_vld = approx_dist_res_vld;
    assign approx_dist_42_res_vld = approx_dist_res_vld;
    assign approx_dist_43_res_vld = approx_dist_res_vld;
    assign approx_dist_44_res_vld = approx_dist_res_vld;
    assign approx_dist_45_res_vld = approx_dist_res_vld;
    assign approx_dist_46_res_vld = approx_dist_res_vld;
    assign approx_dist_47_res_vld = approx_dist_res_vld;
    assign approx_dist_48_res_vld = approx_dist_res_vld;
    assign approx_dist_49_res_vld = approx_dist_res_vld;
    assign approx_dist_50_res_vld = approx_dist_res_vld;
    assign approx_dist_51_res_vld = approx_dist_res_vld;
    assign approx_dist_52_res_vld = approx_dist_res_vld;
    assign approx_dist_53_res_vld = approx_dist_res_vld;
    assign approx_dist_54_res_vld = approx_dist_res_vld;
    assign approx_dist_55_res_vld = approx_dist_res_vld;
    assign approx_dist_56_res_vld = approx_dist_res_vld;
    assign approx_dist_57_res_vld = approx_dist_res_vld;
    assign approx_dist_58_res_vld = approx_dist_res_vld;
    assign approx_dist_59_res_vld = approx_dist_res_vld;
    assign approx_dist_60_res_vld = approx_dist_res_vld;
    assign approx_dist_61_res_vld = approx_dist_res_vld;
    assign approx_dist_62_res_vld = approx_dist_res_vld;
    assign approx_dist_63_res_vld = approx_dist_res_vld;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) approx_dist_vld_out_inst (
      .Q(approx_dist_vld_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(approx_dist_rd_en_i)       // Data input
   );	

FIFO_D1k_B32 inst_approx_dist_0 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(approx_dist_fifo_empty_o),
    .FIFO_READ_0_rd_data(approx_dist_0_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_0_res),
    .FIFO_WRITE_0_wr_en(approx_dist_0_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_1 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_1_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_1_res),
    .FIFO_WRITE_0_wr_en(approx_dist_1_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_2 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_2_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_2_res),
    .FIFO_WRITE_0_wr_en(approx_dist_2_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_3 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_3_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_3_res),
    .FIFO_WRITE_0_wr_en(approx_dist_3_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_4 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_4_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_4_res),
    .FIFO_WRITE_0_wr_en(approx_dist_4_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_5 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_5_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_5_res),
    .FIFO_WRITE_0_wr_en(approx_dist_5_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_6 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_6_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_6_res),
    .FIFO_WRITE_0_wr_en(approx_dist_6_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_7 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_7_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_7_res),
    .FIFO_WRITE_0_wr_en(approx_dist_7_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_8 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_8_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_8_res),
    .FIFO_WRITE_0_wr_en(approx_dist_8_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_9 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_9_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_9_res),
    .FIFO_WRITE_0_wr_en(approx_dist_9_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_10 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_10_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_10_res),
    .FIFO_WRITE_0_wr_en(approx_dist_10_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_11 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_11_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_11_res),
    .FIFO_WRITE_0_wr_en(approx_dist_11_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_12 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_12_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_12_res),
    .FIFO_WRITE_0_wr_en(approx_dist_12_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_13 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_13_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_13_res),
    .FIFO_WRITE_0_wr_en(approx_dist_13_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_14 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_14_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_14_res),
    .FIFO_WRITE_0_wr_en(approx_dist_14_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_15 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_15_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_15_res),
    .FIFO_WRITE_0_wr_en(approx_dist_15_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_16 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_16_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_16_res),
    .FIFO_WRITE_0_wr_en(approx_dist_16_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_17 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_17_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_17_res),
    .FIFO_WRITE_0_wr_en(approx_dist_17_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_18 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_18_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_18_res),
    .FIFO_WRITE_0_wr_en(approx_dist_18_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_19 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_19_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_19_res),
    .FIFO_WRITE_0_wr_en(approx_dist_19_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_20 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_20_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_20_res),
    .FIFO_WRITE_0_wr_en(approx_dist_20_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_21 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_21_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_21_res),
    .FIFO_WRITE_0_wr_en(approx_dist_21_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_22 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_22_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_22_res),
    .FIFO_WRITE_0_wr_en(approx_dist_22_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_23 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_23_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_23_res),
    .FIFO_WRITE_0_wr_en(approx_dist_23_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_24 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_24_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_24_res),
    .FIFO_WRITE_0_wr_en(approx_dist_24_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_25 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_25_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_25_res),
    .FIFO_WRITE_0_wr_en(approx_dist_25_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_26 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_26_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_26_res),
    .FIFO_WRITE_0_wr_en(approx_dist_26_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_27 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_27_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_27_res),
    .FIFO_WRITE_0_wr_en(approx_dist_27_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_28 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_28_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_28_res),
    .FIFO_WRITE_0_wr_en(approx_dist_28_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_29 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_29_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_29_res),
    .FIFO_WRITE_0_wr_en(approx_dist_29_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_30 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_30_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_30_res),
    .FIFO_WRITE_0_wr_en(approx_dist_30_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_31 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_31_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_31_res),
    .FIFO_WRITE_0_wr_en(approx_dist_31_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_32 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_32_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_32_res),
    .FIFO_WRITE_0_wr_en(approx_dist_32_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_33 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_33_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_33_res),
    .FIFO_WRITE_0_wr_en(approx_dist_33_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_34 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_34_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_34_res),
    .FIFO_WRITE_0_wr_en(approx_dist_34_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_35 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_35_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_35_res),
    .FIFO_WRITE_0_wr_en(approx_dist_35_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_36 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_36_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_36_res),
    .FIFO_WRITE_0_wr_en(approx_dist_36_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_37 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_37_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_37_res),
    .FIFO_WRITE_0_wr_en(approx_dist_37_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_38 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_38_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_38_res),
    .FIFO_WRITE_0_wr_en(approx_dist_38_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_39 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_39_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_39_res),
    .FIFO_WRITE_0_wr_en(approx_dist_39_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_40 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_40_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_40_res),
    .FIFO_WRITE_0_wr_en(approx_dist_40_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_41 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_41_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_41_res),
    .FIFO_WRITE_0_wr_en(approx_dist_41_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_42 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_42_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_42_res),
    .FIFO_WRITE_0_wr_en(approx_dist_42_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_43 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_43_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_43_res),
    .FIFO_WRITE_0_wr_en(approx_dist_43_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_44 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_44_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_44_res),
    .FIFO_WRITE_0_wr_en(approx_dist_44_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_45 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_45_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_45_res),
    .FIFO_WRITE_0_wr_en(approx_dist_45_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_46 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_46_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_46_res),
    .FIFO_WRITE_0_wr_en(approx_dist_46_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_47 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_47_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_47_res),
    .FIFO_WRITE_0_wr_en(approx_dist_47_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_48 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_48_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_48_res),
    .FIFO_WRITE_0_wr_en(approx_dist_48_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_49 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_49_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_49_res),
    .FIFO_WRITE_0_wr_en(approx_dist_49_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_50 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_50_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_50_res),
    .FIFO_WRITE_0_wr_en(approx_dist_50_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_51 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_51_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_51_res),
    .FIFO_WRITE_0_wr_en(approx_dist_51_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_52 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_52_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_52_res),
    .FIFO_WRITE_0_wr_en(approx_dist_52_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_53 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_53_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_53_res),
    .FIFO_WRITE_0_wr_en(approx_dist_53_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_54 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_54_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_54_res),
    .FIFO_WRITE_0_wr_en(approx_dist_54_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_55 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_55_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_55_res),
    .FIFO_WRITE_0_wr_en(approx_dist_55_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_56 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_56_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_56_res),
    .FIFO_WRITE_0_wr_en(approx_dist_56_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_57 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_57_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_57_res),
    .FIFO_WRITE_0_wr_en(approx_dist_57_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_58 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_58_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_58_res),
    .FIFO_WRITE_0_wr_en(approx_dist_58_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_59 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_59_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_59_res),
    .FIFO_WRITE_0_wr_en(approx_dist_59_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	
FIFO_D1k_B32 inst_approx_dist_60 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_60_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_60_res),
    .FIFO_WRITE_0_wr_en(approx_dist_60_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_61 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_61_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_61_res),
    .FIFO_WRITE_0_wr_en(approx_dist_61_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_62 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_62_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_62_res),
    .FIFO_WRITE_0_wr_en(approx_dist_62_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);
FIFO_D1k_B32 inst_approx_dist_63 (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(approx_dist_63_o),
    .FIFO_READ_0_rd_en(approx_dist_rd_en_i),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(approx_dist_63_res),
    .FIFO_WRITE_0_wr_en(approx_dist_63_res_vld),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);	

Mux_16I1O_64b_dly inst_exact_vec_factor_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_0_factor[127:64]),
	.din_1_i(buffered_vec_8_factor[127:64]),
	.din_2_i(buffered_vec_16_factor[127:64]),
	.din_3_i(buffered_vec_24_factor[127:64]),
	.din_4_i(buffered_vec_32_factor[127:64]),
	.din_5_i(buffered_vec_40_factor[127:64]),
	.din_6_i(buffered_vec_48_factor[127:64]),
	.din_7_i(buffered_vec_56_factor[127:64]),	
	.din_8_i(filtered_vec_0_factor),
	.din_9_i(filtered_vec_8_factor),
	.din_10_i(filtered_vec_16_factor),
	.din_11_i(filtered_vec_24_factor),	
	.din_12_i(filtered_vec_32_factor),
	.din_13_i(filtered_vec_40_factor),
	.din_14_i(filtered_vec_48_factor),
	.din_15_i(filtered_vec_56_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_0)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_1_factor[127:64]),
	.din_1_i(buffered_vec_9_factor[127:64]),
	.din_2_i(buffered_vec_17_factor[127:64]),
	.din_3_i(buffered_vec_25_factor[127:64]),
	.din_4_i(buffered_vec_33_factor[127:64]),
	.din_5_i(buffered_vec_41_factor[127:64]),
	.din_6_i(buffered_vec_49_factor[127:64]),
	.din_7_i(buffered_vec_57_factor[127:64]),	 
	.din_8_i(filtered_vec_1_factor),
	.din_9_i(filtered_vec_9_factor),
	.din_10_i(filtered_vec_17_factor),
	.din_11_i(filtered_vec_25_factor),	
	.din_12_i(filtered_vec_33_factor),
	.din_13_i(filtered_vec_41_factor),
	.din_14_i(filtered_vec_49_factor),
	.din_15_i(filtered_vec_57_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_1)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_2_factor[127:64]),
	.din_1_i(buffered_vec_10_factor[127:64]),
	.din_2_i(buffered_vec_18_factor[127:64]),
	.din_3_i(buffered_vec_26_factor[127:64]),
	.din_4_i(buffered_vec_34_factor[127:64]),
	.din_5_i(buffered_vec_42_factor[127:64]),
	.din_6_i(buffered_vec_50_factor[127:64]),
	.din_7_i(buffered_vec_58_factor[127:64]),	 
	.din_8_i(filtered_vec_2_factor),
	.din_9_i(filtered_vec_10_factor),
	.din_10_i(filtered_vec_18_factor),
	.din_11_i(filtered_vec_26_factor),	
	.din_12_i(filtered_vec_34_factor),
	.din_13_i(filtered_vec_42_factor),
	.din_14_i(filtered_vec_50_factor),
	.din_15_i(filtered_vec_58_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_2)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_3_factor[127:64]),
	.din_1_i(buffered_vec_11_factor[127:64]),
	.din_2_i(buffered_vec_19_factor[127:64]),
	.din_3_i(buffered_vec_27_factor[127:64]),
	.din_4_i(buffered_vec_35_factor[127:64]),
	.din_5_i(buffered_vec_43_factor[127:64]),
	.din_6_i(buffered_vec_51_factor[127:64]),
	.din_7_i(buffered_vec_59_factor[127:64]),	 
	.din_8_i(filtered_vec_3_factor),
	.din_9_i(filtered_vec_11_factor),
	.din_10_i(filtered_vec_19_factor),
	.din_11_i(filtered_vec_27_factor),	
	.din_12_i(filtered_vec_35_factor),
	.din_13_i(filtered_vec_43_factor),
	.din_14_i(filtered_vec_51_factor),
	.din_15_i(filtered_vec_59_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_3)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_4_factor[127:64]),
	.din_1_i(buffered_vec_12_factor[127:64]),
	.din_2_i(buffered_vec_20_factor[127:64]),
	.din_3_i(buffered_vec_28_factor[127:64]),
	.din_4_i(buffered_vec_36_factor[127:64]),
	.din_5_i(buffered_vec_44_factor[127:64]),
	.din_6_i(buffered_vec_52_factor[127:64]),
	.din_7_i(buffered_vec_60_factor[127:64]),	 
	.din_8_i(filtered_vec_4_factor),
	.din_9_i(filtered_vec_12_factor),
	.din_10_i(filtered_vec_20_factor),
	.din_11_i(filtered_vec_28_factor),	
	.din_12_i(filtered_vec_36_factor),
	.din_13_i(filtered_vec_44_factor),
	.din_14_i(filtered_vec_52_factor),
	.din_15_i(filtered_vec_60_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_4)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_5_factor[127:64]),
	.din_1_i(buffered_vec_13_factor[127:64]),
	.din_2_i(buffered_vec_21_factor[127:64]),
	.din_3_i(buffered_vec_29_factor[127:64]),
	.din_4_i(buffered_vec_37_factor[127:64]),
	.din_5_i(buffered_vec_45_factor[127:64]),
	.din_6_i(buffered_vec_53_factor[127:64]),
	.din_7_i(buffered_vec_61_factor[127:64]),	 
	.din_8_i(filtered_vec_5_factor),
	.din_9_i(filtered_vec_13_factor),
	.din_10_i(filtered_vec_21_factor),
	.din_11_i(filtered_vec_29_factor),	
	.din_12_i(filtered_vec_37_factor),
	.din_13_i(filtered_vec_45_factor),
	.din_14_i(filtered_vec_53_factor),
	.din_15_i(filtered_vec_61_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_5)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_6_factor[127:64]),
	.din_1_i(buffered_vec_14_factor[127:64]),
	.din_2_i(buffered_vec_22_factor[127:64]),
	.din_3_i(buffered_vec_30_factor[127:64]),
	.din_4_i(buffered_vec_38_factor[127:64]),
	.din_5_i(buffered_vec_46_factor[127:64]),
	.din_6_i(buffered_vec_54_factor[127:64]),
	.din_7_i(buffered_vec_62_factor[127:64]),	 
	.din_8_i(filtered_vec_6_factor),
	.din_9_i(filtered_vec_14_factor),
	.din_10_i(filtered_vec_22_factor),
	.din_11_i(filtered_vec_30_factor),	
	.din_12_i(filtered_vec_38_factor),
	.din_13_i(filtered_vec_46_factor),
	.din_14_i(filtered_vec_54_factor),
	.din_15_i(filtered_vec_62_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_6)	 
    );
Mux_16I1O_64b_dly inst_exact_vec_factor_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_7_factor[127:64]),
	.din_1_i(buffered_vec_15_factor[127:64]),
	.din_2_i(buffered_vec_23_factor[127:64]),
	.din_3_i(buffered_vec_31_factor[127:64]),
	.din_4_i(buffered_vec_39_factor[127:64]),
	.din_5_i(buffered_vec_47_factor[127:64]),
	.din_6_i(buffered_vec_55_factor[127:64]),
	.din_7_i(buffered_vec_63_factor[127:64]),	 
	.din_8_i(filtered_vec_7_factor),
	.din_9_i(filtered_vec_15_factor),
	.din_10_i(filtered_vec_23_factor),
	.din_11_i(filtered_vec_31_factor),	
	.din_12_i(filtered_vec_39_factor),
	.din_13_i(filtered_vec_47_factor),
	.din_14_i(filtered_vec_55_factor),
	.din_15_i(filtered_vec_63_factor),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_factor_7)	 
    );

Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_0),
	.din_1_i(buffered_short_code_dot_prod_8),
	.din_2_i(buffered_short_code_dot_prod_16),
	.din_3_i(buffered_short_code_dot_prod_24),	
	.din_4_i(buffered_short_code_dot_prod_32),
	.din_5_i(buffered_short_code_dot_prod_40),
	.din_6_i(buffered_short_code_dot_prod_48),
	.din_7_i(buffered_short_code_dot_prod_56),	
	.din_8_i(filtered_short_code_dot_prod_0),
	.din_9_i(filtered_short_code_dot_prod_8),
	.din_10_i(filtered_short_code_dot_prod_16),
	.din_11_i(filtered_short_code_dot_prod_24),	
	.din_12_i(filtered_short_code_dot_prod_32),
	.din_13_i(filtered_short_code_dot_prod_40),
	.din_14_i(filtered_short_code_dot_prod_48),
	.din_15_i(filtered_short_code_dot_prod_56),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_0)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_1),
	.din_1_i(buffered_short_code_dot_prod_9),
	.din_2_i(buffered_short_code_dot_prod_17),
	.din_3_i(buffered_short_code_dot_prod_25),	
	.din_4_i(buffered_short_code_dot_prod_33),
	.din_5_i(buffered_short_code_dot_prod_41),
	.din_6_i(buffered_short_code_dot_prod_49),
	.din_7_i(buffered_short_code_dot_prod_57),	
	.din_8_i(filtered_short_code_dot_prod_1),
	.din_9_i(filtered_short_code_dot_prod_9),
	.din_10_i(filtered_short_code_dot_prod_17),
	.din_11_i(filtered_short_code_dot_prod_25),	
	.din_12_i(filtered_short_code_dot_prod_33),
	.din_13_i(filtered_short_code_dot_prod_41),
	.din_14_i(filtered_short_code_dot_prod_49),
	.din_15_i(filtered_short_code_dot_prod_57),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_1)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_2),
	.din_1_i(buffered_short_code_dot_prod_10),
	.din_2_i(buffered_short_code_dot_prod_18),
	.din_3_i(buffered_short_code_dot_prod_26),	
	.din_4_i(buffered_short_code_dot_prod_34),
	.din_5_i(buffered_short_code_dot_prod_42),
	.din_6_i(buffered_short_code_dot_prod_50),
	.din_7_i(buffered_short_code_dot_prod_58),	
	.din_8_i(filtered_short_code_dot_prod_2),
	.din_9_i(filtered_short_code_dot_prod_10),
	.din_10_i(filtered_short_code_dot_prod_18),
	.din_11_i(filtered_short_code_dot_prod_26),	
	.din_12_i(filtered_short_code_dot_prod_34),
	.din_13_i(filtered_short_code_dot_prod_42),
	.din_14_i(filtered_short_code_dot_prod_50),
	.din_15_i(filtered_short_code_dot_prod_58),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_2)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_3),
	.din_1_i(buffered_short_code_dot_prod_11),
	.din_2_i(buffered_short_code_dot_prod_19),
	.din_3_i(buffered_short_code_dot_prod_27),	
	.din_4_i(buffered_short_code_dot_prod_35),
	.din_5_i(buffered_short_code_dot_prod_43),
	.din_6_i(buffered_short_code_dot_prod_51),
	.din_7_i(buffered_short_code_dot_prod_59),	
	.din_8_i(filtered_short_code_dot_prod_3),
	.din_9_i(filtered_short_code_dot_prod_11),
	.din_10_i(filtered_short_code_dot_prod_19),
	.din_11_i(filtered_short_code_dot_prod_27),	
	.din_12_i(filtered_short_code_dot_prod_35),
	.din_13_i(filtered_short_code_dot_prod_43),
	.din_14_i(filtered_short_code_dot_prod_51),
	.din_15_i(filtered_short_code_dot_prod_59),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_3)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_4),
	.din_1_i(buffered_short_code_dot_prod_12),
	.din_2_i(buffered_short_code_dot_prod_20),
	.din_3_i(buffered_short_code_dot_prod_28),	
	.din_4_i(buffered_short_code_dot_prod_36),
	.din_5_i(buffered_short_code_dot_prod_44),
	.din_6_i(buffered_short_code_dot_prod_52),
	.din_7_i(buffered_short_code_dot_prod_60),	
	.din_8_i(filtered_short_code_dot_prod_4),
	.din_9_i(filtered_short_code_dot_prod_12),
	.din_10_i(filtered_short_code_dot_prod_20),
	.din_11_i(filtered_short_code_dot_prod_28),	
	.din_12_i(filtered_short_code_dot_prod_36),
	.din_13_i(filtered_short_code_dot_prod_44),
	.din_14_i(filtered_short_code_dot_prod_52),
	.din_15_i(filtered_short_code_dot_prod_60),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_4)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_5),
	.din_1_i(buffered_short_code_dot_prod_13),
	.din_2_i(buffered_short_code_dot_prod_21),
	.din_3_i(buffered_short_code_dot_prod_29),	
	.din_4_i(buffered_short_code_dot_prod_37),
	.din_5_i(buffered_short_code_dot_prod_45),
	.din_6_i(buffered_short_code_dot_prod_53),
	.din_7_i(buffered_short_code_dot_prod_61),	
	.din_8_i(filtered_short_code_dot_prod_5),
	.din_9_i(filtered_short_code_dot_prod_13),
	.din_10_i(filtered_short_code_dot_prod_21),
	.din_11_i(filtered_short_code_dot_prod_29),	
	.din_12_i(filtered_short_code_dot_prod_37),
	.din_13_i(filtered_short_code_dot_prod_45),
	.din_14_i(filtered_short_code_dot_prod_53),
	.din_15_i(filtered_short_code_dot_prod_61),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_5)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_6),
	.din_1_i(buffered_short_code_dot_prod_14),
	.din_2_i(buffered_short_code_dot_prod_22),
	.din_3_i(buffered_short_code_dot_prod_30),	
	.din_4_i(buffered_short_code_dot_prod_38),
	.din_5_i(buffered_short_code_dot_prod_46),
	.din_6_i(buffered_short_code_dot_prod_54),
	.din_7_i(buffered_short_code_dot_prod_62),	
	.din_8_i(filtered_short_code_dot_prod_6),
	.din_9_i(filtered_short_code_dot_prod_14),
	.din_10_i(filtered_short_code_dot_prod_22),
	.din_11_i(filtered_short_code_dot_prod_30),	
	.din_12_i(filtered_short_code_dot_prod_38),
	.din_13_i(filtered_short_code_dot_prod_46),
	.din_14_i(filtered_short_code_dot_prod_54),
	.din_15_i(filtered_short_code_dot_prod_62),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_6)
    );
Mux_16I1O_32b_dly inst_exact_short_code_dot_prod_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_short_code_dot_prod_7),
	.din_1_i(buffered_short_code_dot_prod_15),
	.din_2_i(buffered_short_code_dot_prod_23),
	.din_3_i(buffered_short_code_dot_prod_31),	
	.din_4_i(buffered_short_code_dot_prod_39),
	.din_5_i(buffered_short_code_dot_prod_47),
	.din_6_i(buffered_short_code_dot_prod_55),
	.din_7_i(buffered_short_code_dot_prod_63),	
	.din_8_i(filtered_short_code_dot_prod_7),
	.din_9_i(filtered_short_code_dot_prod_15),
	.din_10_i(filtered_short_code_dot_prod_23),
	.din_11_i(filtered_short_code_dot_prod_31),	
	.din_12_i(filtered_short_code_dot_prod_39),
	.din_13_i(filtered_short_code_dot_prod_47),
	.din_14_i(filtered_short_code_dot_prod_55),
	.din_15_i(filtered_short_code_dot_prod_63),	 
    .sel_i({mode_i[1],vec_sel[2:0]}),
    .dout_o(exact_short_code_dot_prod_7)
    );
	
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_0),
	.in_1_i(float_long_code_dot_prod_8),
	.in_2_i(float_long_code_dot_prod_16),
	.in_3_i(float_long_code_dot_prod_24),
	.in_4_i(float_long_code_dot_prod_32),
	.in_5_i(float_long_code_dot_prod_40),
	.in_6_i(float_long_code_dot_prod_48),
	.in_7_i(float_long_code_dot_prod_56),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_0)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_1),
	.in_1_i(float_long_code_dot_prod_9),
	.in_2_i(float_long_code_dot_prod_17),
	.in_3_i(float_long_code_dot_prod_25),
	.in_4_i(float_long_code_dot_prod_33),
	.in_5_i(float_long_code_dot_prod_41),
	.in_6_i(float_long_code_dot_prod_49),
	.in_7_i(float_long_code_dot_prod_57),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_1)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_2),
	.in_1_i(float_long_code_dot_prod_10),
	.in_2_i(float_long_code_dot_prod_18),
	.in_3_i(float_long_code_dot_prod_26),
	.in_4_i(float_long_code_dot_prod_34),
	.in_5_i(float_long_code_dot_prod_42),
	.in_6_i(float_long_code_dot_prod_50),
	.in_7_i(float_long_code_dot_prod_58),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_2)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_3),
	.in_1_i(float_long_code_dot_prod_11),
	.in_2_i(float_long_code_dot_prod_19),
	.in_3_i(float_long_code_dot_prod_27),
	.in_4_i(float_long_code_dot_prod_35),
	.in_5_i(float_long_code_dot_prod_43),
	.in_6_i(float_long_code_dot_prod_51),
	.in_7_i(float_long_code_dot_prod_59),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_3)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_4),
	.in_1_i(float_long_code_dot_prod_12),
	.in_2_i(float_long_code_dot_prod_20),
	.in_3_i(float_long_code_dot_prod_28),
	.in_4_i(float_long_code_dot_prod_36),
	.in_5_i(float_long_code_dot_prod_44),
	.in_6_i(float_long_code_dot_prod_52),
	.in_7_i(float_long_code_dot_prod_60),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_4)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_5),
	.in_1_i(float_long_code_dot_prod_13),
	.in_2_i(float_long_code_dot_prod_21),
	.in_3_i(float_long_code_dot_prod_29),
	.in_4_i(float_long_code_dot_prod_37),
	.in_5_i(float_long_code_dot_prod_45),
	.in_6_i(float_long_code_dot_prod_53),
	.in_7_i(float_long_code_dot_prod_61),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_5)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_6),
	.in_1_i(float_long_code_dot_prod_14),
	.in_2_i(float_long_code_dot_prod_22),
	.in_3_i(float_long_code_dot_prod_30),
	.in_4_i(float_long_code_dot_prod_38),
	.in_5_i(float_long_code_dot_prod_46),
	.in_6_i(float_long_code_dot_prod_54),
	.in_7_i(float_long_code_dot_prod_62),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_6)	 
    );
Mux_8I1O_32b_dly inst_exact_long_code_dot_prod_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(float_long_code_dot_prod_7),
	.in_1_i(float_long_code_dot_prod_15),
	.in_2_i(float_long_code_dot_prod_23),
	.in_3_i(float_long_code_dot_prod_31),
	.in_4_i(float_long_code_dot_prod_39),
	.in_5_i(float_long_code_dot_prod_47),
	.in_6_i(float_long_code_dot_prod_55),
	.in_7_i(float_long_code_dot_prod_63),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_long_code_dot_prod_7)	 
    );

Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_0),
	.in_1_i(filtered_pre_cmptd_coef_8),
	.in_2_i(filtered_pre_cmptd_coef_16),
	.in_3_i(filtered_pre_cmptd_coef_24),
	.in_4_i(filtered_pre_cmptd_coef_32),
	.in_5_i(filtered_pre_cmptd_coef_40),
	.in_6_i(filtered_pre_cmptd_coef_48),
	.in_7_i(filtered_pre_cmptd_coef_56),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_0)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_1),
	.in_1_i(filtered_pre_cmptd_coef_9),
	.in_2_i(filtered_pre_cmptd_coef_17),
	.in_3_i(filtered_pre_cmptd_coef_25),
	.in_4_i(filtered_pre_cmptd_coef_33),
	.in_5_i(filtered_pre_cmptd_coef_41),
	.in_6_i(filtered_pre_cmptd_coef_49),
	.in_7_i(filtered_pre_cmptd_coef_57),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_1)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_2),
	.in_1_i(filtered_pre_cmptd_coef_10),
	.in_2_i(filtered_pre_cmptd_coef_18),
	.in_3_i(filtered_pre_cmptd_coef_26),
	.in_4_i(filtered_pre_cmptd_coef_34),
	.in_5_i(filtered_pre_cmptd_coef_42),
	.in_6_i(filtered_pre_cmptd_coef_50),
	.in_7_i(filtered_pre_cmptd_coef_58),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_2)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_3),
	.in_1_i(filtered_pre_cmptd_coef_11),
	.in_2_i(filtered_pre_cmptd_coef_19),
	.in_3_i(filtered_pre_cmptd_coef_27),
	.in_4_i(filtered_pre_cmptd_coef_35),
	.in_5_i(filtered_pre_cmptd_coef_43),
	.in_6_i(filtered_pre_cmptd_coef_51),
	.in_7_i(filtered_pre_cmptd_coef_59),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_3)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_4),
	.in_1_i(filtered_pre_cmptd_coef_12),
	.in_2_i(filtered_pre_cmptd_coef_20),
	.in_3_i(filtered_pre_cmptd_coef_28),
	.in_4_i(filtered_pre_cmptd_coef_36),
	.in_5_i(filtered_pre_cmptd_coef_44),
	.in_6_i(filtered_pre_cmptd_coef_52),
	.in_7_i(filtered_pre_cmptd_coef_60),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_4)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_5),
	.in_1_i(filtered_pre_cmptd_coef_13),
	.in_2_i(filtered_pre_cmptd_coef_21),
	.in_3_i(filtered_pre_cmptd_coef_29),
	.in_4_i(filtered_pre_cmptd_coef_37),
	.in_5_i(filtered_pre_cmptd_coef_45),
	.in_6_i(filtered_pre_cmptd_coef_53),
	.in_7_i(filtered_pre_cmptd_coef_61),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_5)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_6),
	.in_1_i(filtered_pre_cmptd_coef_14),
	.in_2_i(filtered_pre_cmptd_coef_22),
	.in_3_i(filtered_pre_cmptd_coef_30),
	.in_4_i(filtered_pre_cmptd_coef_38),
	.in_5_i(filtered_pre_cmptd_coef_46),
	.in_6_i(filtered_pre_cmptd_coef_54),
	.in_7_i(filtered_pre_cmptd_coef_62),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_6)	 
    );
Mux_8I1O_96b_dly inst_exact_pre_cmptd_coef_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(filtered_pre_cmptd_coef_7),
	.in_1_i(filtered_pre_cmptd_coef_15),
	.in_2_i(filtered_pre_cmptd_coef_23),
	.in_3_i(filtered_pre_cmptd_coef_31),
	.in_4_i(filtered_pre_cmptd_coef_39),
	.in_5_i(filtered_pre_cmptd_coef_47),
	.in_6_i(filtered_pre_cmptd_coef_55),
	.in_7_i(filtered_pre_cmptd_coef_63),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_pre_cmptd_coef_7)	 
    );

    assign exact_Dist_Calt_PE_0_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_0[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_0_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_0[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_0_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_0[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_1_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_1[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_1_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_1[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_1_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_1[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_2_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_2[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_2_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_2[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_2_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_2[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_3_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_3[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_3_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_3[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_3_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_3[95:64] : buffered_pre_cmptd_coef_4;	
    assign exact_Dist_Calt_PE_4_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_4[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_4_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_4[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_4_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_4[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_5_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_5[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_5_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_5[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_5_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_5[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_6_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_6[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_6_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_6[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_6_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_6[95:64] : buffered_pre_cmptd_coef_4;
    assign exact_Dist_Calt_PE_7_coef_2 = mode_i[1] ? exact_pre_cmptd_coef_7[31:0]  : buffered_pre_cmptd_coef_2;
    assign exact_Dist_Calt_PE_7_coef_3 = mode_i[1] ? exact_pre_cmptd_coef_7[63:32] : buffered_pre_cmptd_coef_3;
    assign exact_Dist_Calt_PE_7_coef_4 = mode_i[1] ? exact_pre_cmptd_coef_7[95:64] : buffered_pre_cmptd_coef_4;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_0_vld_inst (
      .Q(exact_dist_0_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[0] & long_eof_dly_28[0])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_1_vld_inst (
      .Q(exact_dist_1_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[1] & long_eof_dly_28[1])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_2_vld_inst (
      .Q(exact_dist_2_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[2] & long_eof_dly_28[2])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_3_vld_inst (
      .Q(exact_dist_3_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[3] & long_eof_dly_28[3])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_4_vld_inst (
      .Q(exact_dist_4_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[4] & long_eof_dly_28[4])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_5_vld_inst (
      .Q(exact_dist_5_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[5] & long_eof_dly_28[5])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_6_vld_inst (
      .Q(exact_dist_6_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[6] & long_eof_dly_28[6])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_7_vld_inst (
      .Q(exact_dist_7_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[7] & long_eof_dly_28[7])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_8_vld_inst (
      .Q(exact_dist_8_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[8] & long_eof_dly_28[8])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_9_vld_inst (
      .Q(exact_dist_9_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[9] & long_eof_dly_28[9])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_10_vld_inst (
      .Q(exact_dist_10_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[10] & long_eof_dly_28[10])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_11_vld_inst (
      .Q(exact_dist_11_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[11] & long_eof_dly_28[11])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_12_vld_inst (
      .Q(exact_dist_12_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[12] & long_eof_dly_28[12])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_13_vld_inst (
      .Q(exact_dist_13_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[13] & long_eof_dly_28[13])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_14_vld_inst (
      .Q(exact_dist_14_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[14] & long_eof_dly_28[14])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_15_vld_inst (
      .Q(exact_dist_15_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[15] & long_eof_dly_28[15])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_16_vld_inst (
      .Q(exact_dist_16_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[16] & long_eof_dly_28[16])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_17_vld_inst (
      .Q(exact_dist_17_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[17] & long_eof_dly_28[17])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_18_vld_inst (
      .Q(exact_dist_18_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[18] & long_eof_dly_28[18])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_19_vld_inst (
      .Q(exact_dist_19_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[19] & long_eof_dly_28[19])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_20_vld_inst (
      .Q(exact_dist_20_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[20] & long_eof_dly_28[20])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_21_vld_inst (
      .Q(exact_dist_21_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[21] & long_eof_dly_28[21])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_22_vld_inst (
      .Q(exact_dist_22_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[22] & long_eof_dly_28[22])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_23_vld_inst (
      .Q(exact_dist_23_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[23] & long_eof_dly_28[23])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_24_vld_inst (
      .Q(exact_dist_24_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[24] & long_eof_dly_28[24])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_25_vld_inst (
      .Q(exact_dist_25_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[25] & long_eof_dly_28[25])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_26_vld_inst (
      .Q(exact_dist_26_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[26] & long_eof_dly_28[26])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_27_vld_inst (
      .Q(exact_dist_27_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[27] & long_eof_dly_28[27])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_28_vld_inst (
      .Q(exact_dist_28_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[28] & long_eof_dly_28[28])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_29_vld_inst (
      .Q(exact_dist_29_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[29] & long_eof_dly_28[29])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_30_vld_inst (
      .Q(exact_dist_30_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[30] & long_eof_dly_28[30])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_31_vld_inst (
      .Q(exact_dist_31_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[31] & long_eof_dly_28[31])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_32_vld_inst (
      .Q(exact_dist_32_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[32] & long_eof_dly_28[32])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_33_vld_inst (
      .Q(exact_dist_33_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[33] & long_eof_dly_28[33])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_34_vld_inst (
      .Q(exact_dist_34_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[34] & long_eof_dly_28[34])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_35_vld_inst (
      .Q(exact_dist_35_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[35] & long_eof_dly_28[35])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_36_vld_inst (
      .Q(exact_dist_36_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[36] & long_eof_dly_28[36])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_37_vld_inst (
      .Q(exact_dist_37_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[37] & long_eof_dly_28[37])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_38_vld_inst (
      .Q(exact_dist_38_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[38] & long_eof_dly_28[38])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_39_vld_inst (
      .Q(exact_dist_39_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[39] & long_eof_dly_28[39])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_40_vld_inst (
      .Q(exact_dist_40_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[40] & long_eof_dly_28[40])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_41_vld_inst (
      .Q(exact_dist_41_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[41] & long_eof_dly_28[41])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_42_vld_inst (
      .Q(exact_dist_42_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[42] & long_eof_dly_28[42])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_43_vld_inst (
      .Q(exact_dist_43_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[43] & long_eof_dly_28[43])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_44_vld_inst (
      .Q(exact_dist_44_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[44] & long_eof_dly_28[44])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_45_vld_inst (
      .Q(exact_dist_45_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[45] & long_eof_dly_28[45])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_46_vld_inst (
      .Q(exact_dist_46_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[46] & long_eof_dly_28[46])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_47_vld_inst (
      .Q(exact_dist_47_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[47] & long_eof_dly_28[47])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_48_vld_inst (
      .Q(exact_dist_48_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[48] & long_eof_dly_28[48])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_49_vld_inst (
      .Q(exact_dist_49_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[49] & long_eof_dly_28[49])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_50_vld_inst (
      .Q(exact_dist_50_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[50] & long_eof_dly_28[50])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_51_vld_inst (
      .Q(exact_dist_1_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[51] & long_eof_dly_28[51])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_52_vld_inst (
      .Q(exact_dist_52_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[52] & long_eof_dly_28[52])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_53_vld_inst (
      .Q(exact_dist_53_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[53] & long_eof_dly_28[53])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_54_vld_inst (
      .Q(exact_dist_54_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[54] & long_eof_dly_28[54])       // Data input
   );	   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_55_vld_inst (
      .Q(exact_dist_55_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[55] & long_eof_dly_28[55])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_56_vld_inst (
      .Q(exact_dist_56_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[56] & long_eof_dly_28[56])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_57_vld_inst (
      .Q(exact_dist_57_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[57] & long_eof_dly_28[57])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_58_vld_inst (
      .Q(exact_dist_58_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[58] & long_eof_dly_28[58])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_59_vld_inst (
      .Q(exact_dist_59_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[59] & long_eof_dly_28[59])       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_60_vld_inst (
      .Q(exact_dist_60_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[60] & long_eof_dly_28[60])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_61_vld_inst (
      .Q(exact_dist_61_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[61] & long_eof_dly_28[61])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_62_vld_inst (
      .Q(exact_dist_62_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[62] & long_eof_dly_28[62])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) exact_dist_63_vld_inst (
      .Q(exact_dist_63_vld),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(long_vld_dly_28[63] & long_eof_dly_28[63])       // Data input
   );	   

cnt_4b inst_vec_sel (
    .CLK(clk_i),    // input wire CLK
    .CE(vec_sel_ce),      // input wire CE
    .SCLR(rst_i | vec_sel_clr),  // input wire SCLR
    .Q(vec_sel)        // output wire [3 : 0] Q
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_1_inst (
      .Q(vec_sel_clr_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_2_inst (
      .Q(vec_sel_clr_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_1)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_3_inst (
      .Q(vec_sel_clr_dly_3),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_2)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_4_inst (
      .Q(vec_sel_clr_dly_4),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_3)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_5_inst (
      .Q(vec_sel_clr_dly_5),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_4)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_6_inst (
      .Q(vec_sel_clr_dly_6),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_5)       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) vec_sel_clr_dly_7_inst (
      .Q(vec_sel_clr_dly_7),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(vec_sel_clr_dly_6)       // Data input
   );	
   
    assign vec_sel_ce = (vec_sel_clr_dly_1 | vec_sel_clr_dly_2 | vec_sel_clr_dly_3 | vec_sel_clr_dly_4 | 
	                     vec_sel_clr_dly_5 | vec_sel_clr_dly_6 | vec_sel_clr_dly_7);
						 
	assign vec_sel_clr = | (long_vld_dly_28 & long_eof_dly_28);

Mux_8I1O_1b_dly inst_exact_dist_mod0_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_0_vld),
	.in_1_i(exact_dist_8_vld),
	.in_2_i(exact_dist_16_vld),
	.in_3_i(exact_dist_24_vld),
	.in_4_i(exact_dist_32_vld),
	.in_5_i(exact_dist_40_vld),
	.in_6_i(exact_dist_48_vld),
	.in_7_i(exact_dist_56_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod0_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod1_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_1_vld),
	.in_1_i(exact_dist_9_vld),
	.in_2_i(exact_dist_17_vld),
	.in_3_i(exact_dist_25_vld),
	.in_4_i(exact_dist_33_vld),
	.in_5_i(exact_dist_41_vld),
	.in_6_i(exact_dist_49_vld),
	.in_7_i(exact_dist_57_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod1_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod2_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_2_vld),
	.in_1_i(exact_dist_10_vld),
	.in_2_i(exact_dist_18_vld),
	.in_3_i(exact_dist_26_vld),
	.in_4_i(exact_dist_34_vld),
	.in_5_i(exact_dist_42_vld),
	.in_6_i(exact_dist_50_vld),
	.in_7_i(exact_dist_58_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod2_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod3_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_3_vld),
	.in_1_i(exact_dist_11_vld),
	.in_2_i(exact_dist_19_vld),
	.in_3_i(exact_dist_27_vld),
	.in_4_i(exact_dist_35_vld),
	.in_5_i(exact_dist_43_vld),
	.in_6_i(exact_dist_51_vld),
	.in_7_i(exact_dist_59_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod3_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod4_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_4_vld),
	.in_1_i(exact_dist_12_vld),
	.in_2_i(exact_dist_20_vld),
	.in_3_i(exact_dist_28_vld),
	.in_4_i(exact_dist_36_vld),
	.in_5_i(exact_dist_44_vld),
	.in_6_i(exact_dist_52_vld),
	.in_7_i(exact_dist_60_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod4_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod5_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_5_vld),
	.in_1_i(exact_dist_13_vld),
	.in_2_i(exact_dist_21_vld),
	.in_3_i(exact_dist_29_vld),
	.in_4_i(exact_dist_37_vld),
	.in_5_i(exact_dist_45_vld),
	.in_6_i(exact_dist_53_vld),
	.in_7_i(exact_dist_61_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod5_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod6_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_6_vld),
	.in_1_i(exact_dist_14_vld),
	.in_2_i(exact_dist_22_vld),
	.in_3_i(exact_dist_30_vld),
	.in_4_i(exact_dist_38_vld),
	.in_5_i(exact_dist_46_vld),
	.in_6_i(exact_dist_54_vld),
	.in_7_i(exact_dist_62_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod6_vld)	 
    );
Mux_8I1O_1b_dly inst_exact_dist_mod7_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i(exact_dist_7_vld),
	.in_1_i(exact_dist_15_vld),
	.in_2_i(exact_dist_23_vld),
	.in_3_i(exact_dist_31_vld),
	.in_4_i(exact_dist_39_vld),
	.in_5_i(exact_dist_47_vld),
	.in_6_i(exact_dist_55_vld),
	.in_7_i(exact_dist_63_vld),	 
	.sel_i(vec_sel[2:0]),
	.out_o(exact_dist_mod7_vld)	 
    );

DLY_45_8b inst_exact_dist_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({exact_dist_mod7_vld,exact_dist_mod6_vld,exact_dist_mod5_vld,exact_dist_mod4_vld,
	       exact_dist_mod3_vld,exact_dist_mod2_vld,exact_dist_mod1_vld,exact_dist_mod0_vld}),
	.out_o(exact_dist_vld_o)
    );
   
Mux_16I1O_32b_dly inst_exact_vec_ID_0 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_0_ID),
	.din_1_i(buffered_vec_8_ID),
	.din_2_i(buffered_vec_16_ID),
	.din_3_i(buffered_vec_24_ID),
	.din_4_i(buffered_vec_32_ID),
	.din_5_i(buffered_vec_40_ID),
	.din_6_i(buffered_vec_48_ID),
	.din_7_i(buffered_vec_56_ID),	
	.din_8_i(filtered_vec_0_ID),
	.din_9_i(filtered_vec_8_ID),
	.din_10_i(filtered_vec_16_ID),
	.din_11_i(filtered_vec_24_ID),	
	.din_12_i(filtered_vec_32_ID),
	.din_13_i(filtered_vec_40_ID),
	.din_14_i(filtered_vec_48_ID),
	.din_15_i(filtered_vec_56_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_0)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_1_ID),
	.din_1_i(buffered_vec_9_ID),
	.din_2_i(buffered_vec_17_ID),
	.din_3_i(buffered_vec_25_ID),
	.din_4_i(buffered_vec_33_ID),
	.din_5_i(buffered_vec_41_ID),
	.din_6_i(buffered_vec_49_ID),
	.din_7_i(buffered_vec_57_ID),	 
	.din_8_i(filtered_vec_1_ID),
	.din_9_i(filtered_vec_9_ID),
	.din_10_i(filtered_vec_17_ID),
	.din_11_i(filtered_vec_25_ID),	
	.din_12_i(filtered_vec_33_ID),
	.din_13_i(filtered_vec_41_ID),
	.din_14_i(filtered_vec_49_ID),
	.din_15_i(filtered_vec_57_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_1)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_2_ID),
	.din_1_i(buffered_vec_10_ID),
	.din_2_i(buffered_vec_18_ID),
	.din_3_i(buffered_vec_26_ID),
	.din_4_i(buffered_vec_34_ID),
	.din_5_i(buffered_vec_42_ID),
	.din_6_i(buffered_vec_50_ID),
	.din_7_i(buffered_vec_58_ID),	 
	.din_8_i(filtered_vec_2_ID),
	.din_9_i(filtered_vec_10_ID),
	.din_10_i(filtered_vec_18_ID),
	.din_11_i(filtered_vec_26_ID),	
	.din_12_i(filtered_vec_34_ID),
	.din_13_i(filtered_vec_42_ID),
	.din_14_i(filtered_vec_50_ID),
	.din_15_i(filtered_vec_58_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_2)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_3_ID),
	.din_1_i(buffered_vec_11_ID),
	.din_2_i(buffered_vec_19_ID),
	.din_3_i(buffered_vec_27_ID),
	.din_4_i(buffered_vec_35_ID),
	.din_5_i(buffered_vec_43_ID),
	.din_6_i(buffered_vec_51_ID),
	.din_7_i(buffered_vec_59_ID),	 
	.din_8_i(filtered_vec_3_ID),
	.din_9_i(filtered_vec_11_ID),
	.din_10_i(filtered_vec_19_ID),
	.din_11_i(filtered_vec_27_ID),	
	.din_12_i(filtered_vec_35_ID),
	.din_13_i(filtered_vec_43_ID),
	.din_14_i(filtered_vec_51_ID),
	.din_15_i(filtered_vec_59_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_3)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_4_ID),
	.din_1_i(buffered_vec_12_ID),
	.din_2_i(buffered_vec_20_ID),
	.din_3_i(buffered_vec_28_ID),
	.din_4_i(buffered_vec_36_ID),
	.din_5_i(buffered_vec_44_ID),
	.din_6_i(buffered_vec_52_ID),
	.din_7_i(buffered_vec_60_ID),	 
	.din_8_i(filtered_vec_4_ID),
	.din_9_i(filtered_vec_12_ID),
	.din_10_i(filtered_vec_20_ID),
	.din_11_i(filtered_vec_28_ID),	
	.din_12_i(filtered_vec_36_ID),
	.din_13_i(filtered_vec_44_ID),
	.din_14_i(filtered_vec_52_ID),
	.din_15_i(filtered_vec_60_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_4)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_5 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_5_ID),
	.din_1_i(buffered_vec_13_ID),
	.din_2_i(buffered_vec_21_ID),
	.din_3_i(buffered_vec_29_ID),
	.din_4_i(buffered_vec_37_ID),
	.din_5_i(buffered_vec_45_ID),
	.din_6_i(buffered_vec_53_ID),
	.din_7_i(buffered_vec_61_ID),	 
	.din_8_i(filtered_vec_5_ID),
	.din_9_i(filtered_vec_13_ID),
	.din_10_i(filtered_vec_21_ID),
	.din_11_i(filtered_vec_29_ID),	
	.din_12_i(filtered_vec_37_ID),
	.din_13_i(filtered_vec_45_ID),
	.din_14_i(filtered_vec_53_ID),
	.din_15_i(filtered_vec_61_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_5)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_6 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_6_ID),
	.din_1_i(buffered_vec_14_ID),
	.din_2_i(buffered_vec_22_ID),
	.din_3_i(buffered_vec_30_ID),
	.din_4_i(buffered_vec_38_ID),
	.din_5_i(buffered_vec_46_ID),
	.din_6_i(buffered_vec_54_ID),
	.din_7_i(buffered_vec_62_ID),	 
	.din_8_i(filtered_vec_6_ID),
	.din_9_i(filtered_vec_14_ID),
	.din_10_i(filtered_vec_22_ID),
	.din_11_i(filtered_vec_30_ID),	
	.din_12_i(filtered_vec_38_ID),
	.din_13_i(filtered_vec_46_ID),
	.din_14_i(filtered_vec_54_ID),
	.din_15_i(filtered_vec_62_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_6)	 
    );
Mux_16I1O_32b_dly inst_exact_vec_ID_7 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(buffered_vec_7_ID),
	.din_1_i(buffered_vec_15_ID),
	.din_2_i(buffered_vec_23_ID),
	.din_3_i(buffered_vec_31_ID),
	.din_4_i(buffered_vec_39_ID),
	.din_5_i(buffered_vec_47_ID),
	.din_6_i(buffered_vec_55_ID),
	.din_7_i(buffered_vec_63_ID),	 
	.din_8_i(filtered_vec_7_ID),
	.din_9_i(filtered_vec_15_ID),
	.din_10_i(filtered_vec_23_ID),
	.din_11_i(filtered_vec_31_ID),	
	.din_12_i(filtered_vec_39_ID),
	.din_13_i(filtered_vec_47_ID),
	.din_14_i(filtered_vec_55_ID),
	.din_15_i(filtered_vec_63_ID),		
	.sel_i({mode_i[1],vec_sel[2:0]}),
	.out_o(exact_vec_ID_7)	 
    );

DLY_45_32b inst_exact_dist_0_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_0),
	.out_o(exact_dist_0_o[63:32])
    );
DLY_45_32b inst_exact_dist_1_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_1),
	.out_o(exact_dist_1_o[63:32])
    );
DLY_45_32b inst_exact_dist_2_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_2),
	.out_o(exact_dist_2_o[63:32])
    );
DLY_45_32b inst_exact_dist_3_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_3),
	.out_o(exact_dist_3_o[63:32])
    );
DLY_45_32b inst_exact_dist_4_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_4),
	.out_o(exact_dist_4_o[63:32])
    );
DLY_45_32b inst_exact_dist_5_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_5),
	.out_o(exact_dist_5_o[63:32])
    );
DLY_45_32b inst_exact_dist_6_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_6),
	.out_o(exact_dist_6_o[63:32])
    );
DLY_45_32b inst_exact_dist_7_ID (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(exact_vec_ID_7),
	.out_o(exact_dist_7_o[63:32])
    );
	
	// Latency = 45
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_0 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_0[31:0]),
	.vec_factor_3_i(exact_vec_factor_0[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_0_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_0_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_0_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_0),
	.long_code_dot_prod_i(exact_long_code_dot_prod_0),
	.exact_dist_o(exact_dist_0_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_1 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_1[31:0]),
	.vec_factor_3_i(exact_vec_factor_1[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_1_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_1_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_1_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_1),
	.long_code_dot_prod_i(exact_long_code_dot_prod_1),
	.exact_dist_o(exact_dist_1_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_2 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_2[31:0]),
	.vec_factor_3_i(exact_vec_factor_2[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_2_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_2_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_2_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_2),
	.long_code_dot_prod_i(exact_long_code_dot_prod_2),
	.exact_dist_o(exact_dist_2_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_3 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_3[31:0]),
	.vec_factor_3_i(exact_vec_factor_3[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_3_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_3_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_3_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_3),
	.long_code_dot_prod_i(exact_long_code_dot_prod_3),
	.exact_dist_o(exact_dist_3_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_4 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_4[31:0]),
	.vec_factor_3_i(exact_vec_factor_4[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_4_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_4_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_4_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_4),
	.long_code_dot_prod_i(exact_long_code_dot_prod_4),
	.exact_dist_o(exact_dist_4_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_5 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_5[31:0]),
	.vec_factor_3_i(exact_vec_factor_5[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_5_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_5_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_5_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_5),
	.long_code_dot_prod_i(exact_long_code_dot_prod_5),
	.exact_dist_o(exact_dist_5_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_6 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_6[31:0]),
	.vec_factor_3_i(exact_vec_factor_6[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_6_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_6_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_6_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_6),
	.long_code_dot_prod_i(exact_long_code_dot_prod_6),
	.exact_dist_o(exact_dist_6_o[31:0])
    );
Exact_Dist_Calt_PE inst_Exact_Dist_Calt_PE_7 (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_factor_2_i(exact_vec_factor_7[31:0]),
	.vec_factor_3_i(exact_vec_factor_7[63:32]),
	.coef_2_i(exact_Dist_Calt_PE_7_coef_2),
	.coef_3_i(exact_Dist_Calt_PE_7_coef_3),
	.coef_4_i(exact_Dist_Calt_PE_7_coef_4),
	.short_code_dot_prod_i(exact_short_code_dot_prod_7),
	.long_code_dot_prod_i(exact_long_code_dot_prod_7),
	.exact_dist_o(exact_dist_7_o[31:0])
    );
	
endmodule
