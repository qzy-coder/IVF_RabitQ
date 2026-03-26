`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/04 09:52:18
// Design Name: 
// Module Name: IVF_ExRabitQ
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
module IVF_ExRabitQ(
    clk_i,
	hbm_clk_i,
	
	rst_i,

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
	top_9_out_o	    	
    );

    input  clk_i;
	input  hbm_clk_i;
	input  rst_i;

    output top_out_vld_o;
    // ID + Dist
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
	
	// Max dimension: 3072 = 128 * 24
	
    parameter Nprobe_NUM   =  5'h1e,
	          Query_NUM    =  9'h100, //default: 256
	          Centroid_NUM = 16'h0400,//default: 1024
	          Vector_DIM   = 16'h0080,//default: 128
              PCA_NUM      = 16'h0080;//default: 128


    // 2048 centroids
    // 2k * 128 * 32
    wire   [10:0] centroid_RAM_addr;
	
	wire   [4095:0] centroid_RAM_din;
	wire   [4095:0] centroid_RAM_dout;
	
	wire   centroid_RAM_wr_en;
	
	// 512 * 128
    wire   [8:0] query_RAM_rd_addr;
	wire   [8:0] query_RAM_wr_addr;
	
	wire   [4095:0] query_RAM_din;
	wire   [4095:0] query_RAM_dout;
	
	wire   query_RAM_wr_en;

    wire   [15:0] centroid_id;
	wire   [4:0]  centroid_dim_num; 
	
	wire   centroid_id_vld;
    wire   centroid_vld;
	wire   centroid_sof;
	wire   centroid_eof;

    wire   [15:0] centroid_id_dly_3;
	wire   [4:0]  centroid_dim_num_dly_3;
    wire   centroid_vld_dly_3;
	wire   centroid_sof_dly_3;
	wire   centroid_eof_dly_3;

    wire   [15:0] selected_cluster_id;
	wire   selected_cluster_id_vld;

    wire   [31:0] Euc_dist;
	wire   Euc_dist_vld;
    wire   [15:0] cluster_id; 

    wire   [3071:0] quant_query_0;// short code
    wire   [3071:0] quant_query_1;// long code	
	
	wire   [15:0] buffered_cluster_id;
	wire   [5:0]  buffered_id_index;//for HBM 
	
	wire   [31:0] buffered_coef_0;
	wire   [31:0] buffered_coef_1;
	wire   [31:0] buffered_coef_2;
	wire   [31:0] buffered_coef_3;
	wire   [31:0] buffered_coef_4;

    wire   [127:0] vec_0_short;
    wire   [127:0] vec_1_short;
    wire   [127:0] vec_2_short;
    wire   [127:0] vec_3_short;    
	wire   [127:0] vec_4_short;
    wire   [127:0] vec_5_short;
    wire   [127:0] vec_6_short;
    wire   [127:0] vec_7_short;
    wire   [127:0] vec_8_short;
    wire   [127:0] vec_9_short;	
    wire   [127:0] vec_10_short;
    wire   [127:0] vec_11_short;
    wire   [127:0] vec_12_short;
    wire   [127:0] vec_13_short;    
	wire   [127:0] vec_14_short;
    wire   [127:0] vec_15_short;
    wire   [127:0] vec_16_short;
    wire   [127:0] vec_17_short;
    wire   [127:0] vec_18_short;
    wire   [127:0] vec_19_short;	
    wire   [127:0] vec_20_short;
    wire   [127:0] vec_21_short;
    wire   [127:0] vec_22_short;
    wire   [127:0] vec_23_short;    
	wire   [127:0] vec_24_short;
    wire   [127:0] vec_25_short;
    wire   [127:0] vec_26_short;
    wire   [127:0] vec_27_short;
    wire   [127:0] vec_28_short;
    wire   [127:0] vec_29_short;	
    wire   [127:0] vec_30_short;
    wire   [127:0] vec_31_short;
    wire   [127:0] vec_32_short;
    wire   [127:0] vec_33_short;    
	wire   [127:0] vec_34_short;
    wire   [127:0] vec_35_short;
    wire   [127:0] vec_36_short;
    wire   [127:0] vec_37_short;
    wire   [127:0] vec_38_short;
    wire   [127:0] vec_39_short;	
    wire   [127:0] vec_40_short;
    wire   [127:0] vec_41_short;
    wire   [127:0] vec_42_short;
    wire   [127:0] vec_43_short;    
	wire   [127:0] vec_44_short;
    wire   [127:0] vec_45_short;
    wire   [127:0] vec_46_short;
    wire   [127:0] vec_47_short;
    wire   [127:0] vec_48_short;
    wire   [127:0] vec_49_short;	
    wire   [127:0] vec_50_short;
    wire   [127:0] vec_51_short;
    wire   [127:0] vec_52_short;
    wire   [127:0] vec_53_short;    
	wire   [127:0] vec_54_short;
    wire   [127:0] vec_55_short;
    wire   [127:0] vec_56_short;
    wire   [127:0] vec_57_short;
    wire   [127:0] vec_58_short;
    wire   [127:0] vec_59_short;	
    wire   [127:0] vec_60_short;
    wire   [127:0] vec_61_short;
    wire   [127:0] vec_62_short;
    wire   [127:0] vec_63_short; 

    wire   [127:0] vec_0_long;
    wire   [127:0] vec_1_long;
    wire   [127:0] vec_2_long;
    wire   [127:0] vec_3_long;    
	wire   [127:0] vec_4_long;
    wire   [127:0] vec_5_long;
    wire   [127:0] vec_6_long;
    wire   [127:0] vec_7_long;
    wire   [127:0] vec_8_long;
    wire   [127:0] vec_9_long;	
    wire   [127:0] vec_10_long;
    wire   [127:0] vec_11_long;
    wire   [127:0] vec_12_long;
    wire   [127:0] vec_13_long;    
	wire   [127:0] vec_14_long;
    wire   [127:0] vec_15_long;
    wire   [127:0] vec_16_long;
    wire   [127:0] vec_17_long;
    wire   [127:0] vec_18_long;
    wire   [127:0] vec_19_long;	
    wire   [127:0] vec_20_long;
    wire   [127:0] vec_21_long;
    wire   [127:0] vec_22_long;
    wire   [127:0] vec_23_long;    
	wire   [127:0] vec_24_long;
    wire   [127:0] vec_25_long;
    wire   [127:0] vec_26_long;
    wire   [127:0] vec_27_long;
    wire   [127:0] vec_28_long;
    wire   [127:0] vec_29_long;	
    wire   [127:0] vec_30_long;
    wire   [127:0] vec_31_long;
    wire   [127:0] vec_32_long;
    wire   [127:0] vec_33_long;    
	wire   [127:0] vec_34_long;
    wire   [127:0] vec_35_long;
    wire   [127:0] vec_36_long;
    wire   [127:0] vec_37_long;
    wire   [127:0] vec_38_long;
    wire   [127:0] vec_39_long;	
    wire   [127:0] vec_40_long;
    wire   [127:0] vec_41_long;
    wire   [127:0] vec_42_long;
    wire   [127:0] vec_43_long;    
	wire   [127:0] vec_44_long;
    wire   [127:0] vec_45_long;
    wire   [127:0] vec_46_long;
    wire   [127:0] vec_47_long;
    wire   [127:0] vec_48_long;
    wire   [127:0] vec_49_long;	
    wire   [127:0] vec_50_long;
    wire   [127:0] vec_51_long;
    wire   [127:0] vec_52_long;
    wire   [127:0] vec_53_long;    
	wire   [127:0] vec_54_long;
    wire   [127:0] vec_55_long;
    wire   [127:0] vec_56_long;
    wire   [127:0] vec_57_long;
    wire   [127:0] vec_58_long;
    wire   [127:0] vec_59_long;	
    wire   [127:0] vec_60_long;
    wire   [127:0] vec_61_long;
    wire   [127:0] vec_62_long;
    wire   [127:0] vec_63_long; 

    wire   [127:0] vec_0_factor;
    wire   [127:0] vec_1_factor;
    wire   [127:0] vec_2_factor;
    wire   [127:0] vec_3_factor;    
	wire   [127:0] vec_4_factor;
    wire   [127:0] vec_5_factor;
    wire   [127:0] vec_6_factor;
    wire   [127:0] vec_7_factor;
    wire   [127:0] vec_8_factor;
    wire   [127:0] vec_9_factor;	
    wire   [127:0] vec_10_factor;
    wire   [127:0] vec_11_factor;
    wire   [127:0] vec_12_factor;
    wire   [127:0] vec_13_factor;    
	wire   [127:0] vec_14_factor;
    wire   [127:0] vec_15_factor;
    wire   [127:0] vec_16_factor;
    wire   [127:0] vec_17_factor;
    wire   [127:0] vec_18_factor;
    wire   [127:0] vec_19_factor;	
    wire   [127:0] vec_20_factor;
    wire   [127:0] vec_21_factor;
    wire   [127:0] vec_22_factor;
    wire   [127:0] vec_23_factor;    
	wire   [127:0] vec_24_factor;
    wire   [127:0] vec_25_factor;
    wire   [127:0] vec_26_factor;
    wire   [127:0] vec_27_factor;
    wire   [127:0] vec_28_factor;
    wire   [127:0] vec_29_factor;	
    wire   [127:0] vec_30_factor;
    wire   [127:0] vec_31_factor;
    wire   [127:0] vec_32_factor;
    wire   [127:0] vec_33_factor;    
	wire   [127:0] vec_34_factor;
    wire   [127:0] vec_35_factor;
    wire   [127:0] vec_36_factor;
    wire   [127:0] vec_37_factor;
    wire   [127:0] vec_38_factor;
    wire   [127:0] vec_39_factor;	
    wire   [127:0] vec_40_factor;
    wire   [127:0] vec_41_factor;
    wire   [127:0] vec_42_factor;
    wire   [127:0] vec_43_factor;    
	wire   [127:0] vec_44_factor;
    wire   [127:0] vec_45_factor;
    wire   [127:0] vec_46_factor;
    wire   [127:0] vec_47_factor;
    wire   [127:0] vec_48_factor;
    wire   [127:0] vec_49_factor;	
    wire   [127:0] vec_50_factor;
    wire   [127:0] vec_51_factor;
    wire   [127:0] vec_52_factor;
    wire   [127:0] vec_53_factor;    
	wire   [127:0] vec_54_factor;
    wire   [127:0] vec_55_factor;
    wire   [127:0] vec_56_factor;
    wire   [127:0] vec_57_factor;
    wire   [127:0] vec_58_factor;
    wire   [127:0] vec_59_factor;	
    wire   [127:0] vec_60_factor;
    wire   [127:0] vec_61_factor;
    wire   [127:0] vec_62_factor;
    wire   [127:0] vec_63_factor; 

    wire   approx_dist_vld;
    wire   [31:0] approx_dist_0;
    wire   [31:0] approx_dist_1;
    wire   [31:0] approx_dist_2;
    wire   [31:0] approx_dist_3;
    wire   [31:0] approx_dist_4;
    wire   [31:0] approx_dist_5;
    wire   [31:0] approx_dist_6;
    wire   [31:0] approx_dist_7;
    wire   [31:0] approx_dist_8;
    wire   [31:0] approx_dist_9;
    wire   [31:0] approx_dist_10;
    wire   [31:0] approx_dist_11;
    wire   [31:0] approx_dist_12;
    wire   [31:0] approx_dist_13;
    wire   [31:0] approx_dist_14;
    wire   [31:0] approx_dist_15;
    wire   [31:0] approx_dist_16;
    wire   [31:0] approx_dist_17;
    wire   [31:0] approx_dist_18;
    wire   [31:0] approx_dist_19;
    wire   [31:0] approx_dist_20;
    wire   [31:0] approx_dist_21;
    wire   [31:0] approx_dist_22;
    wire   [31:0] approx_dist_23;
    wire   [31:0] approx_dist_24;
    wire   [31:0] approx_dist_25;
    wire   [31:0] approx_dist_26;
    wire   [31:0] approx_dist_27;
    wire   [31:0] approx_dist_28;
    wire   [31:0] approx_dist_29;
    wire   [31:0] approx_dist_30;
    wire   [31:0] approx_dist_31;
    wire   [31:0] approx_dist_32;
    wire   [31:0] approx_dist_33;
    wire   [31:0] approx_dist_34;
    wire   [31:0] approx_dist_35;
    wire   [31:0] approx_dist_36;
    wire   [31:0] approx_dist_37;
    wire   [31:0] approx_dist_38;
    wire   [31:0] approx_dist_39;
    wire   [31:0] approx_dist_40;
    wire   [31:0] approx_dist_41;
    wire   [31:0] approx_dist_42;
    wire   [31:0] approx_dist_43;
    wire   [31:0] approx_dist_44;
    wire   [31:0] approx_dist_45;
    wire   [31:0] approx_dist_46;
    wire   [31:0] approx_dist_47;
    wire   [31:0] approx_dist_48;
    wire   [31:0] approx_dist_49;
    wire   [31:0] approx_dist_50;
    wire   [31:0] approx_dist_51;
    wire   [31:0] approx_dist_52;
    wire   [31:0] approx_dist_53;
    wire   [31:0] approx_dist_54;
    wire   [31:0] approx_dist_55;
    wire   [31:0] approx_dist_56;
    wire   [31:0] approx_dist_57;
    wire   [31:0] approx_dist_58;
    wire   [31:0] approx_dist_59;
    wire   [31:0] approx_dist_60;
    wire   [31:0] approx_dist_61;
    wire   [31:0] approx_dist_62;
    wire   [31:0] approx_dist_63;

    wire   [63:0] filtered_info_vld;

    wire   [63:0] filtered_vec_ID_vld;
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

    wire   [63:0] filtered_vec_factor_vld; 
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

    wire   [63:0] filtered_short_code_dot_prod_vld;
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

    wire   [63:0] filtered_pre_cmptd_coef_vld; 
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

    wire   [31:0] saved_vec_0_ID; 
    wire   [31:0] saved_vec_1_ID; 
    wire   [31:0] saved_vec_2_ID; 
    wire   [31:0] saved_vec_3_ID; 
    wire   [31:0] saved_vec_4_ID; 
    wire   [31:0] saved_vec_5_ID; 
    wire   [31:0] saved_vec_6_ID; 
    wire   [31:0] saved_vec_7_ID; 
    wire   [31:0] saved_vec_8_ID; 
    wire   [31:0] saved_vec_9_ID; 
    wire   [31:0] saved_vec_10_ID; 
    wire   [31:0] saved_vec_11_ID; 
    wire   [31:0] saved_vec_12_ID; 
    wire   [31:0] saved_vec_13_ID; 
    wire   [31:0] saved_vec_14_ID; 
    wire   [31:0] saved_vec_15_ID; 
    wire   [31:0] saved_vec_16_ID; 
    wire   [31:0] saved_vec_17_ID; 
    wire   [31:0] saved_vec_18_ID; 
    wire   [31:0] saved_vec_19_ID; 
    wire   [31:0] saved_vec_20_ID; 
    wire   [31:0] saved_vec_21_ID; 
    wire   [31:0] saved_vec_22_ID; 
    wire   [31:0] saved_vec_23_ID; 
    wire   [31:0] saved_vec_24_ID; 
    wire   [31:0] saved_vec_25_ID; 
    wire   [31:0] saved_vec_26_ID; 
    wire   [31:0] saved_vec_27_ID; 
    wire   [31:0] saved_vec_28_ID; 
    wire   [31:0] saved_vec_29_ID; 
    wire   [31:0] saved_vec_30_ID; 
    wire   [31:0] saved_vec_31_ID; 
    wire   [31:0] saved_vec_32_ID; 
    wire   [31:0] saved_vec_33_ID; 
    wire   [31:0] saved_vec_34_ID; 
    wire   [31:0] saved_vec_35_ID; 
    wire   [31:0] saved_vec_36_ID; 
    wire   [31:0] saved_vec_37_ID; 
    wire   [31:0] saved_vec_38_ID; 
    wire   [31:0] saved_vec_39_ID; 
    wire   [31:0] saved_vec_40_ID; 
    wire   [31:0] saved_vec_41_ID; 
    wire   [31:0] saved_vec_42_ID; 
    wire   [31:0] saved_vec_43_ID; 
    wire   [31:0] saved_vec_44_ID; 
    wire   [31:0] saved_vec_45_ID; 
    wire   [31:0] saved_vec_46_ID; 
    wire   [31:0] saved_vec_47_ID; 
    wire   [31:0] saved_vec_48_ID; 
    wire   [31:0] saved_vec_49_ID; 
    wire   [31:0] saved_vec_50_ID; 
    wire   [31:0] saved_vec_51_ID; 
    wire   [31:0] saved_vec_52_ID; 
    wire   [31:0] saved_vec_53_ID; 
    wire   [31:0] saved_vec_54_ID; 
    wire   [31:0] saved_vec_55_ID; 
    wire   [31:0] saved_vec_56_ID; 
    wire   [31:0] saved_vec_57_ID; 
    wire   [31:0] saved_vec_58_ID; 
    wire   [31:0] saved_vec_59_ID; 
    wire   [31:0] saved_vec_60_ID; 
    wire   [31:0] saved_vec_61_ID; 
    wire   [31:0] saved_vec_62_ID; 
    wire   [31:0] saved_vec_63_ID;

    wire   [63:0] saved_vec_0_factor; 
    wire   [63:0] saved_vec_1_factor; 
    wire   [63:0] saved_vec_2_factor; 
    wire   [63:0] saved_vec_3_factor; 
    wire   [63:0] saved_vec_4_factor; 
    wire   [63:0] saved_vec_5_factor; 
    wire   [63:0] saved_vec_6_factor; 
    wire   [63:0] saved_vec_7_factor; 
    wire   [63:0] saved_vec_8_factor; 
    wire   [63:0] saved_vec_9_factor; 
    wire   [63:0] saved_vec_10_factor; 
    wire   [63:0] saved_vec_11_factor; 
    wire   [63:0] saved_vec_12_factor; 
    wire   [63:0] saved_vec_13_factor; 
    wire   [63:0] saved_vec_14_factor; 
    wire   [63:0] saved_vec_15_factor; 
    wire   [63:0] saved_vec_16_factor; 
    wire   [63:0] saved_vec_17_factor; 
    wire   [63:0] saved_vec_18_factor; 
    wire   [63:0] saved_vec_19_factor; 
    wire   [63:0] saved_vec_20_factor; 
    wire   [63:0] saved_vec_21_factor; 
    wire   [63:0] saved_vec_22_factor; 
    wire   [63:0] saved_vec_23_factor; 
    wire   [63:0] saved_vec_24_factor; 
    wire   [63:0] saved_vec_25_factor; 
    wire   [63:0] saved_vec_26_factor; 
    wire   [63:0] saved_vec_27_factor; 
    wire   [63:0] saved_vec_28_factor; 
    wire   [63:0] saved_vec_29_factor; 
    wire   [63:0] saved_vec_30_factor; 
    wire   [63:0] saved_vec_31_factor; 
    wire   [63:0] saved_vec_32_factor; 
    wire   [63:0] saved_vec_33_factor; 
    wire   [63:0] saved_vec_34_factor; 
    wire   [63:0] saved_vec_35_factor; 
    wire   [63:0] saved_vec_36_factor; 
    wire   [63:0] saved_vec_37_factor; 
    wire   [63:0] saved_vec_38_factor; 
    wire   [63:0] saved_vec_39_factor; 
    wire   [63:0] saved_vec_40_factor; 
    wire   [63:0] saved_vec_41_factor; 
    wire   [63:0] saved_vec_42_factor; 
    wire   [63:0] saved_vec_43_factor; 
    wire   [63:0] saved_vec_44_factor; 
    wire   [63:0] saved_vec_45_factor; 
    wire   [63:0] saved_vec_46_factor; 
    wire   [63:0] saved_vec_47_factor; 
    wire   [63:0] saved_vec_48_factor; 
    wire   [63:0] saved_vec_49_factor; 
    wire   [63:0] saved_vec_50_factor; 
    wire   [63:0] saved_vec_51_factor; 
    wire   [63:0] saved_vec_52_factor; 
    wire   [63:0] saved_vec_53_factor; 
    wire   [63:0] saved_vec_54_factor; 
    wire   [63:0] saved_vec_55_factor; 
    wire   [63:0] saved_vec_56_factor; 
    wire   [63:0] saved_vec_57_factor; 
    wire   [63:0] saved_vec_58_factor; 
    wire   [63:0] saved_vec_59_factor; 
    wire   [63:0] saved_vec_60_factor; 
    wire   [63:0] saved_vec_61_factor; 
    wire   [63:0] saved_vec_62_factor; 
    wire   [63:0] saved_vec_63_factor; 

    wire   [31:0] saved_short_code_dot_prod_0;
    wire   [31:0] saved_short_code_dot_prod_1;
    wire   [31:0] saved_short_code_dot_prod_2;
    wire   [31:0] saved_short_code_dot_prod_3;
    wire   [31:0] saved_short_code_dot_prod_4;
    wire   [31:0] saved_short_code_dot_prod_5;
    wire   [31:0] saved_short_code_dot_prod_6;
    wire   [31:0] saved_short_code_dot_prod_7;
    wire   [31:0] saved_short_code_dot_prod_8;
    wire   [31:0] saved_short_code_dot_prod_9;
    wire   [31:0] saved_short_code_dot_prod_10;
    wire   [31:0] saved_short_code_dot_prod_11;
    wire   [31:0] saved_short_code_dot_prod_12;
    wire   [31:0] saved_short_code_dot_prod_13;
    wire   [31:0] saved_short_code_dot_prod_14;
    wire   [31:0] saved_short_code_dot_prod_15;
    wire   [31:0] saved_short_code_dot_prod_16;
    wire   [31:0] saved_short_code_dot_prod_17;
    wire   [31:0] saved_short_code_dot_prod_18;
    wire   [31:0] saved_short_code_dot_prod_19;
    wire   [31:0] saved_short_code_dot_prod_20;
    wire   [31:0] saved_short_code_dot_prod_21;
    wire   [31:0] saved_short_code_dot_prod_22;
    wire   [31:0] saved_short_code_dot_prod_23;
    wire   [31:0] saved_short_code_dot_prod_24;
    wire   [31:0] saved_short_code_dot_prod_25;
    wire   [31:0] saved_short_code_dot_prod_26;
    wire   [31:0] saved_short_code_dot_prod_27;
    wire   [31:0] saved_short_code_dot_prod_28;
    wire   [31:0] saved_short_code_dot_prod_29;
    wire   [31:0] saved_short_code_dot_prod_30;
    wire   [31:0] saved_short_code_dot_prod_31;
    wire   [31:0] saved_short_code_dot_prod_32;
    wire   [31:0] saved_short_code_dot_prod_33;
    wire   [31:0] saved_short_code_dot_prod_34;
    wire   [31:0] saved_short_code_dot_prod_35;
    wire   [31:0] saved_short_code_dot_prod_36;
    wire   [31:0] saved_short_code_dot_prod_37;
    wire   [31:0] saved_short_code_dot_prod_38;
    wire   [31:0] saved_short_code_dot_prod_39;
    wire   [31:0] saved_short_code_dot_prod_40;
    wire   [31:0] saved_short_code_dot_prod_41;
    wire   [31:0] saved_short_code_dot_prod_42;
    wire   [31:0] saved_short_code_dot_prod_43;
    wire   [31:0] saved_short_code_dot_prod_44;
    wire   [31:0] saved_short_code_dot_prod_45;
    wire   [31:0] saved_short_code_dot_prod_46;
    wire   [31:0] saved_short_code_dot_prod_47;
    wire   [31:0] saved_short_code_dot_prod_48;
    wire   [31:0] saved_short_code_dot_prod_49;
    wire   [31:0] saved_short_code_dot_prod_50;
    wire   [31:0] saved_short_code_dot_prod_51;
    wire   [31:0] saved_short_code_dot_prod_52;
    wire   [31:0] saved_short_code_dot_prod_53;
    wire   [31:0] saved_short_code_dot_prod_54;
    wire   [31:0] saved_short_code_dot_prod_55;
    wire   [31:0] saved_short_code_dot_prod_56;
    wire   [31:0] saved_short_code_dot_prod_57;
    wire   [31:0] saved_short_code_dot_prod_58;
    wire   [31:0] saved_short_code_dot_prod_59;
    wire   [31:0] saved_short_code_dot_prod_60;
    wire   [31:0] saved_short_code_dot_prod_61;
    wire   [31:0] saved_short_code_dot_prod_62;
    wire   [31:0] saved_short_code_dot_prod_63;

    wire   [95:0] saved_pre_cmptd_coef_0; 
    wire   [95:0] saved_pre_cmptd_coef_1; 
    wire   [95:0] saved_pre_cmptd_coef_2; 
    wire   [95:0] saved_pre_cmptd_coef_3; 
    wire   [95:0] saved_pre_cmptd_coef_4; 
    wire   [95:0] saved_pre_cmptd_coef_5; 
    wire   [95:0] saved_pre_cmptd_coef_6; 
    wire   [95:0] saved_pre_cmptd_coef_7; 
    wire   [95:0] saved_pre_cmptd_coef_8; 
    wire   [95:0] saved_pre_cmptd_coef_9; 
    wire   [95:0] saved_pre_cmptd_coef_10; 
    wire   [95:0] saved_pre_cmptd_coef_11; 
    wire   [95:0] saved_pre_cmptd_coef_12; 
    wire   [95:0] saved_pre_cmptd_coef_13; 
    wire   [95:0] saved_pre_cmptd_coef_14; 
    wire   [95:0] saved_pre_cmptd_coef_15; 
    wire   [95:0] saved_pre_cmptd_coef_16; 
    wire   [95:0] saved_pre_cmptd_coef_17; 
    wire   [95:0] saved_pre_cmptd_coef_18; 
    wire   [95:0] saved_pre_cmptd_coef_19; 
    wire   [95:0] saved_pre_cmptd_coef_20; 
    wire   [95:0] saved_pre_cmptd_coef_21; 
    wire   [95:0] saved_pre_cmptd_coef_22; 
    wire   [95:0] saved_pre_cmptd_coef_23; 
    wire   [95:0] saved_pre_cmptd_coef_24; 
    wire   [95:0] saved_pre_cmptd_coef_25; 
    wire   [95:0] saved_pre_cmptd_coef_26; 
    wire   [95:0] saved_pre_cmptd_coef_27; 
    wire   [95:0] saved_pre_cmptd_coef_28; 
    wire   [95:0] saved_pre_cmptd_coef_29; 
    wire   [95:0] saved_pre_cmptd_coef_30; 
    wire   [95:0] saved_pre_cmptd_coef_31; 
    wire   [95:0] saved_pre_cmptd_coef_32; 
    wire   [95:0] saved_pre_cmptd_coef_33; 
    wire   [95:0] saved_pre_cmptd_coef_34; 
    wire   [95:0] saved_pre_cmptd_coef_35; 
    wire   [95:0] saved_pre_cmptd_coef_36; 
    wire   [95:0] saved_pre_cmptd_coef_37; 
    wire   [95:0] saved_pre_cmptd_coef_38; 
    wire   [95:0] saved_pre_cmptd_coef_39; 
    wire   [95:0] saved_pre_cmptd_coef_40; 
    wire   [95:0] saved_pre_cmptd_coef_41; 
    wire   [95:0] saved_pre_cmptd_coef_42; 
    wire   [95:0] saved_pre_cmptd_coef_43; 
    wire   [95:0] saved_pre_cmptd_coef_44; 
    wire   [95:0] saved_pre_cmptd_coef_45; 
    wire   [95:0] saved_pre_cmptd_coef_46; 
    wire   [95:0] saved_pre_cmptd_coef_47; 
    wire   [95:0] saved_pre_cmptd_coef_48; 
    wire   [95:0] saved_pre_cmptd_coef_49; 
    wire   [95:0] saved_pre_cmptd_coef_50; 
    wire   [95:0] saved_pre_cmptd_coef_51; 
    wire   [95:0] saved_pre_cmptd_coef_52; 
    wire   [95:0] saved_pre_cmptd_coef_53; 
    wire   [95:0] saved_pre_cmptd_coef_54; 
    wire   [95:0] saved_pre_cmptd_coef_55; 
    wire   [95:0] saved_pre_cmptd_coef_56; 
    wire   [95:0] saved_pre_cmptd_coef_57; 
    wire   [95:0] saved_pre_cmptd_coef_58; 
    wire   [95:0] saved_pre_cmptd_coef_59; 
    wire   [95:0] saved_pre_cmptd_coef_60; 
    wire   [95:0] saved_pre_cmptd_coef_61; 
    wire   [95:0] saved_pre_cmptd_coef_62; 
    wire   [95:0] saved_pre_cmptd_coef_63; 
	
	wire   [7:0]  exact_dist_vld;
	wire   [63:0] exact_dist_0;
	wire   [63:0] exact_dist_1;
	wire   [63:0] exact_dist_2;
	wire   [63:0] exact_dist_3;
	wire   [63:0] exact_dist_4;
	wire   [63:0] exact_dist_5;
	wire   [63:0] exact_dist_6;
	wire   [63:0] exact_dist_7;

    wire   top_out_vld;
	
	wire   [63:0] top_0_out;
	wire   [63:0] top_1_out;
	wire   [63:0] top_2_out;
	wire   [63:0] top_3_out;
	wire   [63:0] top_4_out;
	wire   [63:0] top_5_out;
	wire   [63:0] top_6_out;
	wire   [63:0] top_7_out;
	wire   [63:0] top_8_out;
	wire   [63:0] top_9_out;	

///////////////////////////////////////////////////////////////////////

    wire   [10:0] centroid_num_dim_cnt;
	wire   [10:0] centroid_num_dim_cnt_dly_1;
	wire   [10:0] centroid_num_dim_cnt_thr;//if DIM = 384, nlist = 1024, then centroid_num_dim_cnt_thr = 3072
	wire   [10:0] nprobe_num_dim_cnt_thr;//if DIM = 384, PCA = 256, nprobe = 30, then centroid_num_dim_cnt_thr = 64. Round up nprobe to multiple of 16 
    wire   [10:0] qr_Sq_num_dim_cnt_thr;

	wire   centroid_num_dim_cnt_en;
	wire   centroid_num_dim_cnt_clr;
    wire   centroid_num_dim_cnt_is_thr;
	wire   nprobe_num_dim_cnt_is_thr;
    wire   qr_Sq_num_dim_cnt_is_thr;
	
    wire   [4:0] centroid_dim_cnt;
    wire   [4:0] centroid_dim_cnt_dly_1;	
	wire   [4:0] all_comp_cnt_thr;//if DIM = 384, then all_comp_cnt_thr = 2
	wire   [4:0] prin_comp_cnt_thr;//if DIM = 384, principal component = 256, then prin_comp_cnt_thr = 1
	wire   [4:0] qr_Sq_comp_cnt_thr;
	
	wire   centroid_dim_cnt_en;
	wire   centroid_dim_cnt_clr;
	wire   all_comp_cnt_is_thr;
    wire   prin_comp_cnt_is_thr;	
	wire   qr_Sq_comp_cnt_is_thr;
    wire   centroid_dim_cnt_is_thr;

    wire   [4:0] centroid_dim_cnt_thr_add_one;//if DIM = 384, then centroid_dim_cnt_thr_add_one = 3
    reg    [8:0] query_RAM_base_addr;
    wire   query_RAM_base_addr_clr;
	wire   query_RAM_base_addr_en;

	wire   [4:0] prin_comp_cnt_thr_add_one;//if DIM = 384, principal component = 256, then prin_comp_cnt_thr = 2
    reg    [4:0] query_non_prin_addr;
    wire   query_non_prin_addr_set;
	wire   query_non_prin_addr_en;	

    wire   [4:0] query_RAM_addr_offset;
	
	wire   query_non_prin_addr_is_thr;
	wire   query_all_prin_comp;
	
    wire   [8:0] query_num_dim_cnt_thr;//if DIM = 384, query_num = 128, then query_num_dim_cnt_thr = 384
    wire   query_num_dim_cnt_is_thr;

    wire   [11:0] centroid_id_cnt;

    wire   centroid_id_cnt_en;
	wire   centroid_id_cnt_clr;

    wire   [1:0] PE_sub_data_sel;
    wire   [1:0] PE_mul_data_sel;
    wire   [1:0] PE_sub_data_sel_dly_3;
    wire   [1:0] PE_mul_data_sel_dly_3;
	
	wire   Euc_dist_init;
	wire   cluster_filter_en;
	wire   cluster_filter_end;

    // Coefficient generation

    wire   [5:0] selected_cluster_id_wr_addr;
    wire   [5:0] selected_cluster_id_wr_addr_dly_4;	
	
    wire   selected_cluster_id_vld_dly_4;	
	wire   selected_cluster_id_wr_addr_clr;

    wire   [23:0] selected_centroid_base_addr;
    wire   [23:0] selected_centroid_addr;
	
    wire   [5:0]  selected_centroid_addr_RAM_rd_addr;
	wire   [23:0] selected_centroid_addr_RAM_dout;
	wire   selected_centroid_addr_RAM_rd;
	
	wire   filter_or_coef_gen;// 1'b0 <-> filter, 1'b1 <-> prin
	wire   filter_or_coef_gen_dly_1;
	wire   filter_or_coef_gen_dly_2;
	wire   filter_or_coef_gen_dly_3;

	wire   max_abs_end;
	wire   max_abs_en;

    wire   qr_Sq_fifo_wr_en;
	wire   qr_Sq_fifo_wr_en_dly_3;
	wire   qr_Sq_fifo_rd_en;
	wire   qr_Sq_fifo_rd_en_dly_1;
	wire   qr_Sq_fifo_rd_en_dly_2;
	
	wire   quant_query_rd_en;
	wire   pre_cmptd_coef_rd_en;
	wire   [3071:0] quant_query_din;
	
cnt_11b inst_centroid_num_dim_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(centroid_num_dim_cnt_en),      // input wire CE
    .SCLR(centroid_num_dim_cnt_clr),  // input wire SCLR
    .Q(centroid_num_dim_cnt)        // output wire [10 : 0] Q
    );

DLY_1_11b inst_centroid_num_dim_cnt_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(centroid_num_dim_cnt),
	.out_o(centroid_num_dim_cnt_dly_1)
    );
	
	assign centroid_num_dim_cnt_is_thr = (centroid_num_dim_cnt == centroid_num_dim_cnt_thr);
	assign nprobe_num_dim_cnt_is_thr = (centroid_num_dim_cnt == nprobe_num_dim_cnt_thr);
    assign qr_Sq_num_dim_cnt_is_thr = (centroid_num_dim_cnt == qr_Sq_num_dim_cnt_thr);	
	
	assign centroid_dim_cnt_en = (centroid_num_dim_cnt[3:0] == 4'b1111);
	
cnt_5b inst_centroid_dim_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(centroid_dim_cnt_en),      // input wire CE
    .SCLR(centroid_dim_cnt_clr | (centroid_dim_cnt_en & centroid_dim_cnt_is_thr)),  // input wire SCLR
    .Q(centroid_dim_cnt)        // output wire [4 : 0] Q
    );

DLY_1_5b inst_centroid_dim_cnt_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(centroid_dim_cnt),
	.out_o(centroid_dim_cnt_dly_1)
    );
	
	assign all_comp_cnt_is_thr = (centroid_dim_cnt == all_comp_cnt_thr);
	assign prin_comp_cnt_is_thr = (centroid_dim_cnt == prin_comp_cnt_thr);
	assign qr_Sq_comp_cnt_is_thr = (centroid_dim_cnt == qr_Sq_comp_cnt_thr);
	
Mux_4I1O_1b_no_dly inst_centroid_dim_cnt_is_thr (
    .in_0_i(all_comp_cnt_is_thr),
	.in_1_i(prin_comp_cnt_is_thr),
	.in_2_i(qr_Sq_comp_cnt_is_thr),
	.in_3_i(qr_Sq_comp_cnt_is_thr),
	.sel_i({(PE_sub_data_sel == 2'b11),filter_or_coef_gen}),
	.out_o(centroid_dim_cnt_is_thr)	 
    );
	
    always @(posedge clk_i)
	   begin
	      if(query_RAM_base_addr_clr)
		     begin
		        query_RAM_base_addr <= 9'h000;
			 end
		  else if(query_RAM_base_addr_en)
		     begin
		        query_RAM_base_addr <= query_RAM_base_addr + {4'b0000,centroid_dim_cnt_thr_add_one};
			 end		  
	   end

    always @(posedge clk_i)
	   begin
	      if(query_non_prin_addr_set)
		     begin
		        query_non_prin_addr <= prin_comp_cnt_thr_add_one;
			 end
		  else if(query_non_prin_addr_en)
		     begin
		        query_non_prin_addr <= query_non_prin_addr + 1'b1;
			 end		  
	   end

    assign query_RAM_addr_offset = (PE_sub_data_sel == 2'b10) ? query_non_prin_addr : centroid_dim_cnt;

	assign query_non_prin_addr_is_thr = (query_non_prin_addr == all_comp_cnt_thr);
	assign query_all_prin_comp = (all_comp_cnt_thr == prin_comp_cnt_thr);
	
    assign query_num_dim_cnt_is_thr = (query_RAM_base_addr == query_num_dim_cnt_thr);

add_9b_unsigned inst_query_RAM_rd_addr (
    .A(query_RAM_base_addr),  // input wire [8 : 0] A
    .B({4'b0000,query_RAM_addr_offset}),  // input wire [8 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(1'b1),    // input wire CE	
    .S(query_RAM_rd_addr)  // output wire [8 : 0] S
    );

cnt_12b inst_centroid_id_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(centroid_id_cnt_en),      // input wire CE
    .SCLR(centroid_id_cnt_clr),  // input wire SCLR
    .Q(centroid_id_cnt)        // output wire [11 : 0] Q
    );

    assign centroid_id_cnt_en = (centroid_dim_cnt_en & centroid_dim_cnt_is_thr);

///////////////////////////////////////////////////////////////////////
    
DLY_4_1b inst_selected_cluster_id_vld_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(selected_cluster_id_vld),
	.out_o(selected_cluster_id_vld_dly_4)
    );
	
cnt_6b inst_selected_cluster_id_wr_addr (
    .CLK(clk_i),    // input wire CLK
    .CE(selected_cluster_id_vld),      // input wire CE
    .SCLR(selected_cluster_id_wr_addr_clr),  // input wire SCLR
    .Q(selected_cluster_id_wr_addr)        // output wire [5 : 0] Q
    );

DLY_4_6b inst_selected_cluster_id_wr_addr_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(selected_cluster_id_wr_addr),
	.out_o(selected_cluster_id_wr_addr_dly_4)
    );

    // Latency = 4
mul_17b_6b inst_selected_centroid_base_addr (
    .CLK(clk_i),  // input wire CLK
    .A({1'b0,selected_cluster_id[15:4],4'b0000}),      // input wire [16 : 0] A
    .B({1'b0,Vector_DIM[11:7]}),      // input wire [5 : 0] B
    .C({19'h0_0000,selected_cluster_id[3:0]}),      // input wire [22 : 0] C
    .P(selected_centroid_base_addr)      // output wire [23 : 0] P
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) filter_or_coef_gen_dly_1_inst (
      .Q(filter_or_coef_gen_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(filter_or_coef_gen)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) filter_or_coef_gen_dly_2_inst (
      .Q(filter_or_coef_gen_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(filter_or_coef_gen_dly_1)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) filter_or_coef_gen_dly_3_inst (
      .Q(filter_or_coef_gen_dly_3),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(filter_or_coef_gen_dly_2)       // Data input
   );
   
    assign selected_centroid_addr_RAM_rd_addr = {centroid_id_cnt[1:0],centroid_num_dim_cnt[3:0]};
	
    // Read Latency = 1
LUTRAM_D64_B24_wrapper inst_selected_centroid_addr_RAM (
    .BRAM_PORTA_0_addr(selected_cluster_id_wr_addr_dly_4),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(selected_centroid_base_addr),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(selected_cluster_id_vld_dly_4),
    .BRAM_PORTB_0_addr(selected_centroid_addr_RAM_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(selected_centroid_addr_RAM_dout),
    .BRAM_PORTB_0_en(selected_centroid_addr_RAM_rd),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

add_24b_unsigned_no_dly inst_selected_centroid_addr (
    .A(selected_centroid_addr_RAM_dout),      // input wire [23 : 0] A
    .B({15'h0000,centroid_dim_cnt_dly_1,4'b0000}),      // input wire [23 : 0] B
    .S(selected_centroid_addr)      // output wire [24 : 0] S
    );

	assign centroid_RAM_addr = filter_or_coef_gen_dly_1 ? selected_centroid_addr : centroid_num_dim_cnt_dly_1;

    assign centroid_id = {centroid_id_cnt,centroid_num_dim_cnt[3:0]};
	assign centroid_dim_num = centroid_dim_cnt;
    assign centroid_id_vld = filter_or_coef_gen ? (centroid_id < {11'h000,Nprobe_NUM}) : (centroid_id < Centroid_NUM);	
    assign centroid_sof = (centroid_dim_cnt == 5'b0_0000);
    assign centroid_eof = centroid_dim_cnt_is_thr;

DLY_3_28b inst_centroid_id_vld_sof_eof_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({centroid_id,centroid_dim_num,(centroid_vld & centroid_id_vld),centroid_sof,centroid_eof,PE_sub_data_sel,PE_mul_data_sel}),
	.out_o({centroid_id_dly_3,centroid_dim_num_dly_3,centroid_vld_dly_3,centroid_sof_dly_3,centroid_eof_dly_3,PE_sub_data_sel_dly_3,PE_mul_data_sel_dly_3})
    );

DLY_3_1b inst_qr_Sq_fifo_wr_en_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(qr_Sq_fifo_wr_en),
	.out_o(qr_Sq_fifo_wr_en_dly_3)
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) qr_Sq_fifo_rd_en_dly_1_inst (
      .Q(qr_Sq_fifo_rd_en_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(qr_Sq_fifo_rd_en & (centroid_num_dim_cnt[3:0] == 4'b0000))       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) qr_Sq_fifo_rd_en_dly_2_inst (
      .Q(qr_Sq_fifo_rd_en_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(qr_Sq_fifo_rd_en_dly_1)       // Data input
   );	

Nearest_cluster_search_ctrl inst_nearest_cluster_search_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.search_en_i(),// 
	.centroid_num_dim_cnt_is_thr_i(centroid_num_dim_cnt_is_thr),
	.nprobe_num_dim_cnt_is_thr_i(nprobe_num_dim_cnt_is_thr),
	.qr_Sq_num_dim_cnt_is_thr_i(qr_Sq_num_dim_cnt_is_thr),	
	.query_num_dim_cnt_is_thr_i(query_num_dim_cnt_is_thr),	
	.filter_end_i(cluster_filter_end),
	.max_abs_end_i(max_abs_end),
	.query_non_prin_addr_is_thr_i(query_non_prin_addr_is_thr),
	.query_all_prin_comp_i(query_all_prin_comp),	
    .centroid_vld_o(centroid_vld),
    .centroid_num_dim_cnt_en_o(centroid_num_dim_cnt_en),
	.centroid_num_dim_cnt_clr_o(centroid_num_dim_cnt_clr),
	.centroid_dim_cnt_clr_o(centroid_dim_cnt_clr),
	.query_RAM_base_addr_clr_o(query_RAM_base_addr_clr),
	.query_RAM_base_addr_en_o(query_RAM_base_addr_en),
	.centroid_id_cnt_clr_o(centroid_id_cnt_clr),	
	.PE_sub_data_sel_o(PE_sub_data_sel),
	.PE_mul_data_sel_o(PE_mul_data_sel),	
	.Euc_dist_init_o(Euc_dist_init),
	.filter_en_o(cluster_filter_en),
    .selected_cluster_id_wr_addr_clr_o(selected_cluster_id_wr_addr_clr),
	.filter_or_coef_gen_o(filter_or_coef_gen),
    .selected_centroid_addr_RAM_rd_o(selected_centroid_addr_RAM_rd),
    .max_abs_en_o(max_abs_en),	
	.query_non_prin_addr_set_o(query_non_prin_addr_set),
	.query_non_prin_addr_en_o(query_non_prin_addr_en),
	.qr_Sq_fifo_wr_en_o(qr_Sq_fifo_wr_en),	
	.qr_Sq_fifo_rd_en_o(qr_Sq_fifo_rd_en),	
    .search_end_o()//	
    );

///////////////////////////////////////////////////////////////////////

	assign centroid_RAM_din = 4096'h0;
	assign centroid_RAM_wr_en = 1'b0;
	
    // Interleaving 16
    // Read latency = 2
IVF_Centroid_URAM inst_centroid_RAM (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.addr_i(centroid_RAM_addr),
	.data_i(centroid_RAM_din),
	.data_o(centroid_RAM_dout),
	.wr_i(centroid_RAM_wr_en)
    );

	assign query_RAM_wr_addr = 9'h000;
    assign query_RAM_din = 4096'h0;	
	assign query_RAM_wr_en = 1'b0;

    // Read latency = 2
Input_Query_RAM inst_query_RAM (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.rd_addr_i(query_RAM_rd_addr),
	.wr_addr_i(query_RAM_wr_addr),
	.data_i(query_RAM_din),
	.data_o(query_RAM_dout),
	.wr_i(query_RAM_wr_en)
    );

Distance_Calc_Unit inst_dist_calc_unit (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.data_i(centroid_RAM_dout),
	.query_i(query_RAM_dout),
	.data_id_i(centroid_id_dly_3),
	.data_dim_num_i(centroid_dim_num_dly_3),
	.data_vld_i(centroid_vld_dly_3),
	.data_sof_i(centroid_sof_dly_3),
	.data_eof_i(centroid_eof_dly_3),
	.coef_gen_i(filter_or_coef_gen_dly_3),
    .selected_cluster_id_i(selected_cluster_id),
	.selected_cluster_id_vld_i(selected_cluster_id_vld),
	.max_abs_en_i(max_abs_en),	
	.Euc_dist_o(Euc_dist),
	.Euc_dist_vld_o(Euc_dist_vld),
	.cluster_id_o(cluster_id),
	.quant_query_o(quant_query_din),
    .selected_cluster_id_o(buffered_cluster_id),
	.pre_cmptd_coef_0_o(buffered_coef_0),
	.pre_cmptd_coef_1_o(buffered_coef_1),
	.pre_cmptd_coef_2_o(buffered_coef_2),
	.pre_cmptd_coef_3_o(buffered_coef_3),
	.pre_cmptd_coef_4_o(buffered_coef_4),
	.max_abs_end_o(max_abs_end),
	.PE_sub_data_sel_i(PE_sub_data_sel_dly_3),
	.PE_mul_data_sel_i(PE_mul_data_sel_dly_3),
	.Non_prin_coef_rd_addr_i(centroid_dim_cnt_dly_1),
	.qr_Sq_fifo_wr_en_i(qr_Sq_fifo_wr_en_dly_3),
	.qr_Sq_fifo_rd_en_i(qr_Sq_fifo_rd_en_dly_2),
	.quant_query_rd_en_i(quant_query_rd_en),
	.pre_cmptd_coef_rd_en_i(pre_cmptd_coef_rd_en)
    );

cluster_filter inst_cluster_filter (
    .clk_i(clk_i),
	.rst_i(rst_i),
    .Centroid_NUM_i(Centroid_NUM),
	.Nprobe_NUM_i(Nprobe_NUM),
    .Euc_dist_init_i(Euc_dist_init),
    .filter_en_i(cluster_filter_en),
    .Euc_dist_i(Euc_dist),
    .Euc_dist_vld_i(Euc_dist_vld),
    .cluster_id_i(cluster_id),
    .cluster_id_vld_o(selected_cluster_id_vld),
    .cluster_id_o(selected_cluster_id),
	.filter_end_o(cluster_filter_end)
    );

///////////////////////////////////////////////////////////////////////

    wire   [63:0] HBM00_AXI_0_araddr;
    wire   [1:0] HBM00_AXI_0_arburst;
    wire   [3:0] HBM00_AXI_0_arcache;
    wire   [6:0] HBM00_AXI_0_arid;
    wire   [7:0] HBM00_AXI_0_arlen;
    wire   HBM00_AXI_0_arlock;
    wire   [2:0] HBM00_AXI_0_arprot;
    wire   HBM00_AXI_0_arready;
    wire   [2:0] HBM00_AXI_0_arsize;
    wire   [10:0] HBM00_AXI_0_aruser;
    wire   HBM00_AXI_0_arvalid;
    wire   [63:0] HBM00_AXI_0_awaddr;
    wire   [1:0] HBM00_AXI_0_awburst;
    wire   [3:0] HBM00_AXI_0_awcache;
    wire   [6:0] HBM00_AXI_0_awid;
    wire   [7:0] HBM00_AXI_0_awlen;
    wire   HBM00_AXI_0_awlock;
    wire   [2:0] HBM00_AXI_0_awprot;
    wire   HBM00_AXI_0_awready;
    wire   [2:0] HBM00_AXI_0_awsize;
    wire   [10:0] HBM00_AXI_0_awuser;
    wire   HBM00_AXI_0_awvalid;
    wire   [6:0] HBM00_AXI_0_bid;
    wire   HBM00_AXI_0_bready;
    wire   [1:0] HBM00_AXI_0_bresp;
    wire   [15:0] HBM00_AXI_0_buser;
    wire   HBM00_AXI_0_bvalid;
    wire   [255:0] HBM00_AXI_0_rdata;
    wire   [6:0] HBM00_AXI_0_rid;
    wire   HBM00_AXI_0_rlast;
    wire   HBM00_AXI_0_rready;
    wire   [1:0] HBM00_AXI_0_rresp;
    wire   HBM00_AXI_0_rvalid;
    wire   [255:0] HBM00_AXI_0_wdata;
    wire   HBM00_AXI_0_wlast;
    wire   HBM00_AXI_0_wready;
    wire   [31:0] HBM00_AXI_0_wstrb;
    wire   HBM00_AXI_0_wvalid;
	
    wire   [63:0] HBM01_AXI_0_araddr;
    wire   [1:0] HBM01_AXI_0_arburst;
    wire   [3:0] HBM01_AXI_0_arcache;
    wire   [6:0] HBM01_AXI_0_arid;
    wire   [7:0] HBM01_AXI_0_arlen;
    wire   HBM01_AXI_0_arlock;
    wire   [2:0] HBM01_AXI_0_arprot;
    wire   HBM01_AXI_0_arready;
    wire   [2:0] HBM01_AXI_0_arsize;
    wire   [10:0] HBM01_AXI_0_aruser;
    wire   HBM01_AXI_0_arvalid;
    wire   [63:0] HBM01_AXI_0_awaddr;
    wire   [1:0] HBM01_AXI_0_awburst;
    wire   [3:0] HBM01_AXI_0_awcache;
    wire   [6:0] HBM01_AXI_0_awid;
    wire   [7:0] HBM01_AXI_0_awlen;
    wire   HBM01_AXI_0_awlock;
    wire   [2:0] HBM01_AXI_0_awprot;
    wire   HBM01_AXI_0_awready;
    wire   [2:0] HBM01_AXI_0_awsize;
    wire   [10:0] HBM01_AXI_0_awuser;
    wire   HBM01_AXI_0_awvalid;
    wire   [6:0] HBM01_AXI_0_bid;
    wire   HBM01_AXI_0_bready;
    wire   [1:0] HBM01_AXI_0_bresp;
    wire   [15:0] HBM01_AXI_0_buser;
    wire   HBM01_AXI_0_bvalid;
    wire   [255:0] HBM01_AXI_0_rdata;
    wire   [6:0] HBM01_AXI_0_rid;
    wire   HBM01_AXI_0_rlast;
    wire   HBM01_AXI_0_rready;
    wire   [1:0] HBM01_AXI_0_rresp;
    wire   HBM01_AXI_0_rvalid;
    wire   [255:0] HBM01_AXI_0_wdata;
    wire   HBM01_AXI_0_wlast;
    wire   HBM01_AXI_0_wready;
    wire   [31:0] HBM01_AXI_0_wstrb;
    wire   HBM01_AXI_0_wvalid;
	
    wire   [63:0] HBM02_AXI_0_araddr;
    wire   [1:0] HBM02_AXI_0_arburst;
    wire   [3:0] HBM02_AXI_0_arcache;
    wire   [6:0] HBM02_AXI_0_arid;
    wire   [7:0] HBM02_AXI_0_arlen;
    wire   HBM02_AXI_0_arlock;
    wire   [2:0] HBM02_AXI_0_arprot;
    wire   HBM02_AXI_0_arready;
    wire   [2:0] HBM02_AXI_0_arsize;
    wire   [10:0] HBM02_AXI_0_aruser;
    wire   HBM02_AXI_0_arvalid;
    wire   [63:0] HBM02_AXI_0_awaddr;
    wire   [1:0] HBM02_AXI_0_awburst;
    wire   [3:0] HBM02_AXI_0_awcache;
    wire   [6:0] HBM02_AXI_0_awid;
    wire   [7:0] HBM02_AXI_0_awlen;
    wire   HBM02_AXI_0_awlock;
    wire   [2:0] HBM02_AXI_0_awprot;
    wire   HBM02_AXI_0_awready;
    wire   [2:0] HBM02_AXI_0_awsize;
    wire   [10:0] HBM02_AXI_0_awuser;
    wire   HBM02_AXI_0_awvalid;
    wire   [6:0] HBM02_AXI_0_bid;
    wire   HBM02_AXI_0_bready;
    wire   [1:0] HBM02_AXI_0_bresp;
    wire   [15:0] HBM02_AXI_0_buser;
    wire   HBM02_AXI_0_bvalid;
    wire   [255:0] HBM02_AXI_0_rdata;
    wire   [6:0] HBM02_AXI_0_rid;
    wire   HBM02_AXI_0_rlast;
    wire   HBM02_AXI_0_rready;
    wire   [1:0] HBM02_AXI_0_rresp;
    wire   HBM02_AXI_0_rvalid;
    wire   [255:0] HBM02_AXI_0_wdata;
    wire   HBM02_AXI_0_wlast;
    wire   HBM02_AXI_0_wready;
    wire   [31:0] HBM02_AXI_0_wstrb;
    wire   HBM02_AXI_0_wvalid;
	
    wire   [63:0] HBM03_AXI_0_araddr;
    wire   [1:0] HBM03_AXI_0_arburst;
    wire   [3:0] HBM03_AXI_0_arcache;
    wire   [6:0] HBM03_AXI_0_arid;
    wire   [7:0] HBM03_AXI_0_arlen;
    wire   HBM03_AXI_0_arlock;
    wire   [2:0] HBM03_AXI_0_arprot;
    wire   HBM03_AXI_0_arready;
    wire   [2:0] HBM03_AXI_0_arsize;
    wire   [10:0] HBM03_AXI_0_aruser;
    wire   HBM03_AXI_0_arvalid;
    wire   [63:0] HBM03_AXI_0_awaddr;
    wire   [1:0] HBM03_AXI_0_awburst;
    wire   [3:0] HBM03_AXI_0_awcache;
    wire   [6:0] HBM03_AXI_0_awid;
    wire   [7:0] HBM03_AXI_0_awlen;
    wire   HBM03_AXI_0_awlock;
    wire   [2:0] HBM03_AXI_0_awprot;
    wire   HBM03_AXI_0_awready;
    wire   [2:0] HBM03_AXI_0_awsize;
    wire   [10:0] HBM03_AXI_0_awuser;
    wire   HBM03_AXI_0_awvalid;
    wire   [6:0] HBM03_AXI_0_bid;
    wire   HBM03_AXI_0_bready;
    wire   [1:0] HBM03_AXI_0_bresp;
    wire   [15:0] HBM03_AXI_0_buser;
    wire   HBM03_AXI_0_bvalid;
    wire   [255:0] HBM03_AXI_0_rdata;
    wire   [6:0] HBM03_AXI_0_rid;
    wire   HBM03_AXI_0_rlast;
    wire   HBM03_AXI_0_rready;
    wire   [1:0] HBM03_AXI_0_rresp;
    wire   HBM03_AXI_0_rvalid;
    wire   [255:0] HBM03_AXI_0_wdata;
    wire   HBM03_AXI_0_wlast;
    wire   HBM03_AXI_0_wready;
    wire   [31:0] HBM03_AXI_0_wstrb;
    wire   HBM03_AXI_0_wvalid;
	
    wire   [63:0] HBM04_AXI_0_araddr;
    wire   [1:0] HBM04_AXI_0_arburst;
    wire   [3:0] HBM04_AXI_0_arcache;
    wire   [6:0] HBM04_AXI_0_arid;
    wire   [7:0] HBM04_AXI_0_arlen;
    wire   HBM04_AXI_0_arlock;
    wire   [2:0] HBM04_AXI_0_arprot;
    wire   HBM04_AXI_0_arready;
    wire   [2:0] HBM04_AXI_0_arsize;
    wire   [10:0] HBM04_AXI_0_aruser;
    wire   HBM04_AXI_0_arvalid;
    wire   [63:0] HBM04_AXI_0_awaddr;
    wire   [1:0] HBM04_AXI_0_awburst;
    wire   [3:0] HBM04_AXI_0_awcache;
    wire   [6:0] HBM04_AXI_0_awid;
    wire   [7:0] HBM04_AXI_0_awlen;
    wire   HBM04_AXI_0_awlock;
    wire   [2:0] HBM04_AXI_0_awprot;
    wire   HBM04_AXI_0_awready;
    wire   [2:0] HBM04_AXI_0_awsize;
    wire   [10:0] HBM04_AXI_0_awuser;
    wire   HBM04_AXI_0_awvalid;
    wire   [6:0] HBM04_AXI_0_bid;
    wire   HBM04_AXI_0_bready;
    wire   [1:0] HBM04_AXI_0_bresp;
    wire   [15:0] HBM04_AXI_0_buser;
    wire   HBM04_AXI_0_bvalid;
    wire   [255:0] HBM04_AXI_0_rdata;
    wire   [6:0] HBM04_AXI_0_rid;
    wire   HBM04_AXI_0_rlast;
    wire   HBM04_AXI_0_rready;
    wire   [1:0] HBM04_AXI_0_rresp;
    wire   HBM04_AXI_0_rvalid;
    wire   [255:0] HBM04_AXI_0_wdata;
    wire   HBM04_AXI_0_wlast;
    wire   HBM04_AXI_0_wready;
    wire   [31:0] HBM04_AXI_0_wstrb;
    wire   HBM04_AXI_0_wvalid;
	
    wire   [63:0] HBM05_AXI_0_araddr;
    wire   [1:0] HBM05_AXI_0_arburst;
    wire   [3:0] HBM05_AXI_0_arcache;
    wire   [6:0] HBM05_AXI_0_arid;
    wire   [7:0] HBM05_AXI_0_arlen;
    wire   HBM05_AXI_0_arlock;
    wire   [2:0] HBM05_AXI_0_arprot;
    wire   HBM05_AXI_0_arready;
    wire   [2:0] HBM05_AXI_0_arsize;
    wire   [10:0] HBM05_AXI_0_aruser;
    wire   HBM05_AXI_0_arvalid;
    wire   [63:0] HBM05_AXI_0_awaddr;
    wire   [1:0] HBM05_AXI_0_awburst;
    wire   [3:0] HBM05_AXI_0_awcache;
    wire   [6:0] HBM05_AXI_0_awid;
    wire   [7:0] HBM05_AXI_0_awlen;
    wire   HBM05_AXI_0_awlock;
    wire   [2:0] HBM05_AXI_0_awprot;
    wire   HBM05_AXI_0_awready;
    wire   [2:0] HBM05_AXI_0_awsize;
    wire   [10:0] HBM05_AXI_0_awuser;
    wire   HBM05_AXI_0_awvalid;
    wire   [6:0] HBM05_AXI_0_bid;
    wire   HBM05_AXI_0_bready;
    wire   [1:0] HBM05_AXI_0_bresp;
    wire   [15:0] HBM05_AXI_0_buser;
    wire   HBM05_AXI_0_bvalid;
    wire   [255:0] HBM05_AXI_0_rdata;
    wire   [6:0] HBM05_AXI_0_rid;
    wire   HBM05_AXI_0_rlast;
    wire   HBM05_AXI_0_rready;
    wire   [1:0] HBM05_AXI_0_rresp;
    wire   HBM05_AXI_0_rvalid;
    wire   [255:0] HBM05_AXI_0_wdata;
    wire   HBM05_AXI_0_wlast;
    wire   HBM05_AXI_0_wready;
    wire   [31:0] HBM05_AXI_0_wstrb;
    wire   HBM05_AXI_0_wvalid;
	
    wire   [63:0] HBM06_AXI_0_araddr;
    wire   [1:0] HBM06_AXI_0_arburst;
    wire   [3:0] HBM06_AXI_0_arcache;
    wire   [6:0] HBM06_AXI_0_arid;
    wire   [7:0] HBM06_AXI_0_arlen;
    wire   HBM06_AXI_0_arlock;
    wire   [2:0] HBM06_AXI_0_arprot;
    wire   HBM06_AXI_0_arready;
    wire   [2:0] HBM06_AXI_0_arsize;
    wire   [10:0] HBM06_AXI_0_aruser;
    wire   HBM06_AXI_0_arvalid;
    wire   [63:0] HBM06_AXI_0_awaddr;
    wire   [1:0] HBM06_AXI_0_awburst;
    wire   [3:0] HBM06_AXI_0_awcache;
    wire   [6:0] HBM06_AXI_0_awid;
    wire   [7:0] HBM06_AXI_0_awlen;
    wire   HBM06_AXI_0_awlock;
    wire   [2:0] HBM06_AXI_0_awprot;
    wire   HBM06_AXI_0_awready;
    wire   [2:0] HBM06_AXI_0_awsize;
    wire   [10:0] HBM06_AXI_0_awuser;
    wire   HBM06_AXI_0_awvalid;
    wire   [6:0] HBM06_AXI_0_bid;
    wire   HBM06_AXI_0_bready;
    wire   [1:0] HBM06_AXI_0_bresp;
    wire   [15:0] HBM06_AXI_0_buser;
    wire   HBM06_AXI_0_bvalid;
    wire   [255:0] HBM06_AXI_0_rdata;
    wire   [6:0] HBM06_AXI_0_rid;
    wire   HBM06_AXI_0_rlast;
    wire   HBM06_AXI_0_rready;
    wire   [1:0] HBM06_AXI_0_rresp;
    wire   HBM06_AXI_0_rvalid;
    wire   [255:0] HBM06_AXI_0_wdata;
    wire   HBM06_AXI_0_wlast;
    wire   HBM06_AXI_0_wready;
    wire   [31:0] HBM06_AXI_0_wstrb;
    wire   HBM06_AXI_0_wvalid;
	
    wire   [63:0] HBM07_AXI_0_araddr;
    wire   [1:0] HBM07_AXI_0_arburst;
    wire   [3:0] HBM07_AXI_0_arcache;
    wire   [6:0] HBM07_AXI_0_arid;
    wire   [7:0] HBM07_AXI_0_arlen;
    wire   HBM07_AXI_0_arlock;
    wire   [2:0] HBM07_AXI_0_arprot;
    wire   HBM07_AXI_0_arready;
    wire   [2:0] HBM07_AXI_0_arsize;
    wire   [10:0] HBM07_AXI_0_aruser;
    wire   HBM07_AXI_0_arvalid;
    wire   [63:0] HBM07_AXI_0_awaddr;
    wire   [1:0] HBM07_AXI_0_awburst;
    wire   [3:0] HBM07_AXI_0_awcache;
    wire   [6:0] HBM07_AXI_0_awid;
    wire   [7:0] HBM07_AXI_0_awlen;
    wire   HBM07_AXI_0_awlock;
    wire   [2:0] HBM07_AXI_0_awprot;
    wire   HBM07_AXI_0_awready;
    wire   [2:0] HBM07_AXI_0_awsize;
    wire   [10:0] HBM07_AXI_0_awuser;
    wire   HBM07_AXI_0_awvalid;
    wire   [6:0] HBM07_AXI_0_bid;
    wire   HBM07_AXI_0_bready;
    wire   [1:0] HBM07_AXI_0_bresp;
    wire   [15:0] HBM07_AXI_0_buser;
    wire   HBM07_AXI_0_bvalid;
    wire   [255:0] HBM07_AXI_0_rdata;
    wire   [6:0] HBM07_AXI_0_rid;
    wire   HBM07_AXI_0_rlast;
    wire   HBM07_AXI_0_rready;
    wire   [1:0] HBM07_AXI_0_rresp;
    wire   HBM07_AXI_0_rvalid;
    wire   [255:0] HBM07_AXI_0_wdata;
    wire   HBM07_AXI_0_wlast;
    wire   HBM07_AXI_0_wready;
    wire   [31:0] HBM07_AXI_0_wstrb;
    wire   HBM07_AXI_0_wvalid;
	
    wire   [63:0] HBM08_AXI_0_araddr;
    wire   [1:0] HBM08_AXI_0_arburst;
    wire   [3:0] HBM08_AXI_0_arcache;
    wire   [6:0] HBM08_AXI_0_arid;
    wire   [7:0] HBM08_AXI_0_arlen;
    wire   HBM08_AXI_0_arlock;
    wire   [2:0] HBM08_AXI_0_arprot;
    wire   HBM08_AXI_0_arready;
    wire   [2:0] HBM08_AXI_0_arsize;
    wire   [10:0] HBM08_AXI_0_aruser;
    wire   HBM08_AXI_0_arvalid;
    wire   [63:0] HBM08_AXI_0_awaddr;
    wire   [1:0] HBM08_AXI_0_awburst;
    wire   [3:0] HBM08_AXI_0_awcache;
    wire   [6:0] HBM08_AXI_0_awid;
    wire   [7:0] HBM08_AXI_0_awlen;
    wire   HBM08_AXI_0_awlock;
    wire   [2:0] HBM08_AXI_0_awprot;
    wire   HBM08_AXI_0_awready;
    wire   [2:0] HBM08_AXI_0_awsize;
    wire   [10:0] HBM08_AXI_0_awuser;
    wire   HBM08_AXI_0_awvalid;
    wire   [6:0] HBM08_AXI_0_bid;
    wire   HBM08_AXI_0_bready;
    wire   [1:0] HBM08_AXI_0_bresp;
    wire   [15:0] HBM08_AXI_0_buser;
    wire   HBM08_AXI_0_bvalid;
    wire   [255:0] HBM08_AXI_0_rdata;
    wire   [6:0] HBM08_AXI_0_rid;
    wire   HBM08_AXI_0_rlast;
    wire   HBM08_AXI_0_rready;
    wire   [1:0] HBM08_AXI_0_rresp;
    wire   HBM08_AXI_0_rvalid;
    wire   [255:0] HBM08_AXI_0_wdata;
    wire   HBM08_AXI_0_wlast;
    wire   HBM08_AXI_0_wready;
    wire   [31:0] HBM08_AXI_0_wstrb;
    wire   HBM08_AXI_0_wvalid;
	
    wire   [63:0] HBM09_AXI_0_araddr;
    wire   [1:0] HBM09_AXI_0_arburst;
    wire   [3:0] HBM09_AXI_0_arcache;
    wire   [6:0] HBM09_AXI_0_arid;
    wire   [7:0] HBM09_AXI_0_arlen;
    wire   HBM09_AXI_0_arlock;
    wire   [2:0] HBM09_AXI_0_arprot;
    wire   HBM09_AXI_0_arready;
    wire   [2:0] HBM09_AXI_0_arsize;
    wire   [10:0] HBM09_AXI_0_aruser;
    wire   HBM09_AXI_0_arvalid;
    wire   [63:0] HBM09_AXI_0_awaddr;
    wire   [1:0] HBM09_AXI_0_awburst;
    wire   [3:0] HBM09_AXI_0_awcache;
    wire   [6:0] HBM09_AXI_0_awid;
    wire   [7:0] HBM09_AXI_0_awlen;
    wire   HBM09_AXI_0_awlock;
    wire   [2:0] HBM09_AXI_0_awprot;
    wire   HBM09_AXI_0_awready;
    wire   [2:0] HBM09_AXI_0_awsize;
    wire   [10:0] HBM09_AXI_0_awuser;
    wire   HBM09_AXI_0_awvalid;
    wire   [6:0] HBM09_AXI_0_bid;
    wire   HBM09_AXI_0_bready;
    wire   [1:0] HBM09_AXI_0_bresp;
    wire   [15:0] HBM09_AXI_0_buser;
    wire   HBM09_AXI_0_bvalid;
    wire   [255:0] HBM09_AXI_0_rdata;
    wire   [6:0] HBM09_AXI_0_rid;
    wire   HBM09_AXI_0_rlast;
    wire   HBM09_AXI_0_rready;
    wire   [1:0] HBM09_AXI_0_rresp;
    wire   HBM09_AXI_0_rvalid;
    wire   [255:0] HBM09_AXI_0_wdata;
    wire   HBM09_AXI_0_wlast;
    wire   HBM09_AXI_0_wready;
    wire   [31:0] HBM09_AXI_0_wstrb;
    wire   HBM09_AXI_0_wvalid;
	
    wire   [63:0] HBM10_AXI_0_araddr;
    wire   [1:0] HBM10_AXI_0_arburst;
    wire   [3:0] HBM10_AXI_0_arcache;
    wire   [6:0] HBM10_AXI_0_arid;
    wire   [7:0] HBM10_AXI_0_arlen;
    wire   HBM10_AXI_0_arlock;
    wire   [2:0] HBM10_AXI_0_arprot;
    wire   HBM10_AXI_0_arready;
    wire   [2:0] HBM10_AXI_0_arsize;
    wire   [10:0] HBM10_AXI_0_aruser;
    wire   HBM10_AXI_0_arvalid;
    wire   [63:0] HBM10_AXI_0_awaddr;
    wire   [1:0] HBM10_AXI_0_awburst;
    wire   [3:0] HBM10_AXI_0_awcache;
    wire   [6:0] HBM10_AXI_0_awid;
    wire   [7:0] HBM10_AXI_0_awlen;
    wire   HBM10_AXI_0_awlock;
    wire   [2:0] HBM10_AXI_0_awprot;
    wire   HBM10_AXI_0_awready;
    wire   [2:0] HBM10_AXI_0_awsize;
    wire   [10:0] HBM10_AXI_0_awuser;
    wire   HBM10_AXI_0_awvalid;
    wire   [6:0] HBM10_AXI_0_bid;
    wire   HBM10_AXI_0_bready;
    wire   [1:0] HBM10_AXI_0_bresp;
    wire   [15:0] HBM10_AXI_0_buser;
    wire   HBM10_AXI_0_bvalid;
    wire   [255:0] HBM10_AXI_0_rdata;
    wire   [6:0] HBM10_AXI_0_rid;
    wire   HBM10_AXI_0_rlast;
    wire   HBM10_AXI_0_rready;
    wire   [1:0] HBM10_AXI_0_rresp;
    wire   HBM10_AXI_0_rvalid;
    wire   [255:0] HBM10_AXI_0_wdata;
    wire   HBM10_AXI_0_wlast;
    wire   HBM10_AXI_0_wready;
    wire   [31:0] HBM10_AXI_0_wstrb;
    wire   HBM10_AXI_0_wvalid;
	
    wire   [63:0] HBM11_AXI_0_araddr;
    wire   [1:0] HBM11_AXI_0_arburst;
    wire   [3:0] HBM11_AXI_0_arcache;
    wire   [6:0] HBM11_AXI_0_arid;
    wire   [7:0] HBM11_AXI_0_arlen;
    wire   HBM11_AXI_0_arlock;
    wire   [2:0] HBM11_AXI_0_arprot;
    wire   HBM11_AXI_0_arready;
    wire   [2:0] HBM11_AXI_0_arsize;
    wire   [10:0] HBM11_AXI_0_aruser;
    wire   HBM11_AXI_0_arvalid;
    wire   [63:0] HBM11_AXI_0_awaddr;
    wire   [1:0] HBM11_AXI_0_awburst;
    wire   [3:0] HBM11_AXI_0_awcache;
    wire   [6:0] HBM11_AXI_0_awid;
    wire   [7:0] HBM11_AXI_0_awlen;
    wire   HBM11_AXI_0_awlock;
    wire   [2:0] HBM11_AXI_0_awprot;
    wire   HBM11_AXI_0_awready;
    wire   [2:0] HBM11_AXI_0_awsize;
    wire   [10:0] HBM11_AXI_0_awuser;
    wire   HBM11_AXI_0_awvalid;
    wire   [6:0] HBM11_AXI_0_bid;
    wire   HBM11_AXI_0_bready;
    wire   [1:0] HBM11_AXI_0_bresp;
    wire   [15:0] HBM11_AXI_0_buser;
    wire   HBM11_AXI_0_bvalid;
    wire   [255:0] HBM11_AXI_0_rdata;
    wire   [6:0] HBM11_AXI_0_rid;
    wire   HBM11_AXI_0_rlast;
    wire   HBM11_AXI_0_rready;
    wire   [1:0] HBM11_AXI_0_rresp;
    wire   HBM11_AXI_0_rvalid;
    wire   [255:0] HBM11_AXI_0_wdata;
    wire   HBM11_AXI_0_wlast;
    wire   HBM11_AXI_0_wready;
    wire   [31:0] HBM11_AXI_0_wstrb;
    wire   HBM11_AXI_0_wvalid;
	
    wire   [63:0] HBM12_AXI_0_araddr;
    wire   [1:0] HBM12_AXI_0_arburst;
    wire   [3:0] HBM12_AXI_0_arcache;
    wire   [6:0] HBM12_AXI_0_arid;
    wire   [7:0] HBM12_AXI_0_arlen;
    wire   HBM12_AXI_0_arlock;
    wire   [2:0] HBM12_AXI_0_arprot;
    wire   HBM12_AXI_0_arready;
    wire   [2:0] HBM12_AXI_0_arsize;
    wire   [10:0] HBM12_AXI_0_aruser;
    wire   HBM12_AXI_0_arvalid;
    wire   [63:0] HBM12_AXI_0_awaddr;
    wire   [1:0] HBM12_AXI_0_awburst;
    wire   [3:0] HBM12_AXI_0_awcache;
    wire   [6:0] HBM12_AXI_0_awid;
    wire   [7:0] HBM12_AXI_0_awlen;
    wire   HBM12_AXI_0_awlock;
    wire   [2:0] HBM12_AXI_0_awprot;
    wire   HBM12_AXI_0_awready;
    wire   [2:0] HBM12_AXI_0_awsize;
    wire   [10:0] HBM12_AXI_0_awuser;
    wire   HBM12_AXI_0_awvalid;
    wire   [6:0] HBM12_AXI_0_bid;
    wire   HBM12_AXI_0_bready;
    wire   [1:0] HBM12_AXI_0_bresp;
    wire   [15:0] HBM12_AXI_0_buser;
    wire   HBM12_AXI_0_bvalid;
    wire   [255:0] HBM12_AXI_0_rdata;
    wire   [6:0] HBM12_AXI_0_rid;
    wire   HBM12_AXI_0_rlast;
    wire   HBM12_AXI_0_rready;
    wire   [1:0] HBM12_AXI_0_rresp;
    wire   HBM12_AXI_0_rvalid;
    wire   [255:0] HBM12_AXI_0_wdata;
    wire   HBM12_AXI_0_wlast;
    wire   HBM12_AXI_0_wready;
    wire   [31:0] HBM12_AXI_0_wstrb;
    wire   HBM12_AXI_0_wvalid;
	
    wire   [63:0] HBM13_AXI_0_araddr;
    wire   [1:0] HBM13_AXI_0_arburst;
    wire   [3:0] HBM13_AXI_0_arcache;
    wire   [6:0] HBM13_AXI_0_arid;
    wire   [7:0] HBM13_AXI_0_arlen;
    wire   HBM13_AXI_0_arlock;
    wire   [2:0] HBM13_AXI_0_arprot;
    wire   HBM13_AXI_0_arready;
    wire   [2:0] HBM13_AXI_0_arsize;
    wire   [10:0] HBM13_AXI_0_aruser;
    wire   HBM13_AXI_0_arvalid;
    wire   [63:0] HBM13_AXI_0_awaddr;
    wire   [1:0] HBM13_AXI_0_awburst;
    wire   [3:0] HBM13_AXI_0_awcache;
    wire   [6:0] HBM13_AXI_0_awid;
    wire   [7:0] HBM13_AXI_0_awlen;
    wire   HBM13_AXI_0_awlock;
    wire   [2:0] HBM13_AXI_0_awprot;
    wire   HBM13_AXI_0_awready;
    wire   [2:0] HBM13_AXI_0_awsize;
    wire   [10:0] HBM13_AXI_0_awuser;
    wire   HBM13_AXI_0_awvalid;
    wire   [6:0] HBM13_AXI_0_bid;
    wire   HBM13_AXI_0_bready;
    wire   [1:0] HBM13_AXI_0_bresp;
    wire   [15:0] HBM13_AXI_0_buser;
    wire   HBM13_AXI_0_bvalid;
    wire   [255:0] HBM13_AXI_0_rdata;
    wire   [6:0] HBM13_AXI_0_rid;
    wire   HBM13_AXI_0_rlast;
    wire   HBM13_AXI_0_rready;
    wire   [1:0] HBM13_AXI_0_rresp;
    wire   HBM13_AXI_0_rvalid;
    wire   [255:0] HBM13_AXI_0_wdata;
    wire   HBM13_AXI_0_wlast;
    wire   HBM13_AXI_0_wready;
    wire   [31:0] HBM13_AXI_0_wstrb;
    wire   HBM13_AXI_0_wvalid;
	
    wire   [63:0] HBM14_AXI_0_araddr;
    wire   [1:0] HBM14_AXI_0_arburst;
    wire   [3:0] HBM14_AXI_0_arcache;
    wire   [6:0] HBM14_AXI_0_arid;
    wire   [7:0] HBM14_AXI_0_arlen;
    wire   HBM14_AXI_0_arlock;
    wire   [2:0] HBM14_AXI_0_arprot;
    wire   HBM14_AXI_0_arready;
    wire   [2:0] HBM14_AXI_0_arsize;
    wire   [10:0] HBM14_AXI_0_aruser;
    wire   HBM14_AXI_0_arvalid;
    wire   [63:0] HBM14_AXI_0_awaddr;
    wire   [1:0] HBM14_AXI_0_awburst;
    wire   [3:0] HBM14_AXI_0_awcache;
    wire   [6:0] HBM14_AXI_0_awid;
    wire   [7:0] HBM14_AXI_0_awlen;
    wire   HBM14_AXI_0_awlock;
    wire   [2:0] HBM14_AXI_0_awprot;
    wire   HBM14_AXI_0_awready;
    wire   [2:0] HBM14_AXI_0_awsize;
    wire   [10:0] HBM14_AXI_0_awuser;
    wire   HBM14_AXI_0_awvalid;
    wire   [6:0] HBM14_AXI_0_bid;
    wire   HBM14_AXI_0_bready;
    wire   [1:0] HBM14_AXI_0_bresp;
    wire   [15:0] HBM14_AXI_0_buser;
    wire   HBM14_AXI_0_bvalid;
    wire   [255:0] HBM14_AXI_0_rdata;
    wire   [6:0] HBM14_AXI_0_rid;
    wire   HBM14_AXI_0_rlast;
    wire   HBM14_AXI_0_rready;
    wire   [1:0] HBM14_AXI_0_rresp;
    wire   HBM14_AXI_0_rvalid;
    wire   [255:0] HBM14_AXI_0_wdata;
    wire   HBM14_AXI_0_wlast;
    wire   HBM14_AXI_0_wready;
    wire   [31:0] HBM14_AXI_0_wstrb;
    wire   HBM14_AXI_0_wvalid;
	
    wire   [63:0] HBM15_AXI_0_araddr;
    wire   [1:0] HBM15_AXI_0_arburst;
    wire   [3:0] HBM15_AXI_0_arcache;
    wire   [6:0] HBM15_AXI_0_arid;
    wire   [7:0] HBM15_AXI_0_arlen;
    wire   HBM15_AXI_0_arlock;
    wire   [2:0] HBM15_AXI_0_arprot;
    wire   HBM15_AXI_0_arready;
    wire   [2:0] HBM15_AXI_0_arsize;
    wire   [10:0] HBM15_AXI_0_aruser;
    wire   HBM15_AXI_0_arvalid;
    wire   [63:0] HBM15_AXI_0_awaddr;
    wire   [1:0] HBM15_AXI_0_awburst;
    wire   [3:0] HBM15_AXI_0_awcache;
    wire   [6:0] HBM15_AXI_0_awid;
    wire   [7:0] HBM15_AXI_0_awlen;
    wire   HBM15_AXI_0_awlock;
    wire   [2:0] HBM15_AXI_0_awprot;
    wire   HBM15_AXI_0_awready;
    wire   [2:0] HBM15_AXI_0_awsize;
    wire   [10:0] HBM15_AXI_0_awuser;
    wire   HBM15_AXI_0_awvalid;
    wire   [6:0] HBM15_AXI_0_bid;
    wire   HBM15_AXI_0_bready;
    wire   [1:0] HBM15_AXI_0_bresp;
    wire   [15:0] HBM15_AXI_0_buser;
    wire   HBM15_AXI_0_bvalid;
    wire   [255:0] HBM15_AXI_0_rdata;
    wire   [6:0] HBM15_AXI_0_rid;
    wire   HBM15_AXI_0_rlast;
    wire   HBM15_AXI_0_rready;
    wire   [1:0] HBM15_AXI_0_rresp;
    wire   HBM15_AXI_0_rvalid;
    wire   [255:0] HBM15_AXI_0_wdata;
    wire   HBM15_AXI_0_wlast;
    wire   HBM15_AXI_0_wready;
    wire   [31:0] HBM15_AXI_0_wstrb;
    wire   HBM15_AXI_0_wvalid;
	
    wire   [63:0] HBM16_AXI_0_araddr;
    wire   [1:0] HBM16_AXI_0_arburst;
    wire   [3:0] HBM16_AXI_0_arcache;
    wire   [6:0] HBM16_AXI_0_arid;
    wire   [7:0] HBM16_AXI_0_arlen;
    wire   HBM16_AXI_0_arlock;
    wire   [2:0] HBM16_AXI_0_arprot;
    wire   HBM16_AXI_0_arready;
    wire   [2:0] HBM16_AXI_0_arsize;
    wire   [10:0] HBM16_AXI_0_aruser;
    wire   HBM16_AXI_0_arvalid;
    wire   [63:0] HBM16_AXI_0_awaddr;
    wire   [1:0] HBM16_AXI_0_awburst;
    wire   [3:0] HBM16_AXI_0_awcache;
    wire   [6:0] HBM16_AXI_0_awid;
    wire   [7:0] HBM16_AXI_0_awlen;
    wire   HBM16_AXI_0_awlock;
    wire   [2:0] HBM16_AXI_0_awprot;
    wire   HBM16_AXI_0_awready;
    wire   [2:0] HBM16_AXI_0_awsize;
    wire   [10:0] HBM16_AXI_0_awuser;
    wire   HBM16_AXI_0_awvalid;
    wire   [6:0] HBM16_AXI_0_bid;
    wire   HBM16_AXI_0_bready;
    wire   [1:0] HBM16_AXI_0_bresp;
    wire   [15:0] HBM16_AXI_0_buser;
    wire   HBM16_AXI_0_bvalid;
    wire   [255:0] HBM16_AXI_0_rdata;
    wire   [6:0] HBM16_AXI_0_rid;
    wire   HBM16_AXI_0_rlast;
    wire   HBM16_AXI_0_rready;
    wire   [1:0] HBM16_AXI_0_rresp;
    wire   HBM16_AXI_0_rvalid;
    wire   [255:0] HBM16_AXI_0_wdata;
    wire   HBM16_AXI_0_wlast;
    wire   HBM16_AXI_0_wready;
    wire   [31:0] HBM16_AXI_0_wstrb;
    wire   HBM16_AXI_0_wvalid;
	
    wire   [63:0] HBM17_AXI_0_araddr;
    wire   [1:0] HBM17_AXI_0_arburst;
    wire   [3:0] HBM17_AXI_0_arcache;
    wire   [6:0] HBM17_AXI_0_arid;
    wire   [7:0] HBM17_AXI_0_arlen;
    wire   HBM17_AXI_0_arlock;
    wire   [2:0] HBM17_AXI_0_arprot;
    wire   HBM17_AXI_0_arready;
    wire   [2:0] HBM17_AXI_0_arsize;
    wire   [10:0] HBM17_AXI_0_aruser;
    wire   HBM17_AXI_0_arvalid;
    wire   [63:0] HBM17_AXI_0_awaddr;
    wire   [1:0] HBM17_AXI_0_awburst;
    wire   [3:0] HBM17_AXI_0_awcache;
    wire   [6:0] HBM17_AXI_0_awid;
    wire   [7:0] HBM17_AXI_0_awlen;
    wire   HBM17_AXI_0_awlock;
    wire   [2:0] HBM17_AXI_0_awprot;
    wire   HBM17_AXI_0_awready;
    wire   [2:0] HBM17_AXI_0_awsize;
    wire   [10:0] HBM17_AXI_0_awuser;
    wire   HBM17_AXI_0_awvalid;
    wire   [6:0] HBM17_AXI_0_bid;
    wire   HBM17_AXI_0_bready;
    wire   [1:0] HBM17_AXI_0_bresp;
    wire   [15:0] HBM17_AXI_0_buser;
    wire   HBM17_AXI_0_bvalid;
    wire   [255:0] HBM17_AXI_0_rdata;
    wire   [6:0] HBM17_AXI_0_rid;
    wire   HBM17_AXI_0_rlast;
    wire   HBM17_AXI_0_rready;
    wire   [1:0] HBM17_AXI_0_rresp;
    wire   HBM17_AXI_0_rvalid;
    wire   [255:0] HBM17_AXI_0_wdata;
    wire   HBM17_AXI_0_wlast;
    wire   HBM17_AXI_0_wready;
    wire   [31:0] HBM17_AXI_0_wstrb;
    wire   HBM17_AXI_0_wvalid;
	
    wire   [63:0] HBM18_AXI_0_araddr;
    wire   [1:0] HBM18_AXI_0_arburst;
    wire   [3:0] HBM18_AXI_0_arcache;
    wire   [6:0] HBM18_AXI_0_arid;
    wire   [7:0] HBM18_AXI_0_arlen;
    wire   HBM18_AXI_0_arlock;
    wire   [2:0] HBM18_AXI_0_arprot;
    wire   HBM18_AXI_0_arready;
    wire   [2:0] HBM18_AXI_0_arsize;
    wire   [10:0] HBM18_AXI_0_aruser;
    wire   HBM18_AXI_0_arvalid;
    wire   [63:0] HBM18_AXI_0_awaddr;
    wire   [1:0] HBM18_AXI_0_awburst;
    wire   [3:0] HBM18_AXI_0_awcache;
    wire   [6:0] HBM18_AXI_0_awid;
    wire   [7:0] HBM18_AXI_0_awlen;
    wire   HBM18_AXI_0_awlock;
    wire   [2:0] HBM18_AXI_0_awprot;
    wire   HBM18_AXI_0_awready;
    wire   [2:0] HBM18_AXI_0_awsize;
    wire   [10:0] HBM18_AXI_0_awuser;
    wire   HBM18_AXI_0_awvalid;
    wire   [6:0] HBM18_AXI_0_bid;
    wire   HBM18_AXI_0_bready;
    wire   [1:0] HBM18_AXI_0_bresp;
    wire   [15:0] HBM18_AXI_0_buser;
    wire   HBM18_AXI_0_bvalid;
    wire   [255:0] HBM18_AXI_0_rdata;
    wire   [6:0] HBM18_AXI_0_rid;
    wire   HBM18_AXI_0_rlast;
    wire   HBM18_AXI_0_rready;
    wire   [1:0] HBM18_AXI_0_rresp;
    wire   HBM18_AXI_0_rvalid;
    wire   [255:0] HBM18_AXI_0_wdata;
    wire   HBM18_AXI_0_wlast;
    wire   HBM18_AXI_0_wready;
    wire   [31:0] HBM18_AXI_0_wstrb;
    wire   HBM18_AXI_0_wvalid;
	
    wire   [63:0] HBM19_AXI_0_araddr;
    wire   [1:0] HBM19_AXI_0_arburst;
    wire   [3:0] HBM19_AXI_0_arcache;
    wire   [6:0] HBM19_AXI_0_arid;
    wire   [7:0] HBM19_AXI_0_arlen;
    wire   HBM19_AXI_0_arlock;
    wire   [2:0] HBM19_AXI_0_arprot;
    wire   HBM19_AXI_0_arready;
    wire   [2:0] HBM19_AXI_0_arsize;
    wire   [10:0] HBM19_AXI_0_aruser;
    wire   HBM19_AXI_0_arvalid;
    wire   [63:0] HBM19_AXI_0_awaddr;
    wire   [1:0] HBM19_AXI_0_awburst;
    wire   [3:0] HBM19_AXI_0_awcache;
    wire   [6:0] HBM19_AXI_0_awid;
    wire   [7:0] HBM19_AXI_0_awlen;
    wire   HBM19_AXI_0_awlock;
    wire   [2:0] HBM19_AXI_0_awprot;
    wire   HBM19_AXI_0_awready;
    wire   [2:0] HBM19_AXI_0_awsize;
    wire   [10:0] HBM19_AXI_0_awuser;
    wire   HBM19_AXI_0_awvalid;
    wire   [6:0] HBM19_AXI_0_bid;
    wire   HBM19_AXI_0_bready;
    wire   [1:0] HBM19_AXI_0_bresp;
    wire   [15:0] HBM19_AXI_0_buser;
    wire   HBM19_AXI_0_bvalid;
    wire   [255:0] HBM19_AXI_0_rdata;
    wire   [6:0] HBM19_AXI_0_rid;
    wire   HBM19_AXI_0_rlast;
    wire   HBM19_AXI_0_rready;
    wire   [1:0] HBM19_AXI_0_rresp;
    wire   HBM19_AXI_0_rvalid;
    wire   [255:0] HBM19_AXI_0_wdata;
    wire   HBM19_AXI_0_wlast;
    wire   HBM19_AXI_0_wready;
    wire   [31:0] HBM19_AXI_0_wstrb;
    wire   HBM19_AXI_0_wvalid;
	
    wire   [63:0] HBM20_AXI_0_araddr;
    wire   [1:0] HBM20_AXI_0_arburst;
    wire   [3:0] HBM20_AXI_0_arcache;
    wire   [6:0] HBM20_AXI_0_arid;
    wire   [7:0] HBM20_AXI_0_arlen;
    wire   HBM20_AXI_0_arlock;
    wire   [2:0] HBM20_AXI_0_arprot;
    wire   HBM20_AXI_0_arready;
    wire   [2:0] HBM20_AXI_0_arsize;
    wire   [10:0] HBM20_AXI_0_aruser;
    wire   HBM20_AXI_0_arvalid;
    wire   [63:0] HBM20_AXI_0_awaddr;
    wire   [1:0] HBM20_AXI_0_awburst;
    wire   [3:0] HBM20_AXI_0_awcache;
    wire   [6:0] HBM20_AXI_0_awid;
    wire   [7:0] HBM20_AXI_0_awlen;
    wire   HBM20_AXI_0_awlock;
    wire   [2:0] HBM20_AXI_0_awprot;
    wire   HBM20_AXI_0_awready;
    wire   [2:0] HBM20_AXI_0_awsize;
    wire   [10:0] HBM20_AXI_0_awuser;
    wire   HBM20_AXI_0_awvalid;
    wire   [6:0] HBM20_AXI_0_bid;
    wire   HBM20_AXI_0_bready;
    wire   [1:0] HBM20_AXI_0_bresp;
    wire   [15:0] HBM20_AXI_0_buser;
    wire   HBM20_AXI_0_bvalid;
    wire   [255:0] HBM20_AXI_0_rdata;
    wire   [6:0] HBM20_AXI_0_rid;
    wire   HBM20_AXI_0_rlast;
    wire   HBM20_AXI_0_rready;
    wire   [1:0] HBM20_AXI_0_rresp;
    wire   HBM20_AXI_0_rvalid;
    wire   [255:0] HBM20_AXI_0_wdata;
    wire   HBM20_AXI_0_wlast;
    wire   HBM20_AXI_0_wready;
    wire   [31:0] HBM20_AXI_0_wstrb;
    wire   HBM20_AXI_0_wvalid;
	
    wire   [63:0] HBM21_AXI_0_araddr;
    wire   [1:0] HBM21_AXI_0_arburst;
    wire   [3:0] HBM21_AXI_0_arcache;
    wire   [6:0] HBM21_AXI_0_arid;
    wire   [7:0] HBM21_AXI_0_arlen;
    wire   HBM21_AXI_0_arlock;
    wire   [2:0] HBM21_AXI_0_arprot;
    wire   HBM21_AXI_0_arready;
    wire   [2:0] HBM21_AXI_0_arsize;
    wire   [10:0] HBM21_AXI_0_aruser;
    wire   HBM21_AXI_0_arvalid;
    wire   [63:0] HBM21_AXI_0_awaddr;
    wire   [1:0] HBM21_AXI_0_awburst;
    wire   [3:0] HBM21_AXI_0_awcache;
    wire   [6:0] HBM21_AXI_0_awid;
    wire   [7:0] HBM21_AXI_0_awlen;
    wire   HBM21_AXI_0_awlock;
    wire   [2:0] HBM21_AXI_0_awprot;
    wire   HBM21_AXI_0_awready;
    wire   [2:0] HBM21_AXI_0_awsize;
    wire   [10:0] HBM21_AXI_0_awuser;
    wire   HBM21_AXI_0_awvalid;
    wire   [6:0] HBM21_AXI_0_bid;
    wire   HBM21_AXI_0_bready;
    wire   [1:0] HBM21_AXI_0_bresp;
    wire   [15:0] HBM21_AXI_0_buser;
    wire   HBM21_AXI_0_bvalid;
    wire   [255:0] HBM21_AXI_0_rdata;
    wire   [6:0] HBM21_AXI_0_rid;
    wire   HBM21_AXI_0_rlast;
    wire   HBM21_AXI_0_rready;
    wire   [1:0] HBM21_AXI_0_rresp;
    wire   HBM21_AXI_0_rvalid;
    wire   [255:0] HBM21_AXI_0_wdata;
    wire   HBM21_AXI_0_wlast;
    wire   HBM21_AXI_0_wready;
    wire   [31:0] HBM21_AXI_0_wstrb;
    wire   HBM21_AXI_0_wvalid;
	
    wire   [63:0] HBM22_AXI_0_araddr;
    wire   [1:0] HBM22_AXI_0_arburst;
    wire   [3:0] HBM22_AXI_0_arcache;
    wire   [6:0] HBM22_AXI_0_arid;
    wire   [7:0] HBM22_AXI_0_arlen;
    wire   HBM22_AXI_0_arlock;
    wire   [2:0] HBM22_AXI_0_arprot;
    wire   HBM22_AXI_0_arready;
    wire   [2:0] HBM22_AXI_0_arsize;
    wire   [10:0] HBM22_AXI_0_aruser;
    wire   HBM22_AXI_0_arvalid;
    wire   [63:0] HBM22_AXI_0_awaddr;
    wire   [1:0] HBM22_AXI_0_awburst;
    wire   [3:0] HBM22_AXI_0_awcache;
    wire   [6:0] HBM22_AXI_0_awid;
    wire   [7:0] HBM22_AXI_0_awlen;
    wire   HBM22_AXI_0_awlock;
    wire   [2:0] HBM22_AXI_0_awprot;
    wire   HBM22_AXI_0_awready;
    wire   [2:0] HBM22_AXI_0_awsize;
    wire   [10:0] HBM22_AXI_0_awuser;
    wire   HBM22_AXI_0_awvalid;
    wire   [6:0] HBM22_AXI_0_bid;
    wire   HBM22_AXI_0_bready;
    wire   [1:0] HBM22_AXI_0_bresp;
    wire   [15:0] HBM22_AXI_0_buser;
    wire   HBM22_AXI_0_bvalid;
    wire   [255:0] HBM22_AXI_0_rdata;
    wire   [6:0] HBM22_AXI_0_rid;
    wire   HBM22_AXI_0_rlast;
    wire   HBM22_AXI_0_rready;
    wire   [1:0] HBM22_AXI_0_rresp;
    wire   HBM22_AXI_0_rvalid;
    wire   [255:0] HBM22_AXI_0_wdata;
    wire   HBM22_AXI_0_wlast;
    wire   HBM22_AXI_0_wready;
    wire   [31:0] HBM22_AXI_0_wstrb;
    wire   HBM22_AXI_0_wvalid;
	
    wire   [63:0] HBM23_AXI_0_araddr;
    wire   [1:0] HBM23_AXI_0_arburst;
    wire   [3:0] HBM23_AXI_0_arcache;
    wire   [6:0] HBM23_AXI_0_arid;
    wire   [7:0] HBM23_AXI_0_arlen;
    wire   HBM23_AXI_0_arlock;
    wire   [2:0] HBM23_AXI_0_arprot;
    wire   HBM23_AXI_0_arready;
    wire   [2:0] HBM23_AXI_0_arsize;
    wire   [10:0] HBM23_AXI_0_aruser;
    wire   HBM23_AXI_0_arvalid;
    wire   [63:0] HBM23_AXI_0_awaddr;
    wire   [1:0] HBM23_AXI_0_awburst;
    wire   [3:0] HBM23_AXI_0_awcache;
    wire   [6:0] HBM23_AXI_0_awid;
    wire   [7:0] HBM23_AXI_0_awlen;
    wire   HBM23_AXI_0_awlock;
    wire   [2:0] HBM23_AXI_0_awprot;
    wire   HBM23_AXI_0_awready;
    wire   [2:0] HBM23_AXI_0_awsize;
    wire   [10:0] HBM23_AXI_0_awuser;
    wire   HBM23_AXI_0_awvalid;
    wire   [6:0] HBM23_AXI_0_bid;
    wire   HBM23_AXI_0_bready;
    wire   [1:0] HBM23_AXI_0_bresp;
    wire   [15:0] HBM23_AXI_0_buser;
    wire   HBM23_AXI_0_bvalid;
    wire   [255:0] HBM23_AXI_0_rdata;
    wire   [6:0] HBM23_AXI_0_rid;
    wire   HBM23_AXI_0_rlast;
    wire   HBM23_AXI_0_rready;
    wire   [1:0] HBM23_AXI_0_rresp;
    wire   HBM23_AXI_0_rvalid;
    wire   [255:0] HBM23_AXI_0_wdata;
    wire   HBM23_AXI_0_wlast;
    wire   HBM23_AXI_0_wready;
    wire   [31:0] HBM23_AXI_0_wstrb;
    wire   HBM23_AXI_0_wvalid;
	
    wire   [63:0] HBM24_AXI_0_araddr;
    wire   [1:0] HBM24_AXI_0_arburst;
    wire   [3:0] HBM24_AXI_0_arcache;
    wire   [6:0] HBM24_AXI_0_arid;
    wire   [7:0] HBM24_AXI_0_arlen;
    wire   HBM24_AXI_0_arlock;
    wire   [2:0] HBM24_AXI_0_arprot;
    wire   HBM24_AXI_0_arready;
    wire   [2:0] HBM24_AXI_0_arsize;
    wire   [10:0] HBM24_AXI_0_aruser;
    wire   HBM24_AXI_0_arvalid;
    wire   [63:0] HBM24_AXI_0_awaddr;
    wire   [1:0] HBM24_AXI_0_awburst;
    wire   [3:0] HBM24_AXI_0_awcache;
    wire   [6:0] HBM24_AXI_0_awid;
    wire   [7:0] HBM24_AXI_0_awlen;
    wire   HBM24_AXI_0_awlock;
    wire   [2:0] HBM24_AXI_0_awprot;
    wire   HBM24_AXI_0_awready;
    wire   [2:0] HBM24_AXI_0_awsize;
    wire   [10:0] HBM24_AXI_0_awuser;
    wire   HBM24_AXI_0_awvalid;
    wire   [6:0] HBM24_AXI_0_bid;
    wire   HBM24_AXI_0_bready;
    wire   [1:0] HBM24_AXI_0_bresp;
    wire   [15:0] HBM24_AXI_0_buser;
    wire   HBM24_AXI_0_bvalid;
    wire   [255:0] HBM24_AXI_0_rdata;
    wire   [6:0] HBM24_AXI_0_rid;
    wire   HBM24_AXI_0_rlast;
    wire   HBM24_AXI_0_rready;
    wire   [1:0] HBM24_AXI_0_rresp;
    wire   HBM24_AXI_0_rvalid;
    wire   [255:0] HBM24_AXI_0_wdata;
    wire   HBM24_AXI_0_wlast;
    wire   HBM24_AXI_0_wready;
    wire   [31:0] HBM24_AXI_0_wstrb;
    wire   HBM24_AXI_0_wvalid;
	
    wire   [63:0] HBM25_AXI_0_araddr;
    wire   [1:0] HBM25_AXI_0_arburst;
    wire   [3:0] HBM25_AXI_0_arcache;
    wire   [6:0] HBM25_AXI_0_arid;
    wire   [7:0] HBM25_AXI_0_arlen;
    wire   HBM25_AXI_0_arlock;
    wire   [2:0] HBM25_AXI_0_arprot;
    wire   HBM25_AXI_0_arready;
    wire   [2:0] HBM25_AXI_0_arsize;
    wire   [10:0] HBM25_AXI_0_aruser;
    wire   HBM25_AXI_0_arvalid;
    wire   [63:0] HBM25_AXI_0_awaddr;
    wire   [1:0] HBM25_AXI_0_awburst;
    wire   [3:0] HBM25_AXI_0_awcache;
    wire   [6:0] HBM25_AXI_0_awid;
    wire   [7:0] HBM25_AXI_0_awlen;
    wire   HBM25_AXI_0_awlock;
    wire   [2:0] HBM25_AXI_0_awprot;
    wire   HBM25_AXI_0_awready;
    wire   [2:0] HBM25_AXI_0_awsize;
    wire   [10:0] HBM25_AXI_0_awuser;
    wire   HBM25_AXI_0_awvalid;
    wire   [6:0] HBM25_AXI_0_bid;
    wire   HBM25_AXI_0_bready;
    wire   [1:0] HBM25_AXI_0_bresp;
    wire   [15:0] HBM25_AXI_0_buser;
    wire   HBM25_AXI_0_bvalid;
    wire   [255:0] HBM25_AXI_0_rdata;
    wire   [6:0] HBM25_AXI_0_rid;
    wire   HBM25_AXI_0_rlast;
    wire   HBM25_AXI_0_rready;
    wire   [1:0] HBM25_AXI_0_rresp;
    wire   HBM25_AXI_0_rvalid;
    wire   [255:0] HBM25_AXI_0_wdata;
    wire   HBM25_AXI_0_wlast;
    wire   HBM25_AXI_0_wready;
    wire   [31:0] HBM25_AXI_0_wstrb;
    wire   HBM25_AXI_0_wvalid;
	
    wire   [63:0] HBM26_AXI_0_araddr;
    wire   [1:0] HBM26_AXI_0_arburst;
    wire   [3:0] HBM26_AXI_0_arcache;
    wire   [6:0] HBM26_AXI_0_arid;
    wire   [7:0] HBM26_AXI_0_arlen;
    wire   HBM26_AXI_0_arlock;
    wire   [2:0] HBM26_AXI_0_arprot;
    wire   HBM26_AXI_0_arready;
    wire   [2:0] HBM26_AXI_0_arsize;
    wire   [10:0] HBM26_AXI_0_aruser;
    wire   HBM26_AXI_0_arvalid;
    wire   [63:0] HBM26_AXI_0_awaddr;
    wire   [1:0] HBM26_AXI_0_awburst;
    wire   [3:0] HBM26_AXI_0_awcache;
    wire   [6:0] HBM26_AXI_0_awid;
    wire   [7:0] HBM26_AXI_0_awlen;
    wire   HBM26_AXI_0_awlock;
    wire   [2:0] HBM26_AXI_0_awprot;
    wire   HBM26_AXI_0_awready;
    wire   [2:0] HBM26_AXI_0_awsize;
    wire   [10:0] HBM26_AXI_0_awuser;
    wire   HBM26_AXI_0_awvalid;
    wire   [6:0] HBM26_AXI_0_bid;
    wire   HBM26_AXI_0_bready;
    wire   [1:0] HBM26_AXI_0_bresp;
    wire   [15:0] HBM26_AXI_0_buser;
    wire   HBM26_AXI_0_bvalid;
    wire   [255:0] HBM26_AXI_0_rdata;
    wire   [6:0] HBM26_AXI_0_rid;
    wire   HBM26_AXI_0_rlast;
    wire   HBM26_AXI_0_rready;
    wire   [1:0] HBM26_AXI_0_rresp;
    wire   HBM26_AXI_0_rvalid;
    wire   [255:0] HBM26_AXI_0_wdata;
    wire   HBM26_AXI_0_wlast;
    wire   HBM26_AXI_0_wready;
    wire   [31:0] HBM26_AXI_0_wstrb;
    wire   HBM26_AXI_0_wvalid;
	
    wire   [63:0] HBM27_AXI_0_araddr;
    wire   [1:0] HBM27_AXI_0_arburst;
    wire   [3:0] HBM27_AXI_0_arcache;
    wire   [6:0] HBM27_AXI_0_arid;
    wire   [7:0] HBM27_AXI_0_arlen;
    wire   HBM27_AXI_0_arlock;
    wire   [2:0] HBM27_AXI_0_arprot;
    wire   HBM27_AXI_0_arready;
    wire   [2:0] HBM27_AXI_0_arsize;
    wire   [10:0] HBM27_AXI_0_aruser;
    wire   HBM27_AXI_0_arvalid;
    wire   [63:0] HBM27_AXI_0_awaddr;
    wire   [1:0] HBM27_AXI_0_awburst;
    wire   [3:0] HBM27_AXI_0_awcache;
    wire   [6:0] HBM27_AXI_0_awid;
    wire   [7:0] HBM27_AXI_0_awlen;
    wire   HBM27_AXI_0_awlock;
    wire   [2:0] HBM27_AXI_0_awprot;
    wire   HBM27_AXI_0_awready;
    wire   [2:0] HBM27_AXI_0_awsize;
    wire   [10:0] HBM27_AXI_0_awuser;
    wire   HBM27_AXI_0_awvalid;
    wire   [6:0] HBM27_AXI_0_bid;
    wire   HBM27_AXI_0_bready;
    wire   [1:0] HBM27_AXI_0_bresp;
    wire   [15:0] HBM27_AXI_0_buser;
    wire   HBM27_AXI_0_bvalid;
    wire   [255:0] HBM27_AXI_0_rdata;
    wire   [6:0] HBM27_AXI_0_rid;
    wire   HBM27_AXI_0_rlast;
    wire   HBM27_AXI_0_rready;
    wire   [1:0] HBM27_AXI_0_rresp;
    wire   HBM27_AXI_0_rvalid;
    wire   [255:0] HBM27_AXI_0_wdata;
    wire   HBM27_AXI_0_wlast;
    wire   HBM27_AXI_0_wready;
    wire   [31:0] HBM27_AXI_0_wstrb;
    wire   HBM27_AXI_0_wvalid;
	
    wire   [63:0] HBM28_AXI_0_araddr;
    wire   [1:0] HBM28_AXI_0_arburst;
    wire   [3:0] HBM28_AXI_0_arcache;
    wire   [6:0] HBM28_AXI_0_arid;
    wire   [7:0] HBM28_AXI_0_arlen;
    wire   HBM28_AXI_0_arlock;
    wire   [2:0] HBM28_AXI_0_arprot;
    wire   HBM28_AXI_0_arready;
    wire   [2:0] HBM28_AXI_0_arsize;
    wire   [10:0] HBM28_AXI_0_aruser;
    wire   HBM28_AXI_0_arvalid;
    wire   [63:0] HBM28_AXI_0_awaddr;
    wire   [1:0] HBM28_AXI_0_awburst;
    wire   [3:0] HBM28_AXI_0_awcache;
    wire   [6:0] HBM28_AXI_0_awid;
    wire   [7:0] HBM28_AXI_0_awlen;
    wire   HBM28_AXI_0_awlock;
    wire   [2:0] HBM28_AXI_0_awprot;
    wire   HBM28_AXI_0_awready;
    wire   [2:0] HBM28_AXI_0_awsize;
    wire   [10:0] HBM28_AXI_0_awuser;
    wire   HBM28_AXI_0_awvalid;
    wire   [6:0] HBM28_AXI_0_bid;
    wire   HBM28_AXI_0_bready;
    wire   [1:0] HBM28_AXI_0_bresp;
    wire   [15:0] HBM28_AXI_0_buser;
    wire   HBM28_AXI_0_bvalid;
    wire   [255:0] HBM28_AXI_0_rdata;
    wire   [6:0] HBM28_AXI_0_rid;
    wire   HBM28_AXI_0_rlast;
    wire   HBM28_AXI_0_rready;
    wire   [1:0] HBM28_AXI_0_rresp;
    wire   HBM28_AXI_0_rvalid;
    wire   [255:0] HBM28_AXI_0_wdata;
    wire   HBM28_AXI_0_wlast;
    wire   HBM28_AXI_0_wready;
    wire   [31:0] HBM28_AXI_0_wstrb;
    wire   HBM28_AXI_0_wvalid;
	
    wire   [63:0] HBM29_AXI_0_araddr;
    wire   [1:0] HBM29_AXI_0_arburst;
    wire   [3:0] HBM29_AXI_0_arcache;
    wire   [6:0] HBM29_AXI_0_arid;
    wire   [7:0] HBM29_AXI_0_arlen;
    wire   HBM29_AXI_0_arlock;
    wire   [2:0] HBM29_AXI_0_arprot;
    wire   HBM29_AXI_0_arready;
    wire   [2:0] HBM29_AXI_0_arsize;
    wire   [10:0] HBM29_AXI_0_aruser;
    wire   HBM29_AXI_0_arvalid;
    wire   [63:0] HBM29_AXI_0_awaddr;
    wire   [1:0] HBM29_AXI_0_awburst;
    wire   [3:0] HBM29_AXI_0_awcache;
    wire   [6:0] HBM29_AXI_0_awid;
    wire   [7:0] HBM29_AXI_0_awlen;
    wire   HBM29_AXI_0_awlock;
    wire   [2:0] HBM29_AXI_0_awprot;
    wire   HBM29_AXI_0_awready;
    wire   [2:0] HBM29_AXI_0_awsize;
    wire   [10:0] HBM29_AXI_0_awuser;
    wire   HBM29_AXI_0_awvalid;
    wire   [6:0] HBM29_AXI_0_bid;
    wire   HBM29_AXI_0_bready;
    wire   [1:0] HBM29_AXI_0_bresp;
    wire   [15:0] HBM29_AXI_0_buser;
    wire   HBM29_AXI_0_bvalid;
    wire   [255:0] HBM29_AXI_0_rdata;
    wire   [6:0] HBM29_AXI_0_rid;
    wire   HBM29_AXI_0_rlast;
    wire   HBM29_AXI_0_rready;
    wire   [1:0] HBM29_AXI_0_rresp;
    wire   HBM29_AXI_0_rvalid;
    wire   [255:0] HBM29_AXI_0_wdata;
    wire   HBM29_AXI_0_wlast;
    wire   HBM29_AXI_0_wready;
    wire   [31:0] HBM29_AXI_0_wstrb;
    wire   HBM29_AXI_0_wvalid;
	
    wire   [63:0] HBM30_AXI_0_araddr;
    wire   [1:0] HBM30_AXI_0_arburst;
    wire   [3:0] HBM30_AXI_0_arcache;
    wire   [6:0] HBM30_AXI_0_arid;
    wire   [7:0] HBM30_AXI_0_arlen;
    wire   HBM30_AXI_0_arlock;
    wire   [2:0] HBM30_AXI_0_arprot;
    wire   HBM30_AXI_0_arready;
    wire   [2:0] HBM30_AXI_0_arsize;
    wire   [10:0] HBM30_AXI_0_aruser;
    wire   HBM30_AXI_0_arvalid;
    wire   [63:0] HBM30_AXI_0_awaddr;
    wire   [1:0] HBM30_AXI_0_awburst;
    wire   [3:0] HBM30_AXI_0_awcache;
    wire   [6:0] HBM30_AXI_0_awid;
    wire   [7:0] HBM30_AXI_0_awlen;
    wire   HBM30_AXI_0_awlock;
    wire   [2:0] HBM30_AXI_0_awprot;
    wire   HBM30_AXI_0_awready;
    wire   [2:0] HBM30_AXI_0_awsize;
    wire   [10:0] HBM30_AXI_0_awuser;
    wire   HBM30_AXI_0_awvalid;
    wire   [6:0] HBM30_AXI_0_bid;
    wire   HBM30_AXI_0_bready;
    wire   [1:0] HBM30_AXI_0_bresp;
    wire   [15:0] HBM30_AXI_0_buser;
    wire   HBM30_AXI_0_bvalid;
    wire   [255:0] HBM30_AXI_0_rdata;
    wire   [6:0] HBM30_AXI_0_rid;
    wire   HBM30_AXI_0_rlast;
    wire   HBM30_AXI_0_rready;
    wire   [1:0] HBM30_AXI_0_rresp;
    wire   HBM30_AXI_0_rvalid;
    wire   [255:0] HBM30_AXI_0_wdata;
    wire   HBM30_AXI_0_wlast;
    wire   HBM30_AXI_0_wready;
    wire   [31:0] HBM30_AXI_0_wstrb;
    wire   HBM30_AXI_0_wvalid;
	
    wire   [63:0] HBM31_AXI_0_araddr;
    wire   [1:0] HBM31_AXI_0_arburst;
    wire   [3:0] HBM31_AXI_0_arcache;
    wire   [6:0] HBM31_AXI_0_arid;
    wire   [7:0] HBM31_AXI_0_arlen;
    wire   HBM31_AXI_0_arlock;
    wire   [2:0] HBM31_AXI_0_arprot;
    wire   HBM31_AXI_0_arready;
    wire   [2:0] HBM31_AXI_0_arsize;
    wire   [10:0] HBM31_AXI_0_aruser;
    wire   HBM31_AXI_0_arvalid;
    wire   [63:0] HBM31_AXI_0_awaddr;
    wire   [1:0] HBM31_AXI_0_awburst;
    wire   [3:0] HBM31_AXI_0_awcache;
    wire   [6:0] HBM31_AXI_0_awid;
    wire   [7:0] HBM31_AXI_0_awlen;
    wire   HBM31_AXI_0_awlock;
    wire   [2:0] HBM31_AXI_0_awprot;
    wire   HBM31_AXI_0_awready;
    wire   [2:0] HBM31_AXI_0_awsize;
    wire   [10:0] HBM31_AXI_0_awuser;
    wire   HBM31_AXI_0_awvalid;
    wire   [6:0] HBM31_AXI_0_bid;
    wire   HBM31_AXI_0_bready;
    wire   [1:0] HBM31_AXI_0_bresp;
    wire   [15:0] HBM31_AXI_0_buser;
    wire   HBM31_AXI_0_bvalid;
    wire   [255:0] HBM31_AXI_0_rdata;
    wire   [6:0] HBM31_AXI_0_rid;
    wire   HBM31_AXI_0_rlast;
    wire   HBM31_AXI_0_rready;
    wire   [1:0] HBM31_AXI_0_rresp;
    wire   HBM31_AXI_0_rvalid;
    wire   [255:0] HBM31_AXI_0_wdata;
    wire   HBM31_AXI_0_wlast;
    wire   HBM31_AXI_0_wready;
    wire   [31:0] HBM31_AXI_0_wstrb;
    wire   HBM31_AXI_0_wvalid;

    wire   quant_query_wr_addr_en;
    wire   quant_query_0_rd_addr_en;
    wire   quant_query_1_rd_addr_en;	

    wire   quant_query_wr_addr_clr;
    wire   quant_query_0_rd_addr_clr;
    wire   quant_query_1_rd_addr_clr;	

    wire   [4:0] quant_query_wr_addr;
	wire   [4:0] quant_query_wr_addr_thr;// if PCA_NUM = 128, quant_query_wr_addr_thr = 128/128 - 1 = 0
	wire   [4:0] quant_query_0_rd_addr;
	wire   [7:0] quant_query_1_rd_addr;

    wire   quant_query_wr_addr_is_thr;

    wire   quant_query_wr_en;	
	
    wire   factor_fifo_rd_en;
    wire   factor_fifo_0_rd_en;
    wire   factor_fifo_1_rd_en;
    wire   factor_fifo_2_rd_en;
    wire   factor_fifo_3_rd_en;
    wire   factor_fifo_4_rd_en;
    wire   factor_fifo_5_rd_en;
    wire   factor_fifo_6_rd_en;
    wire   factor_fifo_7_rd_en;
    wire   factor_fifo_8_rd_en;
    wire   factor_fifo_9_rd_en;	
    wire   factor_fifo_10_rd_en;
    wire   factor_fifo_11_rd_en;
    wire   factor_fifo_12_rd_en;
    wire   factor_fifo_13_rd_en;
    wire   factor_fifo_14_rd_en;
    wire   factor_fifo_15_rd_en;
    wire   factor_fifo_16_rd_en;
    wire   factor_fifo_17_rd_en;
    wire   factor_fifo_18_rd_en;
    wire   factor_fifo_19_rd_en;	
    wire   factor_fifo_20_rd_en;
    wire   factor_fifo_21_rd_en;
    wire   factor_fifo_22_rd_en;
    wire   factor_fifo_23_rd_en;
    wire   factor_fifo_24_rd_en;
    wire   factor_fifo_25_rd_en;
    wire   factor_fifo_26_rd_en;
    wire   factor_fifo_27_rd_en;
    wire   factor_fifo_28_rd_en;
    wire   factor_fifo_29_rd_en;	
    wire   factor_fifo_30_rd_en;
    wire   factor_fifo_31_rd_en;
    wire   factor_fifo_32_rd_en;
    wire   factor_fifo_33_rd_en;
    wire   factor_fifo_34_rd_en;
    wire   factor_fifo_35_rd_en;
    wire   factor_fifo_36_rd_en;
    wire   factor_fifo_37_rd_en;
    wire   factor_fifo_38_rd_en;
    wire   factor_fifo_39_rd_en;	
    wire   factor_fifo_40_rd_en;
    wire   factor_fifo_41_rd_en;
    wire   factor_fifo_42_rd_en;
    wire   factor_fifo_43_rd_en;
    wire   factor_fifo_44_rd_en;
    wire   factor_fifo_45_rd_en;
    wire   factor_fifo_46_rd_en;
    wire   factor_fifo_47_rd_en;
    wire   factor_fifo_48_rd_en;
    wire   factor_fifo_49_rd_en;	
    wire   factor_fifo_50_rd_en;
    wire   factor_fifo_51_rd_en;
    wire   factor_fifo_52_rd_en;
    wire   factor_fifo_53_rd_en;
    wire   factor_fifo_54_rd_en;
    wire   factor_fifo_55_rd_en;
    wire   factor_fifo_56_rd_en;
    wire   factor_fifo_57_rd_en;
    wire   factor_fifo_58_rd_en;
    wire   factor_fifo_59_rd_en;	
    wire   factor_fifo_60_rd_en;
    wire   factor_fifo_61_rd_en;
    wire   factor_fifo_62_rd_en;
    wire   factor_fifo_63_rd_en;

    wire   factor_fifo_0_wr_en;
    wire   factor_fifo_1_wr_en;
    wire   factor_fifo_2_wr_en;
    wire   factor_fifo_3_wr_en;
    wire   factor_fifo_4_wr_en;
    wire   factor_fifo_5_wr_en;
    wire   factor_fifo_6_wr_en;
    wire   factor_fifo_7_wr_en;
    wire   factor_fifo_8_wr_en;
    wire   factor_fifo_9_wr_en;	
    wire   factor_fifo_10_wr_en;
    wire   factor_fifo_11_wr_en;
    wire   factor_fifo_12_wr_en;
    wire   factor_fifo_13_wr_en;
    wire   factor_fifo_14_wr_en;
    wire   factor_fifo_15_wr_en;
    wire   factor_fifo_16_wr_en;
    wire   factor_fifo_17_wr_en;
    wire   factor_fifo_18_wr_en;
    wire   factor_fifo_19_wr_en;	
    wire   factor_fifo_20_wr_en;
    wire   factor_fifo_21_wr_en;
    wire   factor_fifo_22_wr_en;
    wire   factor_fifo_23_wr_en;
    wire   factor_fifo_24_wr_en;
    wire   factor_fifo_25_wr_en;
    wire   factor_fifo_26_wr_en;
    wire   factor_fifo_27_wr_en;
    wire   factor_fifo_28_wr_en;
    wire   factor_fifo_29_wr_en;	
    wire   factor_fifo_30_wr_en;
    wire   factor_fifo_31_wr_en;
    wire   factor_fifo_32_wr_en;
    wire   factor_fifo_33_wr_en;
    wire   factor_fifo_34_wr_en;
    wire   factor_fifo_35_wr_en;
    wire   factor_fifo_36_wr_en;
    wire   factor_fifo_37_wr_en;
    wire   factor_fifo_38_wr_en;
    wire   factor_fifo_39_wr_en;	
    wire   factor_fifo_40_wr_en;
    wire   factor_fifo_41_wr_en;
    wire   factor_fifo_42_wr_en;
    wire   factor_fifo_43_wr_en;
    wire   factor_fifo_44_wr_en;
    wire   factor_fifo_45_wr_en;
    wire   factor_fifo_46_wr_en;
    wire   factor_fifo_47_wr_en;
    wire   factor_fifo_48_wr_en;
    wire   factor_fifo_49_wr_en;	
    wire   factor_fifo_50_wr_en;
    wire   factor_fifo_51_wr_en;
    wire   factor_fifo_52_wr_en;
    wire   factor_fifo_53_wr_en;
    wire   factor_fifo_54_wr_en;
    wire   factor_fifo_55_wr_en;
    wire   factor_fifo_56_wr_en;
    wire   factor_fifo_57_wr_en;
    wire   factor_fifo_58_wr_en;
    wire   factor_fifo_59_wr_en;	
    wire   factor_fifo_60_wr_en;
    wire   factor_fifo_61_wr_en;
    wire   factor_fifo_62_wr_en;
    wire   factor_fifo_63_wr_en;

    wire   short_code_fifo_rd_en;
    wire   short_code_fifo_0_rd_en;
    wire   short_code_fifo_1_rd_en;
    wire   short_code_fifo_2_rd_en;
    wire   short_code_fifo_3_rd_en;
    wire   short_code_fifo_4_rd_en;
    wire   short_code_fifo_5_rd_en;
    wire   short_code_fifo_6_rd_en;
    wire   short_code_fifo_7_rd_en;
    wire   short_code_fifo_8_rd_en;
    wire   short_code_fifo_9_rd_en;	
    wire   short_code_fifo_10_rd_en;
    wire   short_code_fifo_11_rd_en;
    wire   short_code_fifo_12_rd_en;
    wire   short_code_fifo_13_rd_en;
    wire   short_code_fifo_14_rd_en;
    wire   short_code_fifo_15_rd_en;
    wire   short_code_fifo_16_rd_en;
    wire   short_code_fifo_17_rd_en;
    wire   short_code_fifo_18_rd_en;
    wire   short_code_fifo_19_rd_en;	
    wire   short_code_fifo_20_rd_en;
    wire   short_code_fifo_21_rd_en;
    wire   short_code_fifo_22_rd_en;
    wire   short_code_fifo_23_rd_en;
    wire   short_code_fifo_24_rd_en;
    wire   short_code_fifo_25_rd_en;
    wire   short_code_fifo_26_rd_en;
    wire   short_code_fifo_27_rd_en;
    wire   short_code_fifo_28_rd_en;
    wire   short_code_fifo_29_rd_en;	
    wire   short_code_fifo_30_rd_en;
    wire   short_code_fifo_31_rd_en;
    wire   short_code_fifo_32_rd_en;
    wire   short_code_fifo_33_rd_en;
    wire   short_code_fifo_34_rd_en;
    wire   short_code_fifo_35_rd_en;
    wire   short_code_fifo_36_rd_en;
    wire   short_code_fifo_37_rd_en;
    wire   short_code_fifo_38_rd_en;
    wire   short_code_fifo_39_rd_en;	
    wire   short_code_fifo_40_rd_en;
    wire   short_code_fifo_41_rd_en;
    wire   short_code_fifo_42_rd_en;
    wire   short_code_fifo_43_rd_en;
    wire   short_code_fifo_44_rd_en;
    wire   short_code_fifo_45_rd_en;
    wire   short_code_fifo_46_rd_en;
    wire   short_code_fifo_47_rd_en;
    wire   short_code_fifo_48_rd_en;
    wire   short_code_fifo_49_rd_en;	
    wire   short_code_fifo_50_rd_en;
    wire   short_code_fifo_51_rd_en;
    wire   short_code_fifo_52_rd_en;
    wire   short_code_fifo_53_rd_en;
    wire   short_code_fifo_54_rd_en;
    wire   short_code_fifo_55_rd_en;
    wire   short_code_fifo_56_rd_en;
    wire   short_code_fifo_57_rd_en;
    wire   short_code_fifo_58_rd_en;
    wire   short_code_fifo_59_rd_en;	
    wire   short_code_fifo_60_rd_en;
    wire   short_code_fifo_61_rd_en;
    wire   short_code_fifo_62_rd_en;
    wire   short_code_fifo_63_rd_en;

    wire   short_code_fifo_0_wr_en;
    wire   short_code_fifo_1_wr_en;
    wire   short_code_fifo_2_wr_en;
    wire   short_code_fifo_3_wr_en;
    wire   short_code_fifo_4_wr_en;
    wire   short_code_fifo_5_wr_en;
    wire   short_code_fifo_6_wr_en;
    wire   short_code_fifo_7_wr_en;
    wire   short_code_fifo_8_wr_en;
    wire   short_code_fifo_9_wr_en;	
    wire   short_code_fifo_10_wr_en;
    wire   short_code_fifo_11_wr_en;
    wire   short_code_fifo_12_wr_en;
    wire   short_code_fifo_13_wr_en;
    wire   short_code_fifo_14_wr_en;
    wire   short_code_fifo_15_wr_en;
    wire   short_code_fifo_16_wr_en;
    wire   short_code_fifo_17_wr_en;
    wire   short_code_fifo_18_wr_en;
    wire   short_code_fifo_19_wr_en;	
    wire   short_code_fifo_20_wr_en;
    wire   short_code_fifo_21_wr_en;
    wire   short_code_fifo_22_wr_en;
    wire   short_code_fifo_23_wr_en;
    wire   short_code_fifo_24_wr_en;
    wire   short_code_fifo_25_wr_en;
    wire   short_code_fifo_26_wr_en;
    wire   short_code_fifo_27_wr_en;
    wire   short_code_fifo_28_wr_en;
    wire   short_code_fifo_29_wr_en;	
    wire   short_code_fifo_30_wr_en;
    wire   short_code_fifo_31_wr_en;
    wire   short_code_fifo_32_wr_en;
    wire   short_code_fifo_33_wr_en;
    wire   short_code_fifo_34_wr_en;
    wire   short_code_fifo_35_wr_en;
    wire   short_code_fifo_36_wr_en;
    wire   short_code_fifo_37_wr_en;
    wire   short_code_fifo_38_wr_en;
    wire   short_code_fifo_39_wr_en;	
    wire   short_code_fifo_40_wr_en;
    wire   short_code_fifo_41_wr_en;
    wire   short_code_fifo_42_wr_en;
    wire   short_code_fifo_43_wr_en;
    wire   short_code_fifo_44_wr_en;
    wire   short_code_fifo_45_wr_en;
    wire   short_code_fifo_46_wr_en;
    wire   short_code_fifo_47_wr_en;
    wire   short_code_fifo_48_wr_en;
    wire   short_code_fifo_49_wr_en;	
    wire   short_code_fifo_50_wr_en;
    wire   short_code_fifo_51_wr_en;
    wire   short_code_fifo_52_wr_en;
    wire   short_code_fifo_53_wr_en;
    wire   short_code_fifo_54_wr_en;
    wire   short_code_fifo_55_wr_en;
    wire   short_code_fifo_56_wr_en;
    wire   short_code_fifo_57_wr_en;
    wire   short_code_fifo_58_wr_en;
    wire   short_code_fifo_59_wr_en;	
    wire   short_code_fifo_60_wr_en;
    wire   short_code_fifo_61_wr_en;
    wire   short_code_fifo_62_wr_en;
    wire   short_code_fifo_63_wr_en;

    wire   [63:0] long_code_fifo_rd_en;

    wire   long_code_fifo_0_wr_en;
    wire   long_code_fifo_1_wr_en;
    wire   long_code_fifo_2_wr_en;
    wire   long_code_fifo_3_wr_en;
    wire   long_code_fifo_4_wr_en;
    wire   long_code_fifo_5_wr_en;
    wire   long_code_fifo_6_wr_en;
    wire   long_code_fifo_7_wr_en;
    wire   long_code_fifo_8_wr_en;
    wire   long_code_fifo_9_wr_en;	
    wire   long_code_fifo_10_wr_en;
    wire   long_code_fifo_11_wr_en;
    wire   long_code_fifo_12_wr_en;
    wire   long_code_fifo_13_wr_en;
    wire   long_code_fifo_14_wr_en;
    wire   long_code_fifo_15_wr_en;
    wire   long_code_fifo_16_wr_en;
    wire   long_code_fifo_17_wr_en;
    wire   long_code_fifo_18_wr_en;
    wire   long_code_fifo_19_wr_en;	
    wire   long_code_fifo_20_wr_en;
    wire   long_code_fifo_21_wr_en;
    wire   long_code_fifo_22_wr_en;
    wire   long_code_fifo_23_wr_en;
    wire   long_code_fifo_24_wr_en;
    wire   long_code_fifo_25_wr_en;
    wire   long_code_fifo_26_wr_en;
    wire   long_code_fifo_27_wr_en;
    wire   long_code_fifo_28_wr_en;
    wire   long_code_fifo_29_wr_en;	
    wire   long_code_fifo_30_wr_en;
    wire   long_code_fifo_31_wr_en;
    wire   long_code_fifo_32_wr_en;
    wire   long_code_fifo_33_wr_en;
    wire   long_code_fifo_34_wr_en;
    wire   long_code_fifo_35_wr_en;
    wire   long_code_fifo_36_wr_en;
    wire   long_code_fifo_37_wr_en;
    wire   long_code_fifo_38_wr_en;
    wire   long_code_fifo_39_wr_en;	
    wire   long_code_fifo_40_wr_en;
    wire   long_code_fifo_41_wr_en;
    wire   long_code_fifo_42_wr_en;
    wire   long_code_fifo_43_wr_en;
    wire   long_code_fifo_44_wr_en;
    wire   long_code_fifo_45_wr_en;
    wire   long_code_fifo_46_wr_en;
    wire   long_code_fifo_47_wr_en;
    wire   long_code_fifo_48_wr_en;
    wire   long_code_fifo_49_wr_en;	
    wire   long_code_fifo_50_wr_en;
    wire   long_code_fifo_51_wr_en;
    wire   long_code_fifo_52_wr_en;
    wire   long_code_fifo_53_wr_en;
    wire   long_code_fifo_54_wr_en;
    wire   long_code_fifo_55_wr_en;
    wire   long_code_fifo_56_wr_en;
    wire   long_code_fifo_57_wr_en;
    wire   long_code_fifo_58_wr_en;
    wire   long_code_fifo_59_wr_en;	
    wire   long_code_fifo_60_wr_en;
    wire   long_code_fifo_61_wr_en;
    wire   long_code_fifo_62_wr_en;
    wire   long_code_fifo_63_wr_en;
	
    wire   factor_fifo_empty;
    wire   factor_fifo_0_empty;
    wire   factor_fifo_1_empty;
    wire   factor_fifo_2_empty;
    wire   factor_fifo_3_empty;
    wire   factor_fifo_4_empty;
    wire   factor_fifo_5_empty;
    wire   factor_fifo_6_empty;
    wire   factor_fifo_7_empty;
    wire   factor_fifo_8_empty;
    wire   factor_fifo_9_empty;	
    wire   factor_fifo_10_empty;
    wire   factor_fifo_11_empty;
    wire   factor_fifo_12_empty;
    wire   factor_fifo_13_empty;
    wire   factor_fifo_14_empty;
    wire   factor_fifo_15_empty;
    wire   factor_fifo_16_empty;
    wire   factor_fifo_17_empty;
    wire   factor_fifo_18_empty;
    wire   factor_fifo_19_empty;	
    wire   factor_fifo_20_empty;
    wire   factor_fifo_21_empty;
    wire   factor_fifo_22_empty;
    wire   factor_fifo_23_empty;
    wire   factor_fifo_24_empty;
    wire   factor_fifo_25_empty;
    wire   factor_fifo_26_empty;
    wire   factor_fifo_27_empty;
    wire   factor_fifo_28_empty;
    wire   factor_fifo_29_empty;	
    wire   factor_fifo_30_empty;
    wire   factor_fifo_31_empty;
    wire   factor_fifo_32_empty;
    wire   factor_fifo_33_empty;
    wire   factor_fifo_34_empty;
    wire   factor_fifo_35_empty;
    wire   factor_fifo_36_empty;
    wire   factor_fifo_37_empty;
    wire   factor_fifo_38_empty;
    wire   factor_fifo_39_empty;	
    wire   factor_fifo_40_empty;
    wire   factor_fifo_41_empty;
    wire   factor_fifo_42_empty;
    wire   factor_fifo_43_empty;
    wire   factor_fifo_44_empty;
    wire   factor_fifo_45_empty;
    wire   factor_fifo_46_empty;
    wire   factor_fifo_47_empty;
    wire   factor_fifo_48_empty;
    wire   factor_fifo_49_empty;	
    wire   factor_fifo_50_empty;
    wire   factor_fifo_51_empty;
    wire   factor_fifo_52_empty;
    wire   factor_fifo_53_empty;
    wire   factor_fifo_54_empty;
    wire   factor_fifo_55_empty;
    wire   factor_fifo_56_empty;
    wire   factor_fifo_57_empty;
    wire   factor_fifo_58_empty;
    wire   factor_fifo_59_empty;	
    wire   factor_fifo_60_empty;
    wire   factor_fifo_61_empty;
    wire   factor_fifo_62_empty;
    wire   factor_fifo_63_empty;

    wire   factor_fifo_0_full;
    wire   factor_fifo_1_full;
    wire   factor_fifo_2_full;
    wire   factor_fifo_3_full;
    wire   factor_fifo_4_full;
    wire   factor_fifo_5_full;
    wire   factor_fifo_6_full;
    wire   factor_fifo_7_full;
    wire   factor_fifo_8_full;
    wire   factor_fifo_9_full;	
    wire   factor_fifo_10_full;
    wire   factor_fifo_11_full;
    wire   factor_fifo_12_full;
    wire   factor_fifo_13_full;
    wire   factor_fifo_14_full;
    wire   factor_fifo_15_full;
    wire   factor_fifo_16_full;
    wire   factor_fifo_17_full;
    wire   factor_fifo_18_full;
    wire   factor_fifo_19_full;	
    wire   factor_fifo_20_full;
    wire   factor_fifo_21_full;
    wire   factor_fifo_22_full;
    wire   factor_fifo_23_full;
    wire   factor_fifo_24_full;
    wire   factor_fifo_25_full;
    wire   factor_fifo_26_full;
    wire   factor_fifo_27_full;
    wire   factor_fifo_28_full;
    wire   factor_fifo_29_full;	
    wire   factor_fifo_30_full;
    wire   factor_fifo_31_full;
    wire   factor_fifo_32_full;
    wire   factor_fifo_33_full;
    wire   factor_fifo_34_full;
    wire   factor_fifo_35_full;
    wire   factor_fifo_36_full;
    wire   factor_fifo_37_full;
    wire   factor_fifo_38_full;
    wire   factor_fifo_39_full;	
    wire   factor_fifo_40_full;
    wire   factor_fifo_41_full;
    wire   factor_fifo_42_full;
    wire   factor_fifo_43_full;
    wire   factor_fifo_44_full;
    wire   factor_fifo_45_full;
    wire   factor_fifo_46_full;
    wire   factor_fifo_47_full;
    wire   factor_fifo_48_full;
    wire   factor_fifo_49_full;	
    wire   factor_fifo_50_full;
    wire   factor_fifo_51_full;
    wire   factor_fifo_52_full;
    wire   factor_fifo_53_full;
    wire   factor_fifo_54_full;
    wire   factor_fifo_55_full;
    wire   factor_fifo_56_full;
    wire   factor_fifo_57_full;
    wire   factor_fifo_58_full;
    wire   factor_fifo_59_full;	
    wire   factor_fifo_60_full;
    wire   factor_fifo_61_full;
    wire   factor_fifo_62_full;
    wire   factor_fifo_63_full;

    wire   short_code_fifo_empty;
    wire   short_code_fifo_0_empty;
    wire   short_code_fifo_1_empty;
    wire   short_code_fifo_2_empty;
    wire   short_code_fifo_3_empty;
    wire   short_code_fifo_4_empty;
    wire   short_code_fifo_5_empty;
    wire   short_code_fifo_6_empty;
    wire   short_code_fifo_7_empty;
    wire   short_code_fifo_8_empty;
    wire   short_code_fifo_9_empty;	
    wire   short_code_fifo_10_empty;
    wire   short_code_fifo_11_empty;
    wire   short_code_fifo_12_empty;
    wire   short_code_fifo_13_empty;
    wire   short_code_fifo_14_empty;
    wire   short_code_fifo_15_empty;
    wire   short_code_fifo_16_empty;
    wire   short_code_fifo_17_empty;
    wire   short_code_fifo_18_empty;
    wire   short_code_fifo_19_empty;	
    wire   short_code_fifo_20_empty;
    wire   short_code_fifo_21_empty;
    wire   short_code_fifo_22_empty;
    wire   short_code_fifo_23_empty;
    wire   short_code_fifo_24_empty;
    wire   short_code_fifo_25_empty;
    wire   short_code_fifo_26_empty;
    wire   short_code_fifo_27_empty;
    wire   short_code_fifo_28_empty;
    wire   short_code_fifo_29_empty;	
    wire   short_code_fifo_30_empty;
    wire   short_code_fifo_31_empty;
    wire   short_code_fifo_32_empty;
    wire   short_code_fifo_33_empty;
    wire   short_code_fifo_34_empty;
    wire   short_code_fifo_35_empty;
    wire   short_code_fifo_36_empty;
    wire   short_code_fifo_37_empty;
    wire   short_code_fifo_38_empty;
    wire   short_code_fifo_39_empty;	
    wire   short_code_fifo_40_empty;
    wire   short_code_fifo_41_empty;
    wire   short_code_fifo_42_empty;
    wire   short_code_fifo_43_empty;
    wire   short_code_fifo_44_empty;
    wire   short_code_fifo_45_empty;
    wire   short_code_fifo_46_empty;
    wire   short_code_fifo_47_empty;
    wire   short_code_fifo_48_empty;
    wire   short_code_fifo_49_empty;	
    wire   short_code_fifo_50_empty;
    wire   short_code_fifo_51_empty;
    wire   short_code_fifo_52_empty;
    wire   short_code_fifo_53_empty;
    wire   short_code_fifo_54_empty;
    wire   short_code_fifo_55_empty;
    wire   short_code_fifo_56_empty;
    wire   short_code_fifo_57_empty;
    wire   short_code_fifo_58_empty;
    wire   short_code_fifo_59_empty;	
    wire   short_code_fifo_60_empty;
    wire   short_code_fifo_61_empty;
    wire   short_code_fifo_62_empty;
    wire   short_code_fifo_63_empty;

    wire   short_code_fifo_0_full;
    wire   short_code_fifo_1_full;
    wire   short_code_fifo_2_full;
    wire   short_code_fifo_3_full;
    wire   short_code_fifo_4_full;
    wire   short_code_fifo_5_full;
    wire   short_code_fifo_6_full;
    wire   short_code_fifo_7_full;
    wire   short_code_fifo_8_full;
    wire   short_code_fifo_9_full;	
    wire   short_code_fifo_10_full;
    wire   short_code_fifo_11_full;
    wire   short_code_fifo_12_full;
    wire   short_code_fifo_13_full;
    wire   short_code_fifo_14_full;
    wire   short_code_fifo_15_full;
    wire   short_code_fifo_16_full;
    wire   short_code_fifo_17_full;
    wire   short_code_fifo_18_full;
    wire   short_code_fifo_19_full;	
    wire   short_code_fifo_20_full;
    wire   short_code_fifo_21_full;
    wire   short_code_fifo_22_full;
    wire   short_code_fifo_23_full;
    wire   short_code_fifo_24_full;
    wire   short_code_fifo_25_full;
    wire   short_code_fifo_26_full;
    wire   short_code_fifo_27_full;
    wire   short_code_fifo_28_full;
    wire   short_code_fifo_29_full;	
    wire   short_code_fifo_30_full;
    wire   short_code_fifo_31_full;
    wire   short_code_fifo_32_full;
    wire   short_code_fifo_33_full;
    wire   short_code_fifo_34_full;
    wire   short_code_fifo_35_full;
    wire   short_code_fifo_36_full;
    wire   short_code_fifo_37_full;
    wire   short_code_fifo_38_full;
    wire   short_code_fifo_39_full;	
    wire   short_code_fifo_40_full;
    wire   short_code_fifo_41_full;
    wire   short_code_fifo_42_full;
    wire   short_code_fifo_43_full;
    wire   short_code_fifo_44_full;
    wire   short_code_fifo_45_full;
    wire   short_code_fifo_46_full;
    wire   short_code_fifo_47_full;
    wire   short_code_fifo_48_full;
    wire   short_code_fifo_49_full;	
    wire   short_code_fifo_50_full;
    wire   short_code_fifo_51_full;
    wire   short_code_fifo_52_full;
    wire   short_code_fifo_53_full;
    wire   short_code_fifo_54_full;
    wire   short_code_fifo_55_full;
    wire   short_code_fifo_56_full;
    wire   short_code_fifo_57_full;
    wire   short_code_fifo_58_full;
    wire   short_code_fifo_59_full;	
    wire   short_code_fifo_60_full;
    wire   short_code_fifo_61_full;
    wire   short_code_fifo_62_full;
    wire   short_code_fifo_63_full;

    wire   [63:0] long_code_fifo_empty;

    wire   long_code_fifo_0_full;
    wire   long_code_fifo_1_full;
    wire   long_code_fifo_2_full;
    wire   long_code_fifo_3_full;
    wire   long_code_fifo_4_full;
    wire   long_code_fifo_5_full;
    wire   long_code_fifo_6_full;
    wire   long_code_fifo_7_full;
    wire   long_code_fifo_8_full;
    wire   long_code_fifo_9_full;	
    wire   long_code_fifo_10_full;
    wire   long_code_fifo_11_full;
    wire   long_code_fifo_12_full;
    wire   long_code_fifo_13_full;
    wire   long_code_fifo_14_full;
    wire   long_code_fifo_15_full;
    wire   long_code_fifo_16_full;
    wire   long_code_fifo_17_full;
    wire   long_code_fifo_18_full;
    wire   long_code_fifo_19_full;	
    wire   long_code_fifo_20_full;
    wire   long_code_fifo_21_full;
    wire   long_code_fifo_22_full;
    wire   long_code_fifo_23_full;
    wire   long_code_fifo_24_full;
    wire   long_code_fifo_25_full;
    wire   long_code_fifo_26_full;
    wire   long_code_fifo_27_full;
    wire   long_code_fifo_28_full;
    wire   long_code_fifo_29_full;	
    wire   long_code_fifo_30_full;
    wire   long_code_fifo_31_full;
    wire   long_code_fifo_32_full;
    wire   long_code_fifo_33_full;
    wire   long_code_fifo_34_full;
    wire   long_code_fifo_35_full;
    wire   long_code_fifo_36_full;
    wire   long_code_fifo_37_full;
    wire   long_code_fifo_38_full;
    wire   long_code_fifo_39_full;	
    wire   long_code_fifo_40_full;
    wire   long_code_fifo_41_full;
    wire   long_code_fifo_42_full;
    wire   long_code_fifo_43_full;
    wire   long_code_fifo_44_full;
    wire   long_code_fifo_45_full;
    wire   long_code_fifo_46_full;
    wire   long_code_fifo_47_full;
    wire   long_code_fifo_48_full;
    wire   long_code_fifo_49_full;	
    wire   long_code_fifo_50_full;
    wire   long_code_fifo_51_full;
    wire   long_code_fifo_52_full;
    wire   long_code_fifo_53_full;
    wire   long_code_fifo_54_full;
    wire   long_code_fifo_55_full;
    wire   long_code_fifo_56_full;
    wire   long_code_fifo_57_full;
    wire   long_code_fifo_58_full;
    wire   long_code_fifo_59_full;	
    wire   long_code_fifo_60_full;
    wire   long_code_fifo_61_full;
    wire   long_code_fifo_62_full;
    wire   long_code_fifo_63_full;

	wire   vec_base_ID_clr;
	wire   vec_base_ID_ce;
	
	wire   short_code_vld;
	wire   short_code_sof;
	wire   short_code_eof;

	wire   [63:0] long_code_vld;
	wire   [63:0] long_code_sof;
	wire   [63:0] long_code_eof;

	wire   factor_vld;

    wire   [15:0] cluster_vec_num;
	wire   [15:0] buffered_cluster_vec_num;
	wire   cluster_vec_num_wr_en;
	wire   cluster_vec_num_rd_en;
	
    wire   [1:0] exact_approx_dcu_mode;//2'b00 <-> exact_dist, 2'b01 <-> approx_dist, 2'b10 <-> exact_dist after filtering
    wire   factor_rd_init;
    wire   short_code_rd_init;
    wire   long_code_rd_init;	

    wire   factor_short_long_code_rd_end_clr;
    wire   factor_rd_end_set;
    wire   short_code_rd_end_set;
    wire   long_code_rd_end_set;
	
	wire   long_code_rd_cmpl;
	
	wire   approx_dist_fifo_empty;
	wire   approx_dist_rd_en;
	wire   approx_dist_rd_end;
	wire   filtered_data_rd_end;
	
    wire   [1:0] exact_dist_init;
	wire   find_min_en;
	wire   no_more_data;
	wire   no_more_data_dly_88;
	
    wire   find_min_end;

    reg    factor_rd_end_reg;
    reg    short_code_rd_end_reg;
	reg    long_code_rd_end_reg;

    wire   factor_short_code_long_code_rd_end;
    wire   factor_short_code_rd_end;
	
    always @(posedge clk_i) 
	   begin
          if(factor_short_long_code_rd_end_clr)
             begin
			    factor_rd_end_reg <= 1'b0;
			 end
          else if(factor_rd_end_set)
		     begin
                factor_rd_end_reg <= 1'b1;
			 end
       end
    always @(posedge clk_i) 
	   begin
          if(factor_short_long_code_rd_end_clr)
             begin
			    short_code_rd_end_reg <= 1'b0;
			 end
          else if(short_code_rd_end_set)
		     begin
                short_code_rd_end_reg <= 1'b1;
			 end
       end
    always @(posedge clk_i) 
	   begin
          if(factor_short_long_code_rd_end_clr)
             begin
			    long_code_rd_end_reg <= 1'b0;
			 end
          else if(long_code_rd_end_set)
		     begin
                long_code_rd_end_reg <= 1'b1;
			 end
       end
	  
    assign factor_short_code_long_code_rd_end = (factor_rd_end_reg & short_code_rd_end_reg & long_code_rd_end_reg);
	assign factor_short_code_rd_end = (factor_rd_end_reg & short_code_rd_end_reg);
	
Nearest_vector_search_ctrl inst_nearest_vector_search_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.EXACT_NUM_i(8'h04),
	.APROX_NUM_i(8'h1a),
	.search_en_i(),
	.quant_query_wr_addr_is_thr_i(quant_query_wr_addr_is_thr),
	.factor_short_code_long_code_rd_end_i(factor_short_code_long_code_rd_end),
	.factor_short_code_rd_end_i(factor_short_code_rd_end),
    .approx_dist_rd_end_i(approx_dist_rd_end),
	.filtered_data_rd_end_i(filtered_data_rd_end),
	.find_min_end_i(find_min_end),
	.quant_query_rd_en_o(quant_query_rd_en),
	.quant_query_wr_addr_en_o(quant_query_wr_addr_en),
	.quant_query_wr_addr_clr_o(quant_query_wr_addr_clr),
	.pre_cmptd_coef_rd_en_o(pre_cmptd_coef_rd_en),	
	.exact_approx_dcu_mode_o(exact_approx_dcu_mode),
	.exact_dist_init_o(exact_dist_init),
	.find_min_en_o(find_min_en),
	.no_more_data_o(no_more_data),
	.factor_short_long_code_rd_end_clr_o(factor_short_long_code_rd_end_clr),
    .factor_rd_init_o(factor_rd_init),
    .short_code_rd_init_o(short_code_rd_init),
    .long_code_rd_init_o(long_code_rd_init),
	.long_code_rd_cmpl_o(long_code_rd_cmpl),
    .cluster_vec_num_wr_en_o(cluster_vec_num_wr_en),	
	.search_end_o(),
	.buffered_id_index_o(buffered_id_index)
    );

DLY_88_1b inst_no_more_data_dly_88 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(no_more_data),
	.out_o(no_more_data_dly_88)
    );

    // Latency = 1
DRAM_D8192_B16 inst_cluster_vec_num (
    .BRAM_PORTA_0_addr(13'h0000),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(16'h0000),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(1'b0),
    .BRAM_PORTB_0_addr(buffered_cluster_id[12:0]),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(cluster_vec_num),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

FIFO_D1k_B16 inst_buffered_cluster_vec_num (
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .FIFO_READ_0_empty(vec_num_fifo_empty),
    .FIFO_READ_0_rd_data(buffered_cluster_vec_num),
    .FIFO_READ_0_rd_en(cluster_vec_num_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(cluster_vec_num),
    .FIFO_WRITE_0_wr_en(cluster_vec_num_wr_en),
    .rd_data_count_0(),
    .wr_data_count_0(),	
    .rd_rst_busy_0(),
    .wr_rst_busy_0()
	);

cnt_5b inst_quant_query_wr_addr (
    .CLK(clk_i),    // input wire CLK
    .CE(quant_query_wr_addr_en),      // input wire CE
    .SCLR(quant_query_wr_addr_clr),  // input wire SCLR
    .Q(quant_query_wr_addr)        // output wire [4 : 0] Q
    );

    assign quant_query_wr_addr_is_thr = (quant_query_wr_addr == quant_query_wr_addr_thr);

DLY_1_5b inst_quant_query_wr_addr_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(quant_query_wr_addr),
	.out_o(quant_query_wr_addr_dly_1)
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) quant_query_wr_en_inst (
      .Q(quant_query_wr_en),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(quant_query_wr_addr_en)       // Data input
   );
	
cnt_5b inst_quant_query_0_rd_addr (
    .CLK(clk_i),    // input wire CLK
    .CE(quant_query_0_rd_addr_en),      // input wire CE
    .SCLR(quant_query_0_rd_addr_clr),  // input wire SCLR
    .Q(quant_query_0_rd_addr)        // output wire [4 : 0] Q
    );	

cnt_8b inst_quant_query_1_rd_addr (
    .CLK(clk_i),    // input wire CLK
    .CE(quant_query_1_rd_addr_en),      // input wire CE
    .SCLR(quant_query_1_rd_addr_clr),  // input wire SCLR
    .Q(quant_query_1_rd_addr)        // output wire [7 : 0] Q
    );

    // Latency = 1
DRAM_D32_B3072 inst_quant_query_0 (
    .BRAM_PORTA_0_addr(quant_query_wr_addr_dly_1),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(quant_query_din),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(quant_query_wr_en),
    .BRAM_PORTB_0_addr(quant_query_0_rd_addr),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(quant_query_0),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

    // Latency = 1
DRAM_D32_B3072 inst_quant_query_1 (
    .BRAM_PORTA_0_addr(quant_query_wr_addr_dly_1),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(quant_query_din),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(quant_query_wr_en),
    .BRAM_PORTB_0_addr(quant_query_1_rd_addr[7:4]),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(quant_query_1),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

    assign factor_fifo_0_rd_en = factor_fifo_rd_en;
    assign factor_fifo_1_rd_en = factor_fifo_rd_en;
    assign factor_fifo_2_rd_en = factor_fifo_rd_en;
    assign factor_fifo_3_rd_en = factor_fifo_rd_en;
    assign factor_fifo_4_rd_en = factor_fifo_rd_en;
    assign factor_fifo_5_rd_en = factor_fifo_rd_en;
    assign factor_fifo_6_rd_en = factor_fifo_rd_en;
    assign factor_fifo_7_rd_en = factor_fifo_rd_en;
    assign factor_fifo_8_rd_en = factor_fifo_rd_en;
    assign factor_fifo_9_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_10_rd_en = factor_fifo_rd_en;
    assign factor_fifo_11_rd_en = factor_fifo_rd_en;
    assign factor_fifo_12_rd_en = factor_fifo_rd_en;
    assign factor_fifo_13_rd_en = factor_fifo_rd_en;
    assign factor_fifo_14_rd_en = factor_fifo_rd_en;
    assign factor_fifo_15_rd_en = factor_fifo_rd_en;
    assign factor_fifo_16_rd_en = factor_fifo_rd_en;
    assign factor_fifo_17_rd_en = factor_fifo_rd_en;
    assign factor_fifo_18_rd_en = factor_fifo_rd_en;
    assign factor_fifo_19_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_20_rd_en = factor_fifo_rd_en;
    assign factor_fifo_21_rd_en = factor_fifo_rd_en;
    assign factor_fifo_22_rd_en = factor_fifo_rd_en;
    assign factor_fifo_23_rd_en = factor_fifo_rd_en;
    assign factor_fifo_24_rd_en = factor_fifo_rd_en;
    assign factor_fifo_25_rd_en = factor_fifo_rd_en;
    assign factor_fifo_26_rd_en = factor_fifo_rd_en;
    assign factor_fifo_27_rd_en = factor_fifo_rd_en;
    assign factor_fifo_28_rd_en = factor_fifo_rd_en;
    assign factor_fifo_29_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_30_rd_en = factor_fifo_rd_en;
    assign factor_fifo_31_rd_en = factor_fifo_rd_en;
    assign factor_fifo_32_rd_en = factor_fifo_rd_en;
    assign factor_fifo_33_rd_en = factor_fifo_rd_en;
    assign factor_fifo_34_rd_en = factor_fifo_rd_en;
    assign factor_fifo_35_rd_en = factor_fifo_rd_en;
    assign factor_fifo_36_rd_en = factor_fifo_rd_en;
    assign factor_fifo_37_rd_en = factor_fifo_rd_en;
    assign factor_fifo_38_rd_en = factor_fifo_rd_en;
    assign factor_fifo_39_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_40_rd_en = factor_fifo_rd_en;
    assign factor_fifo_41_rd_en = factor_fifo_rd_en;
    assign factor_fifo_42_rd_en = factor_fifo_rd_en;
    assign factor_fifo_43_rd_en = factor_fifo_rd_en;
    assign factor_fifo_44_rd_en = factor_fifo_rd_en;
    assign factor_fifo_45_rd_en = factor_fifo_rd_en;
    assign factor_fifo_46_rd_en = factor_fifo_rd_en;
    assign factor_fifo_47_rd_en = factor_fifo_rd_en;
    assign factor_fifo_48_rd_en = factor_fifo_rd_en;
    assign factor_fifo_49_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_50_rd_en = factor_fifo_rd_en;
    assign factor_fifo_51_rd_en = factor_fifo_rd_en;
    assign factor_fifo_52_rd_en = factor_fifo_rd_en;
    assign factor_fifo_53_rd_en = factor_fifo_rd_en;
    assign factor_fifo_54_rd_en = factor_fifo_rd_en;
    assign factor_fifo_55_rd_en = factor_fifo_rd_en;
    assign factor_fifo_56_rd_en = factor_fifo_rd_en;
    assign factor_fifo_57_rd_en = factor_fifo_rd_en;
    assign factor_fifo_58_rd_en = factor_fifo_rd_en;
    assign factor_fifo_59_rd_en = factor_fifo_rd_en;	
    assign factor_fifo_60_rd_en = factor_fifo_rd_en;
    assign factor_fifo_61_rd_en = factor_fifo_rd_en;
    assign factor_fifo_62_rd_en = factor_fifo_rd_en;
    assign factor_fifo_63_rd_en = factor_fifo_rd_en;

    assign short_code_fifo_0_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_1_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_2_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_3_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_4_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_5_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_6_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_7_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_8_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_9_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_10_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_11_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_12_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_13_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_14_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_15_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_16_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_17_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_18_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_19_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_20_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_21_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_22_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_23_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_24_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_25_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_26_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_27_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_28_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_29_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_30_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_31_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_32_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_33_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_34_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_35_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_36_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_37_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_38_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_39_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_40_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_41_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_42_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_43_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_44_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_45_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_46_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_47_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_48_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_49_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_50_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_51_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_52_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_53_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_54_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_55_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_56_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_57_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_58_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_59_rd_en = short_code_fifo_rd_en;	
    assign short_code_fifo_60_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_61_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_62_rd_en = short_code_fifo_rd_en;
    assign short_code_fifo_63_rd_en = short_code_fifo_rd_en;

    assign factor_fifo_empty = (factor_fifo_0_empty  | factor_fifo_1_empty  | factor_fifo_2_empty  | factor_fifo_3_empty
                              | factor_fifo_4_empty  | factor_fifo_5_empty  | factor_fifo_6_empty  | factor_fifo_7_empty
                              | factor_fifo_8_empty  | factor_fifo_9_empty  | factor_fifo_10_empty | factor_fifo_11_empty
                              | factor_fifo_12_empty | factor_fifo_13_empty | factor_fifo_14_empty | factor_fifo_15_empty
                              | factor_fifo_16_empty | factor_fifo_17_empty | factor_fifo_18_empty | factor_fifo_19_empty	
                              | factor_fifo_20_empty | factor_fifo_21_empty | factor_fifo_22_empty | factor_fifo_23_empty
                              | factor_fifo_24_empty | factor_fifo_25_empty | factor_fifo_26_empty | factor_fifo_27_empty
                              | factor_fifo_28_empty | factor_fifo_29_empty | factor_fifo_30_empty | factor_fifo_31_empty
                              | factor_fifo_32_empty | factor_fifo_33_empty | factor_fifo_34_empty | factor_fifo_35_empty
                              | factor_fifo_36_empty | factor_fifo_37_empty | factor_fifo_38_empty | factor_fifo_39_empty	
                              | factor_fifo_40_empty | factor_fifo_41_empty | factor_fifo_42_empty | factor_fifo_43_empty
                              | factor_fifo_44_empty | factor_fifo_45_empty | factor_fifo_46_empty | factor_fifo_47_empty
                              | factor_fifo_48_empty | factor_fifo_49_empty	| factor_fifo_50_empty | factor_fifo_51_empty
                              | factor_fifo_52_empty | factor_fifo_53_empty | factor_fifo_54_empty | factor_fifo_55_empty
                              | factor_fifo_56_empty | factor_fifo_57_empty | factor_fifo_58_empty | factor_fifo_59_empty	
                              | factor_fifo_60_empty | factor_fifo_61_empty | factor_fifo_62_empty | factor_fifo_63_empty);

    assign short_code_fifo_empty = (short_code_fifo_0_empty  | short_code_fifo_1_empty  | short_code_fifo_2_empty  | short_code_fifo_3_empty
                                  | short_code_fifo_4_empty  | short_code_fifo_5_empty  | short_code_fifo_6_empty  | short_code_fifo_7_empty
                                  | short_code_fifo_8_empty  | short_code_fifo_9_empty  | short_code_fifo_10_empty | short_code_fifo_11_empty
                                  | short_code_fifo_12_empty | short_code_fifo_13_empty | short_code_fifo_14_empty | short_code_fifo_15_empty
                                  | short_code_fifo_16_empty | short_code_fifo_17_empty | short_code_fifo_18_empty | short_code_fifo_19_empty	
                                  | short_code_fifo_20_empty | short_code_fifo_21_empty | short_code_fifo_22_empty | short_code_fifo_23_empty
                                  | short_code_fifo_24_empty | short_code_fifo_25_empty | short_code_fifo_26_empty | short_code_fifo_27_empty
                                  | short_code_fifo_28_empty | short_code_fifo_29_empty | short_code_fifo_30_empty | short_code_fifo_31_empty
                                  | short_code_fifo_32_empty | short_code_fifo_33_empty | short_code_fifo_34_empty | short_code_fifo_35_empty
                                  | short_code_fifo_36_empty | short_code_fifo_37_empty | short_code_fifo_38_empty | short_code_fifo_39_empty	
                                  | short_code_fifo_40_empty | short_code_fifo_41_empty | short_code_fifo_42_empty | short_code_fifo_43_empty
                                  | short_code_fifo_44_empty | short_code_fifo_45_empty | short_code_fifo_46_empty | short_code_fifo_47_empty
                                  | short_code_fifo_48_empty | short_code_fifo_49_empty	| short_code_fifo_50_empty | short_code_fifo_51_empty
                                  | short_code_fifo_52_empty | short_code_fifo_53_empty | short_code_fifo_54_empty | short_code_fifo_55_empty
                                  | short_code_fifo_56_empty | short_code_fifo_57_empty | short_code_fifo_58_empty | short_code_fifo_59_empty	
                                  | short_code_fifo_60_empty | short_code_fifo_61_empty | short_code_fifo_62_empty | short_code_fifo_63_empty);

factor_buffer_rd_ctrl inst_factor_buffer_rd_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_num_i(cluster_vec_num),//if the num of vector in clustering is 1024, vec_num_i = 1024/64 = 16
	.rd_init_i(factor_rd_init),
	.fifo_empty_i(factor_fifo_empty),
	.fifo_rd_en_o(factor_fifo_rd_en),
	.data_vld_o(factor_vld),
	.rd_end_set_o(factor_rd_end_set)
    );

short_code_buffer_rd_ctrl inst_short_code_buffer_rd_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_num_i(cluster_vec_num),//if the num of vector in clustering is 1024, vec_num_i = 1024/64 = 16
	.pca_num_i(5'b0_0000),//if the num of pca is 128, vec_num_i = 128/128 - 1 = 0
	.rd_init_i(short_code_rd_init),
	.fifo_empty_i(short_code_fifo_empty),
	.fifo_rd_en_o(short_code_fifo_rd_en),
	.data_ID_clr_o(vec_base_ID_clr),
	.data_ID_ce_o(vec_base_ID_ce),
	.data_vld_o(short_code_vld),
	.data_sof_o(short_code_sof),
	.data_eof_o(short_code_eof),
	.addr_clr_o(quant_query_0_rd_addr_clr),
	.addr_ce_o(quant_query_0_rd_addr_en),
	.rd_end_set_o(short_code_rd_end_set)
    );

long_code_buffer_rd_ctrl inst_long_code_buffer_rd_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.vec_num_i(cluster_vec_num),//if the num of vector in clustering is 1024, vec_num_i = 1024/64 = 16
	.pca_num_i(5'b0_0000),//if the num of pca is 128, vec_num_i = 128/128 - 1 = 0
	.mode_i(exact_approx_dcu_mode[1]),
	.rd_init_i(long_code_rd_init),
	.rd_cmpl_i(long_code_rd_cmpl),
	.fifo_empty_i(long_code_fifo_empty),
	.fifo_rd_en_o(long_code_fifo_rd_en),
	.data_vld_o(long_code_vld),
	.data_sof_o(long_code_sof),
	.data_eof_o(long_code_eof),
	.addr_clr_o(quant_query_1_rd_addr_clr),
	.addr_ce_o(quant_query_1_rd_addr_en),
	.rd_end_set_o(long_code_rd_end_set)
    );

approx_dist_rd_ctrl inst_approx_dist_rd_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.APROX_NUM_i(8'h1a),
	.vec_num_i(buffered_cluster_vec_num),
	.dist_rd_en_i(find_min_end & (exact_approx_dcu_mode == 2'b01)),
	.vec_num_fifo_empty_i(vec_num_fifo_empty),
	.approx_dist_fifo_empty_i(approx_dist_fifo_empty),
	.vec_num_fifo_rd_en_o(cluster_vec_num_rd_en),
	.approx_dist_fifo_rd_en_o(approx_dist_rd_en),
	.approx_dist_rd_end_o(approx_dist_rd_end)
    );

Factor_between_HBM_and_PE inst_buffer_for_factor (
    .rst_i(rst_i),
	.wr_clk_i(hbm_clk_i),
	.rd_clk_i(clk_i),
	.fifo_0_wr_en_i(factor_fifo_0_wr_en),
	.fifo_1_wr_en_i(factor_fifo_1_wr_en),
	.fifo_2_wr_en_i(factor_fifo_2_wr_en),
	.fifo_3_wr_en_i(factor_fifo_3_wr_en),
	.fifo_4_wr_en_i(factor_fifo_4_wr_en),
	.fifo_5_wr_en_i(factor_fifo_5_wr_en),
	.fifo_6_wr_en_i(factor_fifo_6_wr_en),
	.fifo_7_wr_en_i(factor_fifo_7_wr_en),
	.fifo_8_wr_en_i(factor_fifo_8_wr_en),
	.fifo_9_wr_en_i(factor_fifo_9_wr_en),
	.fifo_10_wr_en_i(factor_fifo_10_wr_en),
	.fifo_11_wr_en_i(factor_fifo_11_wr_en),
	.fifo_12_wr_en_i(factor_fifo_12_wr_en),
	.fifo_13_wr_en_i(factor_fifo_13_wr_en),
	.fifo_14_wr_en_i(factor_fifo_14_wr_en),
	.fifo_15_wr_en_i(factor_fifo_15_wr_en),
	.fifo_16_wr_en_i(factor_fifo_16_wr_en),
	.fifo_17_wr_en_i(factor_fifo_17_wr_en),
	.fifo_18_wr_en_i(factor_fifo_18_wr_en),
	.fifo_19_wr_en_i(factor_fifo_19_wr_en),
	.fifo_20_wr_en_i(factor_fifo_20_wr_en),
	.fifo_21_wr_en_i(factor_fifo_21_wr_en),
	.fifo_22_wr_en_i(factor_fifo_22_wr_en),
	.fifo_23_wr_en_i(factor_fifo_23_wr_en),
	.fifo_24_wr_en_i(factor_fifo_24_wr_en),
	.fifo_25_wr_en_i(factor_fifo_25_wr_en),
	.fifo_26_wr_en_i(factor_fifo_26_wr_en),
	.fifo_27_wr_en_i(factor_fifo_27_wr_en),
	.fifo_28_wr_en_i(factor_fifo_28_wr_en),
	.fifo_29_wr_en_i(factor_fifo_29_wr_en),
	.fifo_30_wr_en_i(factor_fifo_30_wr_en),
	.fifo_31_wr_en_i(factor_fifo_31_wr_en),
	.fifo_32_wr_en_i(factor_fifo_32_wr_en),
	.fifo_33_wr_en_i(factor_fifo_33_wr_en),
	.fifo_34_wr_en_i(factor_fifo_34_wr_en),
	.fifo_35_wr_en_i(factor_fifo_35_wr_en),
	.fifo_36_wr_en_i(factor_fifo_36_wr_en),
	.fifo_37_wr_en_i(factor_fifo_37_wr_en),
	.fifo_38_wr_en_i(factor_fifo_38_wr_en),
	.fifo_39_wr_en_i(factor_fifo_39_wr_en),
	.fifo_40_wr_en_i(factor_fifo_40_wr_en),
	.fifo_41_wr_en_i(factor_fifo_41_wr_en),
	.fifo_42_wr_en_i(factor_fifo_42_wr_en),
	.fifo_43_wr_en_i(factor_fifo_43_wr_en),
	.fifo_44_wr_en_i(factor_fifo_44_wr_en),
	.fifo_45_wr_en_i(factor_fifo_45_wr_en),
	.fifo_46_wr_en_i(factor_fifo_46_wr_en),
	.fifo_47_wr_en_i(factor_fifo_47_wr_en),
	.fifo_48_wr_en_i(factor_fifo_48_wr_en),
	.fifo_49_wr_en_i(factor_fifo_49_wr_en),
	.fifo_50_wr_en_i(factor_fifo_50_wr_en),
	.fifo_51_wr_en_i(factor_fifo_51_wr_en),
	.fifo_52_wr_en_i(factor_fifo_52_wr_en),
	.fifo_53_wr_en_i(factor_fifo_53_wr_en),
	.fifo_54_wr_en_i(factor_fifo_54_wr_en),
	.fifo_55_wr_en_i(factor_fifo_55_wr_en),
	.fifo_56_wr_en_i(factor_fifo_56_wr_en),
	.fifo_57_wr_en_i(factor_fifo_57_wr_en),
	.fifo_58_wr_en_i(factor_fifo_58_wr_en),
	.fifo_59_wr_en_i(factor_fifo_59_wr_en),
	.fifo_60_wr_en_i(factor_fifo_60_wr_en),
	.fifo_61_wr_en_i(factor_fifo_61_wr_en),
	.fifo_62_wr_en_i(factor_fifo_62_wr_en),
	.fifo_63_wr_en_i(factor_fifo_63_wr_en),
	.fifo_0_din_i(HBM00_AXI_0_rdata[127:0]),
	.fifo_1_din_i(HBM00_AXI_0_rdata[255:128]),
	.fifo_2_din_i(HBM01_AXI_0_rdata[127:0]),
	.fifo_3_din_i(HBM01_AXI_0_rdata[255:128]),
	.fifo_4_din_i(HBM02_AXI_0_rdata[127:0]),
	.fifo_5_din_i(HBM02_AXI_0_rdata[255:128]),
	.fifo_6_din_i(HBM03_AXI_0_rdata[127:0]),
	.fifo_7_din_i(HBM03_AXI_0_rdata[255:128]),
	.fifo_8_din_i(HBM04_AXI_0_rdata[127:0]),
	.fifo_9_din_i(HBM04_AXI_0_rdata[255:128]),
	.fifo_10_din_i(HBM05_AXI_0_rdata[127:0]),
	.fifo_11_din_i(HBM05_AXI_0_rdata[255:128]),
	.fifo_12_din_i(HBM06_AXI_0_rdata[127:0]),
	.fifo_13_din_i(HBM06_AXI_0_rdata[255:128]),
	.fifo_14_din_i(HBM07_AXI_0_rdata[127:0]),
	.fifo_15_din_i(HBM07_AXI_0_rdata[255:128]),
	.fifo_16_din_i(HBM08_AXI_0_rdata[127:0]),
	.fifo_17_din_i(HBM08_AXI_0_rdata[255:128]),
	.fifo_18_din_i(HBM09_AXI_0_rdata[127:0]),
	.fifo_19_din_i(HBM09_AXI_0_rdata[255:128]),
	.fifo_20_din_i(HBM10_AXI_0_rdata[127:0]),
	.fifo_21_din_i(HBM10_AXI_0_rdata[255:128]),
	.fifo_22_din_i(HBM11_AXI_0_rdata[127:0]),
	.fifo_23_din_i(HBM11_AXI_0_rdata[255:128]),
	.fifo_24_din_i(HBM12_AXI_0_rdata[127:0]),
	.fifo_25_din_i(HBM12_AXI_0_rdata[255:128]),
	.fifo_26_din_i(HBM13_AXI_0_rdata[127:0]),
	.fifo_27_din_i(HBM13_AXI_0_rdata[255:128]),
	.fifo_28_din_i(HBM14_AXI_0_rdata[127:0]),
	.fifo_29_din_i(HBM14_AXI_0_rdata[255:128]),
	.fifo_30_din_i(HBM15_AXI_0_rdata[127:0]),
	.fifo_31_din_i(HBM15_AXI_0_rdata[255:128]),
	.fifo_32_din_i(HBM16_AXI_0_rdata[127:0]),
	.fifo_33_din_i(HBM16_AXI_0_rdata[255:128]),
	.fifo_34_din_i(HBM17_AXI_0_rdata[127:0]),
	.fifo_35_din_i(HBM17_AXI_0_rdata[255:128]),
	.fifo_36_din_i(HBM18_AXI_0_rdata[127:0]),
	.fifo_37_din_i(HBM18_AXI_0_rdata[255:128]),
	.fifo_38_din_i(HBM19_AXI_0_rdata[127:0]),
	.fifo_39_din_i(HBM19_AXI_0_rdata[255:128]),
	.fifo_40_din_i(HBM20_AXI_0_rdata[127:0]),
	.fifo_41_din_i(HBM20_AXI_0_rdata[255:128]),
	.fifo_42_din_i(HBM21_AXI_0_rdata[127:0]),
	.fifo_43_din_i(HBM21_AXI_0_rdata[255:128]),
	.fifo_44_din_i(HBM22_AXI_0_rdata[127:0]),
	.fifo_45_din_i(HBM22_AXI_0_rdata[255:128]),
	.fifo_46_din_i(HBM23_AXI_0_rdata[127:0]),
	.fifo_47_din_i(HBM23_AXI_0_rdata[255:128]),
	.fifo_48_din_i(HBM24_AXI_0_rdata[127:0]),
	.fifo_49_din_i(HBM24_AXI_0_rdata[255:128]),
	.fifo_50_din_i(HBM25_AXI_0_rdata[127:0]),
	.fifo_51_din_i(HBM25_AXI_0_rdata[255:128]),
	.fifo_52_din_i(HBM26_AXI_0_rdata[127:0]),
	.fifo_53_din_i(HBM26_AXI_0_rdata[255:128]),
	.fifo_54_din_i(HBM27_AXI_0_rdata[127:0]),
	.fifo_55_din_i(HBM27_AXI_0_rdata[255:128]),
	.fifo_56_din_i(HBM28_AXI_0_rdata[127:0]),
	.fifo_57_din_i(HBM28_AXI_0_rdata[255:128]),
	.fifo_58_din_i(HBM29_AXI_0_rdata[127:0]),
	.fifo_59_din_i(HBM29_AXI_0_rdata[255:128]),
	.fifo_60_din_i(HBM30_AXI_0_rdata[127:0]),
	.fifo_61_din_i(HBM30_AXI_0_rdata[255:128]),
	.fifo_62_din_i(HBM31_AXI_0_rdata[127:0]),
	.fifo_63_din_i(HBM31_AXI_0_rdata[255:128]),
	.fifo_0_rd_en_i(factor_fifo_0_rd_en),
	.fifo_1_rd_en_i(factor_fifo_1_rd_en),
	.fifo_2_rd_en_i(factor_fifo_2_rd_en),
	.fifo_3_rd_en_i(factor_fifo_3_rd_en),
	.fifo_4_rd_en_i(factor_fifo_4_rd_en),
	.fifo_5_rd_en_i(factor_fifo_5_rd_en),
	.fifo_6_rd_en_i(factor_fifo_6_rd_en),
	.fifo_7_rd_en_i(factor_fifo_7_rd_en),
	.fifo_8_rd_en_i(factor_fifo_8_rd_en),
	.fifo_9_rd_en_i(factor_fifo_9_rd_en),
	.fifo_10_rd_en_i(factor_fifo_10_rd_en),
	.fifo_11_rd_en_i(factor_fifo_11_rd_en),
	.fifo_12_rd_en_i(factor_fifo_12_rd_en),
	.fifo_13_rd_en_i(factor_fifo_13_rd_en),
	.fifo_14_rd_en_i(factor_fifo_14_rd_en),
	.fifo_15_rd_en_i(factor_fifo_15_rd_en),
	.fifo_16_rd_en_i(factor_fifo_16_rd_en),
	.fifo_17_rd_en_i(factor_fifo_17_rd_en),
	.fifo_18_rd_en_i(factor_fifo_18_rd_en),
	.fifo_19_rd_en_i(factor_fifo_19_rd_en),
	.fifo_20_rd_en_i(factor_fifo_20_rd_en),
	.fifo_21_rd_en_i(factor_fifo_21_rd_en),
	.fifo_22_rd_en_i(factor_fifo_22_rd_en),
	.fifo_23_rd_en_i(factor_fifo_23_rd_en),
	.fifo_24_rd_en_i(factor_fifo_24_rd_en),
	.fifo_25_rd_en_i(factor_fifo_25_rd_en),
	.fifo_26_rd_en_i(factor_fifo_26_rd_en),
	.fifo_27_rd_en_i(factor_fifo_27_rd_en),
	.fifo_28_rd_en_i(factor_fifo_28_rd_en),
	.fifo_29_rd_en_i(factor_fifo_29_rd_en),
	.fifo_30_rd_en_i(factor_fifo_30_rd_en),
	.fifo_31_rd_en_i(factor_fifo_31_rd_en),
	.fifo_32_rd_en_i(factor_fifo_32_rd_en),
	.fifo_33_rd_en_i(factor_fifo_33_rd_en),
	.fifo_34_rd_en_i(factor_fifo_34_rd_en),
	.fifo_35_rd_en_i(factor_fifo_35_rd_en),
	.fifo_36_rd_en_i(factor_fifo_36_rd_en),
	.fifo_37_rd_en_i(factor_fifo_37_rd_en),
	.fifo_38_rd_en_i(factor_fifo_38_rd_en),
	.fifo_39_rd_en_i(factor_fifo_39_rd_en),
	.fifo_40_rd_en_i(factor_fifo_40_rd_en),
	.fifo_41_rd_en_i(factor_fifo_41_rd_en),
	.fifo_42_rd_en_i(factor_fifo_42_rd_en),
	.fifo_43_rd_en_i(factor_fifo_43_rd_en),
	.fifo_44_rd_en_i(factor_fifo_44_rd_en),
	.fifo_45_rd_en_i(factor_fifo_45_rd_en),
	.fifo_46_rd_en_i(factor_fifo_46_rd_en),
	.fifo_47_rd_en_i(factor_fifo_47_rd_en),
	.fifo_48_rd_en_i(factor_fifo_48_rd_en),
	.fifo_49_rd_en_i(factor_fifo_49_rd_en),
	.fifo_50_rd_en_i(factor_fifo_50_rd_en),
	.fifo_51_rd_en_i(factor_fifo_51_rd_en),
	.fifo_52_rd_en_i(factor_fifo_52_rd_en),
	.fifo_53_rd_en_i(factor_fifo_53_rd_en),
	.fifo_54_rd_en_i(factor_fifo_54_rd_en),
	.fifo_55_rd_en_i(factor_fifo_55_rd_en),
	.fifo_56_rd_en_i(factor_fifo_56_rd_en),
	.fifo_57_rd_en_i(factor_fifo_57_rd_en),
	.fifo_58_rd_en_i(factor_fifo_58_rd_en),
	.fifo_59_rd_en_i(factor_fifo_59_rd_en),
	.fifo_60_rd_en_i(factor_fifo_60_rd_en),
	.fifo_61_rd_en_i(factor_fifo_61_rd_en),
	.fifo_62_rd_en_i(factor_fifo_62_rd_en),
	.fifo_63_rd_en_i(factor_fifo_63_rd_en),
	.fifo_0_dout_o(vec_0_factor),
	.fifo_1_dout_o(vec_1_factor),
	.fifo_2_dout_o(vec_2_factor),
	.fifo_3_dout_o(vec_3_factor),
	.fifo_4_dout_o(vec_4_factor),
	.fifo_5_dout_o(vec_5_factor),
	.fifo_6_dout_o(vec_6_factor),
	.fifo_7_dout_o(vec_7_factor),
	.fifo_8_dout_o(vec_8_factor),
	.fifo_9_dout_o(vec_9_factor),
	.fifo_10_dout_o(vec_10_factor),
	.fifo_11_dout_o(vec_11_factor),
	.fifo_12_dout_o(vec_12_factor),
	.fifo_13_dout_o(vec_13_factor),
	.fifo_14_dout_o(vec_14_factor),
	.fifo_15_dout_o(vec_15_factor),
	.fifo_16_dout_o(vec_16_factor),
	.fifo_17_dout_o(vec_17_factor),
	.fifo_18_dout_o(vec_18_factor),
	.fifo_19_dout_o(vec_19_factor),
	.fifo_20_dout_o(vec_20_factor),
	.fifo_21_dout_o(vec_21_factor),
	.fifo_22_dout_o(vec_22_factor),
	.fifo_23_dout_o(vec_23_factor),
	.fifo_24_dout_o(vec_24_factor),
	.fifo_25_dout_o(vec_25_factor),
	.fifo_26_dout_o(vec_26_factor),
	.fifo_27_dout_o(vec_27_factor),
	.fifo_28_dout_o(vec_28_factor),
	.fifo_29_dout_o(vec_29_factor),
	.fifo_30_dout_o(vec_30_factor),
	.fifo_31_dout_o(vec_31_factor),
	.fifo_32_dout_o(vec_32_factor),
	.fifo_33_dout_o(vec_33_factor),
	.fifo_34_dout_o(vec_34_factor),
	.fifo_35_dout_o(vec_35_factor),
	.fifo_36_dout_o(vec_36_factor),
	.fifo_37_dout_o(vec_37_factor),
	.fifo_38_dout_o(vec_38_factor),
	.fifo_39_dout_o(vec_39_factor),
	.fifo_40_dout_o(vec_40_factor),
	.fifo_41_dout_o(vec_41_factor),
	.fifo_42_dout_o(vec_42_factor),
	.fifo_43_dout_o(vec_43_factor),
	.fifo_44_dout_o(vec_44_factor),
	.fifo_45_dout_o(vec_45_factor),
	.fifo_46_dout_o(vec_46_factor),
	.fifo_47_dout_o(vec_47_factor),
	.fifo_48_dout_o(vec_48_factor),
	.fifo_49_dout_o(vec_49_factor),
	.fifo_50_dout_o(vec_50_factor),
	.fifo_51_dout_o(vec_51_factor),
	.fifo_52_dout_o(vec_52_factor),
	.fifo_53_dout_o(vec_53_factor),
	.fifo_54_dout_o(vec_54_factor),
	.fifo_55_dout_o(vec_55_factor),
	.fifo_56_dout_o(vec_56_factor),
	.fifo_57_dout_o(vec_57_factor),
	.fifo_58_dout_o(vec_58_factor),
	.fifo_59_dout_o(vec_59_factor),
	.fifo_60_dout_o(vec_60_factor),
	.fifo_61_dout_o(vec_61_factor),
	.fifo_62_dout_o(vec_62_factor),
	.fifo_63_dout_o(vec_63_factor),
	.fifo_0_full_o(factor_fifo_0_full),
	.fifo_1_full_o(factor_fifo_1_full),
	.fifo_2_full_o(factor_fifo_2_full),
	.fifo_3_full_o(factor_fifo_3_full),
	.fifo_4_full_o(factor_fifo_4_full),
	.fifo_5_full_o(factor_fifo_5_full),
	.fifo_6_full_o(factor_fifo_6_full),
	.fifo_7_full_o(factor_fifo_7_full),
	.fifo_8_full_o(factor_fifo_8_full),
	.fifo_9_full_o(factor_fifo_9_full),
	.fifo_10_full_o(factor_fifo_10_full),
	.fifo_11_full_o(factor_fifo_11_full),
	.fifo_12_full_o(factor_fifo_12_full),
	.fifo_13_full_o(factor_fifo_13_full),
	.fifo_14_full_o(factor_fifo_14_full),
	.fifo_15_full_o(factor_fifo_15_full),
	.fifo_16_full_o(factor_fifo_16_full),
	.fifo_17_full_o(factor_fifo_17_full),
	.fifo_18_full_o(factor_fifo_18_full),
	.fifo_19_full_o(factor_fifo_19_full),
	.fifo_20_full_o(factor_fifo_20_full),
	.fifo_21_full_o(factor_fifo_21_full),
	.fifo_22_full_o(factor_fifo_22_full),
	.fifo_23_full_o(factor_fifo_23_full),
	.fifo_24_full_o(factor_fifo_24_full),
	.fifo_25_full_o(factor_fifo_25_full),
	.fifo_26_full_o(factor_fifo_26_full),
	.fifo_27_full_o(factor_fifo_27_full),
	.fifo_28_full_o(factor_fifo_28_full),
	.fifo_29_full_o(factor_fifo_29_full),
	.fifo_30_full_o(factor_fifo_30_full),
	.fifo_31_full_o(factor_fifo_31_full),
	.fifo_32_full_o(factor_fifo_32_full),
	.fifo_33_full_o(factor_fifo_33_full),
	.fifo_34_full_o(factor_fifo_34_full),
	.fifo_35_full_o(factor_fifo_35_full),
	.fifo_36_full_o(factor_fifo_36_full),
	.fifo_37_full_o(factor_fifo_37_full),
	.fifo_38_full_o(factor_fifo_38_full),
	.fifo_39_full_o(factor_fifo_39_full),
	.fifo_40_full_o(factor_fifo_40_full),
	.fifo_41_full_o(factor_fifo_41_full),
	.fifo_42_full_o(factor_fifo_42_full),
	.fifo_43_full_o(factor_fifo_43_full),
	.fifo_44_full_o(factor_fifo_44_full),
	.fifo_45_full_o(factor_fifo_45_full),
	.fifo_46_full_o(factor_fifo_46_full),
	.fifo_47_full_o(factor_fifo_47_full),
	.fifo_48_full_o(factor_fifo_48_full),
	.fifo_49_full_o(factor_fifo_49_full),
	.fifo_50_full_o(factor_fifo_50_full),
	.fifo_51_full_o(factor_fifo_51_full),
	.fifo_52_full_o(factor_fifo_52_full),
	.fifo_53_full_o(factor_fifo_53_full),
	.fifo_54_full_o(factor_fifo_54_full),
	.fifo_55_full_o(factor_fifo_55_full),
	.fifo_56_full_o(factor_fifo_56_full),
	.fifo_57_full_o(factor_fifo_57_full),
	.fifo_58_full_o(factor_fifo_58_full),
	.fifo_59_full_o(factor_fifo_59_full),
	.fifo_60_full_o(factor_fifo_60_full),
	.fifo_61_full_o(factor_fifo_61_full),
	.fifo_62_full_o(factor_fifo_62_full),
	.fifo_63_full_o(factor_fifo_63_full),
	.fifo_0_empty_o(factor_fifo_0_empty),
	.fifo_1_empty_o(factor_fifo_1_empty),
	.fifo_2_empty_o(factor_fifo_2_empty),
	.fifo_3_empty_o(factor_fifo_3_empty),
	.fifo_4_empty_o(factor_fifo_4_empty),
	.fifo_5_empty_o(factor_fifo_5_empty),
	.fifo_6_empty_o(factor_fifo_6_empty),
	.fifo_7_empty_o(factor_fifo_7_empty),
	.fifo_8_empty_o(factor_fifo_8_empty),
	.fifo_9_empty_o(factor_fifo_9_empty),
	.fifo_10_empty_o(factor_fifo_10_empty),
	.fifo_11_empty_o(factor_fifo_11_empty),
	.fifo_12_empty_o(factor_fifo_12_empty),
	.fifo_13_empty_o(factor_fifo_13_empty),
	.fifo_14_empty_o(factor_fifo_14_empty),
	.fifo_15_empty_o(factor_fifo_15_empty),
	.fifo_16_empty_o(factor_fifo_16_empty),
	.fifo_17_empty_o(factor_fifo_17_empty),
	.fifo_18_empty_o(factor_fifo_18_empty),
	.fifo_19_empty_o(factor_fifo_19_empty),
	.fifo_20_empty_o(factor_fifo_20_empty),
	.fifo_21_empty_o(factor_fifo_21_empty),
	.fifo_22_empty_o(factor_fifo_22_empty),
	.fifo_23_empty_o(factor_fifo_23_empty),
	.fifo_24_empty_o(factor_fifo_24_empty),
	.fifo_25_empty_o(factor_fifo_25_empty),
	.fifo_26_empty_o(factor_fifo_26_empty),
	.fifo_27_empty_o(factor_fifo_27_empty),
	.fifo_28_empty_o(factor_fifo_28_empty),
	.fifo_29_empty_o(factor_fifo_29_empty),
	.fifo_30_empty_o(factor_fifo_30_empty),
	.fifo_31_empty_o(factor_fifo_31_empty),
	.fifo_32_empty_o(factor_fifo_32_empty),
	.fifo_33_empty_o(factor_fifo_33_empty),
	.fifo_34_empty_o(factor_fifo_34_empty),
	.fifo_35_empty_o(factor_fifo_35_empty),
	.fifo_36_empty_o(factor_fifo_36_empty),
	.fifo_37_empty_o(factor_fifo_37_empty),
	.fifo_38_empty_o(factor_fifo_38_empty),
	.fifo_39_empty_o(factor_fifo_39_empty),
	.fifo_40_empty_o(factor_fifo_40_empty),
	.fifo_41_empty_o(factor_fifo_41_empty),
	.fifo_42_empty_o(factor_fifo_42_empty),
	.fifo_43_empty_o(factor_fifo_43_empty),
	.fifo_44_empty_o(factor_fifo_44_empty),
	.fifo_45_empty_o(factor_fifo_45_empty),
	.fifo_46_empty_o(factor_fifo_46_empty),
	.fifo_47_empty_o(factor_fifo_47_empty),
	.fifo_48_empty_o(factor_fifo_48_empty),
	.fifo_49_empty_o(factor_fifo_49_empty),
	.fifo_50_empty_o(factor_fifo_50_empty),
	.fifo_51_empty_o(factor_fifo_51_empty),
	.fifo_52_empty_o(factor_fifo_52_empty),
	.fifo_53_empty_o(factor_fifo_53_empty),
	.fifo_54_empty_o(factor_fifo_54_empty),
	.fifo_55_empty_o(factor_fifo_55_empty),
	.fifo_56_empty_o(factor_fifo_56_empty),
	.fifo_57_empty_o(factor_fifo_57_empty),
	.fifo_58_empty_o(factor_fifo_58_empty),
	.fifo_59_empty_o(factor_fifo_59_empty),
	.fifo_60_empty_o(factor_fifo_60_empty),
	.fifo_61_empty_o(factor_fifo_61_empty),
	.fifo_62_empty_o(factor_fifo_62_empty),
	.fifo_63_empty_o(factor_fifo_63_empty)
    );

Code_between_HBM_and_PE inst_buffer_for_short_code (
    .rst_i(rst_i),
	.wr_clk_i(hbm_clk_i),
	.rd_clk_i(clk_i),
	.fifo_0_wr_en_i(short_code_fifo_0_wr_en),
	.fifo_1_wr_en_i(short_code_fifo_1_wr_en),
	.fifo_2_wr_en_i(short_code_fifo_2_wr_en),
	.fifo_3_wr_en_i(short_code_fifo_3_wr_en),
	.fifo_4_wr_en_i(short_code_fifo_4_wr_en),
	.fifo_5_wr_en_i(short_code_fifo_5_wr_en),
	.fifo_6_wr_en_i(short_code_fifo_6_wr_en),
	.fifo_7_wr_en_i(short_code_fifo_7_wr_en),
	.fifo_8_wr_en_i(short_code_fifo_8_wr_en),
	.fifo_9_wr_en_i(short_code_fifo_9_wr_en),
	.fifo_10_wr_en_i(short_code_fifo_10_wr_en),
	.fifo_11_wr_en_i(short_code_fifo_11_wr_en),
	.fifo_12_wr_en_i(short_code_fifo_12_wr_en),
	.fifo_13_wr_en_i(short_code_fifo_13_wr_en),
	.fifo_14_wr_en_i(short_code_fifo_14_wr_en),
	.fifo_15_wr_en_i(short_code_fifo_15_wr_en),
	.fifo_16_wr_en_i(short_code_fifo_16_wr_en),
	.fifo_17_wr_en_i(short_code_fifo_17_wr_en),
	.fifo_18_wr_en_i(short_code_fifo_18_wr_en),
	.fifo_19_wr_en_i(short_code_fifo_19_wr_en),
	.fifo_20_wr_en_i(short_code_fifo_20_wr_en),
	.fifo_21_wr_en_i(short_code_fifo_21_wr_en),
	.fifo_22_wr_en_i(short_code_fifo_22_wr_en),
	.fifo_23_wr_en_i(short_code_fifo_23_wr_en),
	.fifo_24_wr_en_i(short_code_fifo_24_wr_en),
	.fifo_25_wr_en_i(short_code_fifo_25_wr_en),
	.fifo_26_wr_en_i(short_code_fifo_26_wr_en),
	.fifo_27_wr_en_i(short_code_fifo_27_wr_en),
	.fifo_28_wr_en_i(short_code_fifo_28_wr_en),
	.fifo_29_wr_en_i(short_code_fifo_29_wr_en),
	.fifo_30_wr_en_i(short_code_fifo_30_wr_en),
	.fifo_31_wr_en_i(short_code_fifo_31_wr_en),
	.fifo_32_wr_en_i(short_code_fifo_32_wr_en),
	.fifo_33_wr_en_i(short_code_fifo_33_wr_en),
	.fifo_34_wr_en_i(short_code_fifo_34_wr_en),
	.fifo_35_wr_en_i(short_code_fifo_35_wr_en),
	.fifo_36_wr_en_i(short_code_fifo_36_wr_en),
	.fifo_37_wr_en_i(short_code_fifo_37_wr_en),
	.fifo_38_wr_en_i(short_code_fifo_38_wr_en),
	.fifo_39_wr_en_i(short_code_fifo_39_wr_en),
	.fifo_40_wr_en_i(short_code_fifo_40_wr_en),
	.fifo_41_wr_en_i(short_code_fifo_41_wr_en),
	.fifo_42_wr_en_i(short_code_fifo_42_wr_en),
	.fifo_43_wr_en_i(short_code_fifo_43_wr_en),
	.fifo_44_wr_en_i(short_code_fifo_44_wr_en),
	.fifo_45_wr_en_i(short_code_fifo_45_wr_en),
	.fifo_46_wr_en_i(short_code_fifo_46_wr_en),
	.fifo_47_wr_en_i(short_code_fifo_47_wr_en),
	.fifo_48_wr_en_i(short_code_fifo_48_wr_en),
	.fifo_49_wr_en_i(short_code_fifo_49_wr_en),
	.fifo_50_wr_en_i(short_code_fifo_50_wr_en),
	.fifo_51_wr_en_i(short_code_fifo_51_wr_en),
	.fifo_52_wr_en_i(short_code_fifo_52_wr_en),
	.fifo_53_wr_en_i(short_code_fifo_53_wr_en),
	.fifo_54_wr_en_i(short_code_fifo_54_wr_en),
	.fifo_55_wr_en_i(short_code_fifo_55_wr_en),
	.fifo_56_wr_en_i(short_code_fifo_56_wr_en),
	.fifo_57_wr_en_i(short_code_fifo_57_wr_en),
	.fifo_58_wr_en_i(short_code_fifo_58_wr_en),
	.fifo_59_wr_en_i(short_code_fifo_59_wr_en),
	.fifo_60_wr_en_i(short_code_fifo_60_wr_en),
	.fifo_61_wr_en_i(short_code_fifo_61_wr_en),
	.fifo_62_wr_en_i(short_code_fifo_62_wr_en),
	.fifo_63_wr_en_i(short_code_fifo_63_wr_en),
	.fifo_0_din_i(HBM00_AXI_0_rdata[127:0]),
	.fifo_1_din_i(HBM00_AXI_0_rdata[255:128]),
	.fifo_2_din_i(HBM01_AXI_0_rdata[127:0]),
	.fifo_3_din_i(HBM01_AXI_0_rdata[255:128]),
	.fifo_4_din_i(HBM02_AXI_0_rdata[127:0]),
	.fifo_5_din_i(HBM02_AXI_0_rdata[255:128]),
	.fifo_6_din_i(HBM03_AXI_0_rdata[127:0]),
	.fifo_7_din_i(HBM03_AXI_0_rdata[255:128]),
	.fifo_8_din_i(HBM04_AXI_0_rdata[127:0]),
	.fifo_9_din_i(HBM04_AXI_0_rdata[255:128]),
	.fifo_10_din_i(HBM05_AXI_0_rdata[127:0]),
	.fifo_11_din_i(HBM05_AXI_0_rdata[255:128]),
	.fifo_12_din_i(HBM06_AXI_0_rdata[127:0]),
	.fifo_13_din_i(HBM06_AXI_0_rdata[255:128]),
	.fifo_14_din_i(HBM07_AXI_0_rdata[127:0]),
	.fifo_15_din_i(HBM07_AXI_0_rdata[255:128]),
	.fifo_16_din_i(HBM08_AXI_0_rdata[127:0]),
	.fifo_17_din_i(HBM08_AXI_0_rdata[255:128]),
	.fifo_18_din_i(HBM09_AXI_0_rdata[127:0]),
	.fifo_19_din_i(HBM09_AXI_0_rdata[255:128]),
	.fifo_20_din_i(HBM10_AXI_0_rdata[127:0]),
	.fifo_21_din_i(HBM10_AXI_0_rdata[255:128]),
	.fifo_22_din_i(HBM11_AXI_0_rdata[127:0]),
	.fifo_23_din_i(HBM11_AXI_0_rdata[255:128]),
	.fifo_24_din_i(HBM12_AXI_0_rdata[127:0]),
	.fifo_25_din_i(HBM12_AXI_0_rdata[255:128]),
	.fifo_26_din_i(HBM13_AXI_0_rdata[127:0]),
	.fifo_27_din_i(HBM13_AXI_0_rdata[255:128]),
	.fifo_28_din_i(HBM14_AXI_0_rdata[127:0]),
	.fifo_29_din_i(HBM14_AXI_0_rdata[255:128]),
	.fifo_30_din_i(HBM15_AXI_0_rdata[127:0]),
	.fifo_31_din_i(HBM15_AXI_0_rdata[255:128]),
	.fifo_32_din_i(HBM16_AXI_0_rdata[127:0]),
	.fifo_33_din_i(HBM16_AXI_0_rdata[255:128]),
	.fifo_34_din_i(HBM17_AXI_0_rdata[127:0]),
	.fifo_35_din_i(HBM17_AXI_0_rdata[255:128]),
	.fifo_36_din_i(HBM18_AXI_0_rdata[127:0]),
	.fifo_37_din_i(HBM18_AXI_0_rdata[255:128]),
	.fifo_38_din_i(HBM19_AXI_0_rdata[127:0]),
	.fifo_39_din_i(HBM19_AXI_0_rdata[255:128]),
	.fifo_40_din_i(HBM20_AXI_0_rdata[127:0]),
	.fifo_41_din_i(HBM20_AXI_0_rdata[255:128]),
	.fifo_42_din_i(HBM21_AXI_0_rdata[127:0]),
	.fifo_43_din_i(HBM21_AXI_0_rdata[255:128]),
	.fifo_44_din_i(HBM22_AXI_0_rdata[127:0]),
	.fifo_45_din_i(HBM22_AXI_0_rdata[255:128]),
	.fifo_46_din_i(HBM23_AXI_0_rdata[127:0]),
	.fifo_47_din_i(HBM23_AXI_0_rdata[255:128]),
	.fifo_48_din_i(HBM24_AXI_0_rdata[127:0]),
	.fifo_49_din_i(HBM24_AXI_0_rdata[255:128]),
	.fifo_50_din_i(HBM25_AXI_0_rdata[127:0]),
	.fifo_51_din_i(HBM25_AXI_0_rdata[255:128]),
	.fifo_52_din_i(HBM26_AXI_0_rdata[127:0]),
	.fifo_53_din_i(HBM26_AXI_0_rdata[255:128]),
	.fifo_54_din_i(HBM27_AXI_0_rdata[127:0]),
	.fifo_55_din_i(HBM27_AXI_0_rdata[255:128]),
	.fifo_56_din_i(HBM28_AXI_0_rdata[127:0]),
	.fifo_57_din_i(HBM28_AXI_0_rdata[255:128]),
	.fifo_58_din_i(HBM29_AXI_0_rdata[127:0]),
	.fifo_59_din_i(HBM29_AXI_0_rdata[255:128]),
	.fifo_60_din_i(HBM30_AXI_0_rdata[127:0]),
	.fifo_61_din_i(HBM30_AXI_0_rdata[255:128]),
	.fifo_62_din_i(HBM31_AXI_0_rdata[127:0]),
	.fifo_63_din_i(HBM31_AXI_0_rdata[255:128]),
	.fifo_0_rd_en_i(short_code_fifo_0_rd_en),
	.fifo_1_rd_en_i(short_code_fifo_1_rd_en),
	.fifo_2_rd_en_i(short_code_fifo_2_rd_en),
	.fifo_3_rd_en_i(short_code_fifo_3_rd_en),
	.fifo_4_rd_en_i(short_code_fifo_4_rd_en),
	.fifo_5_rd_en_i(short_code_fifo_5_rd_en),
	.fifo_6_rd_en_i(short_code_fifo_6_rd_en),
	.fifo_7_rd_en_i(short_code_fifo_7_rd_en),
	.fifo_8_rd_en_i(short_code_fifo_8_rd_en),
	.fifo_9_rd_en_i(short_code_fifo_9_rd_en),
	.fifo_10_rd_en_i(short_code_fifo_10_rd_en),
	.fifo_11_rd_en_i(short_code_fifo_11_rd_en),
	.fifo_12_rd_en_i(short_code_fifo_12_rd_en),
	.fifo_13_rd_en_i(short_code_fifo_13_rd_en),
	.fifo_14_rd_en_i(short_code_fifo_14_rd_en),
	.fifo_15_rd_en_i(short_code_fifo_15_rd_en),
	.fifo_16_rd_en_i(short_code_fifo_16_rd_en),
	.fifo_17_rd_en_i(short_code_fifo_17_rd_en),
	.fifo_18_rd_en_i(short_code_fifo_18_rd_en),
	.fifo_19_rd_en_i(short_code_fifo_19_rd_en),
	.fifo_20_rd_en_i(short_code_fifo_20_rd_en),
	.fifo_21_rd_en_i(short_code_fifo_21_rd_en),
	.fifo_22_rd_en_i(short_code_fifo_22_rd_en),
	.fifo_23_rd_en_i(short_code_fifo_23_rd_en),
	.fifo_24_rd_en_i(short_code_fifo_24_rd_en),
	.fifo_25_rd_en_i(short_code_fifo_25_rd_en),
	.fifo_26_rd_en_i(short_code_fifo_26_rd_en),
	.fifo_27_rd_en_i(short_code_fifo_27_rd_en),
	.fifo_28_rd_en_i(short_code_fifo_28_rd_en),
	.fifo_29_rd_en_i(short_code_fifo_29_rd_en),
	.fifo_30_rd_en_i(short_code_fifo_30_rd_en),
	.fifo_31_rd_en_i(short_code_fifo_31_rd_en),
	.fifo_32_rd_en_i(short_code_fifo_32_rd_en),
	.fifo_33_rd_en_i(short_code_fifo_33_rd_en),
	.fifo_34_rd_en_i(short_code_fifo_34_rd_en),
	.fifo_35_rd_en_i(short_code_fifo_35_rd_en),
	.fifo_36_rd_en_i(short_code_fifo_36_rd_en),
	.fifo_37_rd_en_i(short_code_fifo_37_rd_en),
	.fifo_38_rd_en_i(short_code_fifo_38_rd_en),
	.fifo_39_rd_en_i(short_code_fifo_39_rd_en),
	.fifo_40_rd_en_i(short_code_fifo_40_rd_en),
	.fifo_41_rd_en_i(short_code_fifo_41_rd_en),
	.fifo_42_rd_en_i(short_code_fifo_42_rd_en),
	.fifo_43_rd_en_i(short_code_fifo_43_rd_en),
	.fifo_44_rd_en_i(short_code_fifo_44_rd_en),
	.fifo_45_rd_en_i(short_code_fifo_45_rd_en),
	.fifo_46_rd_en_i(short_code_fifo_46_rd_en),
	.fifo_47_rd_en_i(short_code_fifo_47_rd_en),
	.fifo_48_rd_en_i(short_code_fifo_48_rd_en),
	.fifo_49_rd_en_i(short_code_fifo_49_rd_en),
	.fifo_50_rd_en_i(short_code_fifo_50_rd_en),
	.fifo_51_rd_en_i(short_code_fifo_51_rd_en),
	.fifo_52_rd_en_i(short_code_fifo_52_rd_en),
	.fifo_53_rd_en_i(short_code_fifo_53_rd_en),
	.fifo_54_rd_en_i(short_code_fifo_54_rd_en),
	.fifo_55_rd_en_i(short_code_fifo_55_rd_en),
	.fifo_56_rd_en_i(short_code_fifo_56_rd_en),
	.fifo_57_rd_en_i(short_code_fifo_57_rd_en),
	.fifo_58_rd_en_i(short_code_fifo_58_rd_en),
	.fifo_59_rd_en_i(short_code_fifo_59_rd_en),
	.fifo_60_rd_en_i(short_code_fifo_60_rd_en),
	.fifo_61_rd_en_i(short_code_fifo_61_rd_en),
	.fifo_62_rd_en_i(short_code_fifo_62_rd_en),
	.fifo_63_rd_en_i(short_code_fifo_63_rd_en),
	.fifo_0_dout_o(vec_0_short),
	.fifo_1_dout_o(vec_1_short),
	.fifo_2_dout_o(vec_2_short),
	.fifo_3_dout_o(vec_3_short),
	.fifo_4_dout_o(vec_4_short),
	.fifo_5_dout_o(vec_5_short),
	.fifo_6_dout_o(vec_6_short),
	.fifo_7_dout_o(vec_7_short),
	.fifo_8_dout_o(vec_8_short),
	.fifo_9_dout_o(vec_9_short),
	.fifo_10_dout_o(vec_10_short),
	.fifo_11_dout_o(vec_11_short),
	.fifo_12_dout_o(vec_12_short),
	.fifo_13_dout_o(vec_13_short),
	.fifo_14_dout_o(vec_14_short),
	.fifo_15_dout_o(vec_15_short),
	.fifo_16_dout_o(vec_16_short),
	.fifo_17_dout_o(vec_17_short),
	.fifo_18_dout_o(vec_18_short),
	.fifo_19_dout_o(vec_19_short),
	.fifo_20_dout_o(vec_20_short),
	.fifo_21_dout_o(vec_21_short),
	.fifo_22_dout_o(vec_22_short),
	.fifo_23_dout_o(vec_23_short),
	.fifo_24_dout_o(vec_24_short),
	.fifo_25_dout_o(vec_25_short),
	.fifo_26_dout_o(vec_26_short),
	.fifo_27_dout_o(vec_27_short),
	.fifo_28_dout_o(vec_28_short),
	.fifo_29_dout_o(vec_29_short),
	.fifo_30_dout_o(vec_30_short),
	.fifo_31_dout_o(vec_31_short),
	.fifo_32_dout_o(vec_32_short),
	.fifo_33_dout_o(vec_33_short),
	.fifo_34_dout_o(vec_34_short),
	.fifo_35_dout_o(vec_35_short),
	.fifo_36_dout_o(vec_36_short),
	.fifo_37_dout_o(vec_37_short),
	.fifo_38_dout_o(vec_38_short),
	.fifo_39_dout_o(vec_39_short),
	.fifo_40_dout_o(vec_40_short),
	.fifo_41_dout_o(vec_41_short),
	.fifo_42_dout_o(vec_42_short),
	.fifo_43_dout_o(vec_43_short),
	.fifo_44_dout_o(vec_44_short),
	.fifo_45_dout_o(vec_45_short),
	.fifo_46_dout_o(vec_46_short),
	.fifo_47_dout_o(vec_47_short),
	.fifo_48_dout_o(vec_48_short),
	.fifo_49_dout_o(vec_49_short),
	.fifo_50_dout_o(vec_50_short),
	.fifo_51_dout_o(vec_51_short),
	.fifo_52_dout_o(vec_52_short),
	.fifo_53_dout_o(vec_53_short),
	.fifo_54_dout_o(vec_54_short),
	.fifo_55_dout_o(vec_55_short),
	.fifo_56_dout_o(vec_56_short),
	.fifo_57_dout_o(vec_57_short),
	.fifo_58_dout_o(vec_58_short),
	.fifo_59_dout_o(vec_59_short),
	.fifo_60_dout_o(vec_60_short),
	.fifo_61_dout_o(vec_61_short),
	.fifo_62_dout_o(vec_62_short),
	.fifo_63_dout_o(vec_63_short),
	.fifo_0_full_o(short_code_fifo_0_full),
	.fifo_1_full_o(short_code_fifo_1_full),
	.fifo_2_full_o(short_code_fifo_2_full),
	.fifo_3_full_o(short_code_fifo_3_full),
	.fifo_4_full_o(short_code_fifo_4_full),
	.fifo_5_full_o(short_code_fifo_5_full),
	.fifo_6_full_o(short_code_fifo_6_full),
	.fifo_7_full_o(short_code_fifo_7_full),
	.fifo_8_full_o(short_code_fifo_8_full),
	.fifo_9_full_o(short_code_fifo_9_full),
	.fifo_10_full_o(short_code_fifo_10_full),
	.fifo_11_full_o(short_code_fifo_11_full),
	.fifo_12_full_o(short_code_fifo_12_full),
	.fifo_13_full_o(short_code_fifo_13_full),
	.fifo_14_full_o(short_code_fifo_14_full),
	.fifo_15_full_o(short_code_fifo_15_full),
	.fifo_16_full_o(short_code_fifo_16_full),
	.fifo_17_full_o(short_code_fifo_17_full),
	.fifo_18_full_o(short_code_fifo_18_full),
	.fifo_19_full_o(short_code_fifo_19_full),
	.fifo_20_full_o(short_code_fifo_20_full),
	.fifo_21_full_o(short_code_fifo_21_full),
	.fifo_22_full_o(short_code_fifo_22_full),
	.fifo_23_full_o(short_code_fifo_23_full),
	.fifo_24_full_o(short_code_fifo_24_full),
	.fifo_25_full_o(short_code_fifo_25_full),
	.fifo_26_full_o(short_code_fifo_26_full),
	.fifo_27_full_o(short_code_fifo_27_full),
	.fifo_28_full_o(short_code_fifo_28_full),
	.fifo_29_full_o(short_code_fifo_29_full),
	.fifo_30_full_o(short_code_fifo_30_full),
	.fifo_31_full_o(short_code_fifo_31_full),
	.fifo_32_full_o(short_code_fifo_32_full),
	.fifo_33_full_o(short_code_fifo_33_full),
	.fifo_34_full_o(short_code_fifo_34_full),
	.fifo_35_full_o(short_code_fifo_35_full),
	.fifo_36_full_o(short_code_fifo_36_full),
	.fifo_37_full_o(short_code_fifo_37_full),
	.fifo_38_full_o(short_code_fifo_38_full),
	.fifo_39_full_o(short_code_fifo_39_full),
	.fifo_40_full_o(short_code_fifo_40_full),
	.fifo_41_full_o(short_code_fifo_41_full),
	.fifo_42_full_o(short_code_fifo_42_full),
	.fifo_43_full_o(short_code_fifo_43_full),
	.fifo_44_full_o(short_code_fifo_44_full),
	.fifo_45_full_o(short_code_fifo_45_full),
	.fifo_46_full_o(short_code_fifo_46_full),
	.fifo_47_full_o(short_code_fifo_47_full),
	.fifo_48_full_o(short_code_fifo_48_full),
	.fifo_49_full_o(short_code_fifo_49_full),
	.fifo_50_full_o(short_code_fifo_50_full),
	.fifo_51_full_o(short_code_fifo_51_full),
	.fifo_52_full_o(short_code_fifo_52_full),
	.fifo_53_full_o(short_code_fifo_53_full),
	.fifo_54_full_o(short_code_fifo_54_full),
	.fifo_55_full_o(short_code_fifo_55_full),
	.fifo_56_full_o(short_code_fifo_56_full),
	.fifo_57_full_o(short_code_fifo_57_full),
	.fifo_58_full_o(short_code_fifo_58_full),
	.fifo_59_full_o(short_code_fifo_59_full),
	.fifo_60_full_o(short_code_fifo_60_full),
	.fifo_61_full_o(short_code_fifo_61_full),
	.fifo_62_full_o(short_code_fifo_62_full),
	.fifo_63_full_o(short_code_fifo_63_full),
	.fifo_0_empty_o(short_code_fifo_0_empty),
	.fifo_1_empty_o(short_code_fifo_1_empty),
	.fifo_2_empty_o(short_code_fifo_2_empty),
	.fifo_3_empty_o(short_code_fifo_3_empty),
	.fifo_4_empty_o(short_code_fifo_4_empty),
	.fifo_5_empty_o(short_code_fifo_5_empty),
	.fifo_6_empty_o(short_code_fifo_6_empty),
	.fifo_7_empty_o(short_code_fifo_7_empty),
	.fifo_8_empty_o(short_code_fifo_8_empty),
	.fifo_9_empty_o(short_code_fifo_9_empty),
	.fifo_10_empty_o(short_code_fifo_10_empty),
	.fifo_11_empty_o(short_code_fifo_11_empty),
	.fifo_12_empty_o(short_code_fifo_12_empty),
	.fifo_13_empty_o(short_code_fifo_13_empty),
	.fifo_14_empty_o(short_code_fifo_14_empty),
	.fifo_15_empty_o(short_code_fifo_15_empty),
	.fifo_16_empty_o(short_code_fifo_16_empty),
	.fifo_17_empty_o(short_code_fifo_17_empty),
	.fifo_18_empty_o(short_code_fifo_18_empty),
	.fifo_19_empty_o(short_code_fifo_19_empty),
	.fifo_20_empty_o(short_code_fifo_20_empty),
	.fifo_21_empty_o(short_code_fifo_21_empty),
	.fifo_22_empty_o(short_code_fifo_22_empty),
	.fifo_23_empty_o(short_code_fifo_23_empty),
	.fifo_24_empty_o(short_code_fifo_24_empty),
	.fifo_25_empty_o(short_code_fifo_25_empty),
	.fifo_26_empty_o(short_code_fifo_26_empty),
	.fifo_27_empty_o(short_code_fifo_27_empty),
	.fifo_28_empty_o(short_code_fifo_28_empty),
	.fifo_29_empty_o(short_code_fifo_29_empty),
	.fifo_30_empty_o(short_code_fifo_30_empty),
	.fifo_31_empty_o(short_code_fifo_31_empty),
	.fifo_32_empty_o(short_code_fifo_32_empty),
	.fifo_33_empty_o(short_code_fifo_33_empty),
	.fifo_34_empty_o(short_code_fifo_34_empty),
	.fifo_35_empty_o(short_code_fifo_35_empty),
	.fifo_36_empty_o(short_code_fifo_36_empty),
	.fifo_37_empty_o(short_code_fifo_37_empty),
	.fifo_38_empty_o(short_code_fifo_38_empty),
	.fifo_39_empty_o(short_code_fifo_39_empty),
	.fifo_40_empty_o(short_code_fifo_40_empty),
	.fifo_41_empty_o(short_code_fifo_41_empty),
	.fifo_42_empty_o(short_code_fifo_42_empty),
	.fifo_43_empty_o(short_code_fifo_43_empty),
	.fifo_44_empty_o(short_code_fifo_44_empty),
	.fifo_45_empty_o(short_code_fifo_45_empty),
	.fifo_46_empty_o(short_code_fifo_46_empty),
	.fifo_47_empty_o(short_code_fifo_47_empty),
	.fifo_48_empty_o(short_code_fifo_48_empty),
	.fifo_49_empty_o(short_code_fifo_49_empty),
	.fifo_50_empty_o(short_code_fifo_50_empty),
	.fifo_51_empty_o(short_code_fifo_51_empty),
	.fifo_52_empty_o(short_code_fifo_52_empty),
	.fifo_53_empty_o(short_code_fifo_53_empty),
	.fifo_54_empty_o(short_code_fifo_54_empty),
	.fifo_55_empty_o(short_code_fifo_55_empty),
	.fifo_56_empty_o(short_code_fifo_56_empty),
	.fifo_57_empty_o(short_code_fifo_57_empty),
	.fifo_58_empty_o(short_code_fifo_58_empty),
	.fifo_59_empty_o(short_code_fifo_59_empty),
	.fifo_60_empty_o(short_code_fifo_60_empty),
	.fifo_61_empty_o(short_code_fifo_61_empty),
	.fifo_62_empty_o(short_code_fifo_62_empty),
	.fifo_63_empty_o(short_code_fifo_63_empty)
    );
	
Code_between_HBM_and_PE inst_buffer_for_long_code (
    .rst_i(rst_i),
	.wr_clk_i(hbm_clk_i),
	.rd_clk_i(clk_i),
	.fifo_0_wr_en_i(long_code_fifo_0_wr_en),
	.fifo_1_wr_en_i(long_code_fifo_1_wr_en),
	.fifo_2_wr_en_i(long_code_fifo_2_wr_en),
	.fifo_3_wr_en_i(long_code_fifo_3_wr_en),
	.fifo_4_wr_en_i(long_code_fifo_4_wr_en),
	.fifo_5_wr_en_i(long_code_fifo_5_wr_en),
	.fifo_6_wr_en_i(long_code_fifo_6_wr_en),
	.fifo_7_wr_en_i(long_code_fifo_7_wr_en),
	.fifo_8_wr_en_i(long_code_fifo_8_wr_en),
	.fifo_9_wr_en_i(long_code_fifo_9_wr_en),
	.fifo_10_wr_en_i(long_code_fifo_10_wr_en),
	.fifo_11_wr_en_i(long_code_fifo_11_wr_en),
	.fifo_12_wr_en_i(long_code_fifo_12_wr_en),
	.fifo_13_wr_en_i(long_code_fifo_13_wr_en),
	.fifo_14_wr_en_i(long_code_fifo_14_wr_en),
	.fifo_15_wr_en_i(long_code_fifo_15_wr_en),
	.fifo_16_wr_en_i(long_code_fifo_16_wr_en),
	.fifo_17_wr_en_i(long_code_fifo_17_wr_en),
	.fifo_18_wr_en_i(long_code_fifo_18_wr_en),
	.fifo_19_wr_en_i(long_code_fifo_19_wr_en),
	.fifo_20_wr_en_i(long_code_fifo_20_wr_en),
	.fifo_21_wr_en_i(long_code_fifo_21_wr_en),
	.fifo_22_wr_en_i(long_code_fifo_22_wr_en),
	.fifo_23_wr_en_i(long_code_fifo_23_wr_en),
	.fifo_24_wr_en_i(long_code_fifo_24_wr_en),
	.fifo_25_wr_en_i(long_code_fifo_25_wr_en),
	.fifo_26_wr_en_i(long_code_fifo_26_wr_en),
	.fifo_27_wr_en_i(long_code_fifo_27_wr_en),
	.fifo_28_wr_en_i(long_code_fifo_28_wr_en),
	.fifo_29_wr_en_i(long_code_fifo_29_wr_en),
	.fifo_30_wr_en_i(long_code_fifo_30_wr_en),
	.fifo_31_wr_en_i(long_code_fifo_31_wr_en),
	.fifo_32_wr_en_i(long_code_fifo_32_wr_en),
	.fifo_33_wr_en_i(long_code_fifo_33_wr_en),
	.fifo_34_wr_en_i(long_code_fifo_34_wr_en),
	.fifo_35_wr_en_i(long_code_fifo_35_wr_en),
	.fifo_36_wr_en_i(long_code_fifo_36_wr_en),
	.fifo_37_wr_en_i(long_code_fifo_37_wr_en),
	.fifo_38_wr_en_i(long_code_fifo_38_wr_en),
	.fifo_39_wr_en_i(long_code_fifo_39_wr_en),
	.fifo_40_wr_en_i(long_code_fifo_40_wr_en),
	.fifo_41_wr_en_i(long_code_fifo_41_wr_en),
	.fifo_42_wr_en_i(long_code_fifo_42_wr_en),
	.fifo_43_wr_en_i(long_code_fifo_43_wr_en),
	.fifo_44_wr_en_i(long_code_fifo_44_wr_en),
	.fifo_45_wr_en_i(long_code_fifo_45_wr_en),
	.fifo_46_wr_en_i(long_code_fifo_46_wr_en),
	.fifo_47_wr_en_i(long_code_fifo_47_wr_en),
	.fifo_48_wr_en_i(long_code_fifo_48_wr_en),
	.fifo_49_wr_en_i(long_code_fifo_49_wr_en),
	.fifo_50_wr_en_i(long_code_fifo_50_wr_en),
	.fifo_51_wr_en_i(long_code_fifo_51_wr_en),
	.fifo_52_wr_en_i(long_code_fifo_52_wr_en),
	.fifo_53_wr_en_i(long_code_fifo_53_wr_en),
	.fifo_54_wr_en_i(long_code_fifo_54_wr_en),
	.fifo_55_wr_en_i(long_code_fifo_55_wr_en),
	.fifo_56_wr_en_i(long_code_fifo_56_wr_en),
	.fifo_57_wr_en_i(long_code_fifo_57_wr_en),
	.fifo_58_wr_en_i(long_code_fifo_58_wr_en),
	.fifo_59_wr_en_i(long_code_fifo_59_wr_en),
	.fifo_60_wr_en_i(long_code_fifo_60_wr_en),
	.fifo_61_wr_en_i(long_code_fifo_61_wr_en),
	.fifo_62_wr_en_i(long_code_fifo_62_wr_en),
	.fifo_63_wr_en_i(long_code_fifo_63_wr_en),
	.fifo_0_din_i(HBM00_AXI_0_rdata[127:0]),
	.fifo_1_din_i(HBM00_AXI_0_rdata[255:128]),
	.fifo_2_din_i(HBM01_AXI_0_rdata[127:0]),
	.fifo_3_din_i(HBM01_AXI_0_rdata[255:128]),
	.fifo_4_din_i(HBM02_AXI_0_rdata[127:0]),
	.fifo_5_din_i(HBM02_AXI_0_rdata[255:128]),
	.fifo_6_din_i(HBM03_AXI_0_rdata[127:0]),
	.fifo_7_din_i(HBM03_AXI_0_rdata[255:128]),
	.fifo_8_din_i(HBM04_AXI_0_rdata[127:0]),
	.fifo_9_din_i(HBM04_AXI_0_rdata[255:128]),
	.fifo_10_din_i(HBM05_AXI_0_rdata[127:0]),
	.fifo_11_din_i(HBM05_AXI_0_rdata[255:128]),
	.fifo_12_din_i(HBM06_AXI_0_rdata[127:0]),
	.fifo_13_din_i(HBM06_AXI_0_rdata[255:128]),
	.fifo_14_din_i(HBM07_AXI_0_rdata[127:0]),
	.fifo_15_din_i(HBM07_AXI_0_rdata[255:128]),
	.fifo_16_din_i(HBM08_AXI_0_rdata[127:0]),
	.fifo_17_din_i(HBM08_AXI_0_rdata[255:128]),
	.fifo_18_din_i(HBM09_AXI_0_rdata[127:0]),
	.fifo_19_din_i(HBM09_AXI_0_rdata[255:128]),
	.fifo_20_din_i(HBM10_AXI_0_rdata[127:0]),
	.fifo_21_din_i(HBM10_AXI_0_rdata[255:128]),
	.fifo_22_din_i(HBM11_AXI_0_rdata[127:0]),
	.fifo_23_din_i(HBM11_AXI_0_rdata[255:128]),
	.fifo_24_din_i(HBM12_AXI_0_rdata[127:0]),
	.fifo_25_din_i(HBM12_AXI_0_rdata[255:128]),
	.fifo_26_din_i(HBM13_AXI_0_rdata[127:0]),
	.fifo_27_din_i(HBM13_AXI_0_rdata[255:128]),
	.fifo_28_din_i(HBM14_AXI_0_rdata[127:0]),
	.fifo_29_din_i(HBM14_AXI_0_rdata[255:128]),
	.fifo_30_din_i(HBM15_AXI_0_rdata[127:0]),
	.fifo_31_din_i(HBM15_AXI_0_rdata[255:128]),
	.fifo_32_din_i(HBM16_AXI_0_rdata[127:0]),
	.fifo_33_din_i(HBM16_AXI_0_rdata[255:128]),
	.fifo_34_din_i(HBM17_AXI_0_rdata[127:0]),
	.fifo_35_din_i(HBM17_AXI_0_rdata[255:128]),
	.fifo_36_din_i(HBM18_AXI_0_rdata[127:0]),
	.fifo_37_din_i(HBM18_AXI_0_rdata[255:128]),
	.fifo_38_din_i(HBM19_AXI_0_rdata[127:0]),
	.fifo_39_din_i(HBM19_AXI_0_rdata[255:128]),
	.fifo_40_din_i(HBM20_AXI_0_rdata[127:0]),
	.fifo_41_din_i(HBM20_AXI_0_rdata[255:128]),
	.fifo_42_din_i(HBM21_AXI_0_rdata[127:0]),
	.fifo_43_din_i(HBM21_AXI_0_rdata[255:128]),
	.fifo_44_din_i(HBM22_AXI_0_rdata[127:0]),
	.fifo_45_din_i(HBM22_AXI_0_rdata[255:128]),
	.fifo_46_din_i(HBM23_AXI_0_rdata[127:0]),
	.fifo_47_din_i(HBM23_AXI_0_rdata[255:128]),
	.fifo_48_din_i(HBM24_AXI_0_rdata[127:0]),
	.fifo_49_din_i(HBM24_AXI_0_rdata[255:128]),
	.fifo_50_din_i(HBM25_AXI_0_rdata[127:0]),
	.fifo_51_din_i(HBM25_AXI_0_rdata[255:128]),
	.fifo_52_din_i(HBM26_AXI_0_rdata[127:0]),
	.fifo_53_din_i(HBM26_AXI_0_rdata[255:128]),
	.fifo_54_din_i(HBM27_AXI_0_rdata[127:0]),
	.fifo_55_din_i(HBM27_AXI_0_rdata[255:128]),
	.fifo_56_din_i(HBM28_AXI_0_rdata[127:0]),
	.fifo_57_din_i(HBM28_AXI_0_rdata[255:128]),
	.fifo_58_din_i(HBM29_AXI_0_rdata[127:0]),
	.fifo_59_din_i(HBM29_AXI_0_rdata[255:128]),
	.fifo_60_din_i(HBM30_AXI_0_rdata[127:0]),
	.fifo_61_din_i(HBM30_AXI_0_rdata[255:128]),
	.fifo_62_din_i(HBM31_AXI_0_rdata[127:0]),
	.fifo_63_din_i(HBM31_AXI_0_rdata[255:128]),
	.fifo_0_rd_en_i(long_code_fifo_rd_en[0]),
	.fifo_1_rd_en_i(long_code_fifo_rd_en[1]),
	.fifo_2_rd_en_i(long_code_fifo_rd_en[2]),
	.fifo_3_rd_en_i(long_code_fifo_rd_en[3]),
	.fifo_4_rd_en_i(long_code_fifo_rd_en[4]),
	.fifo_5_rd_en_i(long_code_fifo_rd_en[5]),
	.fifo_6_rd_en_i(long_code_fifo_rd_en[6]),
	.fifo_7_rd_en_i(long_code_fifo_rd_en[7]),
	.fifo_8_rd_en_i(long_code_fifo_rd_en[8]),
	.fifo_9_rd_en_i(long_code_fifo_rd_en[9]),
	.fifo_10_rd_en_i(long_code_fifo_rd_en[10]),
	.fifo_11_rd_en_i(long_code_fifo_rd_en[11]),
	.fifo_12_rd_en_i(long_code_fifo_rd_en[12]),
	.fifo_13_rd_en_i(long_code_fifo_rd_en[13]),
	.fifo_14_rd_en_i(long_code_fifo_rd_en[14]),
	.fifo_15_rd_en_i(long_code_fifo_rd_en[15]),
	.fifo_16_rd_en_i(long_code_fifo_rd_en[16]),
	.fifo_17_rd_en_i(long_code_fifo_rd_en[17]),
	.fifo_18_rd_en_i(long_code_fifo_rd_en[18]),
	.fifo_19_rd_en_i(long_code_fifo_rd_en[19]),
	.fifo_20_rd_en_i(long_code_fifo_rd_en[20]),
	.fifo_21_rd_en_i(long_code_fifo_rd_en[21]),
	.fifo_22_rd_en_i(long_code_fifo_rd_en[22]),
	.fifo_23_rd_en_i(long_code_fifo_rd_en[23]),
	.fifo_24_rd_en_i(long_code_fifo_rd_en[24]),
	.fifo_25_rd_en_i(long_code_fifo_rd_en[25]),
	.fifo_26_rd_en_i(long_code_fifo_rd_en[26]),
	.fifo_27_rd_en_i(long_code_fifo_rd_en[27]),
	.fifo_28_rd_en_i(long_code_fifo_rd_en[28]),
	.fifo_29_rd_en_i(long_code_fifo_rd_en[29]),
	.fifo_30_rd_en_i(long_code_fifo_rd_en[30]),
	.fifo_31_rd_en_i(long_code_fifo_rd_en[31]),
	.fifo_32_rd_en_i(long_code_fifo_rd_en[32]),
	.fifo_33_rd_en_i(long_code_fifo_rd_en[33]),
	.fifo_34_rd_en_i(long_code_fifo_rd_en[34]),
	.fifo_35_rd_en_i(long_code_fifo_rd_en[35]),
	.fifo_36_rd_en_i(long_code_fifo_rd_en[36]),
	.fifo_37_rd_en_i(long_code_fifo_rd_en[37]),
	.fifo_38_rd_en_i(long_code_fifo_rd_en[38]),
	.fifo_39_rd_en_i(long_code_fifo_rd_en[39]),
	.fifo_40_rd_en_i(long_code_fifo_rd_en[40]),
	.fifo_41_rd_en_i(long_code_fifo_rd_en[41]),
	.fifo_42_rd_en_i(long_code_fifo_rd_en[42]),
	.fifo_43_rd_en_i(long_code_fifo_rd_en[43]),
	.fifo_44_rd_en_i(long_code_fifo_rd_en[44]),
	.fifo_45_rd_en_i(long_code_fifo_rd_en[45]),
	.fifo_46_rd_en_i(long_code_fifo_rd_en[46]),
	.fifo_47_rd_en_i(long_code_fifo_rd_en[47]),
	.fifo_48_rd_en_i(long_code_fifo_rd_en[48]),
	.fifo_49_rd_en_i(long_code_fifo_rd_en[49]),
	.fifo_50_rd_en_i(long_code_fifo_rd_en[50]),
	.fifo_51_rd_en_i(long_code_fifo_rd_en[51]),
	.fifo_52_rd_en_i(long_code_fifo_rd_en[52]),
	.fifo_53_rd_en_i(long_code_fifo_rd_en[53]),
	.fifo_54_rd_en_i(long_code_fifo_rd_en[54]),
	.fifo_55_rd_en_i(long_code_fifo_rd_en[55]),
	.fifo_56_rd_en_i(long_code_fifo_rd_en[56]),
	.fifo_57_rd_en_i(long_code_fifo_rd_en[57]),
	.fifo_58_rd_en_i(long_code_fifo_rd_en[58]),
	.fifo_59_rd_en_i(long_code_fifo_rd_en[59]),
	.fifo_60_rd_en_i(long_code_fifo_rd_en[60]),
	.fifo_61_rd_en_i(long_code_fifo_rd_en[61]),
	.fifo_62_rd_en_i(long_code_fifo_rd_en[62]),
	.fifo_63_rd_en_i(long_code_fifo_rd_en[63]),
	.fifo_0_dout_o(vec_0_long),
	.fifo_1_dout_o(vec_1_long),
	.fifo_2_dout_o(vec_2_long),
	.fifo_3_dout_o(vec_3_long),
	.fifo_4_dout_o(vec_4_long),
	.fifo_5_dout_o(vec_5_long),
	.fifo_6_dout_o(vec_6_long),
	.fifo_7_dout_o(vec_7_long),
	.fifo_8_dout_o(vec_8_long),
	.fifo_9_dout_o(vec_9_long),
	.fifo_10_dout_o(vec_10_long),
	.fifo_11_dout_o(vec_11_long),
	.fifo_12_dout_o(vec_12_long),
	.fifo_13_dout_o(vec_13_long),
	.fifo_14_dout_o(vec_14_long),
	.fifo_15_dout_o(vec_15_long),
	.fifo_16_dout_o(vec_16_long),
	.fifo_17_dout_o(vec_17_long),
	.fifo_18_dout_o(vec_18_long),
	.fifo_19_dout_o(vec_19_long),
	.fifo_20_dout_o(vec_20_long),
	.fifo_21_dout_o(vec_21_long),
	.fifo_22_dout_o(vec_22_long),
	.fifo_23_dout_o(vec_23_long),
	.fifo_24_dout_o(vec_24_long),
	.fifo_25_dout_o(vec_25_long),
	.fifo_26_dout_o(vec_26_long),
	.fifo_27_dout_o(vec_27_long),
	.fifo_28_dout_o(vec_28_long),
	.fifo_29_dout_o(vec_29_long),
	.fifo_30_dout_o(vec_30_long),
	.fifo_31_dout_o(vec_31_long),
	.fifo_32_dout_o(vec_32_long),
	.fifo_33_dout_o(vec_33_long),
	.fifo_34_dout_o(vec_34_long),
	.fifo_35_dout_o(vec_35_long),
	.fifo_36_dout_o(vec_36_long),
	.fifo_37_dout_o(vec_37_long),
	.fifo_38_dout_o(vec_38_long),
	.fifo_39_dout_o(vec_39_long),
	.fifo_40_dout_o(vec_40_long),
	.fifo_41_dout_o(vec_41_long),
	.fifo_42_dout_o(vec_42_long),
	.fifo_43_dout_o(vec_43_long),
	.fifo_44_dout_o(vec_44_long),
	.fifo_45_dout_o(vec_45_long),
	.fifo_46_dout_o(vec_46_long),
	.fifo_47_dout_o(vec_47_long),
	.fifo_48_dout_o(vec_48_long),
	.fifo_49_dout_o(vec_49_long),
	.fifo_50_dout_o(vec_50_long),
	.fifo_51_dout_o(vec_51_long),
	.fifo_52_dout_o(vec_52_long),
	.fifo_53_dout_o(vec_53_long),
	.fifo_54_dout_o(vec_54_long),
	.fifo_55_dout_o(vec_55_long),
	.fifo_56_dout_o(vec_56_long),
	.fifo_57_dout_o(vec_57_long),
	.fifo_58_dout_o(vec_58_long),
	.fifo_59_dout_o(vec_59_long),
	.fifo_60_dout_o(vec_60_long),
	.fifo_61_dout_o(vec_61_long),
	.fifo_62_dout_o(vec_62_long),
	.fifo_63_dout_o(vec_63_long),
	.fifo_0_full_o(long_code_fifo_0_full),
	.fifo_1_full_o(long_code_fifo_1_full),
	.fifo_2_full_o(long_code_fifo_2_full),
	.fifo_3_full_o(long_code_fifo_3_full),
	.fifo_4_full_o(long_code_fifo_4_full),
	.fifo_5_full_o(long_code_fifo_5_full),
	.fifo_6_full_o(long_code_fifo_6_full),
	.fifo_7_full_o(long_code_fifo_7_full),
	.fifo_8_full_o(long_code_fifo_8_full),
	.fifo_9_full_o(long_code_fifo_9_full),
	.fifo_10_full_o(long_code_fifo_10_full),
	.fifo_11_full_o(long_code_fifo_11_full),
	.fifo_12_full_o(long_code_fifo_12_full),
	.fifo_13_full_o(long_code_fifo_13_full),
	.fifo_14_full_o(long_code_fifo_14_full),
	.fifo_15_full_o(long_code_fifo_15_full),
	.fifo_16_full_o(long_code_fifo_16_full),
	.fifo_17_full_o(long_code_fifo_17_full),
	.fifo_18_full_o(long_code_fifo_18_full),
	.fifo_19_full_o(long_code_fifo_19_full),
	.fifo_20_full_o(long_code_fifo_20_full),
	.fifo_21_full_o(long_code_fifo_21_full),
	.fifo_22_full_o(long_code_fifo_22_full),
	.fifo_23_full_o(long_code_fifo_23_full),
	.fifo_24_full_o(long_code_fifo_24_full),
	.fifo_25_full_o(long_code_fifo_25_full),
	.fifo_26_full_o(long_code_fifo_26_full),
	.fifo_27_full_o(long_code_fifo_27_full),
	.fifo_28_full_o(long_code_fifo_28_full),
	.fifo_29_full_o(long_code_fifo_29_full),
	.fifo_30_full_o(long_code_fifo_30_full),
	.fifo_31_full_o(long_code_fifo_31_full),
	.fifo_32_full_o(long_code_fifo_32_full),
	.fifo_33_full_o(long_code_fifo_33_full),
	.fifo_34_full_o(long_code_fifo_34_full),
	.fifo_35_full_o(long_code_fifo_35_full),
	.fifo_36_full_o(long_code_fifo_36_full),
	.fifo_37_full_o(long_code_fifo_37_full),
	.fifo_38_full_o(long_code_fifo_38_full),
	.fifo_39_full_o(long_code_fifo_39_full),
	.fifo_40_full_o(long_code_fifo_40_full),
	.fifo_41_full_o(long_code_fifo_41_full),
	.fifo_42_full_o(long_code_fifo_42_full),
	.fifo_43_full_o(long_code_fifo_43_full),
	.fifo_44_full_o(long_code_fifo_44_full),
	.fifo_45_full_o(long_code_fifo_45_full),
	.fifo_46_full_o(long_code_fifo_46_full),
	.fifo_47_full_o(long_code_fifo_47_full),
	.fifo_48_full_o(long_code_fifo_48_full),
	.fifo_49_full_o(long_code_fifo_49_full),
	.fifo_50_full_o(long_code_fifo_50_full),
	.fifo_51_full_o(long_code_fifo_51_full),
	.fifo_52_full_o(long_code_fifo_52_full),
	.fifo_53_full_o(long_code_fifo_53_full),
	.fifo_54_full_o(long_code_fifo_54_full),
	.fifo_55_full_o(long_code_fifo_55_full),
	.fifo_56_full_o(long_code_fifo_56_full),
	.fifo_57_full_o(long_code_fifo_57_full),
	.fifo_58_full_o(long_code_fifo_58_full),
	.fifo_59_full_o(long_code_fifo_59_full),
	.fifo_60_full_o(long_code_fifo_60_full),
	.fifo_61_full_o(long_code_fifo_61_full),
	.fifo_62_full_o(long_code_fifo_62_full),
	.fifo_63_full_o(long_code_fifo_63_full),
	.fifo_0_empty_o(long_code_fifo_empty[0]),
	.fifo_1_empty_o(long_code_fifo_empty[1]),
	.fifo_2_empty_o(long_code_fifo_empty[2]),
	.fifo_3_empty_o(long_code_fifo_empty[3]),
	.fifo_4_empty_o(long_code_fifo_empty[4]),
	.fifo_5_empty_o(long_code_fifo_empty[5]),
	.fifo_6_empty_o(long_code_fifo_empty[6]),
	.fifo_7_empty_o(long_code_fifo_empty[7]),
	.fifo_8_empty_o(long_code_fifo_empty[8]),
	.fifo_9_empty_o(long_code_fifo_empty[9]),
	.fifo_10_empty_o(long_code_fifo_empty[10]),
	.fifo_11_empty_o(long_code_fifo_empty[11]),
	.fifo_12_empty_o(long_code_fifo_empty[12]),
	.fifo_13_empty_o(long_code_fifo_empty[13]),
	.fifo_14_empty_o(long_code_fifo_empty[14]),
	.fifo_15_empty_o(long_code_fifo_empty[15]),
	.fifo_16_empty_o(long_code_fifo_empty[16]),
	.fifo_17_empty_o(long_code_fifo_empty[17]),
	.fifo_18_empty_o(long_code_fifo_empty[18]),
	.fifo_19_empty_o(long_code_fifo_empty[19]),
	.fifo_20_empty_o(long_code_fifo_empty[20]),
	.fifo_21_empty_o(long_code_fifo_empty[21]),
	.fifo_22_empty_o(long_code_fifo_empty[22]),
	.fifo_23_empty_o(long_code_fifo_empty[23]),
	.fifo_24_empty_o(long_code_fifo_empty[24]),
	.fifo_25_empty_o(long_code_fifo_empty[25]),
	.fifo_26_empty_o(long_code_fifo_empty[26]),
	.fifo_27_empty_o(long_code_fifo_empty[27]),
	.fifo_28_empty_o(long_code_fifo_empty[28]),
	.fifo_29_empty_o(long_code_fifo_empty[29]),
	.fifo_30_empty_o(long_code_fifo_empty[30]),
	.fifo_31_empty_o(long_code_fifo_empty[31]),
	.fifo_32_empty_o(long_code_fifo_empty[32]),
	.fifo_33_empty_o(long_code_fifo_empty[33]),
	.fifo_34_empty_o(long_code_fifo_empty[34]),
	.fifo_35_empty_o(long_code_fifo_empty[35]),
	.fifo_36_empty_o(long_code_fifo_empty[36]),
	.fifo_37_empty_o(long_code_fifo_empty[37]),
	.fifo_38_empty_o(long_code_fifo_empty[38]),
	.fifo_39_empty_o(long_code_fifo_empty[39]),
	.fifo_40_empty_o(long_code_fifo_empty[40]),
	.fifo_41_empty_o(long_code_fifo_empty[41]),
	.fifo_42_empty_o(long_code_fifo_empty[42]),
	.fifo_43_empty_o(long_code_fifo_empty[43]),
	.fifo_44_empty_o(long_code_fifo_empty[44]),
	.fifo_45_empty_o(long_code_fifo_empty[45]),
	.fifo_46_empty_o(long_code_fifo_empty[46]),
	.fifo_47_empty_o(long_code_fifo_empty[47]),
	.fifo_48_empty_o(long_code_fifo_empty[48]),
	.fifo_49_empty_o(long_code_fifo_empty[49]),
	.fifo_50_empty_o(long_code_fifo_empty[50]),
	.fifo_51_empty_o(long_code_fifo_empty[51]),
	.fifo_52_empty_o(long_code_fifo_empty[52]),
	.fifo_53_empty_o(long_code_fifo_empty[53]),
	.fifo_54_empty_o(long_code_fifo_empty[54]),
	.fifo_55_empty_o(long_code_fifo_empty[55]),
	.fifo_56_empty_o(long_code_fifo_empty[56]),
	.fifo_57_empty_o(long_code_fifo_empty[57]),
	.fifo_58_empty_o(long_code_fifo_empty[58]),
	.fifo_59_empty_o(long_code_fifo_empty[59]),
	.fifo_60_empty_o(long_code_fifo_empty[60]),
	.fifo_61_empty_o(long_code_fifo_empty[61]),
	.fifo_62_empty_o(long_code_fifo_empty[62]),
	.fifo_63_empty_o(long_code_fifo_empty[63])
    );	
	
Exact_Approx_Dist_Calt_Unit inst_exact_approx_dist_calt_unit (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.mode_i(exact_approx_dcu_mode),
	.cluster_ID_i({buffered_id_index,buffered_cluster_id}),
	.vec_base_ID_clr_i(vec_base_ID_clr),
	.vec_base_ID_ce_i(vec_base_ID_ce),	
    .quant_query_0_i(quant_query_0),	
	.short_vld_i(short_code_vld),
	.short_sof_i(short_code_sof),
	.short_eof_i(short_code_eof),	
    .vec_0_short_i(vec_0_short),
    .vec_1_short_i(vec_1_short),
    .vec_2_short_i(vec_2_short),
    .vec_3_short_i(vec_3_short),    
	.vec_4_short_i(vec_4_short),
    .vec_5_short_i(vec_5_short),
    .vec_6_short_i(vec_6_short),
    .vec_7_short_i(vec_7_short),
    .vec_8_short_i(vec_8_short),
    .vec_9_short_i(vec_9_short),	
    .vec_10_short_i(vec_10_short),
    .vec_11_short_i(vec_11_short),
    .vec_12_short_i(vec_12_short),
    .vec_13_short_i(vec_13_short),    
	.vec_14_short_i(vec_14_short),
    .vec_15_short_i(vec_15_short),
    .vec_16_short_i(vec_16_short),
    .vec_17_short_i(vec_17_short),
    .vec_18_short_i(vec_18_short),
    .vec_19_short_i(vec_19_short),	
    .vec_20_short_i(vec_20_short),
    .vec_21_short_i(vec_21_short),
    .vec_22_short_i(vec_22_short),
    .vec_23_short_i(vec_23_short),    
	.vec_24_short_i(vec_24_short),
    .vec_25_short_i(vec_25_short),
    .vec_26_short_i(vec_26_short),
    .vec_27_short_i(vec_27_short),
    .vec_28_short_i(vec_28_short),
    .vec_29_short_i(vec_29_short),	
    .vec_30_short_i(vec_30_short),
    .vec_31_short_i(vec_31_short),
    .vec_32_short_i(vec_32_short),
    .vec_33_short_i(vec_33_short),    
	.vec_34_short_i(vec_34_short),
    .vec_35_short_i(vec_35_short),
    .vec_36_short_i(vec_36_short),
    .vec_37_short_i(vec_37_short),
    .vec_38_short_i(vec_38_short),
    .vec_39_short_i(vec_39_short),	
    .vec_40_short_i(vec_40_short),
    .vec_41_short_i(vec_41_short),
    .vec_42_short_i(vec_42_short),
    .vec_43_short_i(vec_43_short),    
	.vec_44_short_i(vec_44_short),
    .vec_45_short_i(vec_45_short),
    .vec_46_short_i(vec_46_short),
    .vec_47_short_i(vec_47_short),
    .vec_48_short_i(vec_48_short),
    .vec_49_short_i(vec_49_short),	
    .vec_50_short_i(vec_50_short),
    .vec_51_short_i(vec_51_short),
    .vec_52_short_i(vec_52_short),
    .vec_53_short_i(vec_53_short),    
	.vec_54_short_i(vec_54_short),
    .vec_55_short_i(vec_55_short),
    .vec_56_short_i(vec_56_short),
    .vec_57_short_i(vec_57_short),
    .vec_58_short_i(vec_58_short),
    .vec_59_short_i(vec_59_short),	
    .vec_60_short_i(vec_60_short),
    .vec_61_short_i(vec_61_short),
    .vec_62_short_i(vec_62_short),
    .vec_63_short_i(vec_63_short), 
	.quant_query_1_i(quant_query_1),		
	.long_vld_i(long_code_vld),
	.long_sof_i(long_code_sof),
	.long_eof_i(long_code_eof),	
    .vec_0_long_i(vec_0_long),
    .vec_1_long_i(vec_1_long),
    .vec_2_long_i(vec_2_long),
    .vec_3_long_i(vec_3_long),    
	.vec_4_long_i(vec_4_long),
    .vec_5_long_i(vec_5_long),
    .vec_6_long_i(vec_6_long),
    .vec_7_long_i(vec_7_long),
    .vec_8_long_i(vec_8_long),
    .vec_9_long_i(vec_9_long),	
    .vec_10_long_i(vec_10_long),
    .vec_11_long_i(vec_11_long),
    .vec_12_long_i(vec_12_long),
    .vec_13_long_i(vec_13_long),    
	.vec_14_long_i(vec_14_long),
    .vec_15_long_i(vec_15_long),
    .vec_16_long_i(vec_16_long),
    .vec_17_long_i(vec_17_long),
    .vec_18_long_i(vec_18_long),
    .vec_19_long_i(vec_19_long),	
    .vec_20_long_i(vec_20_long),
    .vec_21_long_i(vec_21_long),
    .vec_22_long_i(vec_22_long),
    .vec_23_long_i(vec_23_long),    
	.vec_24_long_i(vec_24_long),
    .vec_25_long_i(vec_25_long),
    .vec_26_long_i(vec_26_long),
    .vec_27_long_i(vec_27_long),
    .vec_28_long_i(vec_28_long),
    .vec_29_long_i(vec_29_long),	
    .vec_30_long_i(vec_30_long),
    .vec_31_long_i(vec_31_long),
    .vec_32_long_i(vec_32_long),
    .vec_33_long_i(vec_33_long),    
	.vec_34_long_i(vec_34_long),
    .vec_35_long_i(vec_35_long),
    .vec_36_long_i(vec_36_long),
    .vec_37_long_i(vec_37_long),
    .vec_38_long_i(vec_38_long),
    .vec_39_long_i(vec_39_long),	
    .vec_40_long_i(vec_40_long),
    .vec_41_long_i(vec_41_long),
    .vec_42_long_i(vec_42_long),
    .vec_43_long_i(vec_43_long),    
	.vec_44_long_i(vec_44_long),
    .vec_45_long_i(vec_45_long),
    .vec_46_long_i(vec_46_long),
    .vec_47_long_i(vec_47_long),
    .vec_48_long_i(vec_48_long),
    .vec_49_long_i(vec_49_long),	
    .vec_50_long_i(vec_50_long),
    .vec_51_long_i(vec_51_long),
    .vec_52_long_i(vec_52_long),
    .vec_53_long_i(vec_53_long),    
	.vec_54_long_i(vec_54_long),
    .vec_55_long_i(vec_55_long),
    .vec_56_long_i(vec_56_long),
    .vec_57_long_i(vec_57_long),
    .vec_58_long_i(vec_58_long),
    .vec_59_long_i(vec_59_long),	
    .vec_60_long_i(vec_60_long),
    .vec_61_long_i(vec_61_long),
    .vec_62_long_i(vec_62_long),
    .vec_63_long_i(vec_63_long), 
    .factor_vld_i(factor_vld),	
    .vec_0_factor_i(vec_0_factor),
    .vec_1_factor_i(vec_1_factor),
    .vec_2_factor_i(vec_2_factor),
    .vec_3_factor_i(vec_3_factor),
    .vec_4_factor_i(vec_4_factor),
    .vec_5_factor_i(vec_5_factor),
    .vec_6_factor_i(vec_6_factor),
    .vec_7_factor_i(vec_7_factor),
    .vec_8_factor_i(vec_8_factor),
    .vec_9_factor_i(vec_9_factor),
    .vec_10_factor_i(vec_10_factor),
    .vec_11_factor_i(vec_11_factor),
    .vec_12_factor_i(vec_12_factor),
    .vec_13_factor_i(vec_13_factor),
    .vec_14_factor_i(vec_14_factor),
    .vec_15_factor_i(vec_15_factor),
    .vec_16_factor_i(vec_16_factor),
    .vec_17_factor_i(vec_17_factor),
    .vec_18_factor_i(vec_18_factor),
    .vec_19_factor_i(vec_19_factor),
    .vec_20_factor_i(vec_20_factor),
    .vec_21_factor_i(vec_21_factor),
    .vec_22_factor_i(vec_22_factor),
    .vec_23_factor_i(vec_23_factor),
    .vec_24_factor_i(vec_24_factor),
    .vec_25_factor_i(vec_25_factor),
    .vec_26_factor_i(vec_26_factor),
    .vec_27_factor_i(vec_27_factor),
    .vec_28_factor_i(vec_28_factor),
    .vec_29_factor_i(vec_29_factor),
    .vec_30_factor_i(vec_30_factor),
    .vec_31_factor_i(vec_31_factor),
    .vec_32_factor_i(vec_32_factor),
    .vec_33_factor_i(vec_33_factor),
    .vec_34_factor_i(vec_34_factor),
    .vec_35_factor_i(vec_35_factor),
    .vec_36_factor_i(vec_36_factor),
    .vec_37_factor_i(vec_37_factor),
    .vec_38_factor_i(vec_38_factor),
    .vec_39_factor_i(vec_39_factor),
    .vec_40_factor_i(vec_40_factor),
    .vec_41_factor_i(vec_41_factor),
    .vec_42_factor_i(vec_42_factor),
    .vec_43_factor_i(vec_43_factor),
    .vec_44_factor_i(vec_44_factor),
    .vec_45_factor_i(vec_45_factor),
    .vec_46_factor_i(vec_46_factor),
    .vec_47_factor_i(vec_47_factor),
    .vec_48_factor_i(vec_48_factor),
    .vec_49_factor_i(vec_49_factor),
    .vec_50_factor_i(vec_50_factor),
    .vec_51_factor_i(vec_51_factor),
    .vec_52_factor_i(vec_52_factor),
    .vec_53_factor_i(vec_53_factor),
    .vec_54_factor_i(vec_54_factor),
    .vec_55_factor_i(vec_55_factor),
    .vec_56_factor_i(vec_56_factor),
    .vec_57_factor_i(vec_57_factor),
    .vec_58_factor_i(vec_58_factor),
    .vec_59_factor_i(vec_59_factor),
    .vec_60_factor_i(vec_60_factor),
    .vec_61_factor_i(vec_61_factor),
    .vec_62_factor_i(vec_62_factor),
    .vec_63_factor_i(vec_63_factor),
	.pre_cmptd_coef_0_i(buffered_coef_0),
	.pre_cmptd_coef_1_i(buffered_coef_1),
	.pre_cmptd_coef_2_i(buffered_coef_2),
	.pre_cmptd_coef_3_i(buffered_coef_3),
	.pre_cmptd_coef_4_i(buffered_coef_4),
    .filtered_vec_ID_vld_i(filtered_vec_ID_vld),
    .filtered_vec_0_ID_i(filtered_vec_0_ID), 
    .filtered_vec_1_ID_i(filtered_vec_1_ID), 
    .filtered_vec_2_ID_i(filtered_vec_2_ID), 
    .filtered_vec_3_ID_i(filtered_vec_3_ID), 
    .filtered_vec_4_ID_i(filtered_vec_4_ID), 
    .filtered_vec_5_ID_i(filtered_vec_5_ID), 
    .filtered_vec_6_ID_i(filtered_vec_6_ID), 
    .filtered_vec_7_ID_i(filtered_vec_7_ID), 
    .filtered_vec_8_ID_i(filtered_vec_8_ID), 
    .filtered_vec_9_ID_i(filtered_vec_9_ID), 
    .filtered_vec_10_ID_i(filtered_vec_10_ID), 
    .filtered_vec_11_ID_i(filtered_vec_11_ID), 
    .filtered_vec_12_ID_i(filtered_vec_12_ID), 
    .filtered_vec_13_ID_i(filtered_vec_13_ID), 
    .filtered_vec_14_ID_i(filtered_vec_14_ID), 
    .filtered_vec_15_ID_i(filtered_vec_15_ID), 
    .filtered_vec_16_ID_i(filtered_vec_16_ID), 
    .filtered_vec_17_ID_i(filtered_vec_17_ID), 
    .filtered_vec_18_ID_i(filtered_vec_18_ID), 
    .filtered_vec_19_ID_i(filtered_vec_19_ID), 
    .filtered_vec_20_ID_i(filtered_vec_20_ID), 
    .filtered_vec_21_ID_i(filtered_vec_21_ID), 
    .filtered_vec_22_ID_i(filtered_vec_22_ID), 
    .filtered_vec_23_ID_i(filtered_vec_23_ID), 
    .filtered_vec_24_ID_i(filtered_vec_24_ID), 
    .filtered_vec_25_ID_i(filtered_vec_25_ID), 
    .filtered_vec_26_ID_i(filtered_vec_26_ID), 
    .filtered_vec_27_ID_i(filtered_vec_27_ID), 
    .filtered_vec_28_ID_i(filtered_vec_28_ID), 
    .filtered_vec_29_ID_i(filtered_vec_29_ID), 
    .filtered_vec_30_ID_i(filtered_vec_30_ID), 
    .filtered_vec_31_ID_i(filtered_vec_31_ID), 
    .filtered_vec_32_ID_i(filtered_vec_32_ID), 
    .filtered_vec_33_ID_i(filtered_vec_33_ID), 
    .filtered_vec_34_ID_i(filtered_vec_34_ID), 
    .filtered_vec_35_ID_i(filtered_vec_35_ID), 
    .filtered_vec_36_ID_i(filtered_vec_36_ID), 
    .filtered_vec_37_ID_i(filtered_vec_37_ID), 
    .filtered_vec_38_ID_i(filtered_vec_38_ID), 
    .filtered_vec_39_ID_i(filtered_vec_39_ID), 
    .filtered_vec_40_ID_i(filtered_vec_40_ID), 
    .filtered_vec_41_ID_i(filtered_vec_41_ID), 
    .filtered_vec_42_ID_i(filtered_vec_42_ID), 
    .filtered_vec_43_ID_i(filtered_vec_43_ID), 
    .filtered_vec_44_ID_i(filtered_vec_44_ID), 
    .filtered_vec_45_ID_i(filtered_vec_45_ID), 
    .filtered_vec_46_ID_i(filtered_vec_46_ID), 
    .filtered_vec_47_ID_i(filtered_vec_47_ID), 
    .filtered_vec_48_ID_i(filtered_vec_48_ID), 
    .filtered_vec_49_ID_i(filtered_vec_49_ID), 
    .filtered_vec_50_ID_i(filtered_vec_50_ID), 
    .filtered_vec_51_ID_i(filtered_vec_51_ID), 
    .filtered_vec_52_ID_i(filtered_vec_52_ID), 
    .filtered_vec_53_ID_i(filtered_vec_53_ID), 
    .filtered_vec_54_ID_i(filtered_vec_54_ID), 
    .filtered_vec_55_ID_i(filtered_vec_55_ID), 
    .filtered_vec_56_ID_i(filtered_vec_56_ID), 
    .filtered_vec_57_ID_i(filtered_vec_57_ID), 
    .filtered_vec_58_ID_i(filtered_vec_58_ID), 
    .filtered_vec_59_ID_i(filtered_vec_59_ID), 
    .filtered_vec_60_ID_i(filtered_vec_60_ID), 
    .filtered_vec_61_ID_i(filtered_vec_61_ID), 
    .filtered_vec_62_ID_i(filtered_vec_62_ID), 
    .filtered_vec_63_ID_i(filtered_vec_63_ID),
    .filtered_vec_factor_vld_i(filtered_vec_factor_vld), 
    .filtered_vec_0_factor_i(filtered_vec_0_factor), 
    .filtered_vec_1_factor_i(filtered_vec_1_factor), 
    .filtered_vec_2_factor_i(filtered_vec_2_factor), 
    .filtered_vec_3_factor_i(filtered_vec_3_factor), 
    .filtered_vec_4_factor_i(filtered_vec_4_factor), 
    .filtered_vec_5_factor_i(filtered_vec_5_factor), 
    .filtered_vec_6_factor_i(filtered_vec_6_factor), 
    .filtered_vec_7_factor_i(filtered_vec_7_factor), 
    .filtered_vec_8_factor_i(filtered_vec_8_factor), 
    .filtered_vec_9_factor_i(filtered_vec_9_factor), 
    .filtered_vec_10_factor_i(filtered_vec_10_factor), 
    .filtered_vec_11_factor_i(filtered_vec_11_factor), 
    .filtered_vec_12_factor_i(filtered_vec_12_factor), 
    .filtered_vec_13_factor_i(filtered_vec_13_factor), 
    .filtered_vec_14_factor_i(filtered_vec_14_factor), 
    .filtered_vec_15_factor_i(filtered_vec_15_factor), 
    .filtered_vec_16_factor_i(filtered_vec_16_factor), 
    .filtered_vec_17_factor_i(filtered_vec_17_factor), 
    .filtered_vec_18_factor_i(filtered_vec_18_factor), 
    .filtered_vec_19_factor_i(filtered_vec_19_factor), 
    .filtered_vec_20_factor_i(filtered_vec_20_factor), 
    .filtered_vec_21_factor_i(filtered_vec_21_factor), 
    .filtered_vec_22_factor_i(filtered_vec_22_factor), 
    .filtered_vec_23_factor_i(filtered_vec_23_factor), 
    .filtered_vec_24_factor_i(filtered_vec_24_factor), 
    .filtered_vec_25_factor_i(filtered_vec_25_factor), 
    .filtered_vec_26_factor_i(filtered_vec_26_factor), 
    .filtered_vec_27_factor_i(filtered_vec_27_factor), 
    .filtered_vec_28_factor_i(filtered_vec_28_factor), 
    .filtered_vec_29_factor_i(filtered_vec_29_factor), 
    .filtered_vec_30_factor_i(filtered_vec_30_factor), 
    .filtered_vec_31_factor_i(filtered_vec_31_factor), 
    .filtered_vec_32_factor_i(filtered_vec_32_factor), 
    .filtered_vec_33_factor_i(filtered_vec_33_factor), 
    .filtered_vec_34_factor_i(filtered_vec_34_factor), 
    .filtered_vec_35_factor_i(filtered_vec_35_factor), 
    .filtered_vec_36_factor_i(filtered_vec_36_factor), 
    .filtered_vec_37_factor_i(filtered_vec_37_factor), 
    .filtered_vec_38_factor_i(filtered_vec_38_factor), 
    .filtered_vec_39_factor_i(filtered_vec_39_factor), 
    .filtered_vec_40_factor_i(filtered_vec_40_factor), 
    .filtered_vec_41_factor_i(filtered_vec_41_factor), 
    .filtered_vec_42_factor_i(filtered_vec_42_factor), 
    .filtered_vec_43_factor_i(filtered_vec_43_factor), 
    .filtered_vec_44_factor_i(filtered_vec_44_factor), 
    .filtered_vec_45_factor_i(filtered_vec_45_factor), 
    .filtered_vec_46_factor_i(filtered_vec_46_factor), 
    .filtered_vec_47_factor_i(filtered_vec_47_factor), 
    .filtered_vec_48_factor_i(filtered_vec_48_factor), 
    .filtered_vec_49_factor_i(filtered_vec_49_factor), 
    .filtered_vec_50_factor_i(filtered_vec_50_factor), 
    .filtered_vec_51_factor_i(filtered_vec_51_factor), 
    .filtered_vec_52_factor_i(filtered_vec_52_factor), 
    .filtered_vec_53_factor_i(filtered_vec_53_factor), 
    .filtered_vec_54_factor_i(filtered_vec_54_factor), 
    .filtered_vec_55_factor_i(filtered_vec_55_factor), 
    .filtered_vec_56_factor_i(filtered_vec_56_factor), 
    .filtered_vec_57_factor_i(filtered_vec_57_factor), 
    .filtered_vec_58_factor_i(filtered_vec_58_factor), 
    .filtered_vec_59_factor_i(filtered_vec_59_factor), 
    .filtered_vec_60_factor_i(filtered_vec_60_factor), 
    .filtered_vec_61_factor_i(filtered_vec_61_factor), 
    .filtered_vec_62_factor_i(filtered_vec_62_factor), 
    .filtered_vec_63_factor_i(filtered_vec_63_factor),	
	.filtered_short_code_dot_prod_vld_i(filtered_short_code_dot_prod_vld),
    .filtered_short_code_dot_prod_0_i(filtered_short_code_dot_prod_0), 
    .filtered_short_code_dot_prod_1_i(filtered_short_code_dot_prod_1), 
    .filtered_short_code_dot_prod_2_i(filtered_short_code_dot_prod_2), 
    .filtered_short_code_dot_prod_3_i(filtered_short_code_dot_prod_3), 
    .filtered_short_code_dot_prod_4_i(filtered_short_code_dot_prod_4), 
    .filtered_short_code_dot_prod_5_i(filtered_short_code_dot_prod_5), 
    .filtered_short_code_dot_prod_6_i(filtered_short_code_dot_prod_6), 
    .filtered_short_code_dot_prod_7_i(filtered_short_code_dot_prod_7), 
    .filtered_short_code_dot_prod_8_i(filtered_short_code_dot_prod_8), 
    .filtered_short_code_dot_prod_9_i(filtered_short_code_dot_prod_9), 
    .filtered_short_code_dot_prod_10_i(filtered_short_code_dot_prod_10), 
    .filtered_short_code_dot_prod_11_i(filtered_short_code_dot_prod_11), 
    .filtered_short_code_dot_prod_12_i(filtered_short_code_dot_prod_12), 
    .filtered_short_code_dot_prod_13_i(filtered_short_code_dot_prod_13), 
    .filtered_short_code_dot_prod_14_i(filtered_short_code_dot_prod_14), 
    .filtered_short_code_dot_prod_15_i(filtered_short_code_dot_prod_15), 
    .filtered_short_code_dot_prod_16_i(filtered_short_code_dot_prod_16), 
    .filtered_short_code_dot_prod_17_i(filtered_short_code_dot_prod_17), 
    .filtered_short_code_dot_prod_18_i(filtered_short_code_dot_prod_18), 
    .filtered_short_code_dot_prod_19_i(filtered_short_code_dot_prod_19), 
    .filtered_short_code_dot_prod_20_i(filtered_short_code_dot_prod_20), 
    .filtered_short_code_dot_prod_21_i(filtered_short_code_dot_prod_21), 
    .filtered_short_code_dot_prod_22_i(filtered_short_code_dot_prod_22), 
    .filtered_short_code_dot_prod_23_i(filtered_short_code_dot_prod_23), 
    .filtered_short_code_dot_prod_24_i(filtered_short_code_dot_prod_24), 
    .filtered_short_code_dot_prod_25_i(filtered_short_code_dot_prod_25), 
    .filtered_short_code_dot_prod_26_i(filtered_short_code_dot_prod_26), 
    .filtered_short_code_dot_prod_27_i(filtered_short_code_dot_prod_27), 
    .filtered_short_code_dot_prod_28_i(filtered_short_code_dot_prod_28), 
    .filtered_short_code_dot_prod_29_i(filtered_short_code_dot_prod_29), 
    .filtered_short_code_dot_prod_30_i(filtered_short_code_dot_prod_30), 
    .filtered_short_code_dot_prod_31_i(filtered_short_code_dot_prod_31), 
    .filtered_short_code_dot_prod_32_i(filtered_short_code_dot_prod_32), 
    .filtered_short_code_dot_prod_33_i(filtered_short_code_dot_prod_33), 
    .filtered_short_code_dot_prod_34_i(filtered_short_code_dot_prod_34), 
    .filtered_short_code_dot_prod_35_i(filtered_short_code_dot_prod_35), 
    .filtered_short_code_dot_prod_36_i(filtered_short_code_dot_prod_36), 
    .filtered_short_code_dot_prod_37_i(filtered_short_code_dot_prod_37), 
    .filtered_short_code_dot_prod_38_i(filtered_short_code_dot_prod_38), 
    .filtered_short_code_dot_prod_39_i(filtered_short_code_dot_prod_39), 
    .filtered_short_code_dot_prod_40_i(filtered_short_code_dot_prod_40), 
    .filtered_short_code_dot_prod_41_i(filtered_short_code_dot_prod_41), 
    .filtered_short_code_dot_prod_42_i(filtered_short_code_dot_prod_42), 
    .filtered_short_code_dot_prod_43_i(filtered_short_code_dot_prod_43), 
    .filtered_short_code_dot_prod_44_i(filtered_short_code_dot_prod_44), 
    .filtered_short_code_dot_prod_45_i(filtered_short_code_dot_prod_45), 
    .filtered_short_code_dot_prod_46_i(filtered_short_code_dot_prod_46), 
    .filtered_short_code_dot_prod_47_i(filtered_short_code_dot_prod_47), 
    .filtered_short_code_dot_prod_48_i(filtered_short_code_dot_prod_48), 
    .filtered_short_code_dot_prod_49_i(filtered_short_code_dot_prod_49), 
    .filtered_short_code_dot_prod_50_i(filtered_short_code_dot_prod_50), 
    .filtered_short_code_dot_prod_51_i(filtered_short_code_dot_prod_51), 
    .filtered_short_code_dot_prod_52_i(filtered_short_code_dot_prod_52), 
    .filtered_short_code_dot_prod_53_i(filtered_short_code_dot_prod_53), 
    .filtered_short_code_dot_prod_54_i(filtered_short_code_dot_prod_54), 
    .filtered_short_code_dot_prod_55_i(filtered_short_code_dot_prod_55), 
    .filtered_short_code_dot_prod_56_i(filtered_short_code_dot_prod_56), 
    .filtered_short_code_dot_prod_57_i(filtered_short_code_dot_prod_57), 
    .filtered_short_code_dot_prod_58_i(filtered_short_code_dot_prod_58), 
    .filtered_short_code_dot_prod_59_i(filtered_short_code_dot_prod_59), 
    .filtered_short_code_dot_prod_60_i(filtered_short_code_dot_prod_60), 
    .filtered_short_code_dot_prod_61_i(filtered_short_code_dot_prod_61), 
    .filtered_short_code_dot_prod_62_i(filtered_short_code_dot_prod_62), 
    .filtered_short_code_dot_prod_63_i(filtered_short_code_dot_prod_63),
    .filtered_pre_cmptd_coef_vld_i(filtered_pre_cmptd_coef_vld), 
    .filtered_pre_cmptd_coef_0_i(filtered_pre_cmptd_coef_0), 
    .filtered_pre_cmptd_coef_1_i(filtered_pre_cmptd_coef_1), 
    .filtered_pre_cmptd_coef_2_i(filtered_pre_cmptd_coef_2), 
    .filtered_pre_cmptd_coef_3_i(filtered_pre_cmptd_coef_3), 
    .filtered_pre_cmptd_coef_4_i(filtered_pre_cmptd_coef_4), 
    .filtered_pre_cmptd_coef_5_i(filtered_pre_cmptd_coef_5), 
    .filtered_pre_cmptd_coef_6_i(filtered_pre_cmptd_coef_6), 
    .filtered_pre_cmptd_coef_7_i(filtered_pre_cmptd_coef_7), 
    .filtered_pre_cmptd_coef_8_i(filtered_pre_cmptd_coef_8), 
    .filtered_pre_cmptd_coef_9_i(filtered_pre_cmptd_coef_9), 
    .filtered_pre_cmptd_coef_10_i(filtered_pre_cmptd_coef_10), 
    .filtered_pre_cmptd_coef_11_i(filtered_pre_cmptd_coef_11), 
    .filtered_pre_cmptd_coef_12_i(filtered_pre_cmptd_coef_12), 
    .filtered_pre_cmptd_coef_13_i(filtered_pre_cmptd_coef_13), 
    .filtered_pre_cmptd_coef_14_i(filtered_pre_cmptd_coef_14), 
    .filtered_pre_cmptd_coef_15_i(filtered_pre_cmptd_coef_15), 
    .filtered_pre_cmptd_coef_16_i(filtered_pre_cmptd_coef_16), 
    .filtered_pre_cmptd_coef_17_i(filtered_pre_cmptd_coef_17), 
    .filtered_pre_cmptd_coef_18_i(filtered_pre_cmptd_coef_18), 
    .filtered_pre_cmptd_coef_19_i(filtered_pre_cmptd_coef_19), 
    .filtered_pre_cmptd_coef_20_i(filtered_pre_cmptd_coef_20), 
    .filtered_pre_cmptd_coef_21_i(filtered_pre_cmptd_coef_21), 
    .filtered_pre_cmptd_coef_22_i(filtered_pre_cmptd_coef_22), 
    .filtered_pre_cmptd_coef_23_i(filtered_pre_cmptd_coef_23), 
    .filtered_pre_cmptd_coef_24_i(filtered_pre_cmptd_coef_24), 
    .filtered_pre_cmptd_coef_25_i(filtered_pre_cmptd_coef_25), 
    .filtered_pre_cmptd_coef_26_i(filtered_pre_cmptd_coef_26), 
    .filtered_pre_cmptd_coef_27_i(filtered_pre_cmptd_coef_27), 
    .filtered_pre_cmptd_coef_28_i(filtered_pre_cmptd_coef_28), 
    .filtered_pre_cmptd_coef_29_i(filtered_pre_cmptd_coef_29), 
    .filtered_pre_cmptd_coef_30_i(filtered_pre_cmptd_coef_30), 
    .filtered_pre_cmptd_coef_31_i(filtered_pre_cmptd_coef_31), 
    .filtered_pre_cmptd_coef_32_i(filtered_pre_cmptd_coef_32), 
    .filtered_pre_cmptd_coef_33_i(filtered_pre_cmptd_coef_33), 
    .filtered_pre_cmptd_coef_34_i(filtered_pre_cmptd_coef_34), 
    .filtered_pre_cmptd_coef_35_i(filtered_pre_cmptd_coef_35), 
    .filtered_pre_cmptd_coef_36_i(filtered_pre_cmptd_coef_36), 
    .filtered_pre_cmptd_coef_37_i(filtered_pre_cmptd_coef_37), 
    .filtered_pre_cmptd_coef_38_i(filtered_pre_cmptd_coef_38), 
    .filtered_pre_cmptd_coef_39_i(filtered_pre_cmptd_coef_39), 
    .filtered_pre_cmptd_coef_40_i(filtered_pre_cmptd_coef_40), 
    .filtered_pre_cmptd_coef_41_i(filtered_pre_cmptd_coef_41), 
    .filtered_pre_cmptd_coef_42_i(filtered_pre_cmptd_coef_42), 
    .filtered_pre_cmptd_coef_43_i(filtered_pre_cmptd_coef_43), 
    .filtered_pre_cmptd_coef_44_i(filtered_pre_cmptd_coef_44), 
    .filtered_pre_cmptd_coef_45_i(filtered_pre_cmptd_coef_45), 
    .filtered_pre_cmptd_coef_46_i(filtered_pre_cmptd_coef_46), 
    .filtered_pre_cmptd_coef_47_i(filtered_pre_cmptd_coef_47), 
    .filtered_pre_cmptd_coef_48_i(filtered_pre_cmptd_coef_48), 
    .filtered_pre_cmptd_coef_49_i(filtered_pre_cmptd_coef_49), 
    .filtered_pre_cmptd_coef_50_i(filtered_pre_cmptd_coef_50), 
    .filtered_pre_cmptd_coef_51_i(filtered_pre_cmptd_coef_51), 
    .filtered_pre_cmptd_coef_52_i(filtered_pre_cmptd_coef_52), 
    .filtered_pre_cmptd_coef_53_i(filtered_pre_cmptd_coef_53), 
    .filtered_pre_cmptd_coef_54_i(filtered_pre_cmptd_coef_54), 
    .filtered_pre_cmptd_coef_55_i(filtered_pre_cmptd_coef_55), 
    .filtered_pre_cmptd_coef_56_i(filtered_pre_cmptd_coef_56), 
    .filtered_pre_cmptd_coef_57_i(filtered_pre_cmptd_coef_57), 
    .filtered_pre_cmptd_coef_58_i(filtered_pre_cmptd_coef_58), 
    .filtered_pre_cmptd_coef_59_i(filtered_pre_cmptd_coef_59), 
    .filtered_pre_cmptd_coef_60_i(filtered_pre_cmptd_coef_60), 
    .filtered_pre_cmptd_coef_61_i(filtered_pre_cmptd_coef_61), 
    .filtered_pre_cmptd_coef_62_i(filtered_pre_cmptd_coef_62), 
    .filtered_pre_cmptd_coef_63_i(filtered_pre_cmptd_coef_63),
	.filtered_data_rd_end_o(filtered_data_rd_end),
    .approx_dist_rd_en_i(approx_dist_rd_en), 	
    .saved_vec_0_ID_o(saved_vec_0_ID), 
    .saved_vec_1_ID_o(saved_vec_1_ID), 
    .saved_vec_2_ID_o(saved_vec_2_ID), 
    .saved_vec_3_ID_o(saved_vec_3_ID), 
    .saved_vec_4_ID_o(saved_vec_4_ID), 
    .saved_vec_5_ID_o(saved_vec_5_ID), 
    .saved_vec_6_ID_o(saved_vec_6_ID), 
    .saved_vec_7_ID_o(saved_vec_7_ID), 
    .saved_vec_8_ID_o(saved_vec_8_ID), 
    .saved_vec_9_ID_o(saved_vec_9_ID), 
    .saved_vec_10_ID_o(saved_vec_10_ID), 
    .saved_vec_11_ID_o(saved_vec_11_ID), 
    .saved_vec_12_ID_o(saved_vec_12_ID), 
    .saved_vec_13_ID_o(saved_vec_13_ID), 
    .saved_vec_14_ID_o(saved_vec_14_ID), 
    .saved_vec_15_ID_o(saved_vec_15_ID), 
    .saved_vec_16_ID_o(saved_vec_16_ID), 
    .saved_vec_17_ID_o(saved_vec_17_ID), 
    .saved_vec_18_ID_o(saved_vec_18_ID), 
    .saved_vec_19_ID_o(saved_vec_19_ID), 
    .saved_vec_20_ID_o(saved_vec_20_ID), 
    .saved_vec_21_ID_o(saved_vec_21_ID), 
    .saved_vec_22_ID_o(saved_vec_22_ID), 
    .saved_vec_23_ID_o(saved_vec_23_ID), 
    .saved_vec_24_ID_o(saved_vec_24_ID), 
    .saved_vec_25_ID_o(saved_vec_25_ID), 
    .saved_vec_26_ID_o(saved_vec_26_ID), 
    .saved_vec_27_ID_o(saved_vec_27_ID), 
    .saved_vec_28_ID_o(saved_vec_28_ID), 
    .saved_vec_29_ID_o(saved_vec_29_ID), 
    .saved_vec_30_ID_o(saved_vec_30_ID), 
    .saved_vec_31_ID_o(saved_vec_31_ID), 
    .saved_vec_32_ID_o(saved_vec_32_ID), 
    .saved_vec_33_ID_o(saved_vec_33_ID), 
    .saved_vec_34_ID_o(saved_vec_34_ID), 
    .saved_vec_35_ID_o(saved_vec_35_ID), 
    .saved_vec_36_ID_o(saved_vec_36_ID), 
    .saved_vec_37_ID_o(saved_vec_37_ID), 
    .saved_vec_38_ID_o(saved_vec_38_ID), 
    .saved_vec_39_ID_o(saved_vec_39_ID), 
    .saved_vec_40_ID_o(saved_vec_40_ID), 
    .saved_vec_41_ID_o(saved_vec_41_ID), 
    .saved_vec_42_ID_o(saved_vec_42_ID), 
    .saved_vec_43_ID_o(saved_vec_43_ID), 
    .saved_vec_44_ID_o(saved_vec_44_ID), 
    .saved_vec_45_ID_o(saved_vec_45_ID), 
    .saved_vec_46_ID_o(saved_vec_46_ID), 
    .saved_vec_47_ID_o(saved_vec_47_ID), 
    .saved_vec_48_ID_o(saved_vec_48_ID), 
    .saved_vec_49_ID_o(saved_vec_49_ID), 
    .saved_vec_50_ID_o(saved_vec_50_ID), 
    .saved_vec_51_ID_o(saved_vec_51_ID), 
    .saved_vec_52_ID_o(saved_vec_52_ID), 
    .saved_vec_53_ID_o(saved_vec_53_ID), 
    .saved_vec_54_ID_o(saved_vec_54_ID), 
    .saved_vec_55_ID_o(saved_vec_55_ID), 
    .saved_vec_56_ID_o(saved_vec_56_ID), 
    .saved_vec_57_ID_o(saved_vec_57_ID), 
    .saved_vec_58_ID_o(saved_vec_58_ID), 
    .saved_vec_59_ID_o(saved_vec_59_ID), 
    .saved_vec_60_ID_o(saved_vec_60_ID), 
    .saved_vec_61_ID_o(saved_vec_61_ID), 
    .saved_vec_62_ID_o(saved_vec_62_ID), 
    .saved_vec_63_ID_o(saved_vec_63_ID),
    .saved_vec_0_factor_o(saved_vec_0_factor), 
    .saved_vec_1_factor_o(saved_vec_1_factor), 
    .saved_vec_2_factor_o(saved_vec_2_factor), 
    .saved_vec_3_factor_o(saved_vec_3_factor), 
    .saved_vec_4_factor_o(saved_vec_4_factor), 
    .saved_vec_5_factor_o(saved_vec_5_factor), 
    .saved_vec_6_factor_o(saved_vec_6_factor), 
    .saved_vec_7_factor_o(saved_vec_7_factor), 
    .saved_vec_8_factor_o(saved_vec_8_factor), 
    .saved_vec_9_factor_o(saved_vec_9_factor), 
    .saved_vec_10_factor_o(saved_vec_10_factor), 
    .saved_vec_11_factor_o(saved_vec_11_factor), 
    .saved_vec_12_factor_o(saved_vec_12_factor), 
    .saved_vec_13_factor_o(saved_vec_13_factor), 
    .saved_vec_14_factor_o(saved_vec_14_factor), 
    .saved_vec_15_factor_o(saved_vec_15_factor), 
    .saved_vec_16_factor_o(saved_vec_16_factor), 
    .saved_vec_17_factor_o(saved_vec_17_factor), 
    .saved_vec_18_factor_o(saved_vec_18_factor), 
    .saved_vec_19_factor_o(saved_vec_19_factor), 
    .saved_vec_20_factor_o(saved_vec_20_factor), 
    .saved_vec_21_factor_o(saved_vec_21_factor), 
    .saved_vec_22_factor_o(saved_vec_22_factor), 
    .saved_vec_23_factor_o(saved_vec_23_factor), 
    .saved_vec_24_factor_o(saved_vec_24_factor), 
    .saved_vec_25_factor_o(saved_vec_25_factor), 
    .saved_vec_26_factor_o(saved_vec_26_factor), 
    .saved_vec_27_factor_o(saved_vec_27_factor), 
    .saved_vec_28_factor_o(saved_vec_28_factor), 
    .saved_vec_29_factor_o(saved_vec_29_factor), 
    .saved_vec_30_factor_o(saved_vec_30_factor), 
    .saved_vec_31_factor_o(saved_vec_31_factor), 
    .saved_vec_32_factor_o(saved_vec_32_factor), 
    .saved_vec_33_factor_o(saved_vec_33_factor), 
    .saved_vec_34_factor_o(saved_vec_34_factor), 
    .saved_vec_35_factor_o(saved_vec_35_factor), 
    .saved_vec_36_factor_o(saved_vec_36_factor), 
    .saved_vec_37_factor_o(saved_vec_37_factor), 
    .saved_vec_38_factor_o(saved_vec_38_factor), 
    .saved_vec_39_factor_o(saved_vec_39_factor), 
    .saved_vec_40_factor_o(saved_vec_40_factor), 
    .saved_vec_41_factor_o(saved_vec_41_factor), 
    .saved_vec_42_factor_o(saved_vec_42_factor), 
    .saved_vec_43_factor_o(saved_vec_43_factor), 
    .saved_vec_44_factor_o(saved_vec_44_factor), 
    .saved_vec_45_factor_o(saved_vec_45_factor), 
    .saved_vec_46_factor_o(saved_vec_46_factor), 
    .saved_vec_47_factor_o(saved_vec_47_factor), 
    .saved_vec_48_factor_o(saved_vec_48_factor), 
    .saved_vec_49_factor_o(saved_vec_49_factor), 
    .saved_vec_50_factor_o(saved_vec_50_factor), 
    .saved_vec_51_factor_o(saved_vec_51_factor), 
    .saved_vec_52_factor_o(saved_vec_52_factor), 
    .saved_vec_53_factor_o(saved_vec_53_factor), 
    .saved_vec_54_factor_o(saved_vec_54_factor), 
    .saved_vec_55_factor_o(saved_vec_55_factor), 
    .saved_vec_56_factor_o(saved_vec_56_factor), 
    .saved_vec_57_factor_o(saved_vec_57_factor), 
    .saved_vec_58_factor_o(saved_vec_58_factor), 
    .saved_vec_59_factor_o(saved_vec_59_factor), 
    .saved_vec_60_factor_o(saved_vec_60_factor), 
    .saved_vec_61_factor_o(saved_vec_61_factor), 
    .saved_vec_62_factor_o(saved_vec_62_factor), 
    .saved_vec_63_factor_o(saved_vec_63_factor),	
    .saved_short_code_dot_prod_0_o(saved_short_code_dot_prod_0), 
    .saved_short_code_dot_prod_1_o(saved_short_code_dot_prod_1), 
    .saved_short_code_dot_prod_2_o(saved_short_code_dot_prod_2), 
    .saved_short_code_dot_prod_3_o(saved_short_code_dot_prod_3), 
    .saved_short_code_dot_prod_4_o(saved_short_code_dot_prod_4), 
    .saved_short_code_dot_prod_5_o(saved_short_code_dot_prod_5), 
    .saved_short_code_dot_prod_6_o(saved_short_code_dot_prod_6), 
    .saved_short_code_dot_prod_7_o(saved_short_code_dot_prod_7), 
    .saved_short_code_dot_prod_8_o(saved_short_code_dot_prod_8), 
    .saved_short_code_dot_prod_9_o(saved_short_code_dot_prod_9), 
    .saved_short_code_dot_prod_10_o(saved_short_code_dot_prod_10), 
    .saved_short_code_dot_prod_11_o(saved_short_code_dot_prod_11), 
    .saved_short_code_dot_prod_12_o(saved_short_code_dot_prod_12), 
    .saved_short_code_dot_prod_13_o(saved_short_code_dot_prod_13), 
    .saved_short_code_dot_prod_14_o(saved_short_code_dot_prod_14), 
    .saved_short_code_dot_prod_15_o(saved_short_code_dot_prod_15), 
    .saved_short_code_dot_prod_16_o(saved_short_code_dot_prod_16), 
    .saved_short_code_dot_prod_17_o(saved_short_code_dot_prod_17), 
    .saved_short_code_dot_prod_18_o(saved_short_code_dot_prod_18), 
    .saved_short_code_dot_prod_19_o(saved_short_code_dot_prod_19), 
    .saved_short_code_dot_prod_20_o(saved_short_code_dot_prod_20), 
    .saved_short_code_dot_prod_21_o(saved_short_code_dot_prod_21), 
    .saved_short_code_dot_prod_22_o(saved_short_code_dot_prod_22), 
    .saved_short_code_dot_prod_23_o(saved_short_code_dot_prod_23), 
    .saved_short_code_dot_prod_24_o(saved_short_code_dot_prod_24), 
    .saved_short_code_dot_prod_25_o(saved_short_code_dot_prod_25), 
    .saved_short_code_dot_prod_26_o(saved_short_code_dot_prod_26), 
    .saved_short_code_dot_prod_27_o(saved_short_code_dot_prod_27), 
    .saved_short_code_dot_prod_28_o(saved_short_code_dot_prod_28), 
    .saved_short_code_dot_prod_29_o(saved_short_code_dot_prod_29), 
    .saved_short_code_dot_prod_30_o(saved_short_code_dot_prod_30), 
    .saved_short_code_dot_prod_31_o(saved_short_code_dot_prod_31), 
    .saved_short_code_dot_prod_32_o(saved_short_code_dot_prod_32), 
    .saved_short_code_dot_prod_33_o(saved_short_code_dot_prod_33), 
    .saved_short_code_dot_prod_34_o(saved_short_code_dot_prod_34), 
    .saved_short_code_dot_prod_35_o(saved_short_code_dot_prod_35), 
    .saved_short_code_dot_prod_36_o(saved_short_code_dot_prod_36), 
    .saved_short_code_dot_prod_37_o(saved_short_code_dot_prod_37), 
    .saved_short_code_dot_prod_38_o(saved_short_code_dot_prod_38), 
    .saved_short_code_dot_prod_39_o(saved_short_code_dot_prod_39), 
    .saved_short_code_dot_prod_40_o(saved_short_code_dot_prod_40), 
    .saved_short_code_dot_prod_41_o(saved_short_code_dot_prod_41), 
    .saved_short_code_dot_prod_42_o(saved_short_code_dot_prod_42), 
    .saved_short_code_dot_prod_43_o(saved_short_code_dot_prod_43), 
    .saved_short_code_dot_prod_44_o(saved_short_code_dot_prod_44), 
    .saved_short_code_dot_prod_45_o(saved_short_code_dot_prod_45), 
    .saved_short_code_dot_prod_46_o(saved_short_code_dot_prod_46), 
    .saved_short_code_dot_prod_47_o(saved_short_code_dot_prod_47), 
    .saved_short_code_dot_prod_48_o(saved_short_code_dot_prod_48), 
    .saved_short_code_dot_prod_49_o(saved_short_code_dot_prod_49), 
    .saved_short_code_dot_prod_50_o(saved_short_code_dot_prod_50), 
    .saved_short_code_dot_prod_51_o(saved_short_code_dot_prod_51), 
    .saved_short_code_dot_prod_52_o(saved_short_code_dot_prod_52), 
    .saved_short_code_dot_prod_53_o(saved_short_code_dot_prod_53), 
    .saved_short_code_dot_prod_54_o(saved_short_code_dot_prod_54), 
    .saved_short_code_dot_prod_55_o(saved_short_code_dot_prod_55), 
    .saved_short_code_dot_prod_56_o(saved_short_code_dot_prod_56), 
    .saved_short_code_dot_prod_57_o(saved_short_code_dot_prod_57), 
    .saved_short_code_dot_prod_58_o(saved_short_code_dot_prod_58), 
    .saved_short_code_dot_prod_59_o(saved_short_code_dot_prod_59), 
    .saved_short_code_dot_prod_60_o(saved_short_code_dot_prod_60), 
    .saved_short_code_dot_prod_61_o(saved_short_code_dot_prod_61), 
    .saved_short_code_dot_prod_62_o(saved_short_code_dot_prod_62), 
    .saved_short_code_dot_prod_63_o(saved_short_code_dot_prod_63),
    .saved_pre_cmptd_coef_0_o(saved_pre_cmptd_coef_0), 
    .saved_pre_cmptd_coef_1_o(saved_pre_cmptd_coef_1), 
    .saved_pre_cmptd_coef_2_o(saved_pre_cmptd_coef_2), 
    .saved_pre_cmptd_coef_3_o(saved_pre_cmptd_coef_3), 
    .saved_pre_cmptd_coef_4_o(saved_pre_cmptd_coef_4), 
    .saved_pre_cmptd_coef_5_o(saved_pre_cmptd_coef_5), 
    .saved_pre_cmptd_coef_6_o(saved_pre_cmptd_coef_6), 
    .saved_pre_cmptd_coef_7_o(saved_pre_cmptd_coef_7), 
    .saved_pre_cmptd_coef_8_o(saved_pre_cmptd_coef_8), 
    .saved_pre_cmptd_coef_9_o(saved_pre_cmptd_coef_9), 
    .saved_pre_cmptd_coef_10_o(saved_pre_cmptd_coef_10), 
    .saved_pre_cmptd_coef_11_o(saved_pre_cmptd_coef_11), 
    .saved_pre_cmptd_coef_12_o(saved_pre_cmptd_coef_12), 
    .saved_pre_cmptd_coef_13_o(saved_pre_cmptd_coef_13), 
    .saved_pre_cmptd_coef_14_o(saved_pre_cmptd_coef_14), 
    .saved_pre_cmptd_coef_15_o(saved_pre_cmptd_coef_15), 
    .saved_pre_cmptd_coef_16_o(saved_pre_cmptd_coef_16), 
    .saved_pre_cmptd_coef_17_o(saved_pre_cmptd_coef_17), 
    .saved_pre_cmptd_coef_18_o(saved_pre_cmptd_coef_18), 
    .saved_pre_cmptd_coef_19_o(saved_pre_cmptd_coef_19), 
    .saved_pre_cmptd_coef_20_o(saved_pre_cmptd_coef_20), 
    .saved_pre_cmptd_coef_21_o(saved_pre_cmptd_coef_21), 
    .saved_pre_cmptd_coef_22_o(saved_pre_cmptd_coef_22), 
    .saved_pre_cmptd_coef_23_o(saved_pre_cmptd_coef_23), 
    .saved_pre_cmptd_coef_24_o(saved_pre_cmptd_coef_24), 
    .saved_pre_cmptd_coef_25_o(saved_pre_cmptd_coef_25), 
    .saved_pre_cmptd_coef_26_o(saved_pre_cmptd_coef_26), 
    .saved_pre_cmptd_coef_27_o(saved_pre_cmptd_coef_27), 
    .saved_pre_cmptd_coef_28_o(saved_pre_cmptd_coef_28), 
    .saved_pre_cmptd_coef_29_o(saved_pre_cmptd_coef_29), 
    .saved_pre_cmptd_coef_30_o(saved_pre_cmptd_coef_30), 
    .saved_pre_cmptd_coef_31_o(saved_pre_cmptd_coef_31), 
    .saved_pre_cmptd_coef_32_o(saved_pre_cmptd_coef_32), 
    .saved_pre_cmptd_coef_33_o(saved_pre_cmptd_coef_33), 
    .saved_pre_cmptd_coef_34_o(saved_pre_cmptd_coef_34), 
    .saved_pre_cmptd_coef_35_o(saved_pre_cmptd_coef_35), 
    .saved_pre_cmptd_coef_36_o(saved_pre_cmptd_coef_36), 
    .saved_pre_cmptd_coef_37_o(saved_pre_cmptd_coef_37), 
    .saved_pre_cmptd_coef_38_o(saved_pre_cmptd_coef_38), 
    .saved_pre_cmptd_coef_39_o(saved_pre_cmptd_coef_39), 
    .saved_pre_cmptd_coef_40_o(saved_pre_cmptd_coef_40), 
    .saved_pre_cmptd_coef_41_o(saved_pre_cmptd_coef_41), 
    .saved_pre_cmptd_coef_42_o(saved_pre_cmptd_coef_42), 
    .saved_pre_cmptd_coef_43_o(saved_pre_cmptd_coef_43), 
    .saved_pre_cmptd_coef_44_o(saved_pre_cmptd_coef_44), 
    .saved_pre_cmptd_coef_45_o(saved_pre_cmptd_coef_45), 
    .saved_pre_cmptd_coef_46_o(saved_pre_cmptd_coef_46), 
    .saved_pre_cmptd_coef_47_o(saved_pre_cmptd_coef_47), 
    .saved_pre_cmptd_coef_48_o(saved_pre_cmptd_coef_48), 
    .saved_pre_cmptd_coef_49_o(saved_pre_cmptd_coef_49), 
    .saved_pre_cmptd_coef_50_o(saved_pre_cmptd_coef_50), 
    .saved_pre_cmptd_coef_51_o(saved_pre_cmptd_coef_51), 
    .saved_pre_cmptd_coef_52_o(saved_pre_cmptd_coef_52), 
    .saved_pre_cmptd_coef_53_o(saved_pre_cmptd_coef_53), 
    .saved_pre_cmptd_coef_54_o(saved_pre_cmptd_coef_54), 
    .saved_pre_cmptd_coef_55_o(saved_pre_cmptd_coef_55), 
    .saved_pre_cmptd_coef_56_o(saved_pre_cmptd_coef_56), 
    .saved_pre_cmptd_coef_57_o(saved_pre_cmptd_coef_57), 
    .saved_pre_cmptd_coef_58_o(saved_pre_cmptd_coef_58), 
    .saved_pre_cmptd_coef_59_o(saved_pre_cmptd_coef_59), 
    .saved_pre_cmptd_coef_60_o(saved_pre_cmptd_coef_60), 
    .saved_pre_cmptd_coef_61_o(saved_pre_cmptd_coef_61), 
    .saved_pre_cmptd_coef_62_o(saved_pre_cmptd_coef_62), 
    .saved_pre_cmptd_coef_63_o(saved_pre_cmptd_coef_63),
    .approx_dist_fifo_empty_o(approx_dist_fifo_empty),	
    .approx_dist_vld_o(approx_dist_vld), 	
	.approx_dist_0_o(approx_dist_0),
	.approx_dist_1_o(approx_dist_1),
	.approx_dist_2_o(approx_dist_2),
	.approx_dist_3_o(approx_dist_3),
	.approx_dist_4_o(approx_dist_4),
	.approx_dist_5_o(approx_dist_5),
	.approx_dist_6_o(approx_dist_6),
	.approx_dist_7_o(approx_dist_7),
	.approx_dist_8_o(approx_dist_8),
	.approx_dist_9_o(approx_dist_9),	
	.approx_dist_10_o(approx_dist_10),
	.approx_dist_11_o(approx_dist_11),
	.approx_dist_12_o(approx_dist_12),
	.approx_dist_13_o(approx_dist_13),
	.approx_dist_14_o(approx_dist_14),
	.approx_dist_15_o(approx_dist_15),
	.approx_dist_16_o(approx_dist_16),
	.approx_dist_17_o(approx_dist_17),
	.approx_dist_18_o(approx_dist_18),
	.approx_dist_19_o(approx_dist_19),
	.approx_dist_20_o(approx_dist_20),
	.approx_dist_21_o(approx_dist_21),
	.approx_dist_22_o(approx_dist_22),
	.approx_dist_23_o(approx_dist_23),
	.approx_dist_24_o(approx_dist_24),
	.approx_dist_25_o(approx_dist_25),
	.approx_dist_26_o(approx_dist_26),
	.approx_dist_27_o(approx_dist_27),
	.approx_dist_28_o(approx_dist_28),
	.approx_dist_29_o(approx_dist_29),
	.approx_dist_30_o(approx_dist_30),
	.approx_dist_31_o(approx_dist_31),
	.approx_dist_32_o(approx_dist_32),
	.approx_dist_33_o(approx_dist_33),
	.approx_dist_34_o(approx_dist_34),
	.approx_dist_35_o(approx_dist_35),
	.approx_dist_36_o(approx_dist_36),
	.approx_dist_37_o(approx_dist_37),
	.approx_dist_38_o(approx_dist_38),
	.approx_dist_39_o(approx_dist_39),
	.approx_dist_40_o(approx_dist_40),
	.approx_dist_41_o(approx_dist_41),
	.approx_dist_42_o(approx_dist_42),
	.approx_dist_43_o(approx_dist_43),
	.approx_dist_44_o(approx_dist_44),
	.approx_dist_45_o(approx_dist_45),
	.approx_dist_46_o(approx_dist_46),
	.approx_dist_47_o(approx_dist_47),
	.approx_dist_48_o(approx_dist_48),
	.approx_dist_49_o(approx_dist_49),
	.approx_dist_50_o(approx_dist_50),
	.approx_dist_51_o(approx_dist_51),
	.approx_dist_52_o(approx_dist_52),
	.approx_dist_53_o(approx_dist_53),
	.approx_dist_54_o(approx_dist_54),
	.approx_dist_55_o(approx_dist_55),
	.approx_dist_56_o(approx_dist_56),
	.approx_dist_57_o(approx_dist_57),
	.approx_dist_58_o(approx_dist_58),
	.approx_dist_59_o(approx_dist_59),
	.approx_dist_60_o(approx_dist_60),
	.approx_dist_61_o(approx_dist_61),
	.approx_dist_62_o(approx_dist_62),
	.approx_dist_63_o(approx_dist_63),	
	.exact_dist_vld_o(exact_dist_vld),
	.exact_dist_0_o(exact_dist_0),
	.exact_dist_1_o(exact_dist_1),
	.exact_dist_2_o(exact_dist_2),
	.exact_dist_3_o(exact_dist_3),
	.exact_dist_4_o(exact_dist_4),
	.exact_dist_5_o(exact_dist_5),
	.exact_dist_6_o(exact_dist_6),
	.exact_dist_7_o(exact_dist_7) 	
    );

Min_Exact_Dist inst_min_exact_dist (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.ce_i(1'b1),
	.Exact_dist_init_i(exact_dist_init),
	.find_min_en_i(find_min_en),
	.no_more_data_i(no_more_data_dly_88),
	.in_vld_i(exact_dist_vld),	
	.in_0_i(exact_dist_0),
	.in_1_i(exact_dist_1),
	.in_2_i(exact_dist_2),
	.in_3_i(exact_dist_3),
	.in_4_i(exact_dist_4),
	.in_5_i(exact_dist_5),
	.in_6_i(exact_dist_6),
	.in_7_i(exact_dist_7),
	.top_out_vld_o(top_out_vld),
	.top_0_out_o(top_0_out),
	.top_1_out_o(top_1_out),
	.top_2_out_o(top_2_out),
	.top_3_out_o(top_3_out),
	.top_4_out_o(top_4_out),
	.top_5_out_o(top_5_out),
	.top_6_out_o(top_6_out),
	.top_7_out_o(top_7_out),
	.top_8_out_o(top_8_out),
	.top_9_out_o(top_9_out),
	.find_min_end_o(find_min_end)
    );

    assign top_out_vld_o = top_out_vld & (exact_approx_dcu_mode == 2'b10);
	
	assign top_0_out_o = top_0_out;
	assign top_1_out_o = top_1_out;
	assign top_2_out_o = top_2_out;
	assign top_3_out_o = top_3_out;
	assign top_4_out_o = top_4_out;
	assign top_5_out_o = top_5_out;
	assign top_6_out_o = top_6_out;
	assign top_7_out_o = top_7_out;
	assign top_8_out_o = top_8_out;
	assign top_9_out_o = top_9_out;	

    //info = {Cluster_ID, Vector_ID}
approx_dist_filter inst_approx_dist_filter (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_vld_i(approx_dist_vld),
	.in_0_i(approx_dist_0),
	.in_1_i(approx_dist_1),
	.in_2_i(approx_dist_2),
	.in_3_i(approx_dist_3),
	.in_4_i(approx_dist_4),
	.in_5_i(approx_dist_5),
	.in_6_i(approx_dist_6),
	.in_7_i(approx_dist_7),
	.in_8_i(approx_dist_8),
	.in_9_i(approx_dist_9),
	.in_10_i(approx_dist_10),
	.in_11_i(approx_dist_11),
	.in_12_i(approx_dist_12),
	.in_13_i(approx_dist_13),
	.in_14_i(approx_dist_14),
	.in_15_i(approx_dist_15),
	.in_16_i(approx_dist_16),
	.in_17_i(approx_dist_17),
	.in_18_i(approx_dist_18),
	.in_19_i(approx_dist_19),
	.in_20_i(approx_dist_20),
	.in_21_i(approx_dist_21),
	.in_22_i(approx_dist_22),
	.in_23_i(approx_dist_23),
	.in_24_i(approx_dist_24),
	.in_25_i(approx_dist_25),
	.in_26_i(approx_dist_26),
	.in_27_i(approx_dist_27),
	.in_28_i(approx_dist_28),
	.in_29_i(approx_dist_29),
	.in_30_i(approx_dist_30),
	.in_31_i(approx_dist_31),
	.in_32_i(approx_dist_32),
	.in_33_i(approx_dist_33),
	.in_34_i(approx_dist_34),
	.in_35_i(approx_dist_35),
	.in_36_i(approx_dist_36),
	.in_37_i(approx_dist_37),
	.in_38_i(approx_dist_38),
	.in_39_i(approx_dist_39),
	.in_40_i(approx_dist_40),
	.in_41_i(approx_dist_41),
	.in_42_i(approx_dist_42),
	.in_43_i(approx_dist_43),
	.in_44_i(approx_dist_44),
	.in_45_i(approx_dist_45),
	.in_46_i(approx_dist_46),
	.in_47_i(approx_dist_47),
	.in_48_i(approx_dist_48),
	.in_49_i(approx_dist_49),
	.in_50_i(approx_dist_50),
	.in_51_i(approx_dist_51),
	.in_52_i(approx_dist_52),
	.in_53_i(approx_dist_53),
	.in_54_i(approx_dist_54),
	.in_55_i(approx_dist_55),
	.in_56_i(approx_dist_56),
	.in_57_i(approx_dist_57),
	.in_58_i(approx_dist_58),
	.in_59_i(approx_dist_59),
	.in_60_i(approx_dist_60),
	.in_61_i(approx_dist_61),
	.in_62_i(approx_dist_62),
	.in_63_i(approx_dist_63),
	.in_0_info_i({saved_vec_0_ID,saved_vec_0_factor,saved_short_code_dot_prod_0,saved_pre_cmptd_coef_0}),
	.in_1_info_i({saved_vec_1_ID,saved_vec_1_factor,saved_short_code_dot_prod_1,saved_pre_cmptd_coef_1}),
	.in_2_info_i({saved_vec_2_ID,saved_vec_2_factor,saved_short_code_dot_prod_2,saved_pre_cmptd_coef_2}),
	.in_3_info_i({saved_vec_3_ID,saved_vec_3_factor,saved_short_code_dot_prod_3,saved_pre_cmptd_coef_3}),
	.in_4_info_i({saved_vec_4_ID,saved_vec_4_factor,saved_short_code_dot_prod_4,saved_pre_cmptd_coef_4}),
	.in_5_info_i({saved_vec_5_ID,saved_vec_5_factor,saved_short_code_dot_prod_5,saved_pre_cmptd_coef_5}),
	.in_6_info_i({saved_vec_6_ID,saved_vec_6_factor,saved_short_code_dot_prod_6,saved_pre_cmptd_coef_6}),
	.in_7_info_i({saved_vec_7_ID,saved_vec_7_factor,saved_short_code_dot_prod_7,saved_pre_cmptd_coef_7}),
	.in_8_info_i({saved_vec_8_ID,saved_vec_8_factor,saved_short_code_dot_prod_8,saved_pre_cmptd_coef_8}),
	.in_9_info_i({saved_vec_9_ID,saved_vec_9_factor,saved_short_code_dot_prod_9,saved_pre_cmptd_coef_9}),
	.in_10_info_i({saved_vec_10_ID,saved_vec_10_factor,saved_short_code_dot_prod_10,saved_pre_cmptd_coef_10}),
	.in_11_info_i({saved_vec_11_ID,saved_vec_11_factor,saved_short_code_dot_prod_11,saved_pre_cmptd_coef_11}),
	.in_12_info_i({saved_vec_12_ID,saved_vec_12_factor,saved_short_code_dot_prod_12,saved_pre_cmptd_coef_12}),
	.in_13_info_i({saved_vec_13_ID,saved_vec_13_factor,saved_short_code_dot_prod_13,saved_pre_cmptd_coef_13}),
	.in_14_info_i({saved_vec_14_ID,saved_vec_14_factor,saved_short_code_dot_prod_14,saved_pre_cmptd_coef_14}),
	.in_15_info_i({saved_vec_15_ID,saved_vec_15_factor,saved_short_code_dot_prod_15,saved_pre_cmptd_coef_15}),
	.in_16_info_i({saved_vec_16_ID,saved_vec_16_factor,saved_short_code_dot_prod_16,saved_pre_cmptd_coef_16}),
	.in_17_info_i({saved_vec_17_ID,saved_vec_17_factor,saved_short_code_dot_prod_17,saved_pre_cmptd_coef_17}),
	.in_18_info_i({saved_vec_18_ID,saved_vec_18_factor,saved_short_code_dot_prod_18,saved_pre_cmptd_coef_18}),
	.in_19_info_i({saved_vec_19_ID,saved_vec_19_factor,saved_short_code_dot_prod_19,saved_pre_cmptd_coef_19}),
	.in_20_info_i({saved_vec_20_ID,saved_vec_20_factor,saved_short_code_dot_prod_20,saved_pre_cmptd_coef_20}),
	.in_21_info_i({saved_vec_21_ID,saved_vec_21_factor,saved_short_code_dot_prod_21,saved_pre_cmptd_coef_21}),
	.in_22_info_i({saved_vec_22_ID,saved_vec_22_factor,saved_short_code_dot_prod_22,saved_pre_cmptd_coef_22}),
	.in_23_info_i({saved_vec_23_ID,saved_vec_23_factor,saved_short_code_dot_prod_23,saved_pre_cmptd_coef_23}),
	.in_24_info_i({saved_vec_24_ID,saved_vec_24_factor,saved_short_code_dot_prod_24,saved_pre_cmptd_coef_24}),
	.in_25_info_i({saved_vec_25_ID,saved_vec_25_factor,saved_short_code_dot_prod_25,saved_pre_cmptd_coef_25}),
	.in_26_info_i({saved_vec_26_ID,saved_vec_26_factor,saved_short_code_dot_prod_26,saved_pre_cmptd_coef_26}),
	.in_27_info_i({saved_vec_27_ID,saved_vec_27_factor,saved_short_code_dot_prod_27,saved_pre_cmptd_coef_27}),
	.in_28_info_i({saved_vec_28_ID,saved_vec_28_factor,saved_short_code_dot_prod_28,saved_pre_cmptd_coef_28}),
	.in_29_info_i({saved_vec_29_ID,saved_vec_29_factor,saved_short_code_dot_prod_29,saved_pre_cmptd_coef_29}),
	.in_30_info_i({saved_vec_30_ID,saved_vec_30_factor,saved_short_code_dot_prod_30,saved_pre_cmptd_coef_30}),
	.in_31_info_i({saved_vec_31_ID,saved_vec_31_factor,saved_short_code_dot_prod_31,saved_pre_cmptd_coef_31}),
	.in_32_info_i({saved_vec_32_ID,saved_vec_32_factor,saved_short_code_dot_prod_32,saved_pre_cmptd_coef_32}),
	.in_33_info_i({saved_vec_33_ID,saved_vec_33_factor,saved_short_code_dot_prod_33,saved_pre_cmptd_coef_33}),
	.in_34_info_i({saved_vec_34_ID,saved_vec_34_factor,saved_short_code_dot_prod_34,saved_pre_cmptd_coef_34}),
	.in_35_info_i({saved_vec_35_ID,saved_vec_35_factor,saved_short_code_dot_prod_35,saved_pre_cmptd_coef_35}),
	.in_36_info_i({saved_vec_36_ID,saved_vec_36_factor,saved_short_code_dot_prod_36,saved_pre_cmptd_coef_36}),
	.in_37_info_i({saved_vec_37_ID,saved_vec_37_factor,saved_short_code_dot_prod_37,saved_pre_cmptd_coef_37}),
	.in_38_info_i({saved_vec_38_ID,saved_vec_38_factor,saved_short_code_dot_prod_38,saved_pre_cmptd_coef_38}),
	.in_39_info_i({saved_vec_39_ID,saved_vec_39_factor,saved_short_code_dot_prod_39,saved_pre_cmptd_coef_39}),
	.in_40_info_i({saved_vec_40_ID,saved_vec_40_factor,saved_short_code_dot_prod_40,saved_pre_cmptd_coef_40}),
	.in_41_info_i({saved_vec_41_ID,saved_vec_41_factor,saved_short_code_dot_prod_41,saved_pre_cmptd_coef_41}),
	.in_42_info_i({saved_vec_42_ID,saved_vec_42_factor,saved_short_code_dot_prod_42,saved_pre_cmptd_coef_42}),
	.in_43_info_i({saved_vec_43_ID,saved_vec_43_factor,saved_short_code_dot_prod_43,saved_pre_cmptd_coef_43}),
	.in_44_info_i({saved_vec_44_ID,saved_vec_44_factor,saved_short_code_dot_prod_44,saved_pre_cmptd_coef_44}),
	.in_45_info_i({saved_vec_45_ID,saved_vec_45_factor,saved_short_code_dot_prod_45,saved_pre_cmptd_coef_45}),
	.in_46_info_i({saved_vec_46_ID,saved_vec_46_factor,saved_short_code_dot_prod_46,saved_pre_cmptd_coef_46}),
	.in_47_info_i({saved_vec_47_ID,saved_vec_47_factor,saved_short_code_dot_prod_47,saved_pre_cmptd_coef_47}),
	.in_48_info_i({saved_vec_48_ID,saved_vec_48_factor,saved_short_code_dot_prod_48,saved_pre_cmptd_coef_48}),
	.in_49_info_i({saved_vec_49_ID,saved_vec_49_factor,saved_short_code_dot_prod_49,saved_pre_cmptd_coef_49}),
	.in_50_info_i({saved_vec_50_ID,saved_vec_50_factor,saved_short_code_dot_prod_50,saved_pre_cmptd_coef_50}),
	.in_51_info_i({saved_vec_51_ID,saved_vec_51_factor,saved_short_code_dot_prod_51,saved_pre_cmptd_coef_51}),
	.in_52_info_i({saved_vec_52_ID,saved_vec_52_factor,saved_short_code_dot_prod_52,saved_pre_cmptd_coef_52}),
	.in_53_info_i({saved_vec_53_ID,saved_vec_53_factor,saved_short_code_dot_prod_53,saved_pre_cmptd_coef_53}),
	.in_54_info_i({saved_vec_54_ID,saved_vec_54_factor,saved_short_code_dot_prod_54,saved_pre_cmptd_coef_54}),
	.in_55_info_i({saved_vec_55_ID,saved_vec_55_factor,saved_short_code_dot_prod_55,saved_pre_cmptd_coef_55}),
	.in_56_info_i({saved_vec_56_ID,saved_vec_56_factor,saved_short_code_dot_prod_56,saved_pre_cmptd_coef_56}),
	.in_57_info_i({saved_vec_57_ID,saved_vec_57_factor,saved_short_code_dot_prod_57,saved_pre_cmptd_coef_57}),
	.in_58_info_i({saved_vec_58_ID,saved_vec_58_factor,saved_short_code_dot_prod_58,saved_pre_cmptd_coef_58}),
	.in_59_info_i({saved_vec_59_ID,saved_vec_59_factor,saved_short_code_dot_prod_59,saved_pre_cmptd_coef_59}),
	.in_60_info_i({saved_vec_60_ID,saved_vec_60_factor,saved_short_code_dot_prod_60,saved_pre_cmptd_coef_60}),
	.in_61_info_i({saved_vec_61_ID,saved_vec_61_factor,saved_short_code_dot_prod_61,saved_pre_cmptd_coef_61}),
	.in_62_info_i({saved_vec_62_ID,saved_vec_62_factor,saved_short_code_dot_prod_62,saved_pre_cmptd_coef_62}),
	.in_63_info_i({saved_vec_63_ID,saved_vec_63_factor,saved_short_code_dot_prod_63,saved_pre_cmptd_coef_63}),
	.top_10_in_i(top_9_out[31:0]),
    .out_vld_o(filtered_info_vld),
	.out_0_info_o({filtered_vec_0_ID,filtered_vec_0_factor,filtered_short_code_dot_prod_0,filtered_pre_cmptd_coef_0}),
	.out_1_info_o({filtered_vec_1_ID,filtered_vec_1_factor,filtered_short_code_dot_prod_1,filtered_pre_cmptd_coef_1}),
	.out_2_info_o({filtered_vec_2_ID,filtered_vec_2_factor,filtered_short_code_dot_prod_2,filtered_pre_cmptd_coef_2}),
	.out_3_info_o({filtered_vec_3_ID,filtered_vec_3_factor,filtered_short_code_dot_prod_3,filtered_pre_cmptd_coef_3}),
	.out_4_info_o({filtered_vec_4_ID,filtered_vec_4_factor,filtered_short_code_dot_prod_4,filtered_pre_cmptd_coef_4}),
	.out_5_info_o({filtered_vec_5_ID,filtered_vec_5_factor,filtered_short_code_dot_prod_5,filtered_pre_cmptd_coef_5}),
	.out_6_info_o({filtered_vec_6_ID,filtered_vec_6_factor,filtered_short_code_dot_prod_6,filtered_pre_cmptd_coef_6}),
	.out_7_info_o({filtered_vec_7_ID,filtered_vec_7_factor,filtered_short_code_dot_prod_7,filtered_pre_cmptd_coef_7}),
	.out_8_info_o({filtered_vec_8_ID,filtered_vec_8_factor,filtered_short_code_dot_prod_8,filtered_pre_cmptd_coef_8}),
	.out_9_info_o({filtered_vec_9_ID,filtered_vec_9_factor,filtered_short_code_dot_prod_9,filtered_pre_cmptd_coef_9}),
	.out_10_info_o({filtered_vec_10_ID,filtered_vec_10_factor,filtered_short_code_dot_prod_10,filtered_pre_cmptd_coef_10}),
	.out_11_info_o({filtered_vec_11_ID,filtered_vec_11_factor,filtered_short_code_dot_prod_11,filtered_pre_cmptd_coef_11}),
	.out_12_info_o({filtered_vec_12_ID,filtered_vec_12_factor,filtered_short_code_dot_prod_12,filtered_pre_cmptd_coef_12}),
	.out_13_info_o({filtered_vec_13_ID,filtered_vec_13_factor,filtered_short_code_dot_prod_13,filtered_pre_cmptd_coef_13}),
	.out_14_info_o({filtered_vec_14_ID,filtered_vec_14_factor,filtered_short_code_dot_prod_14,filtered_pre_cmptd_coef_14}),
	.out_15_info_o({filtered_vec_15_ID,filtered_vec_15_factor,filtered_short_code_dot_prod_15,filtered_pre_cmptd_coef_15}),
	.out_16_info_o({filtered_vec_16_ID,filtered_vec_16_factor,filtered_short_code_dot_prod_16,filtered_pre_cmptd_coef_16}),
	.out_17_info_o({filtered_vec_17_ID,filtered_vec_17_factor,filtered_short_code_dot_prod_17,filtered_pre_cmptd_coef_17}),
	.out_18_info_o({filtered_vec_18_ID,filtered_vec_18_factor,filtered_short_code_dot_prod_18,filtered_pre_cmptd_coef_18}),
	.out_19_info_o({filtered_vec_19_ID,filtered_vec_19_factor,filtered_short_code_dot_prod_19,filtered_pre_cmptd_coef_19}),
	.out_20_info_o({filtered_vec_20_ID,filtered_vec_20_factor,filtered_short_code_dot_prod_20,filtered_pre_cmptd_coef_20}),
	.out_21_info_o({filtered_vec_21_ID,filtered_vec_21_factor,filtered_short_code_dot_prod_21,filtered_pre_cmptd_coef_21}),
	.out_22_info_o({filtered_vec_22_ID,filtered_vec_22_factor,filtered_short_code_dot_prod_22,filtered_pre_cmptd_coef_22}),
	.out_23_info_o({filtered_vec_23_ID,filtered_vec_23_factor,filtered_short_code_dot_prod_23,filtered_pre_cmptd_coef_23}),
	.out_24_info_o({filtered_vec_24_ID,filtered_vec_24_factor,filtered_short_code_dot_prod_24,filtered_pre_cmptd_coef_24}),
	.out_25_info_o({filtered_vec_25_ID,filtered_vec_25_factor,filtered_short_code_dot_prod_25,filtered_pre_cmptd_coef_25}),
	.out_26_info_o({filtered_vec_26_ID,filtered_vec_26_factor,filtered_short_code_dot_prod_26,filtered_pre_cmptd_coef_26}),
	.out_27_info_o({filtered_vec_27_ID,filtered_vec_27_factor,filtered_short_code_dot_prod_27,filtered_pre_cmptd_coef_27}),
	.out_28_info_o({filtered_vec_28_ID,filtered_vec_28_factor,filtered_short_code_dot_prod_28,filtered_pre_cmptd_coef_28}),
	.out_29_info_o({filtered_vec_29_ID,filtered_vec_29_factor,filtered_short_code_dot_prod_29,filtered_pre_cmptd_coef_29}),
	.out_30_info_o({filtered_vec_30_ID,filtered_vec_30_factor,filtered_short_code_dot_prod_30,filtered_pre_cmptd_coef_30}),
	.out_31_info_o({filtered_vec_31_ID,filtered_vec_31_factor,filtered_short_code_dot_prod_31,filtered_pre_cmptd_coef_31}),
	.out_32_info_o({filtered_vec_32_ID,filtered_vec_32_factor,filtered_short_code_dot_prod_32,filtered_pre_cmptd_coef_32}),
	.out_33_info_o({filtered_vec_33_ID,filtered_vec_33_factor,filtered_short_code_dot_prod_33,filtered_pre_cmptd_coef_33}),
	.out_34_info_o({filtered_vec_34_ID,filtered_vec_34_factor,filtered_short_code_dot_prod_34,filtered_pre_cmptd_coef_34}),
	.out_35_info_o({filtered_vec_35_ID,filtered_vec_35_factor,filtered_short_code_dot_prod_35,filtered_pre_cmptd_coef_35}),
	.out_36_info_o({filtered_vec_36_ID,filtered_vec_36_factor,filtered_short_code_dot_prod_36,filtered_pre_cmptd_coef_36}),
	.out_37_info_o({filtered_vec_37_ID,filtered_vec_37_factor,filtered_short_code_dot_prod_37,filtered_pre_cmptd_coef_37}),
	.out_38_info_o({filtered_vec_38_ID,filtered_vec_38_factor,filtered_short_code_dot_prod_38,filtered_pre_cmptd_coef_38}),
	.out_39_info_o({filtered_vec_39_ID,filtered_vec_39_factor,filtered_short_code_dot_prod_39,filtered_pre_cmptd_coef_39}),
	.out_40_info_o({filtered_vec_40_ID,filtered_vec_40_factor,filtered_short_code_dot_prod_40,filtered_pre_cmptd_coef_40}),
	.out_41_info_o({filtered_vec_41_ID,filtered_vec_41_factor,filtered_short_code_dot_prod_41,filtered_pre_cmptd_coef_41}),
	.out_42_info_o({filtered_vec_42_ID,filtered_vec_42_factor,filtered_short_code_dot_prod_42,filtered_pre_cmptd_coef_42}),
	.out_43_info_o({filtered_vec_43_ID,filtered_vec_43_factor,filtered_short_code_dot_prod_43,filtered_pre_cmptd_coef_43}),
	.out_44_info_o({filtered_vec_44_ID,filtered_vec_44_factor,filtered_short_code_dot_prod_44,filtered_pre_cmptd_coef_44}),
	.out_45_info_o({filtered_vec_45_ID,filtered_vec_45_factor,filtered_short_code_dot_prod_45,filtered_pre_cmptd_coef_45}),
	.out_46_info_o({filtered_vec_46_ID,filtered_vec_46_factor,filtered_short_code_dot_prod_46,filtered_pre_cmptd_coef_46}),
	.out_47_info_o({filtered_vec_47_ID,filtered_vec_47_factor,filtered_short_code_dot_prod_47,filtered_pre_cmptd_coef_47}),
	.out_48_info_o({filtered_vec_48_ID,filtered_vec_48_factor,filtered_short_code_dot_prod_48,filtered_pre_cmptd_coef_48}),
	.out_49_info_o({filtered_vec_49_ID,filtered_vec_49_factor,filtered_short_code_dot_prod_49,filtered_pre_cmptd_coef_49}),
	.out_50_info_o({filtered_vec_50_ID,filtered_vec_50_factor,filtered_short_code_dot_prod_50,filtered_pre_cmptd_coef_50}),
	.out_51_info_o({filtered_vec_51_ID,filtered_vec_51_factor,filtered_short_code_dot_prod_51,filtered_pre_cmptd_coef_51}),
	.out_52_info_o({filtered_vec_52_ID,filtered_vec_52_factor,filtered_short_code_dot_prod_52,filtered_pre_cmptd_coef_52}),
	.out_53_info_o({filtered_vec_53_ID,filtered_vec_53_factor,filtered_short_code_dot_prod_53,filtered_pre_cmptd_coef_53}),
	.out_54_info_o({filtered_vec_54_ID,filtered_vec_54_factor,filtered_short_code_dot_prod_54,filtered_pre_cmptd_coef_54}),
	.out_55_info_o({filtered_vec_55_ID,filtered_vec_55_factor,filtered_short_code_dot_prod_55,filtered_pre_cmptd_coef_55}),
	.out_56_info_o({filtered_vec_56_ID,filtered_vec_56_factor,filtered_short_code_dot_prod_56,filtered_pre_cmptd_coef_56}),
	.out_57_info_o({filtered_vec_57_ID,filtered_vec_57_factor,filtered_short_code_dot_prod_57,filtered_pre_cmptd_coef_57}),
	.out_58_info_o({filtered_vec_58_ID,filtered_vec_58_factor,filtered_short_code_dot_prod_58,filtered_pre_cmptd_coef_58}),
	.out_59_info_o({filtered_vec_59_ID,filtered_vec_59_factor,filtered_short_code_dot_prod_59,filtered_pre_cmptd_coef_59}),
	.out_60_info_o({filtered_vec_60_ID,filtered_vec_60_factor,filtered_short_code_dot_prod_60,filtered_pre_cmptd_coef_60}),
	.out_61_info_o({filtered_vec_61_ID,filtered_vec_61_factor,filtered_short_code_dot_prod_61,filtered_pre_cmptd_coef_61}),
	.out_62_info_o({filtered_vec_62_ID,filtered_vec_62_factor,filtered_short_code_dot_prod_62,filtered_pre_cmptd_coef_62}),
	.out_63_info_o({filtered_vec_63_ID,filtered_vec_63_factor,filtered_short_code_dot_prod_63,filtered_pre_cmptd_coef_63})	
    );

    assign filtered_vec_ID_vld = filtered_info_vld;
    assign filtered_vec_factor_vld = filtered_info_vld;
    assign filtered_short_code_dot_prod_vld = filtered_info_vld;
    assign filtered_pre_cmptd_coef_vld = filtered_info_vld;

///////////////////////////////////////////////////////////////////////

    wire   ID_fifo_0_rd_en;
    wire   ID_fifo_1_rd_en;
    wire   ID_fifo_2_rd_en;
    wire   ID_fifo_3_rd_en;
    wire   ID_fifo_4_rd_en;
    wire   ID_fifo_5_rd_en;
    wire   ID_fifo_6_rd_en;
    wire   ID_fifo_7_rd_en;
    wire   ID_fifo_8_rd_en;
    wire   ID_fifo_9_rd_en;	
    wire   ID_fifo_10_rd_en;
    wire   ID_fifo_11_rd_en;
    wire   ID_fifo_12_rd_en;
    wire   ID_fifo_13_rd_en;
    wire   ID_fifo_14_rd_en;
    wire   ID_fifo_15_rd_en;
    wire   ID_fifo_16_rd_en;
    wire   ID_fifo_17_rd_en;
    wire   ID_fifo_18_rd_en;
    wire   ID_fifo_19_rd_en;	
    wire   ID_fifo_20_rd_en;
    wire   ID_fifo_21_rd_en;
    wire   ID_fifo_22_rd_en;
    wire   ID_fifo_23_rd_en;
    wire   ID_fifo_24_rd_en;
    wire   ID_fifo_25_rd_en;
    wire   ID_fifo_26_rd_en;
    wire   ID_fifo_27_rd_en;
    wire   ID_fifo_28_rd_en;
    wire   ID_fifo_29_rd_en;	
    wire   ID_fifo_30_rd_en;
    wire   ID_fifo_31_rd_en;
    wire   ID_fifo_32_rd_en;
    wire   ID_fifo_33_rd_en;
    wire   ID_fifo_34_rd_en;
    wire   ID_fifo_35_rd_en;
    wire   ID_fifo_36_rd_en;
    wire   ID_fifo_37_rd_en;
    wire   ID_fifo_38_rd_en;
    wire   ID_fifo_39_rd_en;	
    wire   ID_fifo_40_rd_en;
    wire   ID_fifo_41_rd_en;
    wire   ID_fifo_42_rd_en;
    wire   ID_fifo_43_rd_en;
    wire   ID_fifo_44_rd_en;
    wire   ID_fifo_45_rd_en;
    wire   ID_fifo_46_rd_en;
    wire   ID_fifo_47_rd_en;
    wire   ID_fifo_48_rd_en;
    wire   ID_fifo_49_rd_en;	
    wire   ID_fifo_50_rd_en;
    wire   ID_fifo_51_rd_en;
    wire   ID_fifo_52_rd_en;
    wire   ID_fifo_53_rd_en;
    wire   ID_fifo_54_rd_en;
    wire   ID_fifo_55_rd_en;
    wire   ID_fifo_56_rd_en;
    wire   ID_fifo_57_rd_en;
    wire   ID_fifo_58_rd_en;
    wire   ID_fifo_59_rd_en;	
    wire   ID_fifo_60_rd_en;
    wire   ID_fifo_61_rd_en;
    wire   ID_fifo_62_rd_en;
    wire   ID_fifo_63_rd_en;

    wire   ID_fifo_0_wr_en;
    wire   ID_fifo_1_wr_en;
    wire   ID_fifo_2_wr_en;
    wire   ID_fifo_3_wr_en;
    wire   ID_fifo_4_wr_en;
    wire   ID_fifo_5_wr_en;
    wire   ID_fifo_6_wr_en;
    wire   ID_fifo_7_wr_en;
    wire   ID_fifo_8_wr_en;
    wire   ID_fifo_9_wr_en;	
    wire   ID_fifo_10_wr_en;
    wire   ID_fifo_11_wr_en;
    wire   ID_fifo_12_wr_en;
    wire   ID_fifo_13_wr_en;
    wire   ID_fifo_14_wr_en;
    wire   ID_fifo_15_wr_en;
    wire   ID_fifo_16_wr_en;
    wire   ID_fifo_17_wr_en;
    wire   ID_fifo_18_wr_en;
    wire   ID_fifo_19_wr_en;	
    wire   ID_fifo_20_wr_en;
    wire   ID_fifo_21_wr_en;
    wire   ID_fifo_22_wr_en;
    wire   ID_fifo_23_wr_en;
    wire   ID_fifo_24_wr_en;
    wire   ID_fifo_25_wr_en;
    wire   ID_fifo_26_wr_en;
    wire   ID_fifo_27_wr_en;
    wire   ID_fifo_28_wr_en;
    wire   ID_fifo_29_wr_en;	
    wire   ID_fifo_30_wr_en;
    wire   ID_fifo_31_wr_en;
    wire   ID_fifo_32_wr_en;
    wire   ID_fifo_33_wr_en;
    wire   ID_fifo_34_wr_en;
    wire   ID_fifo_35_wr_en;
    wire   ID_fifo_36_wr_en;
    wire   ID_fifo_37_wr_en;
    wire   ID_fifo_38_wr_en;
    wire   ID_fifo_39_wr_en;	
    wire   ID_fifo_40_wr_en;
    wire   ID_fifo_41_wr_en;
    wire   ID_fifo_42_wr_en;
    wire   ID_fifo_43_wr_en;
    wire   ID_fifo_44_wr_en;
    wire   ID_fifo_45_wr_en;
    wire   ID_fifo_46_wr_en;
    wire   ID_fifo_47_wr_en;
    wire   ID_fifo_48_wr_en;
    wire   ID_fifo_49_wr_en;	
    wire   ID_fifo_50_wr_en;
    wire   ID_fifo_51_wr_en;
    wire   ID_fifo_52_wr_en;
    wire   ID_fifo_53_wr_en;
    wire   ID_fifo_54_wr_en;
    wire   ID_fifo_55_wr_en;
    wire   ID_fifo_56_wr_en;
    wire   ID_fifo_57_wr_en;
    wire   ID_fifo_58_wr_en;
    wire   ID_fifo_59_wr_en;	
    wire   ID_fifo_60_wr_en;
    wire   ID_fifo_61_wr_en;
    wire   ID_fifo_62_wr_en;
    wire   ID_fifo_63_wr_en;

    wire   ID_fifo_0_empty;
    wire   ID_fifo_1_empty;
    wire   ID_fifo_2_empty;
    wire   ID_fifo_3_empty;
    wire   ID_fifo_4_empty;
    wire   ID_fifo_5_empty;
    wire   ID_fifo_6_empty;
    wire   ID_fifo_7_empty;
    wire   ID_fifo_8_empty;
    wire   ID_fifo_9_empty;	
    wire   ID_fifo_10_empty;
    wire   ID_fifo_11_empty;
    wire   ID_fifo_12_empty;
    wire   ID_fifo_13_empty;
    wire   ID_fifo_14_empty;
    wire   ID_fifo_15_empty;
    wire   ID_fifo_16_empty;
    wire   ID_fifo_17_empty;
    wire   ID_fifo_18_empty;
    wire   ID_fifo_19_empty;	
    wire   ID_fifo_20_empty;
    wire   ID_fifo_21_empty;
    wire   ID_fifo_22_empty;
    wire   ID_fifo_23_empty;
    wire   ID_fifo_24_empty;
    wire   ID_fifo_25_empty;
    wire   ID_fifo_26_empty;
    wire   ID_fifo_27_empty;
    wire   ID_fifo_28_empty;
    wire   ID_fifo_29_empty;	
    wire   ID_fifo_30_empty;
    wire   ID_fifo_31_empty;
    wire   ID_fifo_32_empty;
    wire   ID_fifo_33_empty;
    wire   ID_fifo_34_empty;
    wire   ID_fifo_35_empty;
    wire   ID_fifo_36_empty;
    wire   ID_fifo_37_empty;
    wire   ID_fifo_38_empty;
    wire   ID_fifo_39_empty;	
    wire   ID_fifo_40_empty;
    wire   ID_fifo_41_empty;
    wire   ID_fifo_42_empty;
    wire   ID_fifo_43_empty;
    wire   ID_fifo_44_empty;
    wire   ID_fifo_45_empty;
    wire   ID_fifo_46_empty;
    wire   ID_fifo_47_empty;
    wire   ID_fifo_48_empty;
    wire   ID_fifo_49_empty;	
    wire   ID_fifo_50_empty;
    wire   ID_fifo_51_empty;
    wire   ID_fifo_52_empty;
    wire   ID_fifo_53_empty;
    wire   ID_fifo_54_empty;
    wire   ID_fifo_55_empty;
    wire   ID_fifo_56_empty;
    wire   ID_fifo_57_empty;
    wire   ID_fifo_58_empty;
    wire   ID_fifo_59_empty;	
    wire   ID_fifo_60_empty;
    wire   ID_fifo_61_empty;
    wire   ID_fifo_62_empty;
    wire   ID_fifo_63_empty;

    wire   ID_fifo_0_full;
    wire   ID_fifo_1_full;
    wire   ID_fifo_2_full;
    wire   ID_fifo_3_full;
    wire   ID_fifo_4_full;
    wire   ID_fifo_5_full;
    wire   ID_fifo_6_full;
    wire   ID_fifo_7_full;
    wire   ID_fifo_8_full;
    wire   ID_fifo_9_full;	
    wire   ID_fifo_10_full;
    wire   ID_fifo_11_full;
    wire   ID_fifo_12_full;
    wire   ID_fifo_13_full;
    wire   ID_fifo_14_full;
    wire   ID_fifo_15_full;
    wire   ID_fifo_16_full;
    wire   ID_fifo_17_full;
    wire   ID_fifo_18_full;
    wire   ID_fifo_19_full;	
    wire   ID_fifo_20_full;
    wire   ID_fifo_21_full;
    wire   ID_fifo_22_full;
    wire   ID_fifo_23_full;
    wire   ID_fifo_24_full;
    wire   ID_fifo_25_full;
    wire   ID_fifo_26_full;
    wire   ID_fifo_27_full;
    wire   ID_fifo_28_full;
    wire   ID_fifo_29_full;	
    wire   ID_fifo_30_full;
    wire   ID_fifo_31_full;
    wire   ID_fifo_32_full;
    wire   ID_fifo_33_full;
    wire   ID_fifo_34_full;
    wire   ID_fifo_35_full;
    wire   ID_fifo_36_full;
    wire   ID_fifo_37_full;
    wire   ID_fifo_38_full;
    wire   ID_fifo_39_full;	
    wire   ID_fifo_40_full;
    wire   ID_fifo_41_full;
    wire   ID_fifo_42_full;
    wire   ID_fifo_43_full;
    wire   ID_fifo_44_full;
    wire   ID_fifo_45_full;
    wire   ID_fifo_46_full;
    wire   ID_fifo_47_full;
    wire   ID_fifo_48_full;
    wire   ID_fifo_49_full;	
    wire   ID_fifo_50_full;
    wire   ID_fifo_51_full;
    wire   ID_fifo_52_full;
    wire   ID_fifo_53_full;
    wire   ID_fifo_54_full;
    wire   ID_fifo_55_full;
    wire   ID_fifo_56_full;
    wire   ID_fifo_57_full;
    wire   ID_fifo_58_full;
    wire   ID_fifo_59_full;	
    wire   ID_fifo_60_full;
    wire   ID_fifo_61_full;
    wire   ID_fifo_62_full;
    wire   ID_fifo_63_full;

    wire   [15:0] hbm_vec_0_ID; 
    wire   [15:0] hbm_vec_1_ID; 
    wire   [15:0] hbm_vec_2_ID; 
    wire   [15:0] hbm_vec_3_ID; 
    wire   [15:0] hbm_vec_4_ID; 
    wire   [15:0] hbm_vec_5_ID; 
    wire   [15:0] hbm_vec_6_ID; 
    wire   [15:0] hbm_vec_7_ID; 
    wire   [15:0] hbm_vec_8_ID; 
    wire   [15:0] hbm_vec_9_ID; 
    wire   [15:0] hbm_vec_10_ID; 
    wire   [15:0] hbm_vec_11_ID; 
    wire   [15:0] hbm_vec_12_ID; 
    wire   [15:0] hbm_vec_13_ID; 
    wire   [15:0] hbm_vec_14_ID; 
    wire   [15:0] hbm_vec_15_ID; 
    wire   [15:0] hbm_vec_16_ID; 
    wire   [15:0] hbm_vec_17_ID; 
    wire   [15:0] hbm_vec_18_ID; 
    wire   [15:0] hbm_vec_19_ID; 
    wire   [15:0] hbm_vec_20_ID; 
    wire   [15:0] hbm_vec_21_ID; 
    wire   [15:0] hbm_vec_22_ID; 
    wire   [15:0] hbm_vec_23_ID; 
    wire   [15:0] hbm_vec_24_ID; 
    wire   [15:0] hbm_vec_25_ID; 
    wire   [15:0] hbm_vec_26_ID; 
    wire   [15:0] hbm_vec_27_ID; 
    wire   [15:0] hbm_vec_28_ID; 
    wire   [15:0] hbm_vec_29_ID; 
    wire   [15:0] hbm_vec_30_ID; 
    wire   [15:0] hbm_vec_31_ID; 
    wire   [15:0] hbm_vec_32_ID; 
    wire   [15:0] hbm_vec_33_ID; 
    wire   [15:0] hbm_vec_34_ID; 
    wire   [15:0] hbm_vec_35_ID; 
    wire   [15:0] hbm_vec_36_ID; 
    wire   [15:0] hbm_vec_37_ID; 
    wire   [15:0] hbm_vec_38_ID; 
    wire   [15:0] hbm_vec_39_ID; 
    wire   [15:0] hbm_vec_40_ID; 
    wire   [15:0] hbm_vec_41_ID; 
    wire   [15:0] hbm_vec_42_ID; 
    wire   [15:0] hbm_vec_43_ID; 
    wire   [15:0] hbm_vec_44_ID; 
    wire   [15:0] hbm_vec_45_ID; 
    wire   [15:0] hbm_vec_46_ID; 
    wire   [15:0] hbm_vec_47_ID; 
    wire   [15:0] hbm_vec_48_ID; 
    wire   [15:0] hbm_vec_49_ID; 
    wire   [15:0] hbm_vec_50_ID; 
    wire   [15:0] hbm_vec_51_ID; 
    wire   [15:0] hbm_vec_52_ID; 
    wire   [15:0] hbm_vec_53_ID; 
    wire   [15:0] hbm_vec_54_ID; 
    wire   [15:0] hbm_vec_55_ID; 
    wire   [15:0] hbm_vec_56_ID; 
    wire   [15:0] hbm_vec_57_ID; 
    wire   [15:0] hbm_vec_58_ID; 
    wire   [15:0] hbm_vec_59_ID; 
    wire   [15:0] hbm_vec_60_ID; 
    wire   [15:0] hbm_vec_61_ID; 
    wire   [15:0] hbm_vec_62_ID; 
    wire   [15:0] hbm_vec_63_ID;

    wire   [31:0] hbm_vec_ID_sel;

    wire   [15:0] hbm_vec_0_1_ID; 
    wire   [15:0] hbm_vec_2_3_ID; 
    wire   [15:0] hbm_vec_4_5_ID; 
    wire   [15:0] hbm_vec_6_7_ID; 
    wire   [15:0] hbm_vec_8_9_ID; 
    wire   [15:0] hbm_vec_10_11_ID; 
    wire   [15:0] hbm_vec_12_13_ID; 
    wire   [15:0] hbm_vec_14_15_ID; 
    wire   [15:0] hbm_vec_16_17_ID; 
    wire   [15:0] hbm_vec_18_19_ID; 
    wire   [15:0] hbm_vec_20_21_ID; 
    wire   [15:0] hbm_vec_22_23_ID; 
    wire   [15:0] hbm_vec_24_25_ID; 
    wire   [15:0] hbm_vec_26_27_ID; 
    wire   [15:0] hbm_vec_28_29_ID; 
    wire   [15:0] hbm_vec_30_31_ID; 
    wire   [15:0] hbm_vec_32_33_ID; 
    wire   [15:0] hbm_vec_34_35_ID; 
    wire   [15:0] hbm_vec_36_37_ID; 
    wire   [15:0] hbm_vec_38_39_ID; 
    wire   [15:0] hbm_vec_40_41_ID; 
    wire   [15:0] hbm_vec_42_43_ID; 
    wire   [15:0] hbm_vec_44_45_ID; 
    wire   [15:0] hbm_vec_46_47_ID; 
    wire   [15:0] hbm_vec_48_49_ID; 
    wire   [15:0] hbm_vec_50_51_ID; 
    wire   [15:0] hbm_vec_52_53_ID; 
    wire   [15:0] hbm_vec_54_55_ID; 
    wire   [15:0] hbm_vec_56_57_ID; 
    wire   [15:0] hbm_vec_58_59_ID; 
    wire   [15:0] hbm_vec_60_61_ID; 
    wire   [15:0] hbm_vec_62_63_ID;

    // input  [63:0] HBM00_AXI_0_araddr;
    // input  [1:0] HBM00_AXI_0_arburst;
    // input  [3:0] HBM00_AXI_0_arcache;
    // input  [6:0] HBM00_AXI_0_arid;
    // input  [7:0] HBM00_AXI_0_arlen;
    // input  HBM00_AXI_0_arlock;
    // input  [2:0] HBM00_AXI_0_arprot;
    // output HBM00_AXI_0_arready;
    // input  [2:0] HBM00_AXI_0_arsize;
    // input  [10:0] HBM00_AXI_0_aruser;
    // input  HBM00_AXI_0_arvalid;
    // input  [63:0] HBM00_AXI_0_awaddr;
    // input  [1:0] HBM00_AXI_0_awburst;
    // input  [3:0] HBM00_AXI_0_awcache;
    // input  [6:0] HBM00_AXI_0_awid;
    // input  [7:0] HBM00_AXI_0_awlen;
    // input  HBM00_AXI_0_awlock;
    // input  [2:0] HBM00_AXI_0_awprot;
    // output HBM00_AXI_0_awready;
    // input  [2:0] HBM00_AXI_0_awsize;
    // input  [10:0] HBM00_AXI_0_awuser;
    // input  HBM00_AXI_0_awvalid;
    // output [6:0] HBM00_AXI_0_bid;
    // input  HBM00_AXI_0_bready;
    // output [1:0] HBM00_AXI_0_bresp;
    // output [15:0] HBM00_AXI_0_buser;
    // output HBM00_AXI_0_bvalid;
    // output [255:0] HBM00_AXI_0_rdata;
    // output [6:0] HBM00_AXI_0_rid;
    // output HBM00_AXI_0_rlast;
    // input  HBM00_AXI_0_rready;
    // output [1:0] HBM00_AXI_0_rresp;
    // output HBM00_AXI_0_rvalid;
    // input  [255:0] HBM00_AXI_0_wdata;
    // input  HBM00_AXI_0_wlast;
    // output HBM00_AXI_0_wready;
    // input  [31:0] HBM00_AXI_0_wstrb;
    // input  HBM00_AXI_0_wvalid;

    // wire   [63:0] HBM00_AXI_0_araddr;
    // wire   [7:0] HBM00_AXI_0_arlen;
    // wire   HBM00_AXI_0_arvalid;
    // wire   HBM00_AXI_0_arready;
	
    // wire   [255:0] HBM00_AXI_0_rdata;
    // wire   HBM00_AXI_0_rlast;
    // wire   HBM00_AXI_0_rvalid;
    // wire   HBM00_AXI_0_rready;
	
    wire   hbm_aclk;

    wire   hbm_rd_init;
	wire   hbm_chan_rd_end;
	wire   filter_fifo_empty_for_hbm;
	wire   ID_fifo_empty;

	wire   buffered_cluster_id_for_HBM_rd_en;
    wire   base_addr_vec_num_en;
	wire   hbm_chan_rd_end_clr;
	wire   [1:0] hbm_chan_rd_mode;
	wire   hbm_chan_rd_init;
	wire   no_more_data_for_hbm;		
	wire   hbm_rd_end;
	wire   buffered_cluster_id_cnt_en;
	wire   buffered_cluster_id_cnt_clr;

    wire   [31:0] hbm_chan_rd_end_set;
    reg    [31:0] hbm_chan_rd_end_reg;

    wire   [7:0] buffered_cluster_id_cnt;

    wire   [15:0] buffered_cluster_id_for_HBM;

    wire   [31:0] cluster_base_addr_for_HBM;
    wire   [15:0] cluster_vec_num_for_HBM;

    reg    [31:0] cluster_0_base_addr;
    reg    [31:0] cluster_1_base_addr;
    reg    [31:0] cluster_2_base_addr;
    reg    [31:0] cluster_3_base_addr;
    reg    [31:0] cluster_4_base_addr;
    reg    [31:0] cluster_5_base_addr;
    reg    [31:0] cluster_6_base_addr;
    reg    [31:0] cluster_7_base_addr;
    reg    [31:0] cluster_8_base_addr;
    reg    [31:0] cluster_9_base_addr;
    reg    [31:0] cluster_10_base_addr;
    reg    [31:0] cluster_11_base_addr;
    reg    [31:0] cluster_12_base_addr;
    reg    [31:0] cluster_13_base_addr;
    reg    [31:0] cluster_14_base_addr;
    reg    [31:0] cluster_15_base_addr;
    reg    [31:0] cluster_16_base_addr;
    reg    [31:0] cluster_17_base_addr;
    reg    [31:0] cluster_18_base_addr;
    reg    [31:0] cluster_19_base_addr;
    reg    [31:0] cluster_20_base_addr;
    reg    [31:0] cluster_21_base_addr;
    reg    [31:0] cluster_22_base_addr;
    reg    [31:0] cluster_23_base_addr;
    reg    [31:0] cluster_24_base_addr;
    reg    [31:0] cluster_25_base_addr;
    reg    [31:0] cluster_26_base_addr;
    reg    [31:0] cluster_27_base_addr;
    reg    [31:0] cluster_28_base_addr;
    reg    [31:0] cluster_29_base_addr;
    reg    [31:0] cluster_30_base_addr;
    reg    [31:0] cluster_31_base_addr;

    wire   [31:0] filtered_cluster_0_base_addr;
    wire   [31:0] filtered_cluster_1_base_addr;
    wire   [31:0] filtered_cluster_2_base_addr;
    wire   [31:0] filtered_cluster_3_base_addr;
    wire   [31:0] filtered_cluster_4_base_addr;
    wire   [31:0] filtered_cluster_5_base_addr;
    wire   [31:0] filtered_cluster_6_base_addr;
    wire   [31:0] filtered_cluster_7_base_addr;
    wire   [31:0] filtered_cluster_8_base_addr;
    wire   [31:0] filtered_cluster_9_base_addr;
    wire   [31:0] filtered_cluster_10_base_addr;
    wire   [31:0] filtered_cluster_11_base_addr;
    wire   [31:0] filtered_cluster_12_base_addr;
    wire   [31:0] filtered_cluster_13_base_addr;
    wire   [31:0] filtered_cluster_14_base_addr;
    wire   [31:0] filtered_cluster_15_base_addr;
    wire   [31:0] filtered_cluster_16_base_addr;
    wire   [31:0] filtered_cluster_17_base_addr;
    wire   [31:0] filtered_cluster_18_base_addr;
    wire   [31:0] filtered_cluster_19_base_addr;
    wire   [31:0] filtered_cluster_20_base_addr;
    wire   [31:0] filtered_cluster_21_base_addr;
    wire   [31:0] filtered_cluster_22_base_addr;
    wire   [31:0] filtered_cluster_23_base_addr;
    wire   [31:0] filtered_cluster_24_base_addr;
    wire   [31:0] filtered_cluster_25_base_addr;
    wire   [31:0] filtered_cluster_26_base_addr;
    wire   [31:0] filtered_cluster_27_base_addr;
    wire   [31:0] filtered_cluster_28_base_addr;
    wire   [31:0] filtered_cluster_29_base_addr;
    wire   [31:0] filtered_cluster_30_base_addr;
    wire   [31:0] filtered_cluster_31_base_addr;
	
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[0] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[0])
		     begin
                hbm_chan_rd_end_reg[0] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[1] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[1])
		     begin
                hbm_chan_rd_end_reg[1] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[2] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[2])
		     begin
                hbm_chan_rd_end_reg[2] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[3] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[3])
		     begin
                hbm_chan_rd_end_reg[3] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[4] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[4])
		     begin
                hbm_chan_rd_end_reg[4] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[5] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[5])
		     begin
                hbm_chan_rd_end_reg[5] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[6] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[6])
		     begin
                hbm_chan_rd_end_reg[6] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[7] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[7])
		     begin
                hbm_chan_rd_end_reg[7] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[8] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[8])
		     begin
                hbm_chan_rd_end_reg[8] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[9] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[9])
		     begin
                hbm_chan_rd_end_reg[9] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[10] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[10])
		     begin
                hbm_chan_rd_end_reg[10] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[11] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[11])
		     begin
                hbm_chan_rd_end_reg[11] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[12] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[12])
		     begin
                hbm_chan_rd_end_reg[12] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[13] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[13])
		     begin
                hbm_chan_rd_end_reg[13] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[14] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[14])
		     begin
                hbm_chan_rd_end_reg[14] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[15] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[15])
		     begin
                hbm_chan_rd_end_reg[15] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[16] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[16])
		     begin
                hbm_chan_rd_end_reg[16] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[17] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[17])
		     begin
                hbm_chan_rd_end_reg[17] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[18] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[18])
		     begin
                hbm_chan_rd_end_reg[18] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[19] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[19])
		     begin
                hbm_chan_rd_end_reg[19] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[20] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[20])
		     begin
                hbm_chan_rd_end_reg[20] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[21] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[21])
		     begin
                hbm_chan_rd_end_reg[21] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[22] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[22])
		     begin
                hbm_chan_rd_end_reg[22] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[23] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[23])
		     begin
                hbm_chan_rd_end_reg[23] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[24] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[24])
		     begin
                hbm_chan_rd_end_reg[24] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[25] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[25])
		     begin
                hbm_chan_rd_end_reg[25] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[26] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[26])
		     begin
                hbm_chan_rd_end_reg[26] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[27] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[27])
		     begin
                hbm_chan_rd_end_reg[27] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[28] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[28])
		     begin
                hbm_chan_rd_end_reg[28] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[29] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[29])
		     begin
                hbm_chan_rd_end_reg[29] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[30] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[30])
		     begin
                hbm_chan_rd_end_reg[30] <= 1'b1;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(hbm_chan_rd_end_clr)
             begin
			    hbm_chan_rd_end_reg[31] <= 1'b0;
			 end
          else if(hbm_chan_rd_end_set[31])
		     begin
                hbm_chan_rd_end_reg[31] <= 1'b1;
			 end
       end
	   
    assign hbm_chan_rd_end = & hbm_chan_rd_end_reg;

    assign ID_fifo_empty = (ID_fifo_0_empty  & ID_fifo_1_empty  & ID_fifo_2_empty  & ID_fifo_3_empty
                       	  & ID_fifo_4_empty  & ID_fifo_5_empty  & ID_fifo_6_empty  & ID_fifo_7_empty
                          & ID_fifo_8_empty  & ID_fifo_9_empty  & ID_fifo_10_empty & ID_fifo_11_empty
                          & ID_fifo_12_empty & ID_fifo_13_empty & ID_fifo_14_empty & ID_fifo_15_empty
                          & ID_fifo_16_empty & ID_fifo_17_empty & ID_fifo_18_empty & ID_fifo_19_empty	
                          & ID_fifo_20_empty & ID_fifo_21_empty & ID_fifo_22_empty & ID_fifo_23_empty
                          & ID_fifo_24_empty & ID_fifo_25_empty & ID_fifo_26_empty & ID_fifo_27_empty
                          & ID_fifo_28_empty & ID_fifo_29_empty & ID_fifo_30_empty & ID_fifo_31_empty
                          & ID_fifo_32_empty & ID_fifo_33_empty & ID_fifo_34_empty & ID_fifo_35_empty
                          & ID_fifo_36_empty & ID_fifo_37_empty & ID_fifo_38_empty & ID_fifo_39_empty	
                          & ID_fifo_40_empty & ID_fifo_41_empty & ID_fifo_42_empty & ID_fifo_43_empty
                          & ID_fifo_44_empty & ID_fifo_45_empty & ID_fifo_46_empty & ID_fifo_47_empty
                          & ID_fifo_48_empty & ID_fifo_49_empty	& ID_fifo_50_empty & ID_fifo_51_empty
                          & ID_fifo_52_empty & ID_fifo_53_empty & ID_fifo_54_empty & ID_fifo_55_empty
                          & ID_fifo_56_empty & ID_fifo_57_empty & ID_fifo_58_empty & ID_fifo_59_empty	
                          & ID_fifo_60_empty & ID_fifo_61_empty & ID_fifo_62_empty & ID_fifo_63_empty);

Async_FIFO_D64_B1_wrapper inst_filter_fifo_for_HBM (
    .FIFO_READ_0_empty(filter_fifo_empty_for_hbm),
    .FIFO_READ_0_rd_data(),
    .FIFO_READ_0_rd_en(filter_fifo_rd_en_for_hbm),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(1'b1),
    .FIFO_WRITE_0_wr_en(filtered_data_rd_end),
    .data_count_0(),
    .rd_clk_0(hbm_clk_i),
    .rd_rst_busy_0(),
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .wr_rst_busy_0()
	);

cnt_8b inst_buffered_cluster_id_cnt (
    .CLK(hbm_clk_i),    // input wire CLK
    .CE(buffered_cluster_id_cnt_en),      // input wire CE
    .SCLR(buffered_cluster_id_cnt_clr),  // input wire SCLR
    .Q(buffered_cluster_id_cnt)        // output wire [7 : 0] Q
    );    

HBM_rd_ctrl inst_HBM_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
	.EXACT_NUM_i(8'h04),
	.APROX_NUM_i(8'h1a),
    .hbm_rd_init_i(),
	.hbm_chan_rd_end_i(hbm_chan_rd_end),
	.filter_fifo_empty_i(filter_fifo_empty_for_hbm),
	.ID_fifo_empty_i(ID_fifo_empty),
	.cluster_id_rd_en_o(buffered_cluster_id_for_HBM_rd_en),
	.base_addr_en_o(base_addr_en),
	.hbm_chan_rd_end_clr_o(hbm_chan_rd_end_clr),	
	.hbm_chan_rd_mode_o(hbm_chan_rd_mode),
	.hbm_chan_rd_init_o(hbm_chan_rd_init),
	.no_more_data_o(no_more_data_for_hbm),
	.hbm_rd_end_o(),
	.cluster_id_cnt_en_o(buffered_cluster_id_cnt_en),
	.cluster_id_cnt_clr_o(buffered_cluster_id_cnt_clr),
	.filter_fifo_rd_en_o(filter_fifo_rd_en_for_hbm)
    );

hbm_chan_rd_ctrl inst_chan_0_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num	
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_0_base_addr),
    .vec_ID_i(hbm_vec_0_1_ID[15:6]),	
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_0_full,short_code_fifo_0_full,factor_fifo_0_full}),
	.wr_fifo_1_full_i({long_code_fifo_1_full,short_code_fifo_1_full,factor_fifo_1_full}),
	.rd_fifo_0_empty_i(ID_fifo_0_empty),
	.rd_fifo_1_empty_i(ID_fifo_1_empty),
	.fifo_0_wr_en_o({long_code_fifo_0_wr_en,short_code_fifo_0_wr_en,factor_fifo_0_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_1_wr_en,short_code_fifo_1_wr_en,factor_fifo_1_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_0_rd_en),
	.fifo_1_rd_en_o(ID_fifo_1_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[0]),
	.rd_addr_rdy_i(HBM00_AXI_0_arready),
	.rd_addr_vld_o(HBM00_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM00_AXI_0_araddr),
	.AXI_rd_length_o(HBM00_AXI_0_arlen),
	.rd_data_vld_i(HBM00_AXI_0_rvalid),
	.rd_data_last_i(HBM00_AXI_0_rlast),
	.rd_data_rdy_o(HBM00_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[0])	
    );
hbm_chan_rd_ctrl inst_chan_1_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
	.filtered_base_addr_i(filtered_cluster_1_base_addr),
    .vec_ID_i(hbm_vec_2_3_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_2_full,short_code_fifo_2_full,factor_fifo_2_full}),
	.wr_fifo_1_full_i({long_code_fifo_3_full,short_code_fifo_3_full,factor_fifo_3_full}),
	.rd_fifo_0_empty_i(ID_fifo_2_empty),
	.rd_fifo_1_empty_i(ID_fifo_3_empty),
	.fifo_0_wr_en_o({long_code_fifo_2_wr_en,short_code_fifo_2_wr_en,factor_fifo_2_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_3_wr_en,short_code_fifo_3_wr_en,factor_fifo_3_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_2_rd_en),
	.fifo_1_rd_en_o(ID_fifo_3_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[1]),	
	.rd_addr_rdy_i(HBM01_AXI_0_arready),
	.rd_addr_vld_o(HBM01_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM01_AXI_0_araddr),
	.AXI_rd_length_o(HBM01_AXI_0_arlen),	
	.rd_data_vld_i(HBM01_AXI_0_rvalid),
	.rd_data_last_i(HBM01_AXI_0_rlast),
	.rd_data_rdy_o(HBM01_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[1])	
    );
hbm_chan_rd_ctrl inst_chan_2_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_2_base_addr),
    .vec_ID_i(hbm_vec_4_5_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_4_full,short_code_fifo_4_full,factor_fifo_4_full}),
	.wr_fifo_1_full_i({long_code_fifo_5_full,short_code_fifo_5_full,factor_fifo_5_full}),
	.rd_fifo_0_empty_i(ID_fifo_4_empty),
	.rd_fifo_1_empty_i(ID_fifo_5_empty),
	.fifo_0_wr_en_o({long_code_fifo_4_wr_en,short_code_fifo_4_wr_en,factor_fifo_4_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_5_wr_en,short_code_fifo_5_wr_en,factor_fifo_5_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_4_rd_en),
	.fifo_1_rd_en_o(ID_fifo_5_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[2]),	
	.rd_addr_rdy_i(HBM02_AXI_0_arready),
	.rd_addr_vld_o(HBM02_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM02_AXI_0_araddr),
	.AXI_rd_length_o(HBM02_AXI_0_arlen),	
	.rd_data_vld_i(HBM02_AXI_0_rvalid),
	.rd_data_last_i(HBM02_AXI_0_rlast),
	.rd_data_rdy_o(HBM02_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[2])	
    );
hbm_chan_rd_ctrl inst_chan_3_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_3_base_addr),	
    .vec_ID_i(hbm_vec_6_7_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_6_full,short_code_fifo_6_full,factor_fifo_6_full}),
	.wr_fifo_1_full_i({long_code_fifo_7_full,short_code_fifo_7_full,factor_fifo_7_full}),
	.rd_fifo_0_empty_i(ID_fifo_6_empty),
	.rd_fifo_1_empty_i(ID_fifo_7_empty),
	.fifo_0_wr_en_o({long_code_fifo_6_wr_en,short_code_fifo_6_wr_en,factor_fifo_6_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_7_wr_en,short_code_fifo_7_wr_en,factor_fifo_7_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_6_rd_en),
	.fifo_1_rd_en_o(ID_fifo_7_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[3]),	
	.rd_addr_rdy_i(HBM03_AXI_0_arready),
	.rd_addr_vld_o(HBM03_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM03_AXI_0_araddr),
	.AXI_rd_length_o(HBM03_AXI_0_arlen),	
	.rd_data_vld_i(HBM03_AXI_0_rvalid),
	.rd_data_last_i(HBM03_AXI_0_rlast),
	.rd_data_rdy_o(HBM03_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[3])	
    );
hbm_chan_rd_ctrl inst_chan_4_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_4_base_addr),
    .vec_ID_i(hbm_vec_8_9_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_8_full,short_code_fifo_8_full,factor_fifo_8_full}),
	.wr_fifo_1_full_i({long_code_fifo_9_full,short_code_fifo_9_full,factor_fifo_9_full}),
	.rd_fifo_0_empty_i(ID_fifo_8_empty),
	.rd_fifo_1_empty_i(ID_fifo_9_empty),
	.fifo_0_wr_en_o({long_code_fifo_8_wr_en,short_code_fifo_8_wr_en,factor_fifo_8_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_9_wr_en,short_code_fifo_9_wr_en,factor_fifo_9_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_8_rd_en),
	.fifo_1_rd_en_o(ID_fifo_9_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[4]),	
	.rd_addr_rdy_i(HBM04_AXI_0_arready),
	.rd_addr_vld_o(HBM04_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM04_AXI_0_araddr),
	.AXI_rd_length_o(HBM04_AXI_0_arlen),	
	.rd_data_vld_i(HBM04_AXI_0_rvalid),
	.rd_data_last_i(HBM04_AXI_0_rlast),
	.rd_data_rdy_o(HBM04_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[4])	
    );
hbm_chan_rd_ctrl inst_chan_5_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_5_base_addr),
    .vec_ID_i(hbm_vec_10_11_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_10_full,short_code_fifo_10_full,factor_fifo_10_full}),
	.wr_fifo_1_full_i({long_code_fifo_11_full,short_code_fifo_11_full,factor_fifo_11_full}),
	.rd_fifo_0_empty_i(ID_fifo_10_empty),
	.rd_fifo_1_empty_i(ID_fifo_11_empty),
	.fifo_0_wr_en_o({long_code_fifo_10_wr_en,short_code_fifo_10_wr_en,factor_fifo_10_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_11_wr_en,short_code_fifo_11_wr_en,factor_fifo_11_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_10_rd_en),
	.fifo_1_rd_en_o(ID_fifo_11_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[5]),	
	.rd_addr_rdy_i(HBM05_AXI_0_arready),
	.rd_addr_vld_o(HBM05_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM05_AXI_0_araddr),
	.AXI_rd_length_o(HBM05_AXI_0_arlen),	
	.rd_data_vld_i(HBM05_AXI_0_rvalid),
	.rd_data_last_i(HBM05_AXI_0_rlast),
	.rd_data_rdy_o(HBM05_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[5])	
    );
hbm_chan_rd_ctrl inst_chan_6_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_6_base_addr),
    .vec_ID_i(hbm_vec_12_13_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_12_full,short_code_fifo_12_full,factor_fifo_12_full}),
	.wr_fifo_1_full_i({long_code_fifo_13_full,short_code_fifo_13_full,factor_fifo_13_full}),
	.rd_fifo_0_empty_i(ID_fifo_12_empty),
	.rd_fifo_1_empty_i(ID_fifo_13_empty),
	.fifo_0_wr_en_o({long_code_fifo_12_wr_en,short_code_fifo_12_wr_en,factor_fifo_12_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_13_wr_en,short_code_fifo_13_wr_en,factor_fifo_13_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_12_rd_en),
	.fifo_1_rd_en_o(ID_fifo_13_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[6]),	
	.rd_addr_rdy_i(HBM06_AXI_0_arready),
	.rd_addr_vld_o(HBM06_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM06_AXI_0_araddr),
	.AXI_rd_length_o(HBM06_AXI_0_arlen),	
	.rd_data_vld_i(HBM06_AXI_0_rvalid),
	.rd_data_last_i(HBM06_AXI_0_rlast),
	.rd_data_rdy_o(HBM06_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[6])	
    );
hbm_chan_rd_ctrl inst_chan_7_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num	
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_7_base_addr),
    .vec_ID_i(hbm_vec_14_15_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_14_full,short_code_fifo_14_full,factor_fifo_14_full}),
	.wr_fifo_1_full_i({long_code_fifo_15_full,short_code_fifo_15_full,factor_fifo_15_full}),
	.rd_fifo_0_empty_i(ID_fifo_14_empty),
	.rd_fifo_1_empty_i(ID_fifo_15_empty),
	.fifo_0_wr_en_o({long_code_fifo_14_wr_en,short_code_fifo_14_wr_en,factor_fifo_14_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_15_wr_en,short_code_fifo_15_wr_en,factor_fifo_15_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_14_rd_en),
	.fifo_1_rd_en_o(ID_fifo_15_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[7]),	
	.rd_addr_rdy_i(HBM07_AXI_0_arready),
	.rd_addr_vld_o(HBM07_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM07_AXI_0_araddr),
	.AXI_rd_length_o(HBM07_AXI_0_arlen),	
	.rd_data_vld_i(HBM07_AXI_0_rvalid),
	.rd_data_last_i(HBM07_AXI_0_rlast),
	.rd_data_rdy_o(HBM07_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[7])	
    );
hbm_chan_rd_ctrl inst_chan_8_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num	
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_8_base_addr),
    .vec_ID_i(hbm_vec_16_17_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_16_full,short_code_fifo_16_full,factor_fifo_16_full}),
	.wr_fifo_1_full_i({long_code_fifo_17_full,short_code_fifo_17_full,factor_fifo_17_full}),
	.rd_fifo_0_empty_i(ID_fifo_16_empty),
	.rd_fifo_1_empty_i(ID_fifo_17_empty),
	.fifo_0_wr_en_o({long_code_fifo_16_wr_en,short_code_fifo_16_wr_en,factor_fifo_16_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_17_wr_en,short_code_fifo_17_wr_en,factor_fifo_17_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_16_rd_en),
	.fifo_1_rd_en_o(ID_fifo_17_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[8]),	
	.rd_addr_rdy_i(HBM08_AXI_0_arready),
	.rd_addr_vld_o(HBM08_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM08_AXI_0_araddr),
	.AXI_rd_length_o(HBM08_AXI_0_arlen),	
	.rd_data_vld_i(HBM08_AXI_0_rvalid),
	.rd_data_last_i(HBM08_AXI_0_rlast),
	.rd_data_rdy_o(HBM08_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[8])	
    );
hbm_chan_rd_ctrl inst_chan_9_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_9_base_addr),
    .vec_ID_i(hbm_vec_18_19_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_18_full,short_code_fifo_18_full,factor_fifo_18_full}),
	.wr_fifo_1_full_i({long_code_fifo_19_full,short_code_fifo_19_full,factor_fifo_19_full}),
	.rd_fifo_0_empty_i(ID_fifo_18_empty),
	.rd_fifo_1_empty_i(ID_fifo_19_empty),
	.fifo_0_wr_en_o({long_code_fifo_18_wr_en,short_code_fifo_18_wr_en,factor_fifo_18_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_19_wr_en,short_code_fifo_19_wr_en,factor_fifo_19_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_18_rd_en),
	.fifo_1_rd_en_o(ID_fifo_19_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[9]),	
	.rd_addr_rdy_i(HBM09_AXI_0_arready),
	.rd_addr_vld_o(HBM09_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM09_AXI_0_araddr),
	.AXI_rd_length_o(HBM09_AXI_0_arlen),	
	.rd_data_vld_i(HBM09_AXI_0_rvalid),
	.rd_data_last_i(HBM09_AXI_0_rlast),
	.rd_data_rdy_o(HBM09_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[9])	
    );	
hbm_chan_rd_ctrl inst_chan_10_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_10_base_addr),
    .vec_ID_i(hbm_vec_20_21_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_20_full,short_code_fifo_20_full,factor_fifo_20_full}),
	.wr_fifo_1_full_i({long_code_fifo_21_full,short_code_fifo_21_full,factor_fifo_21_full}),
	.rd_fifo_0_empty_i(ID_fifo_20_empty),
	.rd_fifo_1_empty_i(ID_fifo_21_empty),
	.fifo_0_wr_en_o({long_code_fifo_20_wr_en,short_code_fifo_20_wr_en,factor_fifo_20_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_21_wr_en,short_code_fifo_21_wr_en,factor_fifo_21_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_20_rd_en),
	.fifo_1_rd_en_o(ID_fifo_21_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[10]),	
	.rd_addr_rdy_i(HBM10_AXI_0_arready),
	.rd_addr_vld_o(HBM10_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM10_AXI_0_araddr),
	.AXI_rd_length_o(HBM10_AXI_0_arlen),	
	.rd_data_vld_i(HBM10_AXI_0_rvalid),
	.rd_data_last_i(HBM10_AXI_0_rlast),
	.rd_data_rdy_o(HBM10_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[10])	
    );
hbm_chan_rd_ctrl inst_chan_11_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_11_base_addr),
    .vec_ID_i(hbm_vec_22_23_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_22_full,short_code_fifo_22_full,factor_fifo_22_full}),
	.wr_fifo_1_full_i({long_code_fifo_23_full,short_code_fifo_23_full,factor_fifo_23_full}),
	.rd_fifo_0_empty_i(ID_fifo_22_empty),
	.rd_fifo_1_empty_i(ID_fifo_23_empty),
	.fifo_0_wr_en_o({long_code_fifo_22_wr_en,short_code_fifo_22_wr_en,factor_fifo_22_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_23_wr_en,short_code_fifo_23_wr_en,factor_fifo_23_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_22_rd_en),
	.fifo_1_rd_en_o(ID_fifo_23_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[11]),	
	.rd_addr_rdy_i(HBM11_AXI_0_arready),
	.rd_addr_vld_o(HBM11_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM11_AXI_0_araddr),
	.AXI_rd_length_o(HBM11_AXI_0_arlen),	
	.rd_data_vld_i(HBM11_AXI_0_rvalid),
	.rd_data_last_i(HBM11_AXI_0_rlast),
	.rd_data_rdy_o(HBM11_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[11])	
    );
hbm_chan_rd_ctrl inst_chan_12_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_12_base_addr),
    .vec_ID_i(hbm_vec_24_25_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_24_full,short_code_fifo_24_full,factor_fifo_24_full}),
	.wr_fifo_1_full_i({long_code_fifo_25_full,short_code_fifo_25_full,factor_fifo_25_full}),
	.rd_fifo_0_empty_i(ID_fifo_24_empty),
	.rd_fifo_1_empty_i(ID_fifo_25_empty),
	.fifo_0_wr_en_o({long_code_fifo_24_wr_en,short_code_fifo_24_wr_en,factor_fifo_24_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_25_wr_en,short_code_fifo_25_wr_en,factor_fifo_25_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_24_rd_en),
	.fifo_1_rd_en_o(ID_fifo_25_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[12]),	
	.rd_addr_rdy_i(HBM12_AXI_0_arready),
	.rd_addr_vld_o(HBM12_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM12_AXI_0_araddr),
	.AXI_rd_length_o(HBM12_AXI_0_arlen),	
	.rd_data_vld_i(HBM12_AXI_0_rvalid),
	.rd_data_last_i(HBM12_AXI_0_rlast),
	.rd_data_rdy_o(HBM12_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[12])	
    );
hbm_chan_rd_ctrl inst_chan_13_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_13_base_addr),	
    .vec_ID_i(hbm_vec_26_27_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_26_full,short_code_fifo_26_full,factor_fifo_26_full}),
	.wr_fifo_1_full_i({long_code_fifo_27_full,short_code_fifo_27_full,factor_fifo_27_full}),
	.rd_fifo_0_empty_i(ID_fifo_26_empty),
	.rd_fifo_1_empty_i(ID_fifo_27_empty),
	.fifo_0_wr_en_o({long_code_fifo_26_wr_en,short_code_fifo_26_wr_en,factor_fifo_26_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_27_wr_en,short_code_fifo_27_wr_en,factor_fifo_27_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_26_rd_en),
	.fifo_1_rd_en_o(ID_fifo_27_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[13]),	
	.rd_addr_rdy_i(HBM13_AXI_0_arready),
	.rd_addr_vld_o(HBM13_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM13_AXI_0_araddr),
	.AXI_rd_length_o(HBM13_AXI_0_arlen),	
	.rd_data_vld_i(HBM13_AXI_0_rvalid),
	.rd_data_last_i(HBM13_AXI_0_rlast),
	.rd_data_rdy_o(HBM13_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[13])	
    );
hbm_chan_rd_ctrl inst_chan_14_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_14_base_addr),	
    .vec_ID_i(hbm_vec_28_29_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_28_full,short_code_fifo_28_full,factor_fifo_28_full}),
	.wr_fifo_1_full_i({long_code_fifo_29_full,short_code_fifo_29_full,factor_fifo_29_full}),
	.rd_fifo_0_empty_i(ID_fifo_28_empty),
	.rd_fifo_1_empty_i(ID_fifo_29_empty),
	.fifo_0_wr_en_o({long_code_fifo_28_wr_en,short_code_fifo_28_wr_en,factor_fifo_28_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_29_wr_en,short_code_fifo_29_wr_en,factor_fifo_29_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_28_rd_en),
	.fifo_1_rd_en_o(ID_fifo_29_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[14]),	
	.rd_addr_rdy_i(HBM14_AXI_0_arready),
	.rd_addr_vld_o(HBM14_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM14_AXI_0_araddr),
	.AXI_rd_length_o(HBM14_AXI_0_arlen),	
	.rd_data_vld_i(HBM14_AXI_0_rvalid),
	.rd_data_last_i(HBM14_AXI_0_rlast),
	.rd_data_rdy_o(HBM14_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[14])	
    );
hbm_chan_rd_ctrl inst_chan_15_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_15_base_addr),	
    .vec_ID_i(hbm_vec_30_31_ID[15:6]),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_30_full,short_code_fifo_30_full,factor_fifo_30_full}),
	.wr_fifo_1_full_i({long_code_fifo_31_full,short_code_fifo_31_full,factor_fifo_31_full}),
	.rd_fifo_0_empty_i(ID_fifo_30_empty),
	.rd_fifo_1_empty_i(ID_fifo_31_empty),
	.fifo_0_wr_en_o({long_code_fifo_30_wr_en,short_code_fifo_30_wr_en,factor_fifo_30_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_31_wr_en,short_code_fifo_31_wr_en,factor_fifo_31_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_30_rd_en),
	.fifo_1_rd_en_o(ID_fifo_31_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[15]),	
	.rd_addr_rdy_i(HBM15_AXI_0_arready),
	.rd_addr_vld_o(HBM15_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM15_AXI_0_araddr),
	.AXI_rd_length_o(HBM15_AXI_0_arlen),	
	.rd_data_vld_i(HBM15_AXI_0_rvalid),
	.rd_data_last_i(HBM15_AXI_0_rlast),
	.rd_data_rdy_o(HBM15_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[15])	
    );
hbm_chan_rd_ctrl inst_chan_16_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_16_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_32_full,short_code_fifo_32_full,factor_fifo_32_full}),
	.wr_fifo_1_full_i({long_code_fifo_33_full,short_code_fifo_33_full,factor_fifo_33_full}),
	.rd_fifo_0_empty_i(ID_fifo_32_empty),
	.rd_fifo_1_empty_i(ID_fifo_33_empty),
	.fifo_0_wr_en_o({long_code_fifo_32_wr_en,short_code_fifo_32_wr_en,factor_fifo_32_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_33_wr_en,short_code_fifo_33_wr_en,factor_fifo_33_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_32_rd_en),
	.fifo_1_rd_en_o(ID_fifo_33_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[16]),	
	.rd_addr_rdy_i(HBM16_AXI_0_arready),
	.rd_addr_vld_o(HBM16_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM16_AXI_0_araddr),
	.AXI_rd_length_o(HBM16_AXI_0_arlen),	
	.rd_data_vld_i(HBM16_AXI_0_rvalid),
	.rd_data_last_i(HBM16_AXI_0_rlast),
	.rd_data_rdy_o(HBM16_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[16])	
    );
hbm_chan_rd_ctrl inst_chan_17_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_17_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_34_full,short_code_fifo_34_full,factor_fifo_34_full}),
	.wr_fifo_1_full_i({long_code_fifo_35_full,short_code_fifo_35_full,factor_fifo_35_full}),
	.rd_fifo_0_empty_i(ID_fifo_34_empty),
	.rd_fifo_1_empty_i(ID_fifo_35_empty),
	.fifo_0_wr_en_o({long_code_fifo_34_wr_en,short_code_fifo_34_wr_en,factor_fifo_34_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_35_wr_en,short_code_fifo_35_wr_en,factor_fifo_35_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_34_rd_en),
	.fifo_1_rd_en_o(ID_fifo_35_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[17]),	
	.rd_addr_rdy_i(HBM17_AXI_0_arready),
	.rd_addr_vld_o(HBM17_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM17_AXI_0_araddr),
	.AXI_rd_length_o(HBM17_AXI_0_arlen),	
	.rd_data_vld_i(HBM17_AXI_0_rvalid),
	.rd_data_last_i(HBM17_AXI_0_rlast),
	.rd_data_rdy_o(HBM17_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[17])	
    );
hbm_chan_rd_ctrl inst_chan_18_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_18_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_36_full,short_code_fifo_36_full,factor_fifo_36_full}),
	.wr_fifo_1_full_i({long_code_fifo_37_full,short_code_fifo_37_full,factor_fifo_37_full}),
	.rd_fifo_0_empty_i(ID_fifo_36_empty),
	.rd_fifo_1_empty_i(ID_fifo_37_empty),
	.fifo_0_wr_en_o({long_code_fifo_36_wr_en,short_code_fifo_36_wr_en,factor_fifo_36_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_37_wr_en,short_code_fifo_37_wr_en,factor_fifo_37_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_36_rd_en),
	.fifo_1_rd_en_o(ID_fifo_37_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[18]),	
	.rd_addr_rdy_i(HBM18_AXI_0_arready),
	.rd_addr_vld_o(HBM18_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM18_AXI_0_araddr),
	.AXI_rd_length_o(HBM18_AXI_0_arlen),	
	.rd_data_vld_i(HBM18_AXI_0_rvalid),
	.rd_data_last_i(HBM18_AXI_0_rlast),
	.rd_data_rdy_o(HBM18_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[18])	
    );
hbm_chan_rd_ctrl inst_chan_19_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_19_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_38_full,short_code_fifo_38_full,factor_fifo_38_full}),
	.wr_fifo_1_full_i({long_code_fifo_39_full,short_code_fifo_39_full,factor_fifo_39_full}),
	.rd_fifo_0_empty_i(ID_fifo_38_empty),
	.rd_fifo_1_empty_i(ID_fifo_39_empty),
	.fifo_0_wr_en_o({long_code_fifo_38_wr_en,short_code_fifo_38_wr_en,factor_fifo_38_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_39_wr_en,short_code_fifo_39_wr_en,factor_fifo_39_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_38_rd_en),
	.fifo_1_rd_en_o(ID_fifo_39_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[19]),	
	.rd_addr_rdy_i(HBM19_AXI_0_arready),
	.rd_addr_vld_o(HBM19_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM19_AXI_0_araddr),
	.AXI_rd_length_o(HBM19_AXI_0_arlen),	
	.rd_data_vld_i(HBM19_AXI_0_rvalid),
	.rd_data_last_i(HBM19_AXI_0_rlast),
	.rd_data_rdy_o(HBM19_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[19])	
    );	
hbm_chan_rd_ctrl inst_chan_20_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_20_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_40_full,short_code_fifo_40_full,factor_fifo_40_full}),
	.wr_fifo_1_full_i({long_code_fifo_41_full,short_code_fifo_41_full,factor_fifo_41_full}),
	.rd_fifo_0_empty_i(ID_fifo_40_empty),
	.rd_fifo_1_empty_i(ID_fifo_41_empty),
	.fifo_0_wr_en_o({long_code_fifo_40_wr_en,short_code_fifo_40_wr_en,factor_fifo_40_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_41_wr_en,short_code_fifo_41_wr_en,factor_fifo_41_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_40_rd_en),
	.fifo_1_rd_en_o(ID_fifo_41_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[20]),	
	.rd_addr_rdy_i(HBM20_AXI_0_arready),
	.rd_addr_vld_o(HBM20_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM20_AXI_0_araddr),
	.AXI_rd_length_o(HBM20_AXI_0_arlen),	
	.rd_data_vld_i(HBM20_AXI_0_rvalid),
	.rd_data_last_i(HBM20_AXI_0_rlast),
	.rd_data_rdy_o(HBM20_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[20])	
    );
hbm_chan_rd_ctrl inst_chan_21_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_21_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_42_full,short_code_fifo_42_full,factor_fifo_42_full}),
	.wr_fifo_1_full_i({long_code_fifo_43_full,short_code_fifo_43_full,factor_fifo_43_full}),
	.rd_fifo_0_empty_i(ID_fifo_42_empty),
	.rd_fifo_1_empty_i(ID_fifo_43_empty),
	.fifo_0_wr_en_o({long_code_fifo_42_wr_en,short_code_fifo_42_wr_en,factor_fifo_42_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_43_wr_en,short_code_fifo_43_wr_en,factor_fifo_43_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_42_rd_en),
	.fifo_1_rd_en_o(ID_fifo_43_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[21]),	
	.rd_addr_rdy_i(HBM21_AXI_0_arready),
	.rd_addr_vld_o(HBM21_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM21_AXI_0_araddr),
	.AXI_rd_length_o(HBM21_AXI_0_arlen),	
	.rd_data_vld_i(HBM21_AXI_0_rvalid),
	.rd_data_last_i(HBM21_AXI_0_rlast),
	.rd_data_rdy_o(HBM21_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[21])	
    );
hbm_chan_rd_ctrl inst_chan_22_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_22_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_44_full,short_code_fifo_44_full,factor_fifo_44_full}),
	.wr_fifo_1_full_i({long_code_fifo_45_full,short_code_fifo_45_full,factor_fifo_45_full}),
	.rd_fifo_0_empty_i(ID_fifo_44_empty),
	.rd_fifo_1_empty_i(ID_fifo_45_empty),
	.fifo_0_wr_en_o({long_code_fifo_44_wr_en,short_code_fifo_44_wr_en,factor_fifo_44_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_45_wr_en,short_code_fifo_45_wr_en,factor_fifo_45_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_44_rd_en),
	.fifo_1_rd_en_o(ID_fifo_45_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[22]),	
	.rd_addr_rdy_i(HBM22_AXI_0_arready),
	.rd_addr_vld_o(HBM22_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM22_AXI_0_araddr),
	.AXI_rd_length_o(HBM22_AXI_0_arlen),	
	.rd_data_vld_i(HBM22_AXI_0_rvalid),
	.rd_data_last_i(HBM22_AXI_0_rlast),
	.rd_data_rdy_o(HBM22_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[22])	
    );
hbm_chan_rd_ctrl inst_chan_23_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_23_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_46_full,short_code_fifo_46_full,factor_fifo_46_full}),
	.wr_fifo_1_full_i({long_code_fifo_47_full,short_code_fifo_47_full,factor_fifo_47_full}),
	.rd_fifo_0_empty_i(ID_fifo_46_empty),
	.rd_fifo_1_empty_i(ID_fifo_47_empty),
	.fifo_0_wr_en_o({long_code_fifo_46_wr_en,short_code_fifo_46_wr_en,factor_fifo_46_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_47_wr_en,short_code_fifo_47_wr_en,factor_fifo_47_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_46_rd_en),
	.fifo_1_rd_en_o(ID_fifo_47_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[23]),
	.rd_addr_rdy_i(HBM23_AXI_0_arready),
	.rd_addr_vld_o(HBM23_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM23_AXI_0_araddr),
	.AXI_rd_length_o(HBM23_AXI_0_arlen),	
	.rd_data_vld_i(HBM23_AXI_0_rvalid),
	.rd_data_last_i(HBM23_AXI_0_rlast),
	.rd_data_rdy_o(HBM23_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[23])	
    );
hbm_chan_rd_ctrl inst_chan_24_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),
    .filtered_base_addr_i(filtered_cluster_24_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_48_full,short_code_fifo_48_full,factor_fifo_48_full}),
	.wr_fifo_1_full_i({long_code_fifo_49_full,short_code_fifo_49_full,factor_fifo_49_full}),
	.rd_fifo_0_empty_i(ID_fifo_48_empty),
	.rd_fifo_1_empty_i(ID_fifo_49_empty),
	.fifo_0_wr_en_o({long_code_fifo_48_wr_en,short_code_fifo_48_wr_en,factor_fifo_48_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_49_wr_en,short_code_fifo_49_wr_en,factor_fifo_49_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_48_rd_en),
	.fifo_1_rd_en_o(ID_fifo_49_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[24]),	
	.rd_addr_rdy_i(HBM24_AXI_0_arready),
	.rd_addr_vld_o(HBM24_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM24_AXI_0_araddr),
	.AXI_rd_length_o(HBM24_AXI_0_arlen),	
	.rd_data_vld_i(HBM24_AXI_0_rvalid),
	.rd_data_last_i(HBM24_AXI_0_rlast),
	.rd_data_rdy_o(HBM24_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[24])	
    );
hbm_chan_rd_ctrl inst_chan_25_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_25_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_50_full,short_code_fifo_50_full,factor_fifo_50_full}),
	.wr_fifo_1_full_i({long_code_fifo_51_full,short_code_fifo_51_full,factor_fifo_51_full}),
	.rd_fifo_0_empty_i(ID_fifo_50_empty),
	.rd_fifo_1_empty_i(ID_fifo_51_empty),
	.fifo_0_wr_en_o({long_code_fifo_50_wr_en,short_code_fifo_50_wr_en,factor_fifo_50_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_51_wr_en,short_code_fifo_51_wr_en,factor_fifo_51_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_50_rd_en),
	.fifo_1_rd_en_o(ID_fifo_51_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[25]),	
	.rd_addr_rdy_i(HBM25_AXI_0_arready),
	.rd_addr_vld_o(HBM25_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM25_AXI_0_araddr),
	.AXI_rd_length_o(HBM25_AXI_0_arlen),	
	.rd_data_vld_i(HBM25_AXI_0_rvalid),
	.rd_data_last_i(HBM25_AXI_0_rlast),
	.rd_data_rdy_o(HBM25_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[25])	
    );
hbm_chan_rd_ctrl inst_chan_26_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_26_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_52_full,short_code_fifo_52_full,factor_fifo_52_full}),
	.wr_fifo_1_full_i({long_code_fifo_53_full,short_code_fifo_53_full,factor_fifo_53_full}),
	.rd_fifo_0_empty_i(ID_fifo_52_empty),
	.rd_fifo_1_empty_i(ID_fifo_53_empty),
	.fifo_0_wr_en_o({long_code_fifo_52_wr_en,short_code_fifo_52_wr_en,factor_fifo_52_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_53_wr_en,short_code_fifo_53_wr_en,factor_fifo_53_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_52_rd_en),
	.fifo_1_rd_en_o(ID_fifo_53_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[26]),	
	.rd_addr_rdy_i(HBM26_AXI_0_arready),
	.rd_addr_vld_o(HBM26_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM26_AXI_0_araddr),
	.AXI_rd_length_o(HBM26_AXI_0_arlen),	
	.rd_data_vld_i(HBM26_AXI_0_rvalid),
	.rd_data_last_i(HBM26_AXI_0_rlast),
	.rd_data_rdy_o(HBM26_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[26])	
    );
hbm_chan_rd_ctrl inst_chan_27_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_27_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_54_full,short_code_fifo_54_full,factor_fifo_54_full}),
	.wr_fifo_1_full_i({long_code_fifo_55_full,short_code_fifo_55_full,factor_fifo_55_full}),
	.rd_fifo_0_empty_i(ID_fifo_54_empty),
	.rd_fifo_1_empty_i(ID_fifo_55_empty),
	.fifo_0_wr_en_o({long_code_fifo_54_wr_en,short_code_fifo_54_wr_en,factor_fifo_54_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_55_wr_en,short_code_fifo_55_wr_en,factor_fifo_55_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_54_rd_en),
	.fifo_1_rd_en_o(ID_fifo_55_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[27]),	
	.rd_addr_rdy_i(HBM27_AXI_0_arready),
	.rd_addr_vld_o(HBM27_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM27_AXI_0_araddr),
	.AXI_rd_length_o(HBM27_AXI_0_arlen),	
	.rd_data_vld_i(HBM27_AXI_0_rvalid),
	.rd_data_last_i(HBM27_AXI_0_rlast),
	.rd_data_rdy_o(HBM27_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[27])	
    );
hbm_chan_rd_ctrl inst_chan_28_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_28_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_56_full,short_code_fifo_56_full,factor_fifo_56_full}),
	.wr_fifo_1_full_i({long_code_fifo_57_full,short_code_fifo_57_full,factor_fifo_57_full}),
	.rd_fifo_0_empty_i(ID_fifo_56_empty),
	.rd_fifo_1_empty_i(ID_fifo_57_empty),
	.fifo_0_wr_en_o({long_code_fifo_56_wr_en,short_code_fifo_56_wr_en,factor_fifo_56_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_57_wr_en,short_code_fifo_57_wr_en,factor_fifo_57_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_56_rd_en),
	.fifo_1_rd_en_o(ID_fifo_57_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[28]),	
	.rd_addr_rdy_i(HBM28_AXI_0_arready),
	.rd_addr_vld_o(HBM28_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM28_AXI_0_araddr),
	.AXI_rd_length_o(HBM28_AXI_0_arlen),	
	.rd_data_vld_i(HBM28_AXI_0_rvalid),
	.rd_data_last_i(HBM28_AXI_0_rlast),
	.rd_data_rdy_o(HBM28_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[28])	
    );
hbm_chan_rd_ctrl inst_chan_29_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_29_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_58_full,short_code_fifo_58_full,factor_fifo_58_full}),
	.wr_fifo_1_full_i({long_code_fifo_59_full,short_code_fifo_59_full,factor_fifo_59_full}),
	.rd_fifo_0_empty_i(ID_fifo_58_empty),
	.rd_fifo_1_empty_i(ID_fifo_59_empty),
	.fifo_0_wr_en_o({long_code_fifo_58_wr_en,short_code_fifo_58_wr_en,factor_fifo_58_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_59_wr_en,short_code_fifo_59_wr_en,factor_fifo_59_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_58_rd_en),
	.fifo_1_rd_en_o(ID_fifo_59_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[29]),	
	.rd_addr_rdy_i(HBM29_AXI_0_arready),
	.rd_addr_vld_o(HBM29_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM29_AXI_0_araddr),
	.AXI_rd_length_o(HBM29_AXI_0_arlen),	
	.rd_data_vld_i(HBM29_AXI_0_rvalid),
	.rd_data_last_i(HBM29_AXI_0_rlast),
	.rd_data_rdy_o(HBM29_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[29])	
    );		
hbm_chan_rd_ctrl inst_chan_30_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num		
    .coef_2_i(),// coef_2 = pca_num		
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_30_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_60_full,short_code_fifo_60_full,factor_fifo_60_full}),
	.wr_fifo_1_full_i({long_code_fifo_61_full,short_code_fifo_61_full,factor_fifo_61_full}),
	.rd_fifo_0_empty_i(ID_fifo_60_empty),
	.rd_fifo_1_empty_i(ID_fifo_61_empty),
	.fifo_0_wr_en_o({long_code_fifo_60_wr_en,short_code_fifo_60_wr_en,factor_fifo_60_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_61_wr_en,short_code_fifo_61_wr_en,factor_fifo_61_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_60_rd_en),
	.fifo_1_rd_en_o(ID_fifo_61_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[30]),	
	.rd_addr_rdy_i(HBM30_AXI_0_arready),
	.rd_addr_vld_o(HBM30_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM30_AXI_0_araddr),
	.AXI_rd_length_o(HBM30_AXI_0_arlen),	
	.rd_data_vld_i(HBM30_AXI_0_rvalid),
	.rd_data_last_i(HBM30_AXI_0_rlast),
	.rd_data_rdy_o(HBM30_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[30])	
    );
hbm_chan_rd_ctrl inst_chan_31_rd_ctrl (
    .clk_i(hbm_clk_i),
	.rst_i(rst_i),
    .coef_0_i(),// coef_0 = 1 + 9 * pca_num
	.coef_1_i(),// coef_1 = 1 + pca_num	
    .coef_2_i(),// coef_2 = pca_num	
    .base_addr_i(cluster_base_addr_for_HBM),
	.vec_num_i(cluster_vec_num_for_HBM),	
    .filtered_base_addr_i(filtered_cluster_31_base_addr),		
    .chan_rd_mode_i(hbm_chan_rd_mode),
	.chan_rd_init_i(hbm_chan_rd_init),
	.no_more_data_i(no_more_data_for_hbm),
	.wr_fifo_0_full_i({long_code_fifo_62_full,short_code_fifo_62_full,factor_fifo_62_full}),
	.wr_fifo_1_full_i({long_code_fifo_63_full,short_code_fifo_63_full,factor_fifo_63_full}),
	.rd_fifo_0_empty_i(ID_fifo_62_empty),
	.rd_fifo_1_empty_i(ID_fifo_63_empty),
	.fifo_0_wr_en_o({long_code_fifo_62_wr_en,short_code_fifo_62_wr_en,factor_fifo_62_wr_en}),
	.fifo_1_wr_en_o({long_code_fifo_63_wr_en,short_code_fifo_63_wr_en,factor_fifo_63_wr_en}),
	.fifo_0_rd_en_o(ID_fifo_62_rd_en),
	.fifo_1_rd_en_o(ID_fifo_63_rd_en),
	.vec_ID_sel_o(hbm_vec_ID_sel[31]),	
	.rd_addr_rdy_i(HBM31_AXI_0_arready),
	.rd_addr_vld_o(HBM31_AXI_0_arvalid),
	.AXI_rd_addr_o(HBM31_AXI_0_araddr),
	.AXI_rd_length_o(HBM31_AXI_0_arlen),	
	.rd_data_vld_i(HBM31_AXI_0_rvalid),
	.rd_data_last_i(HBM31_AXI_0_rlast),
	.rd_data_rdy_o(HBM31_AXI_0_rready),
    .chan_rd_end_set_o(hbm_chan_rd_end_set[31])	
    );

Async_FIFO_D64_B16_wrapper inst_buffered_cluster_id_for_HBM (
    .FIFO_READ_0_empty(),
    .FIFO_READ_0_rd_data(buffered_cluster_id_for_HBM),
    .FIFO_READ_0_rd_en(buffered_cluster_id_for_HBM_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(selected_cluster_id),
    .FIFO_WRITE_0_wr_en(selected_cluster_id_vld),
    .data_count_0(),
    .rd_clk_0(hbm_clk_i),
    .rd_rst_busy_0(),
    .rst_0(1'b0),
    .wr_clk_0(clk_i),
    .wr_rst_busy_0()
	);

    // Latency = 1
DRAM_D8192_B32 inst_cluster_base_addr_for_HBM (
    .BRAM_PORTA_0_addr(13'h0000),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(32'h0000_0000),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(1'b0),
    .BRAM_PORTB_0_addr(buffered_cluster_id_for_HBM[12:0]),
    .BRAM_PORTB_0_clk(hbm_clk_i),
    .BRAM_PORTB_0_dout(cluster_base_addr_for_HBM),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

    // Latency = 1
DRAM_D8192_B16 inst_cluster_vec_num_for_HBM (
    .BRAM_PORTA_0_addr(13'h0000),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(16'h0000),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(1'b0),
    .BRAM_PORTB_0_addr(buffered_cluster_id_for_HBM[12:0]),
    .BRAM_PORTB_0_clk(hbm_clk_i),
    .BRAM_PORTB_0_dout(cluster_vec_num_for_HBM),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);

    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_0_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0000))
		     begin
                cluster_0_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_1_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0001))
		     begin
                cluster_1_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_2_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0010))
		     begin
                cluster_2_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_3_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0011))
		     begin
                cluster_3_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_4_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0100))
		     begin
                cluster_4_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_5_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0101))
		     begin
                cluster_5_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_6_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0110))
		     begin
                cluster_6_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_7_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_0111))
		     begin
                cluster_7_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_8_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1000))
		     begin
                cluster_8_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_9_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1001))
		     begin
                cluster_9_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_10_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1010))
		     begin
                cluster_10_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_11_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1011))
		     begin
                cluster_11_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_12_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1100))
		     begin
                cluster_12_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_13_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1101))
		     begin
                cluster_13_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_14_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1110))
		     begin
                cluster_14_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_15_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b0_1111))
		     begin
                cluster_15_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_16_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0000))
		     begin
                cluster_16_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_17_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0001))
		     begin
                cluster_17_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_18_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0010))
		     begin
                cluster_18_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_19_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0011))
		     begin
                cluster_19_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_20_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0100))
		     begin
                cluster_20_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_21_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0101))
		     begin
                cluster_21_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_22_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0110))
		     begin
                cluster_22_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_23_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_0111))
		     begin
                cluster_23_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_24_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1000))
		     begin
                cluster_24_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_25_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1001))
		     begin
                cluster_25_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_26_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1010))
		     begin
                cluster_26_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_27_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1011))
		     begin
                cluster_27_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_28_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1100))
		     begin
                cluster_28_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_29_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1101))
		     begin
                cluster_29_base_addr <= cluster_base_addr_for_HBM;
			 end
       end	   
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_30_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1110))
		     begin
                cluster_30_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
    always @(posedge hbm_clk_i) 
	   begin
          if(buffered_cluster_id_cnt_clr)
             begin
			    cluster_31_base_addr <= 32'h0000_0000;
			 end
          else if(base_addr_en & (buffered_cluster_id_cnt[4:0] == 5'b1_1111))
		     begin
                cluster_31_base_addr <= cluster_base_addr_for_HBM;
			 end
       end
	   
    assign ID_fifo_0_wr_en = filtered_info_vld[0];
    assign ID_fifo_1_wr_en = filtered_info_vld[1];
    assign ID_fifo_2_wr_en = filtered_info_vld[2];
    assign ID_fifo_3_wr_en = filtered_info_vld[3];
    assign ID_fifo_4_wr_en = filtered_info_vld[4];
    assign ID_fifo_5_wr_en = filtered_info_vld[5];
    assign ID_fifo_6_wr_en = filtered_info_vld[6];
    assign ID_fifo_7_wr_en = filtered_info_vld[7];
    assign ID_fifo_8_wr_en = filtered_info_vld[8];
    assign ID_fifo_9_wr_en = filtered_info_vld[9];	
    assign ID_fifo_10_wr_en = filtered_info_vld[10];
    assign ID_fifo_11_wr_en = filtered_info_vld[11];
    assign ID_fifo_12_wr_en = filtered_info_vld[12];
    assign ID_fifo_13_wr_en = filtered_info_vld[13];
    assign ID_fifo_14_wr_en = filtered_info_vld[14];
    assign ID_fifo_15_wr_en = filtered_info_vld[15];
    assign ID_fifo_16_wr_en = filtered_info_vld[16];
    assign ID_fifo_17_wr_en = filtered_info_vld[17];
    assign ID_fifo_18_wr_en = filtered_info_vld[18];
    assign ID_fifo_19_wr_en = filtered_info_vld[19];	
    assign ID_fifo_20_wr_en = filtered_info_vld[20];
    assign ID_fifo_21_wr_en = filtered_info_vld[21];
    assign ID_fifo_22_wr_en = filtered_info_vld[22];
    assign ID_fifo_23_wr_en = filtered_info_vld[23];
    assign ID_fifo_24_wr_en = filtered_info_vld[24];
    assign ID_fifo_25_wr_en = filtered_info_vld[25];
    assign ID_fifo_26_wr_en = filtered_info_vld[26];
    assign ID_fifo_27_wr_en = filtered_info_vld[27];
    assign ID_fifo_28_wr_en = filtered_info_vld[28];
    assign ID_fifo_29_wr_en = filtered_info_vld[29];	
    assign ID_fifo_30_wr_en = filtered_info_vld[30];
    assign ID_fifo_31_wr_en = filtered_info_vld[31];
    assign ID_fifo_32_wr_en = filtered_info_vld[32];
    assign ID_fifo_33_wr_en = filtered_info_vld[33];
    assign ID_fifo_34_wr_en = filtered_info_vld[34];
    assign ID_fifo_35_wr_en = filtered_info_vld[35];
    assign ID_fifo_36_wr_en = filtered_info_vld[36];
    assign ID_fifo_37_wr_en = filtered_info_vld[37];
    assign ID_fifo_38_wr_en = filtered_info_vld[38];
    assign ID_fifo_39_wr_en = filtered_info_vld[39];	
    assign ID_fifo_40_wr_en = filtered_info_vld[40];
    assign ID_fifo_41_wr_en = filtered_info_vld[41];
    assign ID_fifo_42_wr_en = filtered_info_vld[42];
    assign ID_fifo_43_wr_en = filtered_info_vld[43];
    assign ID_fifo_44_wr_en = filtered_info_vld[44];
    assign ID_fifo_45_wr_en = filtered_info_vld[45];
    assign ID_fifo_46_wr_en = filtered_info_vld[46];
    assign ID_fifo_47_wr_en = filtered_info_vld[47];
    assign ID_fifo_48_wr_en = filtered_info_vld[48];
    assign ID_fifo_49_wr_en = filtered_info_vld[49];	
    assign ID_fifo_50_wr_en = filtered_info_vld[50];
    assign ID_fifo_51_wr_en = filtered_info_vld[51];
    assign ID_fifo_52_wr_en = filtered_info_vld[52];
    assign ID_fifo_53_wr_en = filtered_info_vld[53];
    assign ID_fifo_54_wr_en = filtered_info_vld[54];
    assign ID_fifo_55_wr_en = filtered_info_vld[55];
    assign ID_fifo_56_wr_en = filtered_info_vld[56];
    assign ID_fifo_57_wr_en = filtered_info_vld[57];
    assign ID_fifo_58_wr_en = filtered_info_vld[58];
    assign ID_fifo_59_wr_en = filtered_info_vld[59];	
    assign ID_fifo_60_wr_en = filtered_info_vld[60];
    assign ID_fifo_61_wr_en = filtered_info_vld[61];
    assign ID_fifo_62_wr_en = filtered_info_vld[62];
    assign ID_fifo_63_wr_en = filtered_info_vld[63];

ID_between_HBM_and_PE inst_vec_ID_for_HBM (
    .rst_i(rst_i),
	.wr_clk_i(clk_i),
	.rd_clk_i(hbm_clk_i),
	.fifo_0_wr_en_i(ID_fifo_0_wr_en),
	.fifo_1_wr_en_i(ID_fifo_1_wr_en),
	.fifo_2_wr_en_i(ID_fifo_2_wr_en),
	.fifo_3_wr_en_i(ID_fifo_3_wr_en),
	.fifo_4_wr_en_i(ID_fifo_4_wr_en),
	.fifo_5_wr_en_i(ID_fifo_5_wr_en),
	.fifo_6_wr_en_i(ID_fifo_6_wr_en),
	.fifo_7_wr_en_i(ID_fifo_7_wr_en),
	.fifo_8_wr_en_i(ID_fifo_8_wr_en),
	.fifo_9_wr_en_i(ID_fifo_9_wr_en),
	.fifo_10_wr_en_i(ID_fifo_10_wr_en),
	.fifo_11_wr_en_i(ID_fifo_11_wr_en),
	.fifo_12_wr_en_i(ID_fifo_12_wr_en),
	.fifo_13_wr_en_i(ID_fifo_13_wr_en),
	.fifo_14_wr_en_i(ID_fifo_14_wr_en),
	.fifo_15_wr_en_i(ID_fifo_15_wr_en),
	.fifo_16_wr_en_i(ID_fifo_16_wr_en),
	.fifo_17_wr_en_i(ID_fifo_17_wr_en),
	.fifo_18_wr_en_i(ID_fifo_18_wr_en),
	.fifo_19_wr_en_i(ID_fifo_19_wr_en),
	.fifo_20_wr_en_i(ID_fifo_20_wr_en),
	.fifo_21_wr_en_i(ID_fifo_21_wr_en),
	.fifo_22_wr_en_i(ID_fifo_22_wr_en),
	.fifo_23_wr_en_i(ID_fifo_23_wr_en),
	.fifo_24_wr_en_i(ID_fifo_24_wr_en),
	.fifo_25_wr_en_i(ID_fifo_25_wr_en),
	.fifo_26_wr_en_i(ID_fifo_26_wr_en),
	.fifo_27_wr_en_i(ID_fifo_27_wr_en),
	.fifo_28_wr_en_i(ID_fifo_28_wr_en),
	.fifo_29_wr_en_i(ID_fifo_29_wr_en),
	.fifo_30_wr_en_i(ID_fifo_30_wr_en),
	.fifo_31_wr_en_i(ID_fifo_31_wr_en),
	.fifo_32_wr_en_i(ID_fifo_32_wr_en),
	.fifo_33_wr_en_i(ID_fifo_33_wr_en),
	.fifo_34_wr_en_i(ID_fifo_34_wr_en),
	.fifo_35_wr_en_i(ID_fifo_35_wr_en),
	.fifo_36_wr_en_i(ID_fifo_36_wr_en),
	.fifo_37_wr_en_i(ID_fifo_37_wr_en),
	.fifo_38_wr_en_i(ID_fifo_38_wr_en),
	.fifo_39_wr_en_i(ID_fifo_39_wr_en),
	.fifo_40_wr_en_i(ID_fifo_40_wr_en),
	.fifo_41_wr_en_i(ID_fifo_41_wr_en),
	.fifo_42_wr_en_i(ID_fifo_42_wr_en),
	.fifo_43_wr_en_i(ID_fifo_43_wr_en),
	.fifo_44_wr_en_i(ID_fifo_44_wr_en),
	.fifo_45_wr_en_i(ID_fifo_45_wr_en),
	.fifo_46_wr_en_i(ID_fifo_46_wr_en),
	.fifo_47_wr_en_i(ID_fifo_47_wr_en),
	.fifo_48_wr_en_i(ID_fifo_48_wr_en),
	.fifo_49_wr_en_i(ID_fifo_49_wr_en),
	.fifo_50_wr_en_i(ID_fifo_50_wr_en),
	.fifo_51_wr_en_i(ID_fifo_51_wr_en),
	.fifo_52_wr_en_i(ID_fifo_52_wr_en),
	.fifo_53_wr_en_i(ID_fifo_53_wr_en),
	.fifo_54_wr_en_i(ID_fifo_54_wr_en),
	.fifo_55_wr_en_i(ID_fifo_55_wr_en),
	.fifo_56_wr_en_i(ID_fifo_56_wr_en),
	.fifo_57_wr_en_i(ID_fifo_57_wr_en),
	.fifo_58_wr_en_i(ID_fifo_58_wr_en),
	.fifo_59_wr_en_i(ID_fifo_59_wr_en),
	.fifo_60_wr_en_i(ID_fifo_60_wr_en),
	.fifo_61_wr_en_i(ID_fifo_61_wr_en),
	.fifo_62_wr_en_i(ID_fifo_62_wr_en),
	.fifo_63_wr_en_i(ID_fifo_63_wr_en),
	.fifo_0_din_i(filtered_vec_0_ID[15:0]),
	.fifo_1_din_i(filtered_vec_1_ID[15:0]),
	.fifo_2_din_i(filtered_vec_2_ID[15:0]),
	.fifo_3_din_i(filtered_vec_3_ID[15:0]),
	.fifo_4_din_i(filtered_vec_4_ID[15:0]),
	.fifo_5_din_i(filtered_vec_5_ID[15:0]),
	.fifo_6_din_i(filtered_vec_6_ID[15:0]),
	.fifo_7_din_i(filtered_vec_7_ID[15:0]),
	.fifo_8_din_i(filtered_vec_8_ID[15:0]),
	.fifo_9_din_i(filtered_vec_9_ID[15:0]),
	.fifo_10_din_i(filtered_vec_10_ID[15:0]),
	.fifo_11_din_i(filtered_vec_11_ID[15:0]),
	.fifo_12_din_i(filtered_vec_12_ID[15:0]),
	.fifo_13_din_i(filtered_vec_13_ID[15:0]),
	.fifo_14_din_i(filtered_vec_14_ID[15:0]),
	.fifo_15_din_i(filtered_vec_15_ID[15:0]),
	.fifo_16_din_i(filtered_vec_16_ID[15:0]),
	.fifo_17_din_i(filtered_vec_17_ID[15:0]),
	.fifo_18_din_i(filtered_vec_18_ID[15:0]),
	.fifo_19_din_i(filtered_vec_19_ID[15:0]),
	.fifo_20_din_i(filtered_vec_20_ID[15:0]),
	.fifo_21_din_i(filtered_vec_21_ID[15:0]),
	.fifo_22_din_i(filtered_vec_22_ID[15:0]),
	.fifo_23_din_i(filtered_vec_23_ID[15:0]),
	.fifo_24_din_i(filtered_vec_24_ID[15:0]),
	.fifo_25_din_i(filtered_vec_25_ID[15:0]),
	.fifo_26_din_i(filtered_vec_26_ID[15:0]),
	.fifo_27_din_i(filtered_vec_27_ID[15:0]),
	.fifo_28_din_i(filtered_vec_28_ID[15:0]),
	.fifo_29_din_i(filtered_vec_29_ID[15:0]),
	.fifo_30_din_i(filtered_vec_30_ID[15:0]),
	.fifo_31_din_i(filtered_vec_31_ID[15:0]),
	.fifo_32_din_i(filtered_vec_32_ID[15:0]),
	.fifo_33_din_i(filtered_vec_33_ID[15:0]),
	.fifo_34_din_i(filtered_vec_34_ID[15:0]),
	.fifo_35_din_i(filtered_vec_35_ID[15:0]),
	.fifo_36_din_i(filtered_vec_36_ID[15:0]),
	.fifo_37_din_i(filtered_vec_37_ID[15:0]),
	.fifo_38_din_i(filtered_vec_38_ID[15:0]),
	.fifo_39_din_i(filtered_vec_39_ID[15:0]),
	.fifo_40_din_i(filtered_vec_40_ID[15:0]),
	.fifo_41_din_i(filtered_vec_41_ID[15:0]),
	.fifo_42_din_i(filtered_vec_42_ID[15:0]),
	.fifo_43_din_i(filtered_vec_43_ID[15:0]),
	.fifo_44_din_i(filtered_vec_44_ID[15:0]),
	.fifo_45_din_i(filtered_vec_45_ID[15:0]),
	.fifo_46_din_i(filtered_vec_46_ID[15:0]),
	.fifo_47_din_i(filtered_vec_47_ID[15:0]),
	.fifo_48_din_i(filtered_vec_48_ID[15:0]),
	.fifo_49_din_i(filtered_vec_49_ID[15:0]),
	.fifo_50_din_i(filtered_vec_50_ID[15:0]),
	.fifo_51_din_i(filtered_vec_51_ID[15:0]),
	.fifo_52_din_i(filtered_vec_52_ID[15:0]),
	.fifo_53_din_i(filtered_vec_53_ID[15:0]),
	.fifo_54_din_i(filtered_vec_54_ID[15:0]),
	.fifo_55_din_i(filtered_vec_55_ID[15:0]),
	.fifo_56_din_i(filtered_vec_56_ID[15:0]),
	.fifo_57_din_i(filtered_vec_57_ID[15:0]),
	.fifo_58_din_i(filtered_vec_58_ID[15:0]),
	.fifo_59_din_i(filtered_vec_59_ID[15:0]),
	.fifo_60_din_i(filtered_vec_60_ID[15:0]),
	.fifo_61_din_i(filtered_vec_61_ID[15:0]),
	.fifo_62_din_i(filtered_vec_62_ID[15:0]),
	.fifo_63_din_i(filtered_vec_63_ID[15:0]),
	.fifo_0_rd_en_i(ID_fifo_0_rd_en),
	.fifo_1_rd_en_i(ID_fifo_1_rd_en),
	.fifo_2_rd_en_i(ID_fifo_2_rd_en),
	.fifo_3_rd_en_i(ID_fifo_3_rd_en),
	.fifo_4_rd_en_i(ID_fifo_4_rd_en),
	.fifo_5_rd_en_i(ID_fifo_5_rd_en),
	.fifo_6_rd_en_i(ID_fifo_6_rd_en),
	.fifo_7_rd_en_i(ID_fifo_7_rd_en),
	.fifo_8_rd_en_i(ID_fifo_8_rd_en),
	.fifo_9_rd_en_i(ID_fifo_9_rd_en),
	.fifo_10_rd_en_i(ID_fifo_10_rd_en),
	.fifo_11_rd_en_i(ID_fifo_11_rd_en),
	.fifo_12_rd_en_i(ID_fifo_12_rd_en),
	.fifo_13_rd_en_i(ID_fifo_13_rd_en),
	.fifo_14_rd_en_i(ID_fifo_14_rd_en),
	.fifo_15_rd_en_i(ID_fifo_15_rd_en),
	.fifo_16_rd_en_i(ID_fifo_16_rd_en),
	.fifo_17_rd_en_i(ID_fifo_17_rd_en),
	.fifo_18_rd_en_i(ID_fifo_18_rd_en),
	.fifo_19_rd_en_i(ID_fifo_19_rd_en),
	.fifo_20_rd_en_i(ID_fifo_20_rd_en),
	.fifo_21_rd_en_i(ID_fifo_21_rd_en),
	.fifo_22_rd_en_i(ID_fifo_22_rd_en),
	.fifo_23_rd_en_i(ID_fifo_23_rd_en),
	.fifo_24_rd_en_i(ID_fifo_24_rd_en),
	.fifo_25_rd_en_i(ID_fifo_25_rd_en),
	.fifo_26_rd_en_i(ID_fifo_26_rd_en),
	.fifo_27_rd_en_i(ID_fifo_27_rd_en),
	.fifo_28_rd_en_i(ID_fifo_28_rd_en),
	.fifo_29_rd_en_i(ID_fifo_29_rd_en),
	.fifo_30_rd_en_i(ID_fifo_30_rd_en),
	.fifo_31_rd_en_i(ID_fifo_31_rd_en),
	.fifo_32_rd_en_i(ID_fifo_32_rd_en),
	.fifo_33_rd_en_i(ID_fifo_33_rd_en),
	.fifo_34_rd_en_i(ID_fifo_34_rd_en),
	.fifo_35_rd_en_i(ID_fifo_35_rd_en),
	.fifo_36_rd_en_i(ID_fifo_36_rd_en),
	.fifo_37_rd_en_i(ID_fifo_37_rd_en),
	.fifo_38_rd_en_i(ID_fifo_38_rd_en),
	.fifo_39_rd_en_i(ID_fifo_39_rd_en),
	.fifo_40_rd_en_i(ID_fifo_40_rd_en),
	.fifo_41_rd_en_i(ID_fifo_41_rd_en),
	.fifo_42_rd_en_i(ID_fifo_42_rd_en),
	.fifo_43_rd_en_i(ID_fifo_43_rd_en),
	.fifo_44_rd_en_i(ID_fifo_44_rd_en),
	.fifo_45_rd_en_i(ID_fifo_45_rd_en),
	.fifo_46_rd_en_i(ID_fifo_46_rd_en),
	.fifo_47_rd_en_i(ID_fifo_47_rd_en),
	.fifo_48_rd_en_i(ID_fifo_48_rd_en),
	.fifo_49_rd_en_i(ID_fifo_49_rd_en),
	.fifo_50_rd_en_i(ID_fifo_50_rd_en),
	.fifo_51_rd_en_i(ID_fifo_51_rd_en),
	.fifo_52_rd_en_i(ID_fifo_52_rd_en),
	.fifo_53_rd_en_i(ID_fifo_53_rd_en),
	.fifo_54_rd_en_i(ID_fifo_54_rd_en),
	.fifo_55_rd_en_i(ID_fifo_55_rd_en),
	.fifo_56_rd_en_i(ID_fifo_56_rd_en),
	.fifo_57_rd_en_i(ID_fifo_57_rd_en),
	.fifo_58_rd_en_i(ID_fifo_58_rd_en),
	.fifo_59_rd_en_i(ID_fifo_59_rd_en),
	.fifo_60_rd_en_i(ID_fifo_60_rd_en),
	.fifo_61_rd_en_i(ID_fifo_61_rd_en),
	.fifo_62_rd_en_i(ID_fifo_62_rd_en),
	.fifo_63_rd_en_i(ID_fifo_63_rd_en),
	.fifo_0_dout_o(hbm_vec_0_ID),
	.fifo_1_dout_o(hbm_vec_1_ID),
	.fifo_2_dout_o(hbm_vec_2_ID),
	.fifo_3_dout_o(hbm_vec_3_ID),
	.fifo_4_dout_o(hbm_vec_4_ID),
	.fifo_5_dout_o(hbm_vec_5_ID),
	.fifo_6_dout_o(hbm_vec_6_ID),
	.fifo_7_dout_o(hbm_vec_7_ID),
	.fifo_8_dout_o(hbm_vec_8_ID),
	.fifo_9_dout_o(hbm_vec_9_ID),
	.fifo_10_dout_o(hbm_vec_10_ID),
	.fifo_11_dout_o(hbm_vec_11_ID),
	.fifo_12_dout_o(hbm_vec_12_ID),
	.fifo_13_dout_o(hbm_vec_13_ID),
	.fifo_14_dout_o(hbm_vec_14_ID),
	.fifo_15_dout_o(hbm_vec_15_ID),
	.fifo_16_dout_o(hbm_vec_16_ID),
	.fifo_17_dout_o(hbm_vec_17_ID),
	.fifo_18_dout_o(hbm_vec_18_ID),
	.fifo_19_dout_o(hbm_vec_19_ID),
	.fifo_20_dout_o(hbm_vec_20_ID),
	.fifo_21_dout_o(hbm_vec_21_ID),
	.fifo_22_dout_o(hbm_vec_22_ID),
	.fifo_23_dout_o(hbm_vec_23_ID),
	.fifo_24_dout_o(hbm_vec_24_ID),
	.fifo_25_dout_o(hbm_vec_25_ID),
	.fifo_26_dout_o(hbm_vec_26_ID),
	.fifo_27_dout_o(hbm_vec_27_ID),
	.fifo_28_dout_o(hbm_vec_28_ID),
	.fifo_29_dout_o(hbm_vec_29_ID),
	.fifo_30_dout_o(hbm_vec_30_ID),
	.fifo_31_dout_o(hbm_vec_31_ID),
	.fifo_32_dout_o(hbm_vec_32_ID),
	.fifo_33_dout_o(hbm_vec_33_ID),
	.fifo_34_dout_o(hbm_vec_34_ID),
	.fifo_35_dout_o(hbm_vec_35_ID),
	.fifo_36_dout_o(hbm_vec_36_ID),
	.fifo_37_dout_o(hbm_vec_37_ID),
	.fifo_38_dout_o(hbm_vec_38_ID),
	.fifo_39_dout_o(hbm_vec_39_ID),
	.fifo_40_dout_o(hbm_vec_40_ID),
	.fifo_41_dout_o(hbm_vec_41_ID),
	.fifo_42_dout_o(hbm_vec_42_ID),
	.fifo_43_dout_o(hbm_vec_43_ID),
	.fifo_44_dout_o(hbm_vec_44_ID),
	.fifo_45_dout_o(hbm_vec_45_ID),
	.fifo_46_dout_o(hbm_vec_46_ID),
	.fifo_47_dout_o(hbm_vec_47_ID),
	.fifo_48_dout_o(hbm_vec_48_ID),
	.fifo_49_dout_o(hbm_vec_49_ID),
	.fifo_50_dout_o(hbm_vec_50_ID),
	.fifo_51_dout_o(hbm_vec_51_ID),
	.fifo_52_dout_o(hbm_vec_52_ID),
	.fifo_53_dout_o(hbm_vec_53_ID),
	.fifo_54_dout_o(hbm_vec_54_ID),
	.fifo_55_dout_o(hbm_vec_55_ID),
	.fifo_56_dout_o(hbm_vec_56_ID),
	.fifo_57_dout_o(hbm_vec_57_ID),
	.fifo_58_dout_o(hbm_vec_58_ID),
	.fifo_59_dout_o(hbm_vec_59_ID),
	.fifo_60_dout_o(hbm_vec_60_ID),
	.fifo_61_dout_o(hbm_vec_61_ID),
	.fifo_62_dout_o(hbm_vec_62_ID),
	.fifo_63_dout_o(hbm_vec_63_ID),
	.fifo_0_full_o(ID_fifo_0_full),
	.fifo_1_full_o(ID_fifo_1_full),
	.fifo_2_full_o(ID_fifo_2_full),
	.fifo_3_full_o(ID_fifo_3_full),
	.fifo_4_full_o(ID_fifo_4_full),
	.fifo_5_full_o(ID_fifo_5_full),
	.fifo_6_full_o(ID_fifo_6_full),
	.fifo_7_full_o(ID_fifo_7_full),
	.fifo_8_full_o(ID_fifo_8_full),
	.fifo_9_full_o(ID_fifo_9_full),
	.fifo_10_full_o(ID_fifo_10_full),
	.fifo_11_full_o(ID_fifo_11_full),
	.fifo_12_full_o(ID_fifo_12_full),
	.fifo_13_full_o(ID_fifo_13_full),
	.fifo_14_full_o(ID_fifo_14_full),
	.fifo_15_full_o(ID_fifo_15_full),
	.fifo_16_full_o(ID_fifo_16_full),
	.fifo_17_full_o(ID_fifo_17_full),
	.fifo_18_full_o(ID_fifo_18_full),
	.fifo_19_full_o(ID_fifo_19_full),
	.fifo_20_full_o(ID_fifo_20_full),
	.fifo_21_full_o(ID_fifo_21_full),
	.fifo_22_full_o(ID_fifo_22_full),
	.fifo_23_full_o(ID_fifo_23_full),
	.fifo_24_full_o(ID_fifo_24_full),
	.fifo_25_full_o(ID_fifo_25_full),
	.fifo_26_full_o(ID_fifo_26_full),
	.fifo_27_full_o(ID_fifo_27_full),
	.fifo_28_full_o(ID_fifo_28_full),
	.fifo_29_full_o(ID_fifo_29_full),
	.fifo_30_full_o(ID_fifo_30_full),
	.fifo_31_full_o(ID_fifo_31_full),
	.fifo_32_full_o(ID_fifo_32_full),
	.fifo_33_full_o(ID_fifo_33_full),
	.fifo_34_full_o(ID_fifo_34_full),
	.fifo_35_full_o(ID_fifo_35_full),
	.fifo_36_full_o(ID_fifo_36_full),
	.fifo_37_full_o(ID_fifo_37_full),
	.fifo_38_full_o(ID_fifo_38_full),
	.fifo_39_full_o(ID_fifo_39_full),
	.fifo_40_full_o(ID_fifo_40_full),
	.fifo_41_full_o(ID_fifo_41_full),
	.fifo_42_full_o(ID_fifo_42_full),
	.fifo_43_full_o(ID_fifo_43_full),
	.fifo_44_full_o(ID_fifo_44_full),
	.fifo_45_full_o(ID_fifo_45_full),
	.fifo_46_full_o(ID_fifo_46_full),
	.fifo_47_full_o(ID_fifo_47_full),
	.fifo_48_full_o(ID_fifo_48_full),
	.fifo_49_full_o(ID_fifo_49_full),
	.fifo_50_full_o(ID_fifo_50_full),
	.fifo_51_full_o(ID_fifo_51_full),
	.fifo_52_full_o(ID_fifo_52_full),
	.fifo_53_full_o(ID_fifo_53_full),
	.fifo_54_full_o(ID_fifo_54_full),
	.fifo_55_full_o(ID_fifo_55_full),
	.fifo_56_full_o(ID_fifo_56_full),
	.fifo_57_full_o(ID_fifo_57_full),
	.fifo_58_full_o(ID_fifo_58_full),
	.fifo_59_full_o(ID_fifo_59_full),
	.fifo_60_full_o(ID_fifo_60_full),
	.fifo_61_full_o(ID_fifo_61_full),
	.fifo_62_full_o(ID_fifo_62_full),
	.fifo_63_full_o(ID_fifo_63_full),
	.fifo_0_empty_o(ID_fifo_0_empty),
	.fifo_1_empty_o(ID_fifo_1_empty),
	.fifo_2_empty_o(ID_fifo_2_empty),
	.fifo_3_empty_o(ID_fifo_3_empty),
	.fifo_4_empty_o(ID_fifo_4_empty),
	.fifo_5_empty_o(ID_fifo_5_empty),
	.fifo_6_empty_o(ID_fifo_6_empty),
	.fifo_7_empty_o(ID_fifo_7_empty),
	.fifo_8_empty_o(ID_fifo_8_empty),
	.fifo_9_empty_o(ID_fifo_9_empty),
	.fifo_10_empty_o(ID_fifo_10_empty),
	.fifo_11_empty_o(ID_fifo_11_empty),
	.fifo_12_empty_o(ID_fifo_12_empty),
	.fifo_13_empty_o(ID_fifo_13_empty),
	.fifo_14_empty_o(ID_fifo_14_empty),
	.fifo_15_empty_o(ID_fifo_15_empty),
	.fifo_16_empty_o(ID_fifo_16_empty),
	.fifo_17_empty_o(ID_fifo_17_empty),
	.fifo_18_empty_o(ID_fifo_18_empty),
	.fifo_19_empty_o(ID_fifo_19_empty),
	.fifo_20_empty_o(ID_fifo_20_empty),
	.fifo_21_empty_o(ID_fifo_21_empty),
	.fifo_22_empty_o(ID_fifo_22_empty),
	.fifo_23_empty_o(ID_fifo_23_empty),
	.fifo_24_empty_o(ID_fifo_24_empty),
	.fifo_25_empty_o(ID_fifo_25_empty),
	.fifo_26_empty_o(ID_fifo_26_empty),
	.fifo_27_empty_o(ID_fifo_27_empty),
	.fifo_28_empty_o(ID_fifo_28_empty),
	.fifo_29_empty_o(ID_fifo_29_empty),
	.fifo_30_empty_o(ID_fifo_30_empty),
	.fifo_31_empty_o(ID_fifo_31_empty),
	.fifo_32_empty_o(ID_fifo_32_empty),
	.fifo_33_empty_o(ID_fifo_33_empty),
	.fifo_34_empty_o(ID_fifo_34_empty),
	.fifo_35_empty_o(ID_fifo_35_empty),
	.fifo_36_empty_o(ID_fifo_36_empty),
	.fifo_37_empty_o(ID_fifo_37_empty),
	.fifo_38_empty_o(ID_fifo_38_empty),
	.fifo_39_empty_o(ID_fifo_39_empty),
	.fifo_40_empty_o(ID_fifo_40_empty),
	.fifo_41_empty_o(ID_fifo_41_empty),
	.fifo_42_empty_o(ID_fifo_42_empty),
	.fifo_43_empty_o(ID_fifo_43_empty),
	.fifo_44_empty_o(ID_fifo_44_empty),
	.fifo_45_empty_o(ID_fifo_45_empty),
	.fifo_46_empty_o(ID_fifo_46_empty),
	.fifo_47_empty_o(ID_fifo_47_empty),
	.fifo_48_empty_o(ID_fifo_48_empty),
	.fifo_49_empty_o(ID_fifo_49_empty),
	.fifo_50_empty_o(ID_fifo_50_empty),
	.fifo_51_empty_o(ID_fifo_51_empty),
	.fifo_52_empty_o(ID_fifo_52_empty),
	.fifo_53_empty_o(ID_fifo_53_empty),
	.fifo_54_empty_o(ID_fifo_54_empty),
	.fifo_55_empty_o(ID_fifo_55_empty),
	.fifo_56_empty_o(ID_fifo_56_empty),
	.fifo_57_empty_o(ID_fifo_57_empty),
	.fifo_58_empty_o(ID_fifo_58_empty),
	.fifo_59_empty_o(ID_fifo_59_empty),
	.fifo_60_empty_o(ID_fifo_60_empty),
	.fifo_61_empty_o(ID_fifo_61_empty),
	.fifo_62_empty_o(ID_fifo_62_empty),
	.fifo_63_empty_o(ID_fifo_63_empty)
    );

    assign hbm_vec_0_1_ID = hbm_vec_ID_sel[0] ? hbm_vec_1_ID : hbm_vec_0_ID; 
    assign hbm_vec_2_3_ID = hbm_vec_ID_sel[1] ? hbm_vec_3_ID : hbm_vec_2_ID; 
    assign hbm_vec_4_5_ID = hbm_vec_ID_sel[2] ? hbm_vec_5_ID : hbm_vec_4_ID; 
    assign hbm_vec_6_7_ID = hbm_vec_ID_sel[3] ? hbm_vec_7_ID : hbm_vec_6_ID; 
    assign hbm_vec_8_9_ID = hbm_vec_ID_sel[4] ? hbm_vec_9_ID : hbm_vec_8_ID; 
    assign hbm_vec_10_11_ID = hbm_vec_ID_sel[5] ? hbm_vec_11_ID : hbm_vec_10_ID; 
    assign hbm_vec_12_13_ID = hbm_vec_ID_sel[6] ? hbm_vec_13_ID : hbm_vec_12_ID; 
    assign hbm_vec_14_15_ID = hbm_vec_ID_sel[7] ? hbm_vec_15_ID : hbm_vec_14_ID; 
    assign hbm_vec_16_17_ID = hbm_vec_ID_sel[8] ? hbm_vec_17_ID : hbm_vec_16_ID; 
    assign hbm_vec_18_19_ID = hbm_vec_ID_sel[9] ? hbm_vec_19_ID : hbm_vec_18_ID; 
    assign hbm_vec_20_21_ID = hbm_vec_ID_sel[10] ? hbm_vec_21_ID : hbm_vec_20_ID; 
    assign hbm_vec_22_23_ID = hbm_vec_ID_sel[11] ? hbm_vec_23_ID : hbm_vec_22_ID; 
    assign hbm_vec_24_25_ID = hbm_vec_ID_sel[12] ? hbm_vec_25_ID : hbm_vec_24_ID; 
    assign hbm_vec_26_27_ID = hbm_vec_ID_sel[13] ? hbm_vec_27_ID : hbm_vec_26_ID; 
    assign hbm_vec_28_29_ID = hbm_vec_ID_sel[14] ? hbm_vec_29_ID : hbm_vec_28_ID; 
    assign hbm_vec_30_31_ID = hbm_vec_ID_sel[15] ? hbm_vec_31_ID : hbm_vec_30_ID; 
    assign hbm_vec_32_33_ID = hbm_vec_ID_sel[16] ? hbm_vec_33_ID : hbm_vec_32_ID; 
    assign hbm_vec_34_35_ID = hbm_vec_ID_sel[17] ? hbm_vec_35_ID : hbm_vec_34_ID; 
    assign hbm_vec_36_37_ID = hbm_vec_ID_sel[18] ? hbm_vec_37_ID : hbm_vec_36_ID; 
    assign hbm_vec_38_39_ID = hbm_vec_ID_sel[19] ? hbm_vec_39_ID : hbm_vec_38_ID; 
    assign hbm_vec_40_41_ID = hbm_vec_ID_sel[20] ? hbm_vec_41_ID : hbm_vec_40_ID; 
    assign hbm_vec_42_43_ID = hbm_vec_ID_sel[21] ? hbm_vec_43_ID : hbm_vec_42_ID; 
    assign hbm_vec_44_45_ID = hbm_vec_ID_sel[22] ? hbm_vec_45_ID : hbm_vec_44_ID; 
    assign hbm_vec_46_47_ID = hbm_vec_ID_sel[23] ? hbm_vec_47_ID : hbm_vec_46_ID; 
    assign hbm_vec_48_49_ID = hbm_vec_ID_sel[24] ? hbm_vec_49_ID : hbm_vec_48_ID; 
    assign hbm_vec_50_51_ID = hbm_vec_ID_sel[25] ? hbm_vec_51_ID : hbm_vec_50_ID; 
    assign hbm_vec_52_53_ID = hbm_vec_ID_sel[26] ? hbm_vec_53_ID : hbm_vec_52_ID; 
    assign hbm_vec_54_55_ID = hbm_vec_ID_sel[27] ? hbm_vec_55_ID : hbm_vec_54_ID; 
    assign hbm_vec_56_57_ID = hbm_vec_ID_sel[28] ? hbm_vec_57_ID : hbm_vec_56_ID; 
    assign hbm_vec_58_59_ID = hbm_vec_ID_sel[29] ? hbm_vec_59_ID : hbm_vec_58_ID; 
    assign hbm_vec_60_61_ID = hbm_vec_ID_sel[30] ? hbm_vec_61_ID : hbm_vec_60_ID; 
    assign hbm_vec_62_63_ID = hbm_vec_ID_sel[31] ? hbm_vec_63_ID : hbm_vec_62_ID;

Mux_32I1O_32b_dly inst_filtered_cluster_0_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_0_1_ID[4:0]),
    .dout_o(filtered_cluster_0_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_1_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_2_3_ID[4:0]),
    .dout_o(filtered_cluster_1_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_2_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_4_5_ID[4:0]),
    .dout_o(filtered_cluster_2_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_3_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_6_7_ID[4:0]),
    .dout_o(filtered_cluster_3_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_4_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_8_9_ID[4:0]),
    .dout_o(filtered_cluster_4_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_5_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_10_11_ID[4:0]),
    .dout_o(filtered_cluster_5_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_6_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_12_13_ID[4:0]),
    .dout_o(filtered_cluster_6_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_7_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_14_15_ID[4:0]),
    .dout_o(filtered_cluster_7_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_8_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_16_17_ID[4:0]),
    .dout_o(filtered_cluster_8_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_9_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_18_19_ID[4:0]),
    .dout_o(filtered_cluster_9_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_10_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_20_21_ID[4:0]),
    .dout_o(filtered_cluster_10_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_11_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_22_23_ID[4:0]),
    .dout_o(filtered_cluster_11_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_12_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_24_25_ID[4:0]),
    .dout_o(filtered_cluster_12_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_13_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_26_27_ID[4:0]),
    .dout_o(filtered_cluster_13_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_14_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_28_29_ID[4:0]),
    .dout_o(filtered_cluster_14_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_15_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_30_31_ID[4:0]),
    .dout_o(filtered_cluster_15_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_16_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_32_33_ID[4:0]),
    .dout_o(filtered_cluster_16_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_17_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_34_35_ID[4:0]),
    .dout_o(filtered_cluster_17_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_18_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_36_37_ID[4:0]),
    .dout_o(filtered_cluster_18_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_19_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_38_39_ID[4:0]),
    .dout_o(filtered_cluster_19_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_20_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_40_41_ID[4:0]),
    .dout_o(filtered_cluster_20_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_21_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_42_43_ID[4:0]),
    .dout_o(filtered_cluster_21_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_22_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_44_45_ID[4:0]),
    .dout_o(filtered_cluster_22_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_23_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_46_47_ID[4:0]),
    .dout_o(filtered_cluster_23_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_24_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_48_49_ID[4:0]),
    .dout_o(filtered_cluster_24_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_25_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_50_51_ID[4:0]),
    .dout_o(filtered_cluster_25_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_26_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_52_53_ID[4:0]),
    .dout_o(filtered_cluster_26_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_27_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_54_55_ID[4:0]),
    .dout_o(filtered_cluster_27_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_28_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_56_57_ID[4:0]),
    .dout_o(filtered_cluster_28_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_29_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_58_59_ID[4:0]),
    .dout_o(filtered_cluster_29_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_30_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_60_61_ID[4:0]),
    .dout_o(filtered_cluster_30_base_addr)
	);
Mux_32I1O_32b_dly inst_filtered_cluster_31_base_addr (
    .clk_i(hbm_clk_i),
	.ce_i(1'b1),
	.din_0_i(cluster_0_base_addr),
	.din_1_i(cluster_1_base_addr),
	.din_2_i(cluster_2_base_addr),
	.din_3_i(cluster_3_base_addr),	
	.din_4_i(cluster_4_base_addr),
	.din_5_i(cluster_5_base_addr),
	.din_6_i(cluster_6_base_addr),
	.din_7_i(cluster_7_base_addr),	 
	.din_8_i(cluster_8_base_addr),
	.din_9_i(cluster_9_base_addr),
	.din_10_i(cluster_10_base_addr),
	.din_11_i(cluster_11_base_addr),	
	.din_12_i(cluster_12_base_addr),
	.din_13_i(cluster_13_base_addr),
	.din_14_i(cluster_14_base_addr),
	.din_15_i(cluster_15_base_addr),
	.din_16_i(cluster_16_base_addr),
	.din_17_i(cluster_17_base_addr),
	.din_18_i(cluster_18_base_addr),
	.din_19_i(cluster_19_base_addr),	
	.din_20_i(cluster_20_base_addr),
	.din_21_i(cluster_21_base_addr),
	.din_22_i(cluster_22_base_addr),
	.din_23_i(cluster_23_base_addr),	 
	.din_24_i(cluster_24_base_addr),
	.din_25_i(cluster_25_base_addr),
	.din_26_i(cluster_26_base_addr),
	.din_27_i(cluster_27_base_addr),	
	.din_28_i(cluster_28_base_addr),
	.din_29_i(cluster_29_base_addr),
	.din_30_i(cluster_30_base_addr),
	.din_31_i(cluster_31_base_addr),	
    .sel_i(hbm_vec_62_63_ID[4:0]),
    .dout_o(filtered_cluster_31_base_addr)
	);
	
HBM_NOC_wrapper inst_HBM_NOC_wrapper (
    .HBM00_AXI_0_araddr({24'h00_0000,8'h40,1'b0,HBM00_AXI_0_araddr[30:0]}),
    .HBM00_AXI_0_arburst(HBM00_AXI_0_arburst),
    .HBM00_AXI_0_arcache(HBM00_AXI_0_arcache),
    .HBM00_AXI_0_arid(HBM00_AXI_0_arid),
    .HBM00_AXI_0_arlen(HBM00_AXI_0_arlen),
    .HBM00_AXI_0_arlock(HBM00_AXI_0_arlock),
    .HBM00_AXI_0_arprot(HBM00_AXI_0_arprot),
    .HBM00_AXI_0_arready(HBM00_AXI_0_arready),
    .HBM00_AXI_0_arsize(HBM00_AXI_0_arsize),
    .HBM00_AXI_0_aruser(HBM00_AXI_0_aruser),
    .HBM00_AXI_0_arvalid(HBM00_AXI_0_arvalid),
    .HBM00_AXI_0_awaddr(HBM00_AXI_0_awaddr),
    .HBM00_AXI_0_awburst(HBM00_AXI_0_awburst),
    .HBM00_AXI_0_awcache(HBM00_AXI_0_awcache),
    .HBM00_AXI_0_awid(HBM00_AXI_0_awid),
    .HBM00_AXI_0_awlen(HBM00_AXI_0_awlen),
    .HBM00_AXI_0_awlock(HBM00_AXI_0_awlock),
    .HBM00_AXI_0_awprot(HBM00_AXI_0_awprot),
    .HBM00_AXI_0_awready(HBM00_AXI_0_awready),
    .HBM00_AXI_0_awsize(HBM00_AXI_0_awsize),
    .HBM00_AXI_0_awuser(HBM00_AXI_0_awuser),
    .HBM00_AXI_0_awvalid(HBM00_AXI_0_awvalid),
    .HBM00_AXI_0_bid(HBM00_AXI_0_bid),
    .HBM00_AXI_0_bready(HBM00_AXI_0_bready),
    .HBM00_AXI_0_bresp(HBM00_AXI_0_bresp),
    .HBM00_AXI_0_buser(HBM00_AXI_0_buser),
    .HBM00_AXI_0_bvalid(HBM00_AXI_0_bvalid),
    .HBM00_AXI_0_rdata(HBM00_AXI_0_rdata),
    .HBM00_AXI_0_rid(HBM00_AXI_0_rid),
    .HBM00_AXI_0_rlast(HBM00_AXI_0_rlast),
    .HBM00_AXI_0_rready(HBM00_AXI_0_rready),
    .HBM00_AXI_0_rresp(HBM00_AXI_0_rresp),
    .HBM00_AXI_0_rvalid(HBM00_AXI_0_rvalid),
    .HBM00_AXI_0_wdata(HBM00_AXI_0_wdata),
    .HBM00_AXI_0_wlast(HBM00_AXI_0_wlast),
    .HBM00_AXI_0_wready(HBM00_AXI_0_wready),
    .HBM00_AXI_0_wstrb(HBM00_AXI_0_wstrb),
    .HBM00_AXI_0_wvalid(HBM00_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////
    .HBM01_AXI_0_araddr({24'h00_0000,8'h40,1'b0,HBM01_AXI_0_araddr[30:0]}),
    .HBM01_AXI_0_arburst(HBM01_AXI_0_arburst),
    .HBM01_AXI_0_arcache(HBM01_AXI_0_arcache),
    .HBM01_AXI_0_arid(HBM01_AXI_0_arid),
    .HBM01_AXI_0_arlen(HBM01_AXI_0_arlen),
    .HBM01_AXI_0_arlock(HBM01_AXI_0_arlock),
    .HBM01_AXI_0_arprot(HBM01_AXI_0_arprot),
    .HBM01_AXI_0_arready(HBM01_AXI_0_arready),
    .HBM01_AXI_0_arsize(HBM01_AXI_0_arsize),
    .HBM01_AXI_0_aruser(HBM01_AXI_0_aruser),
    .HBM01_AXI_0_arvalid(HBM01_AXI_0_arvalid),
    .HBM01_AXI_0_awaddr(HBM01_AXI_0_awaddr),
    .HBM01_AXI_0_awburst(HBM01_AXI_0_awburst),
    .HBM01_AXI_0_awcache(HBM01_AXI_0_awcache),
    .HBM01_AXI_0_awid(HBM01_AXI_0_awid),
    .HBM01_AXI_0_awlen(HBM01_AXI_0_awlen),
    .HBM01_AXI_0_awlock(HBM01_AXI_0_awlock),
    .HBM01_AXI_0_awprot(HBM01_AXI_0_awprot),
    .HBM01_AXI_0_awready(HBM01_AXI_0_awready),
    .HBM01_AXI_0_awsize(HBM01_AXI_0_awsize),
    .HBM01_AXI_0_awuser(HBM01_AXI_0_awuser),
    .HBM01_AXI_0_awvalid(HBM01_AXI_0_awvalid),
    .HBM01_AXI_0_bid(HBM01_AXI_0_bid),
    .HBM01_AXI_0_bready(HBM01_AXI_0_bready),
    .HBM01_AXI_0_bresp(HBM01_AXI_0_bresp),
    .HBM01_AXI_0_buser(HBM01_AXI_0_buser),
    .HBM01_AXI_0_bvalid(HBM01_AXI_0_bvalid),
    .HBM01_AXI_0_rdata(HBM01_AXI_0_rdata),
    .HBM01_AXI_0_rid(HBM01_AXI_0_rid),
    .HBM01_AXI_0_rlast(HBM01_AXI_0_rlast),
    .HBM01_AXI_0_rready(HBM01_AXI_0_rready),
    .HBM01_AXI_0_rresp(HBM01_AXI_0_rresp),
    .HBM01_AXI_0_rvalid(HBM01_AXI_0_rvalid),
    .HBM01_AXI_0_wdata(HBM01_AXI_0_wdata),
    .HBM01_AXI_0_wlast(HBM01_AXI_0_wlast),
    .HBM01_AXI_0_wready(HBM01_AXI_0_wready),
    .HBM01_AXI_0_wstrb(HBM01_AXI_0_wstrb),
    .HBM01_AXI_0_wvalid(HBM01_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM02_AXI_0_araddr({24'h00_0000,8'h40,1'b0,HBM02_AXI_0_araddr[30:0]}),
    .HBM02_AXI_0_arburst(HBM02_AXI_0_arburst),
    .HBM02_AXI_0_arcache(HBM02_AXI_0_arcache),
    .HBM02_AXI_0_arid(HBM02_AXI_0_arid),
    .HBM02_AXI_0_arlen(HBM02_AXI_0_arlen),
    .HBM02_AXI_0_arlock(HBM02_AXI_0_arlock),
    .HBM02_AXI_0_arprot(HBM02_AXI_0_arprot),
    .HBM02_AXI_0_arready(HBM02_AXI_0_arready),
    .HBM02_AXI_0_arsize(HBM02_AXI_0_arsize),
    .HBM02_AXI_0_aruser(HBM02_AXI_0_aruser),
    .HBM02_AXI_0_arvalid(HBM02_AXI_0_arvalid),
    .HBM02_AXI_0_awaddr(HBM02_AXI_0_awaddr),
    .HBM02_AXI_0_awburst(HBM02_AXI_0_awburst),
    .HBM02_AXI_0_awcache(HBM02_AXI_0_awcache),
    .HBM02_AXI_0_awid(HBM02_AXI_0_awid),
    .HBM02_AXI_0_awlen(HBM02_AXI_0_awlen),
    .HBM02_AXI_0_awlock(HBM02_AXI_0_awlock),
    .HBM02_AXI_0_awprot(HBM02_AXI_0_awprot),
    .HBM02_AXI_0_awready(HBM02_AXI_0_awready),
    .HBM02_AXI_0_awsize(HBM02_AXI_0_awsize),
    .HBM02_AXI_0_awuser(HBM02_AXI_0_awuser),
    .HBM02_AXI_0_awvalid(HBM02_AXI_0_awvalid),
    .HBM02_AXI_0_bid(HBM02_AXI_0_bid),
    .HBM02_AXI_0_bready(HBM02_AXI_0_bready),
    .HBM02_AXI_0_bresp(HBM02_AXI_0_bresp),
    .HBM02_AXI_0_buser(HBM02_AXI_0_buser),
    .HBM02_AXI_0_bvalid(HBM02_AXI_0_bvalid),
    .HBM02_AXI_0_rdata(HBM02_AXI_0_rdata),
    .HBM02_AXI_0_rid(HBM02_AXI_0_rid),
    .HBM02_AXI_0_rlast(HBM02_AXI_0_rlast),
    .HBM02_AXI_0_rready(HBM02_AXI_0_rready),
    .HBM02_AXI_0_rresp(HBM02_AXI_0_rresp),
    .HBM02_AXI_0_rvalid(HBM02_AXI_0_rvalid),
    .HBM02_AXI_0_wdata(HBM02_AXI_0_wdata),
    .HBM02_AXI_0_wlast(HBM02_AXI_0_wlast),
    .HBM02_AXI_0_wready(HBM02_AXI_0_wready),
    .HBM02_AXI_0_wstrb(HBM02_AXI_0_wstrb),
    .HBM02_AXI_0_wvalid(HBM02_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM03_AXI_0_araddr({24'h00_0000,8'h40,1'b0,HBM03_AXI_0_araddr[30:0]}),
    .HBM03_AXI_0_arburst(HBM03_AXI_0_arburst),
    .HBM03_AXI_0_arcache(HBM03_AXI_0_arcache),
    .HBM03_AXI_0_arid(HBM03_AXI_0_arid),
    .HBM03_AXI_0_arlen(HBM03_AXI_0_arlen),
    .HBM03_AXI_0_arlock(HBM03_AXI_0_arlock),
    .HBM03_AXI_0_arprot(HBM03_AXI_0_arprot),
    .HBM03_AXI_0_arready(HBM03_AXI_0_arready),
    .HBM03_AXI_0_arsize(HBM03_AXI_0_arsize),
    .HBM03_AXI_0_aruser(HBM03_AXI_0_aruser),
    .HBM03_AXI_0_arvalid(HBM03_AXI_0_arvalid),
    .HBM03_AXI_0_awaddr(HBM03_AXI_0_awaddr),
    .HBM03_AXI_0_awburst(HBM03_AXI_0_awburst),
    .HBM03_AXI_0_awcache(HBM03_AXI_0_awcache),
    .HBM03_AXI_0_awid(HBM03_AXI_0_awid),
    .HBM03_AXI_0_awlen(HBM03_AXI_0_awlen),
    .HBM03_AXI_0_awlock(HBM03_AXI_0_awlock),
    .HBM03_AXI_0_awprot(HBM03_AXI_0_awprot),
    .HBM03_AXI_0_awready(HBM03_AXI_0_awready),
    .HBM03_AXI_0_awsize(HBM03_AXI_0_awsize),
    .HBM03_AXI_0_awuser(HBM03_AXI_0_awuser),
    .HBM03_AXI_0_awvalid(HBM03_AXI_0_awvalid),
    .HBM03_AXI_0_bid(HBM03_AXI_0_bid),
    .HBM03_AXI_0_bready(HBM03_AXI_0_bready),
    .HBM03_AXI_0_bresp(HBM03_AXI_0_bresp),
    .HBM03_AXI_0_buser(HBM03_AXI_0_buser),
    .HBM03_AXI_0_bvalid(HBM03_AXI_0_bvalid),
    .HBM03_AXI_0_rdata(HBM03_AXI_0_rdata),
    .HBM03_AXI_0_rid(HBM03_AXI_0_rid),
    .HBM03_AXI_0_rlast(HBM03_AXI_0_rlast),
    .HBM03_AXI_0_rready(HBM03_AXI_0_rready),
    .HBM03_AXI_0_rresp(HBM03_AXI_0_rresp),
    .HBM03_AXI_0_rvalid(HBM03_AXI_0_rvalid),
    .HBM03_AXI_0_wdata(HBM03_AXI_0_wdata),
    .HBM03_AXI_0_wlast(HBM03_AXI_0_wlast),
    .HBM03_AXI_0_wready(HBM03_AXI_0_wready),
    .HBM03_AXI_0_wstrb(HBM03_AXI_0_wstrb),
    .HBM03_AXI_0_wvalid(HBM03_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM04_AXI_0_araddr({24'h00_0000,8'h40,1'b1,HBM04_AXI_0_araddr[30:0]}),
    .HBM04_AXI_0_arburst(HBM04_AXI_0_arburst),
    .HBM04_AXI_0_arcache(HBM04_AXI_0_arcache),
    .HBM04_AXI_0_arid(HBM04_AXI_0_arid),
    .HBM04_AXI_0_arlen(HBM04_AXI_0_arlen),
    .HBM04_AXI_0_arlock(HBM04_AXI_0_arlock),
    .HBM04_AXI_0_arprot(HBM04_AXI_0_arprot),
    .HBM04_AXI_0_arready(HBM04_AXI_0_arready),
    .HBM04_AXI_0_arsize(HBM04_AXI_0_arsize),
    .HBM04_AXI_0_aruser(HBM04_AXI_0_aruser),
    .HBM04_AXI_0_arvalid(HBM04_AXI_0_arvalid),
    .HBM04_AXI_0_awaddr(HBM04_AXI_0_awaddr),
    .HBM04_AXI_0_awburst(HBM04_AXI_0_awburst),
    .HBM04_AXI_0_awcache(HBM04_AXI_0_awcache),
    .HBM04_AXI_0_awid(HBM04_AXI_0_awid),
    .HBM04_AXI_0_awlen(HBM04_AXI_0_awlen),
    .HBM04_AXI_0_awlock(HBM04_AXI_0_awlock),
    .HBM04_AXI_0_awprot(HBM04_AXI_0_awprot),
    .HBM04_AXI_0_awready(HBM04_AXI_0_awready),
    .HBM04_AXI_0_awsize(HBM04_AXI_0_awsize),
    .HBM04_AXI_0_awuser(HBM04_AXI_0_awuser),
    .HBM04_AXI_0_awvalid(HBM04_AXI_0_awvalid),
    .HBM04_AXI_0_bid(HBM04_AXI_0_bid),
    .HBM04_AXI_0_bready(HBM04_AXI_0_bready),
    .HBM04_AXI_0_bresp(HBM04_AXI_0_bresp),
    .HBM04_AXI_0_buser(HBM04_AXI_0_buser),
    .HBM04_AXI_0_bvalid(HBM04_AXI_0_bvalid),
    .HBM04_AXI_0_rdata(HBM04_AXI_0_rdata),
    .HBM04_AXI_0_rid(HBM04_AXI_0_rid),
    .HBM04_AXI_0_rlast(HBM04_AXI_0_rlast),
    .HBM04_AXI_0_rready(HBM04_AXI_0_rready),
    .HBM04_AXI_0_rresp(HBM04_AXI_0_rresp),
    .HBM04_AXI_0_rvalid(HBM04_AXI_0_rvalid),
    .HBM04_AXI_0_wdata(HBM04_AXI_0_wdata),
    .HBM04_AXI_0_wlast(HBM04_AXI_0_wlast),
    .HBM04_AXI_0_wready(HBM04_AXI_0_wready),
    .HBM04_AXI_0_wstrb(HBM04_AXI_0_wstrb),
    .HBM04_AXI_0_wvalid(HBM04_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM05_AXI_0_araddr({24'h00_0000,8'h40,1'b1,HBM05_AXI_0_araddr[30:0]}),
    .HBM05_AXI_0_arburst(HBM05_AXI_0_arburst),
    .HBM05_AXI_0_arcache(HBM05_AXI_0_arcache),
    .HBM05_AXI_0_arid(HBM05_AXI_0_arid),
    .HBM05_AXI_0_arlen(HBM05_AXI_0_arlen),
    .HBM05_AXI_0_arlock(HBM05_AXI_0_arlock),
    .HBM05_AXI_0_arprot(HBM05_AXI_0_arprot),
    .HBM05_AXI_0_arready(HBM05_AXI_0_arready),
    .HBM05_AXI_0_arsize(HBM05_AXI_0_arsize),
    .HBM05_AXI_0_aruser(HBM05_AXI_0_aruser),
    .HBM05_AXI_0_arvalid(HBM05_AXI_0_arvalid),
    .HBM05_AXI_0_awaddr(HBM05_AXI_0_awaddr),
    .HBM05_AXI_0_awburst(HBM05_AXI_0_awburst),
    .HBM05_AXI_0_awcache(HBM05_AXI_0_awcache),
    .HBM05_AXI_0_awid(HBM05_AXI_0_awid),
    .HBM05_AXI_0_awlen(HBM05_AXI_0_awlen),
    .HBM05_AXI_0_awlock(HBM05_AXI_0_awlock),
    .HBM05_AXI_0_awprot(HBM05_AXI_0_awprot),
    .HBM05_AXI_0_awready(HBM05_AXI_0_awready),
    .HBM05_AXI_0_awsize(HBM05_AXI_0_awsize),
    .HBM05_AXI_0_awuser(HBM05_AXI_0_awuser),
    .HBM05_AXI_0_awvalid(HBM05_AXI_0_awvalid),
    .HBM05_AXI_0_bid(HBM05_AXI_0_bid),
    .HBM05_AXI_0_bready(HBM05_AXI_0_bready),
    .HBM05_AXI_0_bresp(HBM05_AXI_0_bresp),
    .HBM05_AXI_0_buser(HBM05_AXI_0_buser),
    .HBM05_AXI_0_bvalid(HBM05_AXI_0_bvalid),
    .HBM05_AXI_0_rdata(HBM05_AXI_0_rdata),
    .HBM05_AXI_0_rid(HBM05_AXI_0_rid),
    .HBM05_AXI_0_rlast(HBM05_AXI_0_rlast),
    .HBM05_AXI_0_rready(HBM05_AXI_0_rready),
    .HBM05_AXI_0_rresp(HBM05_AXI_0_rresp),
    .HBM05_AXI_0_rvalid(HBM05_AXI_0_rvalid),
    .HBM05_AXI_0_wdata(HBM05_AXI_0_wdata),
    .HBM05_AXI_0_wlast(HBM05_AXI_0_wlast),
    .HBM05_AXI_0_wready(HBM05_AXI_0_wready),
    .HBM05_AXI_0_wstrb(HBM05_AXI_0_wstrb),
    .HBM05_AXI_0_wvalid(HBM05_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM06_AXI_0_araddr({24'h00_0000,8'h40,1'b1,HBM06_AXI_0_araddr[30:0]}),
    .HBM06_AXI_0_arburst(HBM06_AXI_0_arburst),
    .HBM06_AXI_0_arcache(HBM06_AXI_0_arcache),
    .HBM06_AXI_0_arid(HBM06_AXI_0_arid),
    .HBM06_AXI_0_arlen(HBM06_AXI_0_arlen),
    .HBM06_AXI_0_arlock(HBM06_AXI_0_arlock),
    .HBM06_AXI_0_arprot(HBM06_AXI_0_arprot),
    .HBM06_AXI_0_arready(HBM06_AXI_0_arready),
    .HBM06_AXI_0_arsize(HBM06_AXI_0_arsize),
    .HBM06_AXI_0_aruser(HBM06_AXI_0_aruser),
    .HBM06_AXI_0_arvalid(HBM06_AXI_0_arvalid),
    .HBM06_AXI_0_awaddr(HBM06_AXI_0_awaddr),
    .HBM06_AXI_0_awburst(HBM06_AXI_0_awburst),
    .HBM06_AXI_0_awcache(HBM06_AXI_0_awcache),
    .HBM06_AXI_0_awid(HBM06_AXI_0_awid),
    .HBM06_AXI_0_awlen(HBM06_AXI_0_awlen),
    .HBM06_AXI_0_awlock(HBM06_AXI_0_awlock),
    .HBM06_AXI_0_awprot(HBM06_AXI_0_awprot),
    .HBM06_AXI_0_awready(HBM06_AXI_0_awready),
    .HBM06_AXI_0_awsize(HBM06_AXI_0_awsize),
    .HBM06_AXI_0_awuser(HBM06_AXI_0_awuser),
    .HBM06_AXI_0_awvalid(HBM06_AXI_0_awvalid),
    .HBM06_AXI_0_bid(HBM06_AXI_0_bid),
    .HBM06_AXI_0_bready(HBM06_AXI_0_bready),
    .HBM06_AXI_0_bresp(HBM06_AXI_0_bresp),
    .HBM06_AXI_0_buser(HBM06_AXI_0_buser),
    .HBM06_AXI_0_bvalid(HBM06_AXI_0_bvalid),
    .HBM06_AXI_0_rdata(HBM06_AXI_0_rdata),
    .HBM06_AXI_0_rid(HBM06_AXI_0_rid),
    .HBM06_AXI_0_rlast(HBM06_AXI_0_rlast),
    .HBM06_AXI_0_rready(HBM06_AXI_0_rready),
    .HBM06_AXI_0_rresp(HBM06_AXI_0_rresp),
    .HBM06_AXI_0_rvalid(HBM06_AXI_0_rvalid),
    .HBM06_AXI_0_wdata(HBM06_AXI_0_wdata),
    .HBM06_AXI_0_wlast(HBM06_AXI_0_wlast),
    .HBM06_AXI_0_wready(HBM06_AXI_0_wready),
    .HBM06_AXI_0_wstrb(HBM06_AXI_0_wstrb),
    .HBM06_AXI_0_wvalid(HBM06_AXI_0_wvalid),	
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM07_AXI_0_araddr({24'h00_0000,8'h40,1'b1,HBM07_AXI_0_araddr[30:0]}),
    .HBM07_AXI_0_arburst(HBM07_AXI_0_arburst),
    .HBM07_AXI_0_arcache(HBM07_AXI_0_arcache),
    .HBM07_AXI_0_arid(HBM07_AXI_0_arid),
    .HBM07_AXI_0_arlen(HBM07_AXI_0_arlen),
    .HBM07_AXI_0_arlock(HBM07_AXI_0_arlock),
    .HBM07_AXI_0_arprot(HBM07_AXI_0_arprot),
    .HBM07_AXI_0_arready(HBM07_AXI_0_arready),
    .HBM07_AXI_0_arsize(HBM07_AXI_0_arsize),
    .HBM07_AXI_0_aruser(HBM07_AXI_0_aruser),
    .HBM07_AXI_0_arvalid(HBM07_AXI_0_arvalid),
    .HBM07_AXI_0_awaddr(HBM07_AXI_0_awaddr),
    .HBM07_AXI_0_awburst(HBM07_AXI_0_awburst),
    .HBM07_AXI_0_awcache(HBM07_AXI_0_awcache),
    .HBM07_AXI_0_awid(HBM07_AXI_0_awid),
    .HBM07_AXI_0_awlen(HBM07_AXI_0_awlen),
    .HBM07_AXI_0_awlock(HBM07_AXI_0_awlock),
    .HBM07_AXI_0_awprot(HBM07_AXI_0_awprot),
    .HBM07_AXI_0_awready(HBM07_AXI_0_awready),
    .HBM07_AXI_0_awsize(HBM07_AXI_0_awsize),
    .HBM07_AXI_0_awuser(HBM07_AXI_0_awuser),
    .HBM07_AXI_0_awvalid(HBM07_AXI_0_awvalid),
    .HBM07_AXI_0_bid(HBM07_AXI_0_bid),
    .HBM07_AXI_0_bready(HBM07_AXI_0_bready),
    .HBM07_AXI_0_bresp(HBM07_AXI_0_bresp),
    .HBM07_AXI_0_buser(HBM07_AXI_0_buser),
    .HBM07_AXI_0_bvalid(HBM07_AXI_0_bvalid),
    .HBM07_AXI_0_rdata(HBM07_AXI_0_rdata),
    .HBM07_AXI_0_rid(HBM07_AXI_0_rid),
    .HBM07_AXI_0_rlast(HBM07_AXI_0_rlast),
    .HBM07_AXI_0_rready(HBM07_AXI_0_rready),
    .HBM07_AXI_0_rresp(HBM07_AXI_0_rresp),
    .HBM07_AXI_0_rvalid(HBM07_AXI_0_rvalid),
    .HBM07_AXI_0_wdata(HBM07_AXI_0_wdata),
    .HBM07_AXI_0_wlast(HBM07_AXI_0_wlast),
    .HBM07_AXI_0_wready(HBM07_AXI_0_wready),
    .HBM07_AXI_0_wstrb(HBM07_AXI_0_wstrb),
    .HBM07_AXI_0_wvalid(HBM07_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM08_AXI_0_araddr({24'h00_0000,8'h41,1'b0,HBM08_AXI_0_araddr[30:0]}),
    .HBM08_AXI_0_arburst(HBM08_AXI_0_arburst),
    .HBM08_AXI_0_arcache(HBM08_AXI_0_arcache),
    .HBM08_AXI_0_arid(HBM08_AXI_0_arid),
    .HBM08_AXI_0_arlen(HBM08_AXI_0_arlen),
    .HBM08_AXI_0_arlock(HBM08_AXI_0_arlock),
    .HBM08_AXI_0_arprot(HBM08_AXI_0_arprot),
    .HBM08_AXI_0_arready(HBM08_AXI_0_arready),
    .HBM08_AXI_0_arsize(HBM08_AXI_0_arsize),
    .HBM08_AXI_0_aruser(HBM08_AXI_0_aruser),
    .HBM08_AXI_0_arvalid(HBM08_AXI_0_arvalid),
    .HBM08_AXI_0_awaddr(HBM08_AXI_0_awaddr),
    .HBM08_AXI_0_awburst(HBM08_AXI_0_awburst),
    .HBM08_AXI_0_awcache(HBM08_AXI_0_awcache),
    .HBM08_AXI_0_awid(HBM08_AXI_0_awid),
    .HBM08_AXI_0_awlen(HBM08_AXI_0_awlen),
    .HBM08_AXI_0_awlock(HBM08_AXI_0_awlock),
    .HBM08_AXI_0_awprot(HBM08_AXI_0_awprot),
    .HBM08_AXI_0_awready(HBM08_AXI_0_awready),
    .HBM08_AXI_0_awsize(HBM08_AXI_0_awsize),
    .HBM08_AXI_0_awuser(HBM08_AXI_0_awuser),
    .HBM08_AXI_0_awvalid(HBM08_AXI_0_awvalid),
    .HBM08_AXI_0_bid(HBM08_AXI_0_bid),
    .HBM08_AXI_0_bready(HBM08_AXI_0_bready),
    .HBM08_AXI_0_bresp(HBM08_AXI_0_bresp),
    .HBM08_AXI_0_buser(HBM08_AXI_0_buser),
    .HBM08_AXI_0_bvalid(HBM08_AXI_0_bvalid),
    .HBM08_AXI_0_rdata(HBM08_AXI_0_rdata),
    .HBM08_AXI_0_rid(HBM08_AXI_0_rid),
    .HBM08_AXI_0_rlast(HBM08_AXI_0_rlast),
    .HBM08_AXI_0_rready(HBM08_AXI_0_rready),
    .HBM08_AXI_0_rresp(HBM08_AXI_0_rresp),
    .HBM08_AXI_0_rvalid(HBM08_AXI_0_rvalid),
    .HBM08_AXI_0_wdata(HBM08_AXI_0_wdata),
    .HBM08_AXI_0_wlast(HBM08_AXI_0_wlast),
    .HBM08_AXI_0_wready(HBM08_AXI_0_wready),
    .HBM08_AXI_0_wstrb(HBM08_AXI_0_wstrb),
    .HBM08_AXI_0_wvalid(HBM08_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM09_AXI_0_araddr({24'h00_0000,8'h41,1'b0,HBM09_AXI_0_araddr[30:0]}),
    .HBM09_AXI_0_arburst(HBM09_AXI_0_arburst),
    .HBM09_AXI_0_arcache(HBM09_AXI_0_arcache),
    .HBM09_AXI_0_arid(HBM09_AXI_0_arid),
    .HBM09_AXI_0_arlen(HBM09_AXI_0_arlen),
    .HBM09_AXI_0_arlock(HBM09_AXI_0_arlock),
    .HBM09_AXI_0_arprot(HBM09_AXI_0_arprot),
    .HBM09_AXI_0_arready(HBM09_AXI_0_arready),
    .HBM09_AXI_0_arsize(HBM09_AXI_0_arsize),
    .HBM09_AXI_0_aruser(HBM09_AXI_0_aruser),
    .HBM09_AXI_0_arvalid(HBM09_AXI_0_arvalid),
    .HBM09_AXI_0_awaddr(HBM09_AXI_0_awaddr),
    .HBM09_AXI_0_awburst(HBM09_AXI_0_awburst),
    .HBM09_AXI_0_awcache(HBM09_AXI_0_awcache),
    .HBM09_AXI_0_awid(HBM09_AXI_0_awid),
    .HBM09_AXI_0_awlen(HBM09_AXI_0_awlen),
    .HBM09_AXI_0_awlock(HBM09_AXI_0_awlock),
    .HBM09_AXI_0_awprot(HBM09_AXI_0_awprot),
    .HBM09_AXI_0_awready(HBM09_AXI_0_awready),
    .HBM09_AXI_0_awsize(HBM09_AXI_0_awsize),
    .HBM09_AXI_0_awuser(HBM09_AXI_0_awuser),
    .HBM09_AXI_0_awvalid(HBM09_AXI_0_awvalid),
    .HBM09_AXI_0_bid(HBM09_AXI_0_bid),
    .HBM09_AXI_0_bready(HBM09_AXI_0_bready),
    .HBM09_AXI_0_bresp(HBM09_AXI_0_bresp),
    .HBM09_AXI_0_buser(HBM09_AXI_0_buser),
    .HBM09_AXI_0_bvalid(HBM09_AXI_0_bvalid),
    .HBM09_AXI_0_rdata(HBM09_AXI_0_rdata),
    .HBM09_AXI_0_rid(HBM09_AXI_0_rid),
    .HBM09_AXI_0_rlast(HBM09_AXI_0_rlast),
    .HBM09_AXI_0_rready(HBM09_AXI_0_rready),
    .HBM09_AXI_0_rresp(HBM09_AXI_0_rresp),
    .HBM09_AXI_0_rvalid(HBM09_AXI_0_rvalid),
    .HBM09_AXI_0_wdata(HBM09_AXI_0_wdata),
    .HBM09_AXI_0_wlast(HBM09_AXI_0_wlast),
    .HBM09_AXI_0_wready(HBM09_AXI_0_wready),
    .HBM09_AXI_0_wstrb(HBM09_AXI_0_wstrb),
    .HBM09_AXI_0_wvalid(HBM09_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM10_AXI_0_araddr({24'h00_0000,8'h41,1'b0,HBM10_AXI_0_araddr[30:0]}),
    .HBM10_AXI_0_arburst(HBM10_AXI_0_arburst),
    .HBM10_AXI_0_arcache(HBM10_AXI_0_arcache),
    .HBM10_AXI_0_arid(HBM10_AXI_0_arid),
    .HBM10_AXI_0_arlen(HBM10_AXI_0_arlen),
    .HBM10_AXI_0_arlock(HBM10_AXI_0_arlock),
    .HBM10_AXI_0_arprot(HBM10_AXI_0_arprot),
    .HBM10_AXI_0_arready(HBM10_AXI_0_arready),
    .HBM10_AXI_0_arsize(HBM10_AXI_0_arsize),
    .HBM10_AXI_0_aruser(HBM10_AXI_0_aruser),
    .HBM10_AXI_0_arvalid(HBM10_AXI_0_arvalid),
    .HBM10_AXI_0_awaddr(HBM10_AXI_0_awaddr),
    .HBM10_AXI_0_awburst(HBM10_AXI_0_awburst),
    .HBM10_AXI_0_awcache(HBM10_AXI_0_awcache),
    .HBM10_AXI_0_awid(HBM10_AXI_0_awid),
    .HBM10_AXI_0_awlen(HBM10_AXI_0_awlen),
    .HBM10_AXI_0_awlock(HBM10_AXI_0_awlock),
    .HBM10_AXI_0_awprot(HBM10_AXI_0_awprot),
    .HBM10_AXI_0_awready(HBM10_AXI_0_awready),
    .HBM10_AXI_0_awsize(HBM10_AXI_0_awsize),
    .HBM10_AXI_0_awuser(HBM10_AXI_0_awuser),
    .HBM10_AXI_0_awvalid(HBM10_AXI_0_awvalid),
    .HBM10_AXI_0_bid(HBM10_AXI_0_bid),
    .HBM10_AXI_0_bready(HBM10_AXI_0_bready),
    .HBM10_AXI_0_bresp(HBM10_AXI_0_bresp),
    .HBM10_AXI_0_buser(HBM10_AXI_0_buser),
    .HBM10_AXI_0_bvalid(HBM10_AXI_0_bvalid),
    .HBM10_AXI_0_rdata(HBM10_AXI_0_rdata),
    .HBM10_AXI_0_rid(HBM10_AXI_0_rid),
    .HBM10_AXI_0_rlast(HBM10_AXI_0_rlast),
    .HBM10_AXI_0_rready(HBM10_AXI_0_rready),
    .HBM10_AXI_0_rresp(HBM10_AXI_0_rresp),
    .HBM10_AXI_0_rvalid(HBM10_AXI_0_rvalid),
    .HBM10_AXI_0_wdata(HBM10_AXI_0_wdata),
    .HBM10_AXI_0_wlast(HBM10_AXI_0_wlast),
    .HBM10_AXI_0_wready(HBM10_AXI_0_wready),
    .HBM10_AXI_0_wstrb(HBM10_AXI_0_wstrb),
    .HBM10_AXI_0_wvalid(HBM10_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM11_AXI_0_araddr({24'h00_0000,8'h41,1'b0,HBM11_AXI_0_araddr[30:0]}),
    .HBM11_AXI_0_arburst(HBM11_AXI_0_arburst),
    .HBM11_AXI_0_arcache(HBM11_AXI_0_arcache),
    .HBM11_AXI_0_arid(HBM11_AXI_0_arid),
    .HBM11_AXI_0_arlen(HBM11_AXI_0_arlen),
    .HBM11_AXI_0_arlock(HBM11_AXI_0_arlock),
    .HBM11_AXI_0_arprot(HBM11_AXI_0_arprot),
    .HBM11_AXI_0_arready(HBM11_AXI_0_arready),
    .HBM11_AXI_0_arsize(HBM11_AXI_0_arsize),
    .HBM11_AXI_0_aruser(HBM11_AXI_0_aruser),
    .HBM11_AXI_0_arvalid(HBM11_AXI_0_arvalid),
    .HBM11_AXI_0_awaddr(HBM11_AXI_0_awaddr),
    .HBM11_AXI_0_awburst(HBM11_AXI_0_awburst),
    .HBM11_AXI_0_awcache(HBM11_AXI_0_awcache),
    .HBM11_AXI_0_awid(HBM11_AXI_0_awid),
    .HBM11_AXI_0_awlen(HBM11_AXI_0_awlen),
    .HBM11_AXI_0_awlock(HBM11_AXI_0_awlock),
    .HBM11_AXI_0_awprot(HBM11_AXI_0_awprot),
    .HBM11_AXI_0_awready(HBM11_AXI_0_awready),
    .HBM11_AXI_0_awsize(HBM11_AXI_0_awsize),
    .HBM11_AXI_0_awuser(HBM11_AXI_0_awuser),
    .HBM11_AXI_0_awvalid(HBM11_AXI_0_awvalid),
    .HBM11_AXI_0_bid(HBM11_AXI_0_bid),
    .HBM11_AXI_0_bready(HBM11_AXI_0_bready),
    .HBM11_AXI_0_bresp(HBM11_AXI_0_bresp),
    .HBM11_AXI_0_buser(HBM11_AXI_0_buser),
    .HBM11_AXI_0_bvalid(HBM11_AXI_0_bvalid),
    .HBM11_AXI_0_rdata(HBM11_AXI_0_rdata),
    .HBM11_AXI_0_rid(HBM11_AXI_0_rid),
    .HBM11_AXI_0_rlast(HBM11_AXI_0_rlast),
    .HBM11_AXI_0_rready(HBM11_AXI_0_rready),
    .HBM11_AXI_0_rresp(HBM11_AXI_0_rresp),
    .HBM11_AXI_0_rvalid(HBM11_AXI_0_rvalid),
    .HBM11_AXI_0_wdata(HBM11_AXI_0_wdata),
    .HBM11_AXI_0_wlast(HBM11_AXI_0_wlast),
    .HBM11_AXI_0_wready(HBM11_AXI_0_wready),
    .HBM11_AXI_0_wstrb(HBM11_AXI_0_wstrb),
    .HBM11_AXI_0_wvalid(HBM11_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM12_AXI_0_araddr({24'h00_0000,8'h41,1'b1,HBM12_AXI_0_araddr[30:0]}),
    .HBM12_AXI_0_arburst(HBM12_AXI_0_arburst),
    .HBM12_AXI_0_arcache(HBM12_AXI_0_arcache),
    .HBM12_AXI_0_arid(HBM12_AXI_0_arid),
    .HBM12_AXI_0_arlen(HBM12_AXI_0_arlen),
    .HBM12_AXI_0_arlock(HBM12_AXI_0_arlock),
    .HBM12_AXI_0_arprot(HBM12_AXI_0_arprot),
    .HBM12_AXI_0_arready(HBM12_AXI_0_arready),
    .HBM12_AXI_0_arsize(HBM12_AXI_0_arsize),
    .HBM12_AXI_0_aruser(HBM12_AXI_0_aruser),
    .HBM12_AXI_0_arvalid(HBM12_AXI_0_arvalid),
    .HBM12_AXI_0_awaddr(HBM12_AXI_0_awaddr),
    .HBM12_AXI_0_awburst(HBM12_AXI_0_awburst),
    .HBM12_AXI_0_awcache(HBM12_AXI_0_awcache),
    .HBM12_AXI_0_awid(HBM12_AXI_0_awid),
    .HBM12_AXI_0_awlen(HBM12_AXI_0_awlen),
    .HBM12_AXI_0_awlock(HBM12_AXI_0_awlock),
    .HBM12_AXI_0_awprot(HBM12_AXI_0_awprot),
    .HBM12_AXI_0_awready(HBM12_AXI_0_awready),
    .HBM12_AXI_0_awsize(HBM12_AXI_0_awsize),
    .HBM12_AXI_0_awuser(HBM12_AXI_0_awuser),
    .HBM12_AXI_0_awvalid(HBM12_AXI_0_awvalid),
    .HBM12_AXI_0_bid(HBM12_AXI_0_bid),
    .HBM12_AXI_0_bready(HBM12_AXI_0_bready),
    .HBM12_AXI_0_bresp(HBM12_AXI_0_bresp),
    .HBM12_AXI_0_buser(HBM12_AXI_0_buser),
    .HBM12_AXI_0_bvalid(HBM12_AXI_0_bvalid),
    .HBM12_AXI_0_rdata(HBM12_AXI_0_rdata),
    .HBM12_AXI_0_rid(HBM12_AXI_0_rid),
    .HBM12_AXI_0_rlast(HBM12_AXI_0_rlast),
    .HBM12_AXI_0_rready(HBM12_AXI_0_rready),
    .HBM12_AXI_0_rresp(HBM12_AXI_0_rresp),
    .HBM12_AXI_0_rvalid(HBM12_AXI_0_rvalid),
    .HBM12_AXI_0_wdata(HBM12_AXI_0_wdata),
    .HBM12_AXI_0_wlast(HBM12_AXI_0_wlast),
    .HBM12_AXI_0_wready(HBM12_AXI_0_wready),
    .HBM12_AXI_0_wstrb(HBM12_AXI_0_wstrb),
    .HBM12_AXI_0_wvalid(HBM12_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM13_AXI_0_araddr({24'h00_0000,8'h41,1'b1,HBM13_AXI_0_araddr[30:0]}),
    .HBM13_AXI_0_arburst(HBM13_AXI_0_arburst),
    .HBM13_AXI_0_arcache(HBM13_AXI_0_arcache),
    .HBM13_AXI_0_arid(HBM13_AXI_0_arid),
    .HBM13_AXI_0_arlen(HBM13_AXI_0_arlen),
    .HBM13_AXI_0_arlock(HBM13_AXI_0_arlock),
    .HBM13_AXI_0_arprot(HBM13_AXI_0_arprot),
    .HBM13_AXI_0_arready(HBM13_AXI_0_arready),
    .HBM13_AXI_0_arsize(HBM13_AXI_0_arsize),
    .HBM13_AXI_0_aruser(HBM13_AXI_0_aruser),
    .HBM13_AXI_0_arvalid(HBM13_AXI_0_arvalid),
    .HBM13_AXI_0_awaddr(HBM13_AXI_0_awaddr),
    .HBM13_AXI_0_awburst(HBM13_AXI_0_awburst),
    .HBM13_AXI_0_awcache(HBM13_AXI_0_awcache),
    .HBM13_AXI_0_awid(HBM13_AXI_0_awid),
    .HBM13_AXI_0_awlen(HBM13_AXI_0_awlen),
    .HBM13_AXI_0_awlock(HBM13_AXI_0_awlock),
    .HBM13_AXI_0_awprot(HBM13_AXI_0_awprot),
    .HBM13_AXI_0_awready(HBM13_AXI_0_awready),
    .HBM13_AXI_0_awsize(HBM13_AXI_0_awsize),
    .HBM13_AXI_0_awuser(HBM13_AXI_0_awuser),
    .HBM13_AXI_0_awvalid(HBM13_AXI_0_awvalid),
    .HBM13_AXI_0_bid(HBM13_AXI_0_bid),
    .HBM13_AXI_0_bready(HBM13_AXI_0_bready),
    .HBM13_AXI_0_bresp(HBM13_AXI_0_bresp),
    .HBM13_AXI_0_buser(HBM13_AXI_0_buser),
    .HBM13_AXI_0_bvalid(HBM13_AXI_0_bvalid),
    .HBM13_AXI_0_rdata(HBM13_AXI_0_rdata),
    .HBM13_AXI_0_rid(HBM13_AXI_0_rid),
    .HBM13_AXI_0_rlast(HBM13_AXI_0_rlast),
    .HBM13_AXI_0_rready(HBM13_AXI_0_rready),
    .HBM13_AXI_0_rresp(HBM13_AXI_0_rresp),
    .HBM13_AXI_0_rvalid(HBM13_AXI_0_rvalid),
    .HBM13_AXI_0_wdata(HBM13_AXI_0_wdata),
    .HBM13_AXI_0_wlast(HBM13_AXI_0_wlast),
    .HBM13_AXI_0_wready(HBM13_AXI_0_wready),
    .HBM13_AXI_0_wstrb(HBM13_AXI_0_wstrb),
    .HBM13_AXI_0_wvalid(HBM13_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM14_AXI_0_araddr({24'h00_0000,8'h41,1'b1,HBM14_AXI_0_araddr[30:0]}),
    .HBM14_AXI_0_arburst(HBM14_AXI_0_arburst),
    .HBM14_AXI_0_arcache(HBM14_AXI_0_arcache),
    .HBM14_AXI_0_arid(HBM14_AXI_0_arid),
    .HBM14_AXI_0_arlen(HBM14_AXI_0_arlen),
    .HBM14_AXI_0_arlock(HBM14_AXI_0_arlock),
    .HBM14_AXI_0_arprot(HBM14_AXI_0_arprot),
    .HBM14_AXI_0_arready(HBM14_AXI_0_arready),
    .HBM14_AXI_0_arsize(HBM14_AXI_0_arsize),
    .HBM14_AXI_0_aruser(HBM14_AXI_0_aruser),
    .HBM14_AXI_0_arvalid(HBM14_AXI_0_arvalid),
    .HBM14_AXI_0_awaddr(HBM14_AXI_0_awaddr),
    .HBM14_AXI_0_awburst(HBM14_AXI_0_awburst),
    .HBM14_AXI_0_awcache(HBM14_AXI_0_awcache),
    .HBM14_AXI_0_awid(HBM14_AXI_0_awid),
    .HBM14_AXI_0_awlen(HBM14_AXI_0_awlen),
    .HBM14_AXI_0_awlock(HBM14_AXI_0_awlock),
    .HBM14_AXI_0_awprot(HBM14_AXI_0_awprot),
    .HBM14_AXI_0_awready(HBM14_AXI_0_awready),
    .HBM14_AXI_0_awsize(HBM14_AXI_0_awsize),
    .HBM14_AXI_0_awuser(HBM14_AXI_0_awuser),
    .HBM14_AXI_0_awvalid(HBM14_AXI_0_awvalid),
    .HBM14_AXI_0_bid(HBM14_AXI_0_bid),
    .HBM14_AXI_0_bready(HBM14_AXI_0_bready),
    .HBM14_AXI_0_bresp(HBM14_AXI_0_bresp),
    .HBM14_AXI_0_buser(HBM14_AXI_0_buser),
    .HBM14_AXI_0_bvalid(HBM14_AXI_0_bvalid),
    .HBM14_AXI_0_rdata(HBM14_AXI_0_rdata),
    .HBM14_AXI_0_rid(HBM14_AXI_0_rid),
    .HBM14_AXI_0_rlast(HBM14_AXI_0_rlast),
    .HBM14_AXI_0_rready(HBM14_AXI_0_rready),
    .HBM14_AXI_0_rresp(HBM14_AXI_0_rresp),
    .HBM14_AXI_0_rvalid(HBM14_AXI_0_rvalid),
    .HBM14_AXI_0_wdata(HBM14_AXI_0_wdata),
    .HBM14_AXI_0_wlast(HBM14_AXI_0_wlast),
    .HBM14_AXI_0_wready(HBM14_AXI_0_wready),
    .HBM14_AXI_0_wstrb(HBM14_AXI_0_wstrb),
    .HBM14_AXI_0_wvalid(HBM14_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM15_AXI_0_araddr({24'h00_0000,8'h41,1'b1,HBM15_AXI_0_araddr[30:0]}),
    .HBM15_AXI_0_arburst(HBM15_AXI_0_arburst),
    .HBM15_AXI_0_arcache(HBM15_AXI_0_arcache),
    .HBM15_AXI_0_arid(HBM15_AXI_0_arid),
    .HBM15_AXI_0_arlen(HBM15_AXI_0_arlen),
    .HBM15_AXI_0_arlock(HBM15_AXI_0_arlock),
    .HBM15_AXI_0_arprot(HBM15_AXI_0_arprot),
    .HBM15_AXI_0_arready(HBM15_AXI_0_arready),
    .HBM15_AXI_0_arsize(HBM15_AXI_0_arsize),
    .HBM15_AXI_0_aruser(HBM15_AXI_0_aruser),
    .HBM15_AXI_0_arvalid(HBM15_AXI_0_arvalid),
    .HBM15_AXI_0_awaddr(HBM15_AXI_0_awaddr),
    .HBM15_AXI_0_awburst(HBM15_AXI_0_awburst),
    .HBM15_AXI_0_awcache(HBM15_AXI_0_awcache),
    .HBM15_AXI_0_awid(HBM15_AXI_0_awid),
    .HBM15_AXI_0_awlen(HBM15_AXI_0_awlen),
    .HBM15_AXI_0_awlock(HBM15_AXI_0_awlock),
    .HBM15_AXI_0_awprot(HBM15_AXI_0_awprot),
    .HBM15_AXI_0_awready(HBM15_AXI_0_awready),
    .HBM15_AXI_0_awsize(HBM15_AXI_0_awsize),
    .HBM15_AXI_0_awuser(HBM15_AXI_0_awuser),
    .HBM15_AXI_0_awvalid(HBM15_AXI_0_awvalid),
    .HBM15_AXI_0_bid(HBM15_AXI_0_bid),
    .HBM15_AXI_0_bready(HBM15_AXI_0_bready),
    .HBM15_AXI_0_bresp(HBM15_AXI_0_bresp),
    .HBM15_AXI_0_buser(HBM15_AXI_0_buser),
    .HBM15_AXI_0_bvalid(HBM15_AXI_0_bvalid),
    .HBM15_AXI_0_rdata(HBM15_AXI_0_rdata),
    .HBM15_AXI_0_rid(HBM15_AXI_0_rid),
    .HBM15_AXI_0_rlast(HBM15_AXI_0_rlast),
    .HBM15_AXI_0_rready(HBM15_AXI_0_rready),
    .HBM15_AXI_0_rresp(HBM15_AXI_0_rresp),
    .HBM15_AXI_0_rvalid(HBM15_AXI_0_rvalid),
    .HBM15_AXI_0_wdata(HBM15_AXI_0_wdata),
    .HBM15_AXI_0_wlast(HBM15_AXI_0_wlast),
    .HBM15_AXI_0_wready(HBM15_AXI_0_wready),
    .HBM15_AXI_0_wstrb(HBM15_AXI_0_wstrb),
    .HBM15_AXI_0_wvalid(HBM15_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM16_AXI_0_araddr({24'h00_0000,8'h42,1'b0,HBM16_AXI_0_araddr[30:0]}),
    .HBM16_AXI_0_arburst(HBM16_AXI_0_arburst),
    .HBM16_AXI_0_arcache(HBM16_AXI_0_arcache),
    .HBM16_AXI_0_arid(HBM16_AXI_0_arid),
    .HBM16_AXI_0_arlen(HBM16_AXI_0_arlen),
    .HBM16_AXI_0_arlock(HBM16_AXI_0_arlock),
    .HBM16_AXI_0_arprot(HBM16_AXI_0_arprot),
    .HBM16_AXI_0_arready(HBM16_AXI_0_arready),
    .HBM16_AXI_0_arsize(HBM16_AXI_0_arsize),
    .HBM16_AXI_0_aruser(HBM16_AXI_0_aruser),
    .HBM16_AXI_0_arvalid(HBM16_AXI_0_arvalid),
    .HBM16_AXI_0_awaddr(HBM16_AXI_0_awaddr),
    .HBM16_AXI_0_awburst(HBM16_AXI_0_awburst),
    .HBM16_AXI_0_awcache(HBM16_AXI_0_awcache),
    .HBM16_AXI_0_awid(HBM16_AXI_0_awid),
    .HBM16_AXI_0_awlen(HBM16_AXI_0_awlen),
    .HBM16_AXI_0_awlock(HBM16_AXI_0_awlock),
    .HBM16_AXI_0_awprot(HBM16_AXI_0_awprot),
    .HBM16_AXI_0_awready(HBM16_AXI_0_awready),
    .HBM16_AXI_0_awsize(HBM16_AXI_0_awsize),
    .HBM16_AXI_0_awuser(HBM16_AXI_0_awuser),
    .HBM16_AXI_0_awvalid(HBM16_AXI_0_awvalid),
    .HBM16_AXI_0_bid(HBM16_AXI_0_bid),
    .HBM16_AXI_0_bready(HBM16_AXI_0_bready),
    .HBM16_AXI_0_bresp(HBM16_AXI_0_bresp),
    .HBM16_AXI_0_buser(HBM16_AXI_0_buser),
    .HBM16_AXI_0_bvalid(HBM16_AXI_0_bvalid),
    .HBM16_AXI_0_rdata(HBM16_AXI_0_rdata),
    .HBM16_AXI_0_rid(HBM16_AXI_0_rid),
    .HBM16_AXI_0_rlast(HBM16_AXI_0_rlast),
    .HBM16_AXI_0_rready(HBM16_AXI_0_rready),
    .HBM16_AXI_0_rresp(HBM16_AXI_0_rresp),
    .HBM16_AXI_0_rvalid(HBM16_AXI_0_rvalid),
    .HBM16_AXI_0_wdata(HBM16_AXI_0_wdata),
    .HBM16_AXI_0_wlast(HBM16_AXI_0_wlast),
    .HBM16_AXI_0_wready(HBM16_AXI_0_wready),
    .HBM16_AXI_0_wstrb(HBM16_AXI_0_wstrb),
    .HBM16_AXI_0_wvalid(HBM16_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM17_AXI_0_araddr({24'h00_0000,8'h42,1'b0,HBM17_AXI_0_araddr[30:0]}),
    .HBM17_AXI_0_arburst(HBM17_AXI_0_arburst),
    .HBM17_AXI_0_arcache(HBM17_AXI_0_arcache),
    .HBM17_AXI_0_arid(HBM17_AXI_0_arid),
    .HBM17_AXI_0_arlen(HBM17_AXI_0_arlen),
    .HBM17_AXI_0_arlock(HBM17_AXI_0_arlock),
    .HBM17_AXI_0_arprot(HBM17_AXI_0_arprot),
    .HBM17_AXI_0_arready(HBM17_AXI_0_arready),
    .HBM17_AXI_0_arsize(HBM17_AXI_0_arsize),
    .HBM17_AXI_0_aruser(HBM17_AXI_0_aruser),
    .HBM17_AXI_0_arvalid(HBM17_AXI_0_arvalid),
    .HBM17_AXI_0_awaddr(HBM17_AXI_0_awaddr),
    .HBM17_AXI_0_awburst(HBM17_AXI_0_awburst),
    .HBM17_AXI_0_awcache(HBM17_AXI_0_awcache),
    .HBM17_AXI_0_awid(HBM17_AXI_0_awid),
    .HBM17_AXI_0_awlen(HBM17_AXI_0_awlen),
    .HBM17_AXI_0_awlock(HBM17_AXI_0_awlock),
    .HBM17_AXI_0_awprot(HBM17_AXI_0_awprot),
    .HBM17_AXI_0_awready(HBM17_AXI_0_awready),
    .HBM17_AXI_0_awsize(HBM17_AXI_0_awsize),
    .HBM17_AXI_0_awuser(HBM17_AXI_0_awuser),
    .HBM17_AXI_0_awvalid(HBM17_AXI_0_awvalid),
    .HBM17_AXI_0_bid(HBM17_AXI_0_bid),
    .HBM17_AXI_0_bready(HBM17_AXI_0_bready),
    .HBM17_AXI_0_bresp(HBM17_AXI_0_bresp),
    .HBM17_AXI_0_buser(HBM17_AXI_0_buser),
    .HBM17_AXI_0_bvalid(HBM17_AXI_0_bvalid),
    .HBM17_AXI_0_rdata(HBM17_AXI_0_rdata),
    .HBM17_AXI_0_rid(HBM17_AXI_0_rid),
    .HBM17_AXI_0_rlast(HBM17_AXI_0_rlast),
    .HBM17_AXI_0_rready(HBM17_AXI_0_rready),
    .HBM17_AXI_0_rresp(HBM17_AXI_0_rresp),
    .HBM17_AXI_0_rvalid(HBM17_AXI_0_rvalid),
    .HBM17_AXI_0_wdata(HBM17_AXI_0_wdata),
    .HBM17_AXI_0_wlast(HBM17_AXI_0_wlast),
    .HBM17_AXI_0_wready(HBM17_AXI_0_wready),
    .HBM17_AXI_0_wstrb(HBM17_AXI_0_wstrb),
    .HBM17_AXI_0_wvalid(HBM17_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM18_AXI_0_araddr({24'h00_0000,8'h42,1'b0,HBM18_AXI_0_araddr[30:0]}),
    .HBM18_AXI_0_arburst(HBM18_AXI_0_arburst),
    .HBM18_AXI_0_arcache(HBM18_AXI_0_arcache),
    .HBM18_AXI_0_arid(HBM18_AXI_0_arid),
    .HBM18_AXI_0_arlen(HBM18_AXI_0_arlen),
    .HBM18_AXI_0_arlock(HBM18_AXI_0_arlock),
    .HBM18_AXI_0_arprot(HBM18_AXI_0_arprot),
    .HBM18_AXI_0_arready(HBM18_AXI_0_arready),
    .HBM18_AXI_0_arsize(HBM18_AXI_0_arsize),
    .HBM18_AXI_0_aruser(HBM18_AXI_0_aruser),
    .HBM18_AXI_0_arvalid(HBM18_AXI_0_arvalid),
    .HBM18_AXI_0_awaddr(HBM18_AXI_0_awaddr),
    .HBM18_AXI_0_awburst(HBM18_AXI_0_awburst),
    .HBM18_AXI_0_awcache(HBM18_AXI_0_awcache),
    .HBM18_AXI_0_awid(HBM18_AXI_0_awid),
    .HBM18_AXI_0_awlen(HBM18_AXI_0_awlen),
    .HBM18_AXI_0_awlock(HBM18_AXI_0_awlock),
    .HBM18_AXI_0_awprot(HBM18_AXI_0_awprot),
    .HBM18_AXI_0_awready(HBM18_AXI_0_awready),
    .HBM18_AXI_0_awsize(HBM18_AXI_0_awsize),
    .HBM18_AXI_0_awuser(HBM18_AXI_0_awuser),
    .HBM18_AXI_0_awvalid(HBM18_AXI_0_awvalid),
    .HBM18_AXI_0_bid(HBM18_AXI_0_bid),
    .HBM18_AXI_0_bready(HBM18_AXI_0_bready),
    .HBM18_AXI_0_bresp(HBM18_AXI_0_bresp),
    .HBM18_AXI_0_buser(HBM18_AXI_0_buser),
    .HBM18_AXI_0_bvalid(HBM18_AXI_0_bvalid),
    .HBM18_AXI_0_rdata(HBM18_AXI_0_rdata),
    .HBM18_AXI_0_rid(HBM18_AXI_0_rid),
    .HBM18_AXI_0_rlast(HBM18_AXI_0_rlast),
    .HBM18_AXI_0_rready(HBM18_AXI_0_rready),
    .HBM18_AXI_0_rresp(HBM18_AXI_0_rresp),
    .HBM18_AXI_0_rvalid(HBM18_AXI_0_rvalid),
    .HBM18_AXI_0_wdata(HBM18_AXI_0_wdata),
    .HBM18_AXI_0_wlast(HBM18_AXI_0_wlast),
    .HBM18_AXI_0_wready(HBM18_AXI_0_wready),
    .HBM18_AXI_0_wstrb(HBM18_AXI_0_wstrb),
    .HBM18_AXI_0_wvalid(HBM18_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM19_AXI_0_araddr({24'h00_0000,8'h42,1'b0,HBM19_AXI_0_araddr[30:0]}),
    .HBM19_AXI_0_arburst(HBM19_AXI_0_arburst),
    .HBM19_AXI_0_arcache(HBM19_AXI_0_arcache),
    .HBM19_AXI_0_arid(HBM19_AXI_0_arid),
    .HBM19_AXI_0_arlen(HBM19_AXI_0_arlen),
    .HBM19_AXI_0_arlock(HBM19_AXI_0_arlock),
    .HBM19_AXI_0_arprot(HBM19_AXI_0_arprot),
    .HBM19_AXI_0_arready(HBM19_AXI_0_arready),
    .HBM19_AXI_0_arsize(HBM19_AXI_0_arsize),
    .HBM19_AXI_0_aruser(HBM19_AXI_0_aruser),
    .HBM19_AXI_0_arvalid(HBM19_AXI_0_arvalid),
    .HBM19_AXI_0_awaddr(HBM19_AXI_0_awaddr),
    .HBM19_AXI_0_awburst(HBM19_AXI_0_awburst),
    .HBM19_AXI_0_awcache(HBM19_AXI_0_awcache),
    .HBM19_AXI_0_awid(HBM19_AXI_0_awid),
    .HBM19_AXI_0_awlen(HBM19_AXI_0_awlen),
    .HBM19_AXI_0_awlock(HBM19_AXI_0_awlock),
    .HBM19_AXI_0_awprot(HBM19_AXI_0_awprot),
    .HBM19_AXI_0_awready(HBM19_AXI_0_awready),
    .HBM19_AXI_0_awsize(HBM19_AXI_0_awsize),
    .HBM19_AXI_0_awuser(HBM19_AXI_0_awuser),
    .HBM19_AXI_0_awvalid(HBM19_AXI_0_awvalid),
    .HBM19_AXI_0_bid(HBM19_AXI_0_bid),
    .HBM19_AXI_0_bready(HBM19_AXI_0_bready),
    .HBM19_AXI_0_bresp(HBM19_AXI_0_bresp),
    .HBM19_AXI_0_buser(HBM19_AXI_0_buser),
    .HBM19_AXI_0_bvalid(HBM19_AXI_0_bvalid),
    .HBM19_AXI_0_rdata(HBM19_AXI_0_rdata),
    .HBM19_AXI_0_rid(HBM19_AXI_0_rid),
    .HBM19_AXI_0_rlast(HBM19_AXI_0_rlast),
    .HBM19_AXI_0_rready(HBM19_AXI_0_rready),
    .HBM19_AXI_0_rresp(HBM19_AXI_0_rresp),
    .HBM19_AXI_0_rvalid(HBM19_AXI_0_rvalid),
    .HBM19_AXI_0_wdata(HBM19_AXI_0_wdata),
    .HBM19_AXI_0_wlast(HBM19_AXI_0_wlast),
    .HBM19_AXI_0_wready(HBM19_AXI_0_wready),
    .HBM19_AXI_0_wstrb(HBM19_AXI_0_wstrb),
    .HBM19_AXI_0_wvalid(HBM19_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM20_AXI_0_araddr({24'h00_0000,8'h42,1'b1,HBM20_AXI_0_araddr[30:0]}),
    .HBM20_AXI_0_arburst(HBM20_AXI_0_arburst),
    .HBM20_AXI_0_arcache(HBM20_AXI_0_arcache),
    .HBM20_AXI_0_arid(HBM20_AXI_0_arid),
    .HBM20_AXI_0_arlen(HBM20_AXI_0_arlen),
    .HBM20_AXI_0_arlock(HBM20_AXI_0_arlock),
    .HBM20_AXI_0_arprot(HBM20_AXI_0_arprot),
    .HBM20_AXI_0_arready(HBM20_AXI_0_arready),
    .HBM20_AXI_0_arsize(HBM20_AXI_0_arsize),
    .HBM20_AXI_0_aruser(HBM20_AXI_0_aruser),
    .HBM20_AXI_0_arvalid(HBM20_AXI_0_arvalid),
    .HBM20_AXI_0_awaddr(HBM20_AXI_0_awaddr),
    .HBM20_AXI_0_awburst(HBM20_AXI_0_awburst),
    .HBM20_AXI_0_awcache(HBM20_AXI_0_awcache),
    .HBM20_AXI_0_awid(HBM20_AXI_0_awid),
    .HBM20_AXI_0_awlen(HBM20_AXI_0_awlen),
    .HBM20_AXI_0_awlock(HBM20_AXI_0_awlock),
    .HBM20_AXI_0_awprot(HBM20_AXI_0_awprot),
    .HBM20_AXI_0_awready(HBM20_AXI_0_awready),
    .HBM20_AXI_0_awsize(HBM20_AXI_0_awsize),
    .HBM20_AXI_0_awuser(HBM20_AXI_0_awuser),
    .HBM20_AXI_0_awvalid(HBM20_AXI_0_awvalid),
    .HBM20_AXI_0_bid(HBM20_AXI_0_bid),
    .HBM20_AXI_0_bready(HBM20_AXI_0_bready),
    .HBM20_AXI_0_bresp(HBM20_AXI_0_bresp),
    .HBM20_AXI_0_buser(HBM20_AXI_0_buser),
    .HBM20_AXI_0_bvalid(HBM20_AXI_0_bvalid),
    .HBM20_AXI_0_rdata(HBM20_AXI_0_rdata),
    .HBM20_AXI_0_rid(HBM20_AXI_0_rid),
    .HBM20_AXI_0_rlast(HBM20_AXI_0_rlast),
    .HBM20_AXI_0_rready(HBM20_AXI_0_rready),
    .HBM20_AXI_0_rresp(HBM20_AXI_0_rresp),
    .HBM20_AXI_0_rvalid(HBM20_AXI_0_rvalid),
    .HBM20_AXI_0_wdata(HBM20_AXI_0_wdata),
    .HBM20_AXI_0_wlast(HBM20_AXI_0_wlast),
    .HBM20_AXI_0_wready(HBM20_AXI_0_wready),
    .HBM20_AXI_0_wstrb(HBM20_AXI_0_wstrb),
    .HBM20_AXI_0_wvalid(HBM20_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM21_AXI_0_araddr({24'h00_0000,8'h42,1'b1,HBM21_AXI_0_araddr[30:0]}),
    .HBM21_AXI_0_arburst(HBM21_AXI_0_arburst),
    .HBM21_AXI_0_arcache(HBM21_AXI_0_arcache),
    .HBM21_AXI_0_arid(HBM21_AXI_0_arid),
    .HBM21_AXI_0_arlen(HBM21_AXI_0_arlen),
    .HBM21_AXI_0_arlock(HBM21_AXI_0_arlock),
    .HBM21_AXI_0_arprot(HBM21_AXI_0_arprot),
    .HBM21_AXI_0_arready(HBM21_AXI_0_arready),
    .HBM21_AXI_0_arsize(HBM21_AXI_0_arsize),
    .HBM21_AXI_0_aruser(HBM21_AXI_0_aruser),
    .HBM21_AXI_0_arvalid(HBM21_AXI_0_arvalid),
    .HBM21_AXI_0_awaddr(HBM21_AXI_0_awaddr),
    .HBM21_AXI_0_awburst(HBM21_AXI_0_awburst),
    .HBM21_AXI_0_awcache(HBM21_AXI_0_awcache),
    .HBM21_AXI_0_awid(HBM21_AXI_0_awid),
    .HBM21_AXI_0_awlen(HBM21_AXI_0_awlen),
    .HBM21_AXI_0_awlock(HBM21_AXI_0_awlock),
    .HBM21_AXI_0_awprot(HBM21_AXI_0_awprot),
    .HBM21_AXI_0_awready(HBM21_AXI_0_awready),
    .HBM21_AXI_0_awsize(HBM21_AXI_0_awsize),
    .HBM21_AXI_0_awuser(HBM21_AXI_0_awuser),
    .HBM21_AXI_0_awvalid(HBM21_AXI_0_awvalid),
    .HBM21_AXI_0_bid(HBM21_AXI_0_bid),
    .HBM21_AXI_0_bready(HBM21_AXI_0_bready),
    .HBM21_AXI_0_bresp(HBM21_AXI_0_bresp),
    .HBM21_AXI_0_buser(HBM21_AXI_0_buser),
    .HBM21_AXI_0_bvalid(HBM21_AXI_0_bvalid),
    .HBM21_AXI_0_rdata(HBM21_AXI_0_rdata),
    .HBM21_AXI_0_rid(HBM21_AXI_0_rid),
    .HBM21_AXI_0_rlast(HBM21_AXI_0_rlast),
    .HBM21_AXI_0_rready(HBM21_AXI_0_rready),
    .HBM21_AXI_0_rresp(HBM21_AXI_0_rresp),
    .HBM21_AXI_0_rvalid(HBM21_AXI_0_rvalid),
    .HBM21_AXI_0_wdata(HBM21_AXI_0_wdata),
    .HBM21_AXI_0_wlast(HBM21_AXI_0_wlast),
    .HBM21_AXI_0_wready(HBM21_AXI_0_wready),
    .HBM21_AXI_0_wstrb(HBM21_AXI_0_wstrb),
    .HBM21_AXI_0_wvalid(HBM21_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM22_AXI_0_araddr({24'h00_0000,8'h42,1'b1,HBM22_AXI_0_araddr[30:0]}),
    .HBM22_AXI_0_arburst(HBM22_AXI_0_arburst),
    .HBM22_AXI_0_arcache(HBM22_AXI_0_arcache),
    .HBM22_AXI_0_arid(HBM22_AXI_0_arid),
    .HBM22_AXI_0_arlen(HBM22_AXI_0_arlen),
    .HBM22_AXI_0_arlock(HBM22_AXI_0_arlock),
    .HBM22_AXI_0_arprot(HBM22_AXI_0_arprot),
    .HBM22_AXI_0_arready(HBM22_AXI_0_arready),
    .HBM22_AXI_0_arsize(HBM22_AXI_0_arsize),
    .HBM22_AXI_0_aruser(HBM22_AXI_0_aruser),
    .HBM22_AXI_0_arvalid(HBM22_AXI_0_arvalid),
    .HBM22_AXI_0_awaddr(HBM22_AXI_0_awaddr),
    .HBM22_AXI_0_awburst(HBM22_AXI_0_awburst),
    .HBM22_AXI_0_awcache(HBM22_AXI_0_awcache),
    .HBM22_AXI_0_awid(HBM22_AXI_0_awid),
    .HBM22_AXI_0_awlen(HBM22_AXI_0_awlen),
    .HBM22_AXI_0_awlock(HBM22_AXI_0_awlock),
    .HBM22_AXI_0_awprot(HBM22_AXI_0_awprot),
    .HBM22_AXI_0_awready(HBM22_AXI_0_awready),
    .HBM22_AXI_0_awsize(HBM22_AXI_0_awsize),
    .HBM22_AXI_0_awuser(HBM22_AXI_0_awuser),
    .HBM22_AXI_0_awvalid(HBM22_AXI_0_awvalid),
    .HBM22_AXI_0_bid(HBM22_AXI_0_bid),
    .HBM22_AXI_0_bready(HBM22_AXI_0_bready),
    .HBM22_AXI_0_bresp(HBM22_AXI_0_bresp),
    .HBM22_AXI_0_buser(HBM22_AXI_0_buser),
    .HBM22_AXI_0_bvalid(HBM22_AXI_0_bvalid),
    .HBM22_AXI_0_rdata(HBM22_AXI_0_rdata),
    .HBM22_AXI_0_rid(HBM22_AXI_0_rid),
    .HBM22_AXI_0_rlast(HBM22_AXI_0_rlast),
    .HBM22_AXI_0_rready(HBM22_AXI_0_rready),
    .HBM22_AXI_0_rresp(HBM22_AXI_0_rresp),
    .HBM22_AXI_0_rvalid(HBM22_AXI_0_rvalid),
    .HBM22_AXI_0_wdata(HBM22_AXI_0_wdata),
    .HBM22_AXI_0_wlast(HBM22_AXI_0_wlast),
    .HBM22_AXI_0_wready(HBM22_AXI_0_wready),
    .HBM22_AXI_0_wstrb(HBM22_AXI_0_wstrb),
    .HBM22_AXI_0_wvalid(HBM22_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM23_AXI_0_araddr({24'h00_0000,8'h42,1'b1,HBM23_AXI_0_araddr[30:0]}),
    .HBM23_AXI_0_arburst(HBM23_AXI_0_arburst),
    .HBM23_AXI_0_arcache(HBM23_AXI_0_arcache),
    .HBM23_AXI_0_arid(HBM23_AXI_0_arid),
    .HBM23_AXI_0_arlen(HBM23_AXI_0_arlen),
    .HBM23_AXI_0_arlock(HBM23_AXI_0_arlock),
    .HBM23_AXI_0_arprot(HBM23_AXI_0_arprot),
    .HBM23_AXI_0_arready(HBM23_AXI_0_arready),
    .HBM23_AXI_0_arsize(HBM23_AXI_0_arsize),
    .HBM23_AXI_0_aruser(HBM23_AXI_0_aruser),
    .HBM23_AXI_0_arvalid(HBM23_AXI_0_arvalid),
    .HBM23_AXI_0_awaddr(HBM23_AXI_0_awaddr),
    .HBM23_AXI_0_awburst(HBM23_AXI_0_awburst),
    .HBM23_AXI_0_awcache(HBM23_AXI_0_awcache),
    .HBM23_AXI_0_awid(HBM23_AXI_0_awid),
    .HBM23_AXI_0_awlen(HBM23_AXI_0_awlen),
    .HBM23_AXI_0_awlock(HBM23_AXI_0_awlock),
    .HBM23_AXI_0_awprot(HBM23_AXI_0_awprot),
    .HBM23_AXI_0_awready(HBM23_AXI_0_awready),
    .HBM23_AXI_0_awsize(HBM23_AXI_0_awsize),
    .HBM23_AXI_0_awuser(HBM23_AXI_0_awuser),
    .HBM23_AXI_0_awvalid(HBM23_AXI_0_awvalid),
    .HBM23_AXI_0_bid(HBM23_AXI_0_bid),
    .HBM23_AXI_0_bready(HBM23_AXI_0_bready),
    .HBM23_AXI_0_bresp(HBM23_AXI_0_bresp),
    .HBM23_AXI_0_buser(HBM23_AXI_0_buser),
    .HBM23_AXI_0_bvalid(HBM23_AXI_0_bvalid),
    .HBM23_AXI_0_rdata(HBM23_AXI_0_rdata),
    .HBM23_AXI_0_rid(HBM23_AXI_0_rid),
    .HBM23_AXI_0_rlast(HBM23_AXI_0_rlast),
    .HBM23_AXI_0_rready(HBM23_AXI_0_rready),
    .HBM23_AXI_0_rresp(HBM23_AXI_0_rresp),
    .HBM23_AXI_0_rvalid(HBM23_AXI_0_rvalid),
    .HBM23_AXI_0_wdata(HBM23_AXI_0_wdata),
    .HBM23_AXI_0_wlast(HBM23_AXI_0_wlast),
    .HBM23_AXI_0_wready(HBM23_AXI_0_wready),
    .HBM23_AXI_0_wstrb(HBM23_AXI_0_wstrb),
    .HBM23_AXI_0_wvalid(HBM23_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM24_AXI_0_araddr({24'h00_0000,8'h43,1'b0,HBM24_AXI_0_araddr[30:0]}),
    .HBM24_AXI_0_arburst(HBM24_AXI_0_arburst),
    .HBM24_AXI_0_arcache(HBM24_AXI_0_arcache),
    .HBM24_AXI_0_arid(HBM24_AXI_0_arid),
    .HBM24_AXI_0_arlen(HBM24_AXI_0_arlen),
    .HBM24_AXI_0_arlock(HBM24_AXI_0_arlock),
    .HBM24_AXI_0_arprot(HBM24_AXI_0_arprot),
    .HBM24_AXI_0_arready(HBM24_AXI_0_arready),
    .HBM24_AXI_0_arsize(HBM24_AXI_0_arsize),
    .HBM24_AXI_0_aruser(HBM24_AXI_0_aruser),
    .HBM24_AXI_0_arvalid(HBM24_AXI_0_arvalid),
    .HBM24_AXI_0_awaddr(HBM24_AXI_0_awaddr),
    .HBM24_AXI_0_awburst(HBM24_AXI_0_awburst),
    .HBM24_AXI_0_awcache(HBM24_AXI_0_awcache),
    .HBM24_AXI_0_awid(HBM24_AXI_0_awid),
    .HBM24_AXI_0_awlen(HBM24_AXI_0_awlen),
    .HBM24_AXI_0_awlock(HBM24_AXI_0_awlock),
    .HBM24_AXI_0_awprot(HBM24_AXI_0_awprot),
    .HBM24_AXI_0_awready(HBM24_AXI_0_awready),
    .HBM24_AXI_0_awsize(HBM24_AXI_0_awsize),
    .HBM24_AXI_0_awuser(HBM24_AXI_0_awuser),
    .HBM24_AXI_0_awvalid(HBM24_AXI_0_awvalid),
    .HBM24_AXI_0_bid(HBM24_AXI_0_bid),
    .HBM24_AXI_0_bready(HBM24_AXI_0_bready),
    .HBM24_AXI_0_bresp(HBM24_AXI_0_bresp),
    .HBM24_AXI_0_buser(HBM24_AXI_0_buser),
    .HBM24_AXI_0_bvalid(HBM24_AXI_0_bvalid),
    .HBM24_AXI_0_rdata(HBM24_AXI_0_rdata),
    .HBM24_AXI_0_rid(HBM24_AXI_0_rid),
    .HBM24_AXI_0_rlast(HBM24_AXI_0_rlast),
    .HBM24_AXI_0_rready(HBM24_AXI_0_rready),
    .HBM24_AXI_0_rresp(HBM24_AXI_0_rresp),
    .HBM24_AXI_0_rvalid(HBM24_AXI_0_rvalid),
    .HBM24_AXI_0_wdata(HBM24_AXI_0_wdata),
    .HBM24_AXI_0_wlast(HBM24_AXI_0_wlast),
    .HBM24_AXI_0_wready(HBM24_AXI_0_wready),
    .HBM24_AXI_0_wstrb(HBM24_AXI_0_wstrb),
    .HBM24_AXI_0_wvalid(HBM24_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM25_AXI_0_araddr({24'h00_0000,8'h43,1'b0,HBM25_AXI_0_araddr[30:0]}),
    .HBM25_AXI_0_arburst(HBM25_AXI_0_arburst),
    .HBM25_AXI_0_arcache(HBM25_AXI_0_arcache),
    .HBM25_AXI_0_arid(HBM25_AXI_0_arid),
    .HBM25_AXI_0_arlen(HBM25_AXI_0_arlen),
    .HBM25_AXI_0_arlock(HBM25_AXI_0_arlock),
    .HBM25_AXI_0_arprot(HBM25_AXI_0_arprot),
    .HBM25_AXI_0_arready(HBM25_AXI_0_arready),
    .HBM25_AXI_0_arsize(HBM25_AXI_0_arsize),
    .HBM25_AXI_0_aruser(HBM25_AXI_0_aruser),
    .HBM25_AXI_0_arvalid(HBM25_AXI_0_arvalid),
    .HBM25_AXI_0_awaddr(HBM25_AXI_0_awaddr),
    .HBM25_AXI_0_awburst(HBM25_AXI_0_awburst),
    .HBM25_AXI_0_awcache(HBM25_AXI_0_awcache),
    .HBM25_AXI_0_awid(HBM25_AXI_0_awid),
    .HBM25_AXI_0_awlen(HBM25_AXI_0_awlen),
    .HBM25_AXI_0_awlock(HBM25_AXI_0_awlock),
    .HBM25_AXI_0_awprot(HBM25_AXI_0_awprot),
    .HBM25_AXI_0_awready(HBM25_AXI_0_awready),
    .HBM25_AXI_0_awsize(HBM25_AXI_0_awsize),
    .HBM25_AXI_0_awuser(HBM25_AXI_0_awuser),
    .HBM25_AXI_0_awvalid(HBM25_AXI_0_awvalid),
    .HBM25_AXI_0_bid(HBM25_AXI_0_bid),
    .HBM25_AXI_0_bready(HBM25_AXI_0_bready),
    .HBM25_AXI_0_bresp(HBM25_AXI_0_bresp),
    .HBM25_AXI_0_buser(HBM25_AXI_0_buser),
    .HBM25_AXI_0_bvalid(HBM25_AXI_0_bvalid),
    .HBM25_AXI_0_rdata(HBM25_AXI_0_rdata),
    .HBM25_AXI_0_rid(HBM25_AXI_0_rid),
    .HBM25_AXI_0_rlast(HBM25_AXI_0_rlast),
    .HBM25_AXI_0_rready(HBM25_AXI_0_rready),
    .HBM25_AXI_0_rresp(HBM25_AXI_0_rresp),
    .HBM25_AXI_0_rvalid(HBM25_AXI_0_rvalid),
    .HBM25_AXI_0_wdata(HBM25_AXI_0_wdata),
    .HBM25_AXI_0_wlast(HBM25_AXI_0_wlast),
    .HBM25_AXI_0_wready(HBM25_AXI_0_wready),
    .HBM25_AXI_0_wstrb(HBM25_AXI_0_wstrb),
    .HBM25_AXI_0_wvalid(HBM25_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM26_AXI_0_araddr({24'h00_0000,8'h43,1'b0,HBM26_AXI_0_araddr[30:0]}),
    .HBM26_AXI_0_arburst(HBM26_AXI_0_arburst),
    .HBM26_AXI_0_arcache(HBM26_AXI_0_arcache),
    .HBM26_AXI_0_arid(HBM26_AXI_0_arid),
    .HBM26_AXI_0_arlen(HBM26_AXI_0_arlen),
    .HBM26_AXI_0_arlock(HBM26_AXI_0_arlock),
    .HBM26_AXI_0_arprot(HBM26_AXI_0_arprot),
    .HBM26_AXI_0_arready(HBM26_AXI_0_arready),
    .HBM26_AXI_0_arsize(HBM26_AXI_0_arsize),
    .HBM26_AXI_0_aruser(HBM26_AXI_0_aruser),
    .HBM26_AXI_0_arvalid(HBM26_AXI_0_arvalid),
    .HBM26_AXI_0_awaddr(HBM26_AXI_0_awaddr),
    .HBM26_AXI_0_awburst(HBM26_AXI_0_awburst),
    .HBM26_AXI_0_awcache(HBM26_AXI_0_awcache),
    .HBM26_AXI_0_awid(HBM26_AXI_0_awid),
    .HBM26_AXI_0_awlen(HBM26_AXI_0_awlen),
    .HBM26_AXI_0_awlock(HBM26_AXI_0_awlock),
    .HBM26_AXI_0_awprot(HBM26_AXI_0_awprot),
    .HBM26_AXI_0_awready(HBM26_AXI_0_awready),
    .HBM26_AXI_0_awsize(HBM26_AXI_0_awsize),
    .HBM26_AXI_0_awuser(HBM26_AXI_0_awuser),
    .HBM26_AXI_0_awvalid(HBM26_AXI_0_awvalid),
    .HBM26_AXI_0_bid(HBM26_AXI_0_bid),
    .HBM26_AXI_0_bready(HBM26_AXI_0_bready),
    .HBM26_AXI_0_bresp(HBM26_AXI_0_bresp),
    .HBM26_AXI_0_buser(HBM26_AXI_0_buser),
    .HBM26_AXI_0_bvalid(HBM26_AXI_0_bvalid),
    .HBM26_AXI_0_rdata(HBM26_AXI_0_rdata),
    .HBM26_AXI_0_rid(HBM26_AXI_0_rid),
    .HBM26_AXI_0_rlast(HBM26_AXI_0_rlast),
    .HBM26_AXI_0_rready(HBM26_AXI_0_rready),
    .HBM26_AXI_0_rresp(HBM26_AXI_0_rresp),
    .HBM26_AXI_0_rvalid(HBM26_AXI_0_rvalid),
    .HBM26_AXI_0_wdata(HBM26_AXI_0_wdata),
    .HBM26_AXI_0_wlast(HBM26_AXI_0_wlast),
    .HBM26_AXI_0_wready(HBM26_AXI_0_wready),
    .HBM26_AXI_0_wstrb(HBM26_AXI_0_wstrb),
    .HBM26_AXI_0_wvalid(HBM26_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM27_AXI_0_araddr({24'h00_0000,8'h43,1'b0,HBM27_AXI_0_araddr[30:0]}),
    .HBM27_AXI_0_arburst(HBM27_AXI_0_arburst),
    .HBM27_AXI_0_arcache(HBM27_AXI_0_arcache),
    .HBM27_AXI_0_arid(HBM27_AXI_0_arid),
    .HBM27_AXI_0_arlen(HBM27_AXI_0_arlen),
    .HBM27_AXI_0_arlock(HBM27_AXI_0_arlock),
    .HBM27_AXI_0_arprot(HBM27_AXI_0_arprot),
    .HBM27_AXI_0_arready(HBM27_AXI_0_arready),
    .HBM27_AXI_0_arsize(HBM27_AXI_0_arsize),
    .HBM27_AXI_0_aruser(HBM27_AXI_0_aruser),
    .HBM27_AXI_0_arvalid(HBM27_AXI_0_arvalid),
    .HBM27_AXI_0_awaddr(HBM27_AXI_0_awaddr),
    .HBM27_AXI_0_awburst(HBM27_AXI_0_awburst),
    .HBM27_AXI_0_awcache(HBM27_AXI_0_awcache),
    .HBM27_AXI_0_awid(HBM27_AXI_0_awid),
    .HBM27_AXI_0_awlen(HBM27_AXI_0_awlen),
    .HBM27_AXI_0_awlock(HBM27_AXI_0_awlock),
    .HBM27_AXI_0_awprot(HBM27_AXI_0_awprot),
    .HBM27_AXI_0_awready(HBM27_AXI_0_awready),
    .HBM27_AXI_0_awsize(HBM27_AXI_0_awsize),
    .HBM27_AXI_0_awuser(HBM27_AXI_0_awuser),
    .HBM27_AXI_0_awvalid(HBM27_AXI_0_awvalid),
    .HBM27_AXI_0_bid(HBM27_AXI_0_bid),
    .HBM27_AXI_0_bready(HBM27_AXI_0_bready),
    .HBM27_AXI_0_bresp(HBM27_AXI_0_bresp),
    .HBM27_AXI_0_buser(HBM27_AXI_0_buser),
    .HBM27_AXI_0_bvalid(HBM27_AXI_0_bvalid),
    .HBM27_AXI_0_rdata(HBM27_AXI_0_rdata),
    .HBM27_AXI_0_rid(HBM27_AXI_0_rid),
    .HBM27_AXI_0_rlast(HBM27_AXI_0_rlast),
    .HBM27_AXI_0_rready(HBM27_AXI_0_rready),
    .HBM27_AXI_0_rresp(HBM27_AXI_0_rresp),
    .HBM27_AXI_0_rvalid(HBM27_AXI_0_rvalid),
    .HBM27_AXI_0_wdata(HBM27_AXI_0_wdata),
    .HBM27_AXI_0_wlast(HBM27_AXI_0_wlast),
    .HBM27_AXI_0_wready(HBM27_AXI_0_wready),
    .HBM27_AXI_0_wstrb(HBM27_AXI_0_wstrb),
    .HBM27_AXI_0_wvalid(HBM27_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM28_AXI_0_araddr({24'h00_0000,8'h43,1'b1,HBM28_AXI_0_araddr[30:0]}),
    .HBM28_AXI_0_arburst(HBM28_AXI_0_arburst),
    .HBM28_AXI_0_arcache(HBM28_AXI_0_arcache),
    .HBM28_AXI_0_arid(HBM28_AXI_0_arid),
    .HBM28_AXI_0_arlen(HBM28_AXI_0_arlen),
    .HBM28_AXI_0_arlock(HBM28_AXI_0_arlock),
    .HBM28_AXI_0_arprot(HBM28_AXI_0_arprot),
    .HBM28_AXI_0_arready(HBM28_AXI_0_arready),
    .HBM28_AXI_0_arsize(HBM28_AXI_0_arsize),
    .HBM28_AXI_0_aruser(HBM28_AXI_0_aruser),
    .HBM28_AXI_0_arvalid(HBM28_AXI_0_arvalid),
    .HBM28_AXI_0_awaddr(HBM28_AXI_0_awaddr),
    .HBM28_AXI_0_awburst(HBM28_AXI_0_awburst),
    .HBM28_AXI_0_awcache(HBM28_AXI_0_awcache),
    .HBM28_AXI_0_awid(HBM28_AXI_0_awid),
    .HBM28_AXI_0_awlen(HBM28_AXI_0_awlen),
    .HBM28_AXI_0_awlock(HBM28_AXI_0_awlock),
    .HBM28_AXI_0_awprot(HBM28_AXI_0_awprot),
    .HBM28_AXI_0_awready(HBM28_AXI_0_awready),
    .HBM28_AXI_0_awsize(HBM28_AXI_0_awsize),
    .HBM28_AXI_0_awuser(HBM28_AXI_0_awuser),
    .HBM28_AXI_0_awvalid(HBM28_AXI_0_awvalid),
    .HBM28_AXI_0_bid(HBM28_AXI_0_bid),
    .HBM28_AXI_0_bready(HBM28_AXI_0_bready),
    .HBM28_AXI_0_bresp(HBM28_AXI_0_bresp),
    .HBM28_AXI_0_buser(HBM28_AXI_0_buser),
    .HBM28_AXI_0_bvalid(HBM28_AXI_0_bvalid),
    .HBM28_AXI_0_rdata(HBM28_AXI_0_rdata),
    .HBM28_AXI_0_rid(HBM28_AXI_0_rid),
    .HBM28_AXI_0_rlast(HBM28_AXI_0_rlast),
    .HBM28_AXI_0_rready(HBM28_AXI_0_rready),
    .HBM28_AXI_0_rresp(HBM28_AXI_0_rresp),
    .HBM28_AXI_0_rvalid(HBM28_AXI_0_rvalid),
    .HBM28_AXI_0_wdata(HBM28_AXI_0_wdata),
    .HBM28_AXI_0_wlast(HBM28_AXI_0_wlast),
    .HBM28_AXI_0_wready(HBM28_AXI_0_wready),
    .HBM28_AXI_0_wstrb(HBM28_AXI_0_wstrb),
    .HBM28_AXI_0_wvalid(HBM28_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM29_AXI_0_araddr({24'h00_0000,8'h43,1'b1,HBM29_AXI_0_araddr[30:0]}),
    .HBM29_AXI_0_arburst(HBM29_AXI_0_arburst),
    .HBM29_AXI_0_arcache(HBM29_AXI_0_arcache),
    .HBM29_AXI_0_arid(HBM29_AXI_0_arid),
    .HBM29_AXI_0_arlen(HBM29_AXI_0_arlen),
    .HBM29_AXI_0_arlock(HBM29_AXI_0_arlock),
    .HBM29_AXI_0_arprot(HBM29_AXI_0_arprot),
    .HBM29_AXI_0_arready(HBM29_AXI_0_arready),
    .HBM29_AXI_0_arsize(HBM29_AXI_0_arsize),
    .HBM29_AXI_0_aruser(HBM29_AXI_0_aruser),
    .HBM29_AXI_0_arvalid(HBM29_AXI_0_arvalid),
    .HBM29_AXI_0_awaddr(HBM29_AXI_0_awaddr),
    .HBM29_AXI_0_awburst(HBM29_AXI_0_awburst),
    .HBM29_AXI_0_awcache(HBM29_AXI_0_awcache),
    .HBM29_AXI_0_awid(HBM29_AXI_0_awid),
    .HBM29_AXI_0_awlen(HBM29_AXI_0_awlen),
    .HBM29_AXI_0_awlock(HBM29_AXI_0_awlock),
    .HBM29_AXI_0_awprot(HBM29_AXI_0_awprot),
    .HBM29_AXI_0_awready(HBM29_AXI_0_awready),
    .HBM29_AXI_0_awsize(HBM29_AXI_0_awsize),
    .HBM29_AXI_0_awuser(HBM29_AXI_0_awuser),
    .HBM29_AXI_0_awvalid(HBM29_AXI_0_awvalid),
    .HBM29_AXI_0_bid(HBM29_AXI_0_bid),
    .HBM29_AXI_0_bready(HBM29_AXI_0_bready),
    .HBM29_AXI_0_bresp(HBM29_AXI_0_bresp),
    .HBM29_AXI_0_buser(HBM29_AXI_0_buser),
    .HBM29_AXI_0_bvalid(HBM29_AXI_0_bvalid),
    .HBM29_AXI_0_rdata(HBM29_AXI_0_rdata),
    .HBM29_AXI_0_rid(HBM29_AXI_0_rid),
    .HBM29_AXI_0_rlast(HBM29_AXI_0_rlast),
    .HBM29_AXI_0_rready(HBM29_AXI_0_rready),
    .HBM29_AXI_0_rresp(HBM29_AXI_0_rresp),
    .HBM29_AXI_0_rvalid(HBM29_AXI_0_rvalid),
    .HBM29_AXI_0_wdata(HBM29_AXI_0_wdata),
    .HBM29_AXI_0_wlast(HBM29_AXI_0_wlast),
    .HBM29_AXI_0_wready(HBM29_AXI_0_wready),
    .HBM29_AXI_0_wstrb(HBM29_AXI_0_wstrb),
    .HBM29_AXI_0_wvalid(HBM29_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM30_AXI_0_araddr({24'h00_0000,8'h43,1'b1,HBM30_AXI_0_araddr[30:0]}),
    .HBM30_AXI_0_arburst(HBM30_AXI_0_arburst),
    .HBM30_AXI_0_arcache(HBM30_AXI_0_arcache),
    .HBM30_AXI_0_arid(HBM30_AXI_0_arid),
    .HBM30_AXI_0_arlen(HBM30_AXI_0_arlen),
    .HBM30_AXI_0_arlock(HBM30_AXI_0_arlock),
    .HBM30_AXI_0_arprot(HBM30_AXI_0_arprot),
    .HBM30_AXI_0_arready(HBM30_AXI_0_arready),
    .HBM30_AXI_0_arsize(HBM30_AXI_0_arsize),
    .HBM30_AXI_0_aruser(HBM30_AXI_0_aruser),
    .HBM30_AXI_0_arvalid(HBM30_AXI_0_arvalid),
    .HBM30_AXI_0_awaddr(HBM30_AXI_0_awaddr),
    .HBM30_AXI_0_awburst(HBM30_AXI_0_awburst),
    .HBM30_AXI_0_awcache(HBM30_AXI_0_awcache),
    .HBM30_AXI_0_awid(HBM30_AXI_0_awid),
    .HBM30_AXI_0_awlen(HBM30_AXI_0_awlen),
    .HBM30_AXI_0_awlock(HBM30_AXI_0_awlock),
    .HBM30_AXI_0_awprot(HBM30_AXI_0_awprot),
    .HBM30_AXI_0_awready(HBM30_AXI_0_awready),
    .HBM30_AXI_0_awsize(HBM30_AXI_0_awsize),
    .HBM30_AXI_0_awuser(HBM30_AXI_0_awuser),
    .HBM30_AXI_0_awvalid(HBM30_AXI_0_awvalid),
    .HBM30_AXI_0_bid(HBM30_AXI_0_bid),
    .HBM30_AXI_0_bready(HBM30_AXI_0_bready),
    .HBM30_AXI_0_bresp(HBM30_AXI_0_bresp),
    .HBM30_AXI_0_buser(HBM30_AXI_0_buser),
    .HBM30_AXI_0_bvalid(HBM30_AXI_0_bvalid),
    .HBM30_AXI_0_rdata(HBM30_AXI_0_rdata),
    .HBM30_AXI_0_rid(HBM30_AXI_0_rid),
    .HBM30_AXI_0_rlast(HBM30_AXI_0_rlast),
    .HBM30_AXI_0_rready(HBM30_AXI_0_rready),
    .HBM30_AXI_0_rresp(HBM30_AXI_0_rresp),
    .HBM30_AXI_0_rvalid(HBM30_AXI_0_rvalid),
    .HBM30_AXI_0_wdata(HBM30_AXI_0_wdata),
    .HBM30_AXI_0_wlast(HBM30_AXI_0_wlast),
    .HBM30_AXI_0_wready(HBM30_AXI_0_wready),
    .HBM30_AXI_0_wstrb(HBM30_AXI_0_wstrb),
    .HBM30_AXI_0_wvalid(HBM30_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .HBM31_AXI_0_araddr({24'h00_0000,8'h43,1'b1,HBM31_AXI_0_araddr[30:0]}),
    .HBM31_AXI_0_arburst(HBM31_AXI_0_arburst),
    .HBM31_AXI_0_arcache(HBM31_AXI_0_arcache),
    .HBM31_AXI_0_arid(HBM31_AXI_0_arid),
    .HBM31_AXI_0_arlen(HBM31_AXI_0_arlen),
    .HBM31_AXI_0_arlock(HBM31_AXI_0_arlock),
    .HBM31_AXI_0_arprot(HBM31_AXI_0_arprot),
    .HBM31_AXI_0_arready(HBM31_AXI_0_arready),
    .HBM31_AXI_0_arsize(HBM31_AXI_0_arsize),
    .HBM31_AXI_0_aruser(HBM31_AXI_0_aruser),
    .HBM31_AXI_0_arvalid(HBM31_AXI_0_arvalid),
    .HBM31_AXI_0_awaddr(HBM31_AXI_0_awaddr),
    .HBM31_AXI_0_awburst(HBM31_AXI_0_awburst),
    .HBM31_AXI_0_awcache(HBM31_AXI_0_awcache),
    .HBM31_AXI_0_awid(HBM31_AXI_0_awid),
    .HBM31_AXI_0_awlen(HBM31_AXI_0_awlen),
    .HBM31_AXI_0_awlock(HBM31_AXI_0_awlock),
    .HBM31_AXI_0_awprot(HBM31_AXI_0_awprot),
    .HBM31_AXI_0_awready(HBM31_AXI_0_awready),
    .HBM31_AXI_0_awsize(HBM31_AXI_0_awsize),
    .HBM31_AXI_0_awuser(HBM31_AXI_0_awuser),
    .HBM31_AXI_0_awvalid(HBM31_AXI_0_awvalid),
    .HBM31_AXI_0_bid(HBM31_AXI_0_bid),
    .HBM31_AXI_0_bready(HBM31_AXI_0_bready),
    .HBM31_AXI_0_bresp(HBM31_AXI_0_bresp),
    .HBM31_AXI_0_buser(HBM31_AXI_0_buser),
    .HBM31_AXI_0_bvalid(HBM31_AXI_0_bvalid),
    .HBM31_AXI_0_rdata(HBM31_AXI_0_rdata),
    .HBM31_AXI_0_rid(HBM31_AXI_0_rid),
    .HBM31_AXI_0_rlast(HBM31_AXI_0_rlast),
    .HBM31_AXI_0_rready(HBM31_AXI_0_rready),
    .HBM31_AXI_0_rresp(HBM31_AXI_0_rresp),
    .HBM31_AXI_0_rvalid(HBM31_AXI_0_rvalid),
    .HBM31_AXI_0_wdata(HBM31_AXI_0_wdata),
    .HBM31_AXI_0_wlast(HBM31_AXI_0_wlast),
    .HBM31_AXI_0_wready(HBM31_AXI_0_wready),
    .HBM31_AXI_0_wstrb(HBM31_AXI_0_wstrb),
    .HBM31_AXI_0_wvalid(HBM31_AXI_0_wvalid),
///////////////////////////////////////////////////////////////////////////////////////	
    .aclk0_0(hbm_aclk)
	);

    assign HBM00_AXI_0_arburst = 2'b01;
    assign HBM00_AXI_0_arsize = 3'b101;	
    assign HBM00_AXI_0_arcache = 4'b0000;
    assign HBM00_AXI_0_arid = 7'b000_0000;
    assign HBM00_AXI_0_arlock = 1'b0;
    assign HBM00_AXI_0_arprot = 3'b000;
    assign HBM00_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM01_AXI_0_arburst = 2'b01;
    assign HBM01_AXI_0_arsize = 3'b101;		
    assign HBM01_AXI_0_arcache = 4'b0000;
    assign HBM01_AXI_0_arid = 7'b000_0000;
    assign HBM01_AXI_0_arlock = 1'b0;
    assign HBM01_AXI_0_arprot = 3'b000;
    assign HBM01_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM02_AXI_0_arburst = 2'b01;
    assign HBM02_AXI_0_arsize = 3'b101;		
    assign HBM02_AXI_0_arcache = 4'b0000;
    assign HBM02_AXI_0_arid = 7'b000_0000;
    assign HBM02_AXI_0_arlock = 1'b0;
    assign HBM02_AXI_0_arprot = 3'b000;
    assign HBM02_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM03_AXI_0_arburst = 2'b01;
    assign HBM03_AXI_0_arsize = 3'b101;		
    assign HBM03_AXI_0_arcache = 4'b0000;
    assign HBM03_AXI_0_arid = 7'b000_0000;
    assign HBM03_AXI_0_arlock = 1'b0;
    assign HBM03_AXI_0_arprot = 3'b000;
    assign HBM03_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM04_AXI_0_arburst = 2'b01;
    assign HBM04_AXI_0_arsize = 3'b101;		
    assign HBM04_AXI_0_arcache = 4'b0000;
    assign HBM04_AXI_0_arid = 7'b000_0000;
    assign HBM04_AXI_0_arlock = 1'b0;
    assign HBM04_AXI_0_arprot = 3'b000;
    assign HBM04_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM05_AXI_0_arburst = 2'b01;
    assign HBM05_AXI_0_arsize = 3'b101;		
    assign HBM05_AXI_0_arcache = 4'b0000;
    assign HBM05_AXI_0_arid = 7'b000_0000;
    assign HBM05_AXI_0_arlock = 1'b0;
    assign HBM05_AXI_0_arprot = 3'b000;
    assign HBM05_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM06_AXI_0_arburst = 2'b01;
    assign HBM06_AXI_0_arsize = 3'b101;		
    assign HBM06_AXI_0_arcache = 4'b0000;
    assign HBM06_AXI_0_arid = 7'b000_0000;
    assign HBM06_AXI_0_arlock = 1'b0;
    assign HBM06_AXI_0_arprot = 3'b000;
    assign HBM06_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM07_AXI_0_arburst = 2'b01;
    assign HBM07_AXI_0_arsize = 3'b101;		
    assign HBM07_AXI_0_arcache = 4'b0000;
    assign HBM07_AXI_0_arid = 7'b000_0000;
    assign HBM07_AXI_0_arlock = 1'b0;
    assign HBM07_AXI_0_arprot = 3'b000;
    assign HBM07_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM08_AXI_0_arburst = 2'b01;
    assign HBM08_AXI_0_arsize = 3'b101;		
    assign HBM08_AXI_0_arcache = 4'b0000;
    assign HBM08_AXI_0_arid = 7'b000_0000;
    assign HBM08_AXI_0_arlock = 1'b0;
    assign HBM08_AXI_0_arprot = 3'b000;
    assign HBM08_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM09_AXI_0_arburst = 2'b01;
    assign HBM09_AXI_0_arsize = 3'b101;		
    assign HBM09_AXI_0_arcache = 4'b0000;
    assign HBM09_AXI_0_arid = 7'b000_0000;
    assign HBM09_AXI_0_arlock = 1'b0;
    assign HBM09_AXI_0_arprot = 3'b000;
    assign HBM09_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM10_AXI_0_arburst = 2'b01;
    assign HBM10_AXI_0_arsize = 3'b101;		
    assign HBM10_AXI_0_arcache = 4'b0000;
    assign HBM10_AXI_0_arid = 7'b000_0000;
    assign HBM10_AXI_0_arlock = 1'b0;
    assign HBM10_AXI_0_arprot = 3'b000;
    assign HBM10_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM11_AXI_0_arburst = 2'b01;
    assign HBM11_AXI_0_arsize = 3'b101;		
    assign HBM11_AXI_0_arcache = 4'b0000;
    assign HBM11_AXI_0_arid = 7'b000_0000;
    assign HBM11_AXI_0_arlock = 1'b0;
    assign HBM11_AXI_0_arprot = 3'b000;
    assign HBM11_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM12_AXI_0_arburst = 2'b01;
    assign HBM12_AXI_0_arsize = 3'b101;		
    assign HBM12_AXI_0_arcache = 4'b0000;
    assign HBM12_AXI_0_arid = 7'b000_0000;
    assign HBM12_AXI_0_arlock = 1'b0;
    assign HBM12_AXI_0_arprot = 3'b000;
    assign HBM12_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM13_AXI_0_arburst = 2'b01;
    assign HBM13_AXI_0_arsize = 3'b101;		
    assign HBM13_AXI_0_arcache = 4'b0000;
    assign HBM13_AXI_0_arid = 7'b000_0000;
    assign HBM13_AXI_0_arlock = 1'b0;
    assign HBM13_AXI_0_arprot = 3'b000;
    assign HBM13_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM14_AXI_0_arburst = 2'b01;
    assign HBM14_AXI_0_arsize = 3'b101;		
    assign HBM14_AXI_0_arcache = 4'b0000;
    assign HBM14_AXI_0_arid = 7'b000_0000;
    assign HBM14_AXI_0_arlock = 1'b0;
    assign HBM14_AXI_0_arprot = 3'b000;
    assign HBM14_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM15_AXI_0_arburst = 2'b01;
    assign HBM15_AXI_0_arsize = 3'b101;		
    assign HBM15_AXI_0_arcache = 4'b0000;
    assign HBM15_AXI_0_arid = 7'b000_0000;
    assign HBM15_AXI_0_arlock = 1'b0;
    assign HBM15_AXI_0_arprot = 3'b000;
    assign HBM15_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM16_AXI_0_arburst = 2'b01;	
    assign HBM16_AXI_0_arsize = 3'b101;		
    assign HBM16_AXI_0_arcache = 4'b0000;
    assign HBM16_AXI_0_arid = 7'b000_0000;
    assign HBM16_AXI_0_arlock = 1'b0;
    assign HBM16_AXI_0_arprot = 3'b000;
    assign HBM16_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM17_AXI_0_arburst = 2'b01;
    assign HBM17_AXI_0_arsize = 3'b101;		
    assign HBM17_AXI_0_arcache = 4'b0000;
    assign HBM17_AXI_0_arid = 7'b000_0000;
    assign HBM17_AXI_0_arlock = 1'b0;
    assign HBM17_AXI_0_arprot = 3'b000;
    assign HBM17_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM18_AXI_0_arburst = 2'b01;
    assign HBM18_AXI_0_arsize = 3'b101;		
    assign HBM18_AXI_0_arcache = 4'b0000;
    assign HBM18_AXI_0_arid = 7'b000_0000;
    assign HBM18_AXI_0_arlock = 1'b0;
    assign HBM18_AXI_0_arprot = 3'b000;
    assign HBM18_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM19_AXI_0_arburst = 2'b01;
    assign HBM19_AXI_0_arsize = 3'b101;		
    assign HBM19_AXI_0_arcache = 4'b0000;
    assign HBM19_AXI_0_arid = 7'b000_0000;
    assign HBM19_AXI_0_arlock = 1'b0;
    assign HBM19_AXI_0_arprot = 3'b000;
    assign HBM19_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM20_AXI_0_arburst = 2'b01;
    assign HBM20_AXI_0_arsize = 3'b101;		
    assign HBM20_AXI_0_arcache = 4'b0000;
    assign HBM20_AXI_0_arid = 7'b000_0000;
    assign HBM20_AXI_0_arlock = 1'b0;
    assign HBM20_AXI_0_arprot = 3'b000;
    assign HBM20_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM21_AXI_0_arburst = 2'b01;
    assign HBM21_AXI_0_arsize = 3'b101;		
    assign HBM21_AXI_0_arcache = 4'b0000;
    assign HBM21_AXI_0_arid = 7'b000_0000;
    assign HBM21_AXI_0_arlock = 1'b0;
    assign HBM21_AXI_0_arprot = 3'b000;
    assign HBM21_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM22_AXI_0_arburst = 2'b01;
    assign HBM22_AXI_0_arsize = 3'b101;		
    assign HBM22_AXI_0_arcache = 4'b0000;
    assign HBM22_AXI_0_arid = 7'b000_0000;
    assign HBM22_AXI_0_arlock = 1'b0;
    assign HBM22_AXI_0_arprot = 3'b000;
    assign HBM22_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM23_AXI_0_arburst = 2'b01;
    assign HBM23_AXI_0_arsize = 3'b101;		
    assign HBM23_AXI_0_arcache = 4'b0000;
    assign HBM23_AXI_0_arid = 7'b000_0000;
    assign HBM23_AXI_0_arlock = 1'b0;
    assign HBM23_AXI_0_arprot = 3'b000;
    assign HBM23_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM24_AXI_0_arburst = 2'b01;
    assign HBM24_AXI_0_arsize = 3'b101;		
    assign HBM24_AXI_0_arcache = 4'b0000;
    assign HBM24_AXI_0_arid = 7'b000_0000;
    assign HBM24_AXI_0_arlock = 1'b0;
    assign HBM24_AXI_0_arprot = 3'b000;
    assign HBM24_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM25_AXI_0_arburst = 2'b01;
    assign HBM25_AXI_0_arsize = 3'b101;		
    assign HBM25_AXI_0_arcache = 4'b0000;
    assign HBM25_AXI_0_arid = 7'b000_0000;
    assign HBM25_AXI_0_arlock = 1'b0;
    assign HBM25_AXI_0_arprot = 3'b000;
    assign HBM25_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM26_AXI_0_arburst = 2'b01;
    assign HBM26_AXI_0_arsize = 3'b101;		
    assign HBM26_AXI_0_arcache = 4'b0000;
    assign HBM26_AXI_0_arid = 7'b000_0000;
    assign HBM26_AXI_0_arlock = 1'b0;
    assign HBM26_AXI_0_arprot = 3'b000;
    assign HBM26_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM27_AXI_0_arburst = 2'b01;
    assign HBM27_AXI_0_arsize = 3'b101;		
    assign HBM27_AXI_0_arcache = 4'b0000;
    assign HBM27_AXI_0_arid = 7'b000_0000;
    assign HBM27_AXI_0_arlock = 1'b0;
    assign HBM27_AXI_0_arprot = 3'b000;
    assign HBM27_AXI_0_aruser = 11'b000_0000_0000;	

    assign HBM28_AXI_0_arburst = 2'b01;
    assign HBM28_AXI_0_arsize = 3'b101;		
    assign HBM28_AXI_0_arcache = 4'b0000;
    assign HBM28_AXI_0_arid = 7'b000_0000;
    assign HBM28_AXI_0_arlock = 1'b0;
    assign HBM28_AXI_0_arprot = 3'b000;
    assign HBM28_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM29_AXI_0_arburst = 2'b01;
    assign HBM29_AXI_0_arsize = 3'b101;		
    assign HBM29_AXI_0_arcache = 4'b0000;
    assign HBM29_AXI_0_arid = 7'b000_0000;
    assign HBM29_AXI_0_arlock = 1'b0;
    assign HBM29_AXI_0_arprot = 3'b000;
    assign HBM29_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM30_AXI_0_arburst = 2'b01;
    assign HBM30_AXI_0_arsize = 3'b101;		
    assign HBM30_AXI_0_arcache = 4'b0000;
    assign HBM30_AXI_0_arid = 7'b000_0000;
    assign HBM30_AXI_0_arlock = 1'b0;
    assign HBM30_AXI_0_arprot = 3'b000;
    assign HBM30_AXI_0_aruser = 11'b000_0000_0000;

    assign HBM31_AXI_0_arburst = 2'b01;
    assign HBM31_AXI_0_arsize = 3'b101;		
    assign HBM31_AXI_0_arcache = 4'b0000;
    assign HBM31_AXI_0_arid = 7'b000_0000;
    assign HBM31_AXI_0_arlock = 1'b0;
    assign HBM31_AXI_0_arprot = 3'b000;
    assign HBM31_AXI_0_aruser = 11'b000_0000_0000;		
	
///////////////////////////////////////////////////////////////////////////	
    assign HBM00_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM00_AXI_0_awburst = 2'b01;
    assign HBM00_AXI_0_awcache = 4'b0000;
    assign HBM00_AXI_0_awid = 7'b000_0000;
    assign HBM00_AXI_0_awlen = 8'b0000_0000;
    assign HBM00_AXI_0_awlock = 1'b0;
    assign HBM00_AXI_0_awprot = 3'b000;
    assign HBM00_AXI_0_awsize = 3'b101;
    assign HBM00_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM00_AXI_0_awvalid = 1'b0;
	
    assign HBM00_AXI_0_bready = 1'b0;
	
    assign HBM00_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM00_AXI_0_wlast = 1'b0;
    assign HBM00_AXI_0_wstrb = 32'h0000_0000;
    assign HBM00_AXI_0_wvalid = 1'b0;

    assign HBM01_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM01_AXI_0_awburst = 2'b01;
    assign HBM01_AXI_0_awcache = 4'b0000;
    assign HBM01_AXI_0_awid = 7'b000_0000;
    assign HBM01_AXI_0_awlen = 8'b0000_0000;
    assign HBM01_AXI_0_awlock = 1'b0;
    assign HBM01_AXI_0_awprot = 3'b000;
    assign HBM01_AXI_0_awsize = 3'b101;
    assign HBM01_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM01_AXI_0_awvalid = 1'b0;
	
    assign HBM01_AXI_0_bready = 1'b0;
	
    assign HBM01_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM01_AXI_0_wlast = 1'b0;
    assign HBM01_AXI_0_wstrb = 32'h0000_0000;
    assign HBM01_AXI_0_wvalid = 1'b0;
	
    assign HBM02_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM02_AXI_0_awburst = 2'b01;
    assign HBM02_AXI_0_awcache = 4'b0000;
    assign HBM02_AXI_0_awid = 7'b000_0000;
    assign HBM02_AXI_0_awlen = 8'b0000_0000;
    assign HBM02_AXI_0_awlock = 1'b0;
    assign HBM02_AXI_0_awprot = 3'b000;
    assign HBM02_AXI_0_awsize = 3'b101;
    assign HBM02_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM02_AXI_0_awvalid = 1'b0;
	
    assign HBM02_AXI_0_bready = 1'b0;
	
    assign HBM02_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM02_AXI_0_wlast = 1'b0;
    assign HBM02_AXI_0_wstrb = 32'h0000_0000;
    assign HBM02_AXI_0_wvalid = 1'b0;

    assign HBM03_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM03_AXI_0_awburst = 2'b01;
    assign HBM03_AXI_0_awcache = 4'b0000;
    assign HBM03_AXI_0_awid = 7'b000_0000;
    assign HBM03_AXI_0_awlen = 8'b0000_0000;
    assign HBM03_AXI_0_awlock = 1'b0;
    assign HBM03_AXI_0_awprot = 3'b000;
    assign HBM03_AXI_0_awsize = 3'b101;
    assign HBM03_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM03_AXI_0_awvalid = 1'b0;
	
    assign HBM03_AXI_0_bready = 1'b0;
	
    assign HBM03_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM03_AXI_0_wlast = 1'b0;
    assign HBM03_AXI_0_wstrb = 32'h0000_0000;
    assign HBM03_AXI_0_wvalid = 1'b0;	

    assign HBM04_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM04_AXI_0_awburst = 2'b01;
    assign HBM04_AXI_0_awcache = 4'b0000;
    assign HBM04_AXI_0_awid = 7'b000_0000;
    assign HBM04_AXI_0_awlen = 8'b0000_0000;
    assign HBM04_AXI_0_awlock = 1'b0;
    assign HBM04_AXI_0_awprot = 3'b000;
    assign HBM04_AXI_0_awsize = 3'b101;
    assign HBM04_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM04_AXI_0_awvalid = 1'b0;
	
    assign HBM04_AXI_0_bready = 1'b0;
	
    assign HBM04_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM04_AXI_0_wlast = 1'b0;
    assign HBM04_AXI_0_wstrb = 32'h0000_0000;
    assign HBM04_AXI_0_wvalid = 1'b0;

    assign HBM05_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM05_AXI_0_awburst = 2'b01;
    assign HBM05_AXI_0_awcache = 4'b0000;
    assign HBM05_AXI_0_awid = 7'b000_0000;
    assign HBM05_AXI_0_awlen = 8'b0000_0000;
    assign HBM05_AXI_0_awlock = 1'b0;
    assign HBM05_AXI_0_awprot = 3'b000;
    assign HBM05_AXI_0_awsize = 3'b101;
    assign HBM05_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM05_AXI_0_awvalid = 1'b0;
	
    assign HBM05_AXI_0_bready = 1'b0;
	
    assign HBM05_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM05_AXI_0_wlast = 1'b0;
    assign HBM05_AXI_0_wstrb = 32'h0000_0000;
    assign HBM05_AXI_0_wvalid = 1'b0;
	
    assign HBM06_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM06_AXI_0_awburst = 2'b01;
    assign HBM06_AXI_0_awcache = 4'b0000;
    assign HBM06_AXI_0_awid = 7'b000_0000;
    assign HBM06_AXI_0_awlen = 8'b0000_0000;
    assign HBM06_AXI_0_awlock = 1'b0;
    assign HBM06_AXI_0_awprot = 3'b000;
    assign HBM06_AXI_0_awsize = 3'b101;
    assign HBM06_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM06_AXI_0_awvalid = 1'b0;
	
    assign HBM06_AXI_0_bready = 1'b0;
	
    assign HBM06_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM06_AXI_0_wlast = 1'b0;
    assign HBM06_AXI_0_wstrb = 32'h0000_0000;
    assign HBM06_AXI_0_wvalid = 1'b0;

    assign HBM07_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM07_AXI_0_awburst = 2'b01;
    assign HBM07_AXI_0_awcache = 4'b0000;
    assign HBM07_AXI_0_awid = 7'b000_0000;
    assign HBM07_AXI_0_awlen = 8'b0000_0000;
    assign HBM07_AXI_0_awlock = 1'b0;
    assign HBM07_AXI_0_awprot = 3'b000;
    assign HBM07_AXI_0_awsize = 3'b101;
    assign HBM07_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM07_AXI_0_awvalid = 1'b0;
	
    assign HBM07_AXI_0_bready = 1'b0;
	
    assign HBM07_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM07_AXI_0_wlast = 1'b0;
    assign HBM07_AXI_0_wstrb = 32'h0000_0000;
    assign HBM07_AXI_0_wvalid = 1'b0;

    assign HBM08_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM08_AXI_0_awburst = 2'b01;
    assign HBM08_AXI_0_awcache = 4'b0000;
    assign HBM08_AXI_0_awid = 7'b000_0000;
    assign HBM08_AXI_0_awlen = 8'b0000_0000;
    assign HBM08_AXI_0_awlock = 1'b0;
    assign HBM08_AXI_0_awprot = 3'b000;
    assign HBM08_AXI_0_awsize = 3'b101;
    assign HBM08_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM08_AXI_0_awvalid = 1'b0;
	
    assign HBM08_AXI_0_bready = 1'b0;
	
    assign HBM08_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM08_AXI_0_wlast = 1'b0;
    assign HBM08_AXI_0_wstrb = 32'h0000_0000;
    assign HBM08_AXI_0_wvalid = 1'b0;

    assign HBM09_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM09_AXI_0_awburst = 2'b01;
    assign HBM09_AXI_0_awcache = 4'b0000;
    assign HBM09_AXI_0_awid = 7'b000_0000;
    assign HBM09_AXI_0_awlen = 8'b0000_0000;
    assign HBM09_AXI_0_awlock = 1'b0;
    assign HBM09_AXI_0_awprot = 3'b000;
    assign HBM09_AXI_0_awsize = 3'b101;
    assign HBM09_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM09_AXI_0_awvalid = 1'b0;
	
    assign HBM09_AXI_0_bready = 1'b0;
	
    assign HBM09_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM09_AXI_0_wlast = 1'b0;
    assign HBM09_AXI_0_wstrb = 32'h0000_0000;
    assign HBM09_AXI_0_wvalid = 1'b0;
	
    assign HBM10_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM10_AXI_0_awburst = 2'b01;
    assign HBM10_AXI_0_awcache = 4'b0000;
    assign HBM10_AXI_0_awid = 7'b000_0000;
    assign HBM10_AXI_0_awlen = 8'b0000_0000;
    assign HBM10_AXI_0_awlock = 1'b0;
    assign HBM10_AXI_0_awprot = 3'b000;
    assign HBM10_AXI_0_awsize = 3'b101;
    assign HBM10_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM10_AXI_0_awvalid = 1'b0;
	
    assign HBM10_AXI_0_bready = 1'b0;
	
    assign HBM10_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM10_AXI_0_wlast = 1'b0;
    assign HBM10_AXI_0_wstrb = 32'h0000_0000;
    assign HBM10_AXI_0_wvalid = 1'b0;

    assign HBM11_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM11_AXI_0_awburst = 2'b01;
    assign HBM11_AXI_0_awcache = 4'b0000;
    assign HBM11_AXI_0_awid = 7'b000_0000;
    assign HBM11_AXI_0_awlen = 8'b0000_0000;
    assign HBM11_AXI_0_awlock = 1'b0;
    assign HBM11_AXI_0_awprot = 3'b000;
    assign HBM11_AXI_0_awsize = 3'b101;
    assign HBM11_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM11_AXI_0_awvalid = 1'b0;
	
    assign HBM11_AXI_0_bready = 1'b0;
	
    assign HBM11_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM11_AXI_0_wlast = 1'b0;
    assign HBM11_AXI_0_wstrb = 32'h0000_0000;
    assign HBM11_AXI_0_wvalid = 1'b0;	

    assign HBM12_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM12_AXI_0_awburst = 2'b01;
    assign HBM12_AXI_0_awcache = 4'b0000;
    assign HBM12_AXI_0_awid = 7'b000_0000;
    assign HBM12_AXI_0_awlen = 8'b0000_0000;
    assign HBM12_AXI_0_awlock = 1'b0;
    assign HBM12_AXI_0_awprot = 3'b000;
    assign HBM12_AXI_0_awsize = 3'b101;
    assign HBM12_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM12_AXI_0_awvalid = 1'b0;
	
    assign HBM12_AXI_0_bready = 1'b0;
	
    assign HBM12_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM12_AXI_0_wlast = 1'b0;
    assign HBM12_AXI_0_wstrb = 32'h0000_0000;
    assign HBM12_AXI_0_wvalid = 1'b0;

    assign HBM13_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM13_AXI_0_awburst = 2'b01;
    assign HBM13_AXI_0_awcache = 4'b0000;
    assign HBM13_AXI_0_awid = 7'b000_0000;
    assign HBM13_AXI_0_awlen = 8'b0000_0000;
    assign HBM13_AXI_0_awlock = 1'b0;
    assign HBM13_AXI_0_awprot = 3'b000;
    assign HBM13_AXI_0_awsize = 3'b101;
    assign HBM13_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM13_AXI_0_awvalid = 1'b0;
	
    assign HBM13_AXI_0_bready = 1'b0;
	
    assign HBM13_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM13_AXI_0_wlast = 1'b0;
    assign HBM13_AXI_0_wstrb = 32'h0000_0000;
    assign HBM13_AXI_0_wvalid = 1'b0;
	
    assign HBM14_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM14_AXI_0_awburst = 2'b01;
    assign HBM14_AXI_0_awcache = 4'b0000;
    assign HBM14_AXI_0_awid = 7'b000_0000;
    assign HBM14_AXI_0_awlen = 8'b0000_0000;
    assign HBM14_AXI_0_awlock = 1'b0;
    assign HBM14_AXI_0_awprot = 3'b000;
    assign HBM14_AXI_0_awsize = 3'b101;
    assign HBM14_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM14_AXI_0_awvalid = 1'b0;
	
    assign HBM14_AXI_0_bready = 1'b0;
	
    assign HBM14_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM14_AXI_0_wlast = 1'b0;
    assign HBM14_AXI_0_wstrb = 32'h0000_0000;
    assign HBM14_AXI_0_wvalid = 1'b0;

    assign HBM15_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM15_AXI_0_awburst = 2'b01;
    assign HBM15_AXI_0_awcache = 4'b0000;
    assign HBM15_AXI_0_awid = 7'b000_0000;
    assign HBM15_AXI_0_awlen = 8'b0000_0000;
    assign HBM15_AXI_0_awlock = 1'b0;
    assign HBM15_AXI_0_awprot = 3'b000;
    assign HBM15_AXI_0_awsize = 3'b101;
    assign HBM15_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM15_AXI_0_awvalid = 1'b0;
	
    assign HBM15_AXI_0_bready = 1'b0;
	
    assign HBM15_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM15_AXI_0_wlast = 1'b0;
    assign HBM15_AXI_0_wstrb = 32'h0000_0000;
    assign HBM15_AXI_0_wvalid = 1'b0;
	
    assign HBM16_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM16_AXI_0_awburst = 2'b01;
    assign HBM16_AXI_0_awcache = 4'b0000;
    assign HBM16_AXI_0_awid = 7'b000_0000;
    assign HBM16_AXI_0_awlen = 8'b0000_0000;
    assign HBM16_AXI_0_awlock = 1'b0;
    assign HBM16_AXI_0_awprot = 3'b000;
    assign HBM16_AXI_0_awsize = 3'b101;
    assign HBM16_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM16_AXI_0_awvalid = 1'b0;
	
    assign HBM16_AXI_0_bready = 1'b0;
	
    assign HBM16_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM16_AXI_0_wlast = 1'b0;
    assign HBM16_AXI_0_wstrb = 32'h0000_0000;
    assign HBM16_AXI_0_wvalid = 1'b0;

    assign HBM17_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM17_AXI_0_awburst = 2'b01;
    assign HBM17_AXI_0_awcache = 4'b0000;
    assign HBM17_AXI_0_awid = 7'b000_0000;
    assign HBM17_AXI_0_awlen = 8'b0000_0000;
    assign HBM17_AXI_0_awlock = 1'b0;
    assign HBM17_AXI_0_awprot = 3'b000;
    assign HBM17_AXI_0_awsize = 3'b101;
    assign HBM17_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM17_AXI_0_awvalid = 1'b0;
	
    assign HBM17_AXI_0_bready = 1'b0;
	
    assign HBM17_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM17_AXI_0_wlast = 1'b0;
    assign HBM17_AXI_0_wstrb = 32'h0000_0000;
    assign HBM17_AXI_0_wvalid = 1'b0;
	
    assign HBM18_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM18_AXI_0_awburst = 2'b01;
    assign HBM18_AXI_0_awcache = 4'b0000;
    assign HBM18_AXI_0_awid = 7'b000_0000;
    assign HBM18_AXI_0_awlen = 8'b0000_0000;
    assign HBM18_AXI_0_awlock = 1'b0;
    assign HBM18_AXI_0_awprot = 3'b000;
    assign HBM18_AXI_0_awsize = 3'b101;
    assign HBM18_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM18_AXI_0_awvalid = 1'b0;
	
    assign HBM18_AXI_0_bready = 1'b0;
	
    assign HBM18_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM18_AXI_0_wlast = 1'b0;
    assign HBM18_AXI_0_wstrb = 32'h0000_0000;
    assign HBM18_AXI_0_wvalid = 1'b0;

    assign HBM19_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM19_AXI_0_awburst = 2'b01;
    assign HBM19_AXI_0_awcache = 4'b0000;
    assign HBM19_AXI_0_awid = 7'b000_0000;
    assign HBM19_AXI_0_awlen = 8'b0000_0000;
    assign HBM19_AXI_0_awlock = 1'b0;
    assign HBM19_AXI_0_awprot = 3'b000;
    assign HBM19_AXI_0_awsize = 3'b101;
    assign HBM19_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM19_AXI_0_awvalid = 1'b0;
	
    assign HBM19_AXI_0_bready = 1'b0;
	
    assign HBM19_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM19_AXI_0_wlast = 1'b0;
    assign HBM19_AXI_0_wstrb = 32'h0000_0000;
    assign HBM19_AXI_0_wvalid = 1'b0;	

    assign HBM20_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM20_AXI_0_awburst = 2'b01;
    assign HBM20_AXI_0_awcache = 4'b0000;
    assign HBM20_AXI_0_awid = 7'b000_0000;
    assign HBM20_AXI_0_awlen = 8'b0000_0000;
    assign HBM20_AXI_0_awlock = 1'b0;
    assign HBM20_AXI_0_awprot = 3'b000;
    assign HBM20_AXI_0_awsize = 3'b101;
    assign HBM20_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM20_AXI_0_awvalid = 1'b0;
	
    assign HBM20_AXI_0_bready = 1'b0;
	
    assign HBM20_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM20_AXI_0_wlast = 1'b0;
    assign HBM20_AXI_0_wstrb = 32'h0000_0000;
    assign HBM20_AXI_0_wvalid = 1'b0;

    assign HBM21_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM21_AXI_0_awburst = 2'b01;
    assign HBM21_AXI_0_awcache = 4'b0000;
    assign HBM21_AXI_0_awid = 7'b000_0000;
    assign HBM21_AXI_0_awlen = 8'b0000_0000;
    assign HBM21_AXI_0_awlock = 1'b0;
    assign HBM21_AXI_0_awprot = 3'b000;
    assign HBM21_AXI_0_awsize = 3'b101;
    assign HBM21_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM21_AXI_0_awvalid = 1'b0;
	
    assign HBM21_AXI_0_bready = 1'b0;
	
    assign HBM21_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM21_AXI_0_wlast = 1'b0;
    assign HBM21_AXI_0_wstrb = 32'h0000_0000;
    assign HBM21_AXI_0_wvalid = 1'b0;
	
    assign HBM22_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM22_AXI_0_awburst = 2'b01;
    assign HBM22_AXI_0_awcache = 4'b0000;
    assign HBM22_AXI_0_awid = 7'b000_0000;
    assign HBM22_AXI_0_awlen = 8'b0000_0000;
    assign HBM22_AXI_0_awlock = 1'b0;
    assign HBM22_AXI_0_awprot = 3'b000;
    assign HBM22_AXI_0_awsize = 3'b101;
    assign HBM22_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM22_AXI_0_awvalid = 1'b0;
	
    assign HBM22_AXI_0_bready = 1'b0;
	
    assign HBM22_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM22_AXI_0_wlast = 1'b0;
    assign HBM22_AXI_0_wstrb = 32'h0000_0000;
    assign HBM22_AXI_0_wvalid = 1'b0;

    assign HBM23_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM23_AXI_0_awburst = 2'b01;
    assign HBM23_AXI_0_awcache = 4'b0000;
    assign HBM23_AXI_0_awid = 7'b000_0000;
    assign HBM23_AXI_0_awlen = 8'b0000_0000;
    assign HBM23_AXI_0_awlock = 1'b0;
    assign HBM23_AXI_0_awprot = 3'b000;
    assign HBM23_AXI_0_awsize = 3'b101;
    assign HBM23_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM23_AXI_0_awvalid = 1'b0;
	
    assign HBM23_AXI_0_bready = 1'b0;
	
    assign HBM23_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM23_AXI_0_wlast = 1'b0;
    assign HBM23_AXI_0_wstrb = 32'h0000_0000;
    assign HBM23_AXI_0_wvalid = 1'b0;

    assign HBM24_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM24_AXI_0_awburst = 2'b01;
    assign HBM24_AXI_0_awcache = 4'b0000;
    assign HBM24_AXI_0_awid = 7'b000_0000;
    assign HBM24_AXI_0_awlen = 8'b0000_0000;
    assign HBM24_AXI_0_awlock = 1'b0;
    assign HBM24_AXI_0_awprot = 3'b000;
    assign HBM24_AXI_0_awsize = 3'b101;
    assign HBM24_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM24_AXI_0_awvalid = 1'b0;
	
    assign HBM24_AXI_0_bready = 1'b0;
	
    assign HBM24_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM24_AXI_0_wlast = 1'b0;
    assign HBM24_AXI_0_wstrb = 32'h0000_0000;
    assign HBM24_AXI_0_wvalid = 1'b0;

    assign HBM25_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM25_AXI_0_awburst = 2'b01;
    assign HBM25_AXI_0_awcache = 4'b0000;
    assign HBM25_AXI_0_awid = 7'b000_0000;
    assign HBM25_AXI_0_awlen = 8'b0000_0000;
    assign HBM25_AXI_0_awlock = 1'b0;
    assign HBM25_AXI_0_awprot = 3'b000;
    assign HBM25_AXI_0_awsize = 3'b101;
    assign HBM25_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM25_AXI_0_awvalid = 1'b0;
	
    assign HBM25_AXI_0_bready = 1'b0;
	
    assign HBM25_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM25_AXI_0_wlast = 1'b0;
    assign HBM25_AXI_0_wstrb = 32'h0000_0000;
    assign HBM25_AXI_0_wvalid = 1'b0;
	
    assign HBM26_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM26_AXI_0_awburst = 2'b01;
    assign HBM26_AXI_0_awcache = 4'b0000;
    assign HBM26_AXI_0_awid = 7'b000_0000;
    assign HBM26_AXI_0_awlen = 8'b0000_0000;
    assign HBM26_AXI_0_awlock = 1'b0;
    assign HBM26_AXI_0_awprot = 3'b000;
    assign HBM26_AXI_0_awsize = 3'b101;
    assign HBM26_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM26_AXI_0_awvalid = 1'b0;
	
    assign HBM26_AXI_0_bready = 1'b0;
	
    assign HBM26_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM26_AXI_0_wlast = 1'b0;
    assign HBM26_AXI_0_wstrb = 32'h0000_0000;
    assign HBM26_AXI_0_wvalid = 1'b0;

    assign HBM27_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM27_AXI_0_awburst = 2'b01;
    assign HBM27_AXI_0_awcache = 4'b0000;
    assign HBM27_AXI_0_awid = 7'b000_0000;
    assign HBM27_AXI_0_awlen = 8'b0000_0000;
    assign HBM27_AXI_0_awlock = 1'b0;
    assign HBM27_AXI_0_awprot = 3'b000;
    assign HBM27_AXI_0_awsize = 3'b101;
    assign HBM27_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM27_AXI_0_awvalid = 1'b0;
	
    assign HBM27_AXI_0_bready = 1'b0;
	
    assign HBM27_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM27_AXI_0_wlast = 1'b0;
    assign HBM27_AXI_0_wstrb = 32'h0000_0000;
    assign HBM27_AXI_0_wvalid = 1'b0;	

    assign HBM28_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM28_AXI_0_awburst = 2'b01;
    assign HBM28_AXI_0_awcache = 4'b0000;
    assign HBM28_AXI_0_awid = 7'b000_0000;
    assign HBM28_AXI_0_awlen = 8'b0000_0000;
    assign HBM28_AXI_0_awlock = 1'b0;
    assign HBM28_AXI_0_awprot = 3'b000;
    assign HBM28_AXI_0_awsize = 3'b101;
    assign HBM28_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM28_AXI_0_awvalid = 1'b0;
	
    assign HBM28_AXI_0_bready = 1'b0;
	
    assign HBM28_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM28_AXI_0_wlast = 1'b0;
    assign HBM28_AXI_0_wstrb = 32'h0000_0000;
    assign HBM28_AXI_0_wvalid = 1'b0;

    assign HBM29_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM29_AXI_0_awburst = 2'b01;
    assign HBM29_AXI_0_awcache = 4'b0000;
    assign HBM29_AXI_0_awid = 7'b000_0000;
    assign HBM29_AXI_0_awlen = 8'b0000_0000;
    assign HBM29_AXI_0_awlock = 1'b0;
    assign HBM29_AXI_0_awprot = 3'b000;
    assign HBM29_AXI_0_awsize = 3'b101;
    assign HBM29_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM29_AXI_0_awvalid = 1'b0;
	
    assign HBM29_AXI_0_bready = 1'b0;
	
    assign HBM29_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM29_AXI_0_wlast = 1'b0;
    assign HBM29_AXI_0_wstrb = 32'h0000_0000;
    assign HBM29_AXI_0_wvalid = 1'b0;
	
    assign HBM30_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM30_AXI_0_awburst = 2'b01;
    assign HBM30_AXI_0_awcache = 4'b0000;
    assign HBM30_AXI_0_awid = 7'b000_0000;
    assign HBM30_AXI_0_awlen = 8'b0000_0000;
    assign HBM30_AXI_0_awlock = 1'b0;
    assign HBM30_AXI_0_awprot = 3'b000;
    assign HBM30_AXI_0_awsize = 3'b101;
    assign HBM30_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM30_AXI_0_awvalid = 1'b0;
	
    assign HBM30_AXI_0_bready = 1'b0;
	
    assign HBM30_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM30_AXI_0_wlast = 1'b0;
    assign HBM30_AXI_0_wstrb = 32'h0000_0000;
    assign HBM30_AXI_0_wvalid = 1'b0;

    assign HBM31_AXI_0_awaddr = 64'h0000_0000_0000_0000;
    assign HBM31_AXI_0_awburst = 2'b01;
    assign HBM31_AXI_0_awcache = 4'b0000;
    assign HBM31_AXI_0_awid = 7'b000_0000;
    assign HBM31_AXI_0_awlen = 8'b0000_0000;
    assign HBM31_AXI_0_awlock = 1'b0;
    assign HBM31_AXI_0_awprot = 3'b000;
    assign HBM31_AXI_0_awsize = 3'b101;
    assign HBM31_AXI_0_awuser = 11'b000_0000_0000;
    assign HBM31_AXI_0_awvalid = 1'b0;
	
    assign HBM31_AXI_0_bready = 1'b0;
	
    assign HBM31_AXI_0_wdata = 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
    assign HBM31_AXI_0_wlast = 1'b0;
    assign HBM31_AXI_0_wstrb = 32'h0000_0000;
    assign HBM31_AXI_0_wvalid = 1'b0;	

    assign hbm_aclk = hbm_clk_i;
	
endmodule
