`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 22:59:39
// Design Name: 
// Module Name: L1_Floating_Add_Array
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
module L1_Floating_Add_Array(
    clk_i,
	
	add_0_a_i,
	add_0_b_i,
	add_1_a_i,
	add_1_b_i,
	add_2_a_i,
	add_2_b_i,
	add_3_a_i,
	add_3_b_i,
	add_4_a_i,
	add_4_b_i,
	add_5_a_i,
	add_5_b_i,	
	add_6_a_i,
	add_6_b_i,	
	add_7_a_i,
	add_7_b_i,
	add_8_a_i,
	add_8_b_i,	
	add_9_a_i,
	add_9_b_i,		
	add_10_a_i,
	add_10_b_i,
	add_11_a_i,
	add_11_b_i,
	add_12_a_i,
	add_12_b_i,
	add_13_a_i,
	add_13_b_i,
	add_14_a_i,
	add_14_b_i,
	add_15_a_i,
	add_15_b_i,	
	add_16_a_i,
	add_16_b_i,	
	add_17_a_i,
	add_17_b_i,
	add_18_a_i,
	add_18_b_i,	
	add_19_a_i,
	add_19_b_i,		
	add_20_a_i,
	add_20_b_i,
	add_21_a_i,
	add_21_b_i,
	add_22_a_i,
	add_22_b_i,
	add_23_a_i,
	add_23_b_i,
	add_24_a_i,
	add_24_b_i,
	add_25_a_i,
	add_25_b_i,	
	add_26_a_i,
	add_26_b_i,	
	add_27_a_i,
	add_27_b_i,
	add_28_a_i,
	add_28_b_i,	
	add_29_a_i,
	add_29_b_i,		
	add_30_a_i,
	add_30_b_i,
	add_31_a_i,
	add_31_b_i,
	add_32_a_i,
	add_32_b_i,
	add_33_a_i,
	add_33_b_i,
	add_34_a_i,
	add_34_b_i,
	add_35_a_i,
	add_35_b_i,	
	add_36_a_i,
	add_36_b_i,	
	add_37_a_i,
	add_37_b_i,
	add_38_a_i,
	add_38_b_i,	
	add_39_a_i,
	add_39_b_i,		
	add_40_a_i,
	add_40_b_i,
	add_41_a_i,
	add_41_b_i,
	add_42_a_i,
	add_42_b_i,
	add_43_a_i,
	add_43_b_i,
	add_44_a_i,
	add_44_b_i,
	add_45_a_i,
	add_45_b_i,	
	add_46_a_i,
	add_46_b_i,	
	add_47_a_i,
	add_47_b_i,
	add_48_a_i,
	add_48_b_i,	
	add_49_a_i,
	add_49_b_i,		
	add_50_a_i,
	add_50_b_i,
	add_51_a_i,
	add_51_b_i,
	add_52_a_i,
	add_52_b_i,
	add_53_a_i,
	add_53_b_i,
	add_54_a_i,
	add_54_b_i,
	add_55_a_i,
	add_55_b_i,	
	add_56_a_i,
	add_56_b_i,	
	add_57_a_i,
	add_57_b_i,
	add_58_a_i,
	add_58_b_i,	
	add_59_a_i,
	add_59_b_i,			
	add_60_a_i,
	add_60_b_i,
	add_61_a_i,
	add_61_b_i,
	add_62_a_i,
	add_62_b_i,
	add_63_a_i,
	add_63_b_i,
	
	add_0_res_o,
	add_1_res_o,
	add_2_res_o,
	add_3_res_o,
	add_4_res_o,
	add_5_res_o,
	add_6_res_o,
	add_7_res_o,
	add_8_res_o,
	add_9_res_o,	
	add_10_res_o,
	add_11_res_o,
	add_12_res_o,
	add_13_res_o,
	add_14_res_o,
	add_15_res_o,
	add_16_res_o,
	add_17_res_o,
	add_18_res_o,
	add_19_res_o,	
	add_20_res_o,
	add_21_res_o,
	add_22_res_o,
	add_23_res_o,
	add_24_res_o,
	add_25_res_o,
	add_26_res_o,
	add_27_res_o,
	add_28_res_o,
	add_29_res_o,	
	add_30_res_o,
	add_31_res_o,
	add_32_res_o,
	add_33_res_o,
	add_34_res_o,
	add_35_res_o,
	add_36_res_o,
	add_37_res_o,
	add_38_res_o,
	add_39_res_o,
	add_40_res_o,
	add_41_res_o,
	add_42_res_o,
	add_43_res_o,
	add_44_res_o,
	add_45_res_o,
	add_46_res_o,
	add_47_res_o,
	add_48_res_o,
	add_49_res_o,
	add_50_res_o,
	add_51_res_o,
	add_52_res_o,
	add_53_res_o,
	add_54_res_o,
	add_55_res_o,
	add_56_res_o,
	add_57_res_o,
	add_58_res_o,
	add_59_res_o,
	add_60_res_o,
	add_61_res_o,
	add_62_res_o,
	add_63_res_o
    );

    input  clk_i;
	
	input  [31:0] add_0_a_i;
	input  [31:0] add_0_b_i;
	input  [31:0] add_1_a_i;
	input  [31:0] add_1_b_i;
	input  [31:0] add_2_a_i;
	input  [31:0] add_2_b_i;
	input  [31:0] add_3_a_i;
	input  [31:0] add_3_b_i;
	input  [31:0] add_4_a_i;
	input  [31:0] add_4_b_i;
	input  [31:0] add_5_a_i;
	input  [31:0] add_5_b_i;	
	input  [31:0] add_6_a_i;
	input  [31:0] add_6_b_i;	
	input  [31:0] add_7_a_i;
	input  [31:0] add_7_b_i;
	input  [31:0] add_8_a_i;
	input  [31:0] add_8_b_i;	
	input  [31:0] add_9_a_i;
	input  [31:0] add_9_b_i;		
	input  [31:0] add_10_a_i;
	input  [31:0] add_10_b_i;
	input  [31:0] add_11_a_i;
	input  [31:0] add_11_b_i;
	input  [31:0] add_12_a_i;
	input  [31:0] add_12_b_i;
	input  [31:0] add_13_a_i;
	input  [31:0] add_13_b_i;
	input  [31:0] add_14_a_i;
	input  [31:0] add_14_b_i;
	input  [31:0] add_15_a_i;
	input  [31:0] add_15_b_i;	
	input  [31:0] add_16_a_i;
	input  [31:0] add_16_b_i;	
	input  [31:0] add_17_a_i;
	input  [31:0] add_17_b_i;
	input  [31:0] add_18_a_i;
	input  [31:0] add_18_b_i;	
	input  [31:0] add_19_a_i;
	input  [31:0] add_19_b_i;		
	input  [31:0] add_20_a_i;
	input  [31:0] add_20_b_i;
	input  [31:0] add_21_a_i;
	input  [31:0] add_21_b_i;
	input  [31:0] add_22_a_i;
	input  [31:0] add_22_b_i;
	input  [31:0] add_23_a_i;
	input  [31:0] add_23_b_i;
	input  [31:0] add_24_a_i;
	input  [31:0] add_24_b_i;
	input  [31:0] add_25_a_i;
	input  [31:0] add_25_b_i;	
	input  [31:0] add_26_a_i;
	input  [31:0] add_26_b_i;	
	input  [31:0] add_27_a_i;
	input  [31:0] add_27_b_i;
	input  [31:0] add_28_a_i;
	input  [31:0] add_28_b_i;	
	input  [31:0] add_29_a_i;
	input  [31:0] add_29_b_i;		
	input  [31:0] add_30_a_i;
	input  [31:0] add_30_b_i;
	input  [31:0] add_31_a_i;
	input  [31:0] add_31_b_i;
	input  [31:0] add_32_a_i;
	input  [31:0] add_32_b_i;
	input  [31:0] add_33_a_i;
	input  [31:0] add_33_b_i;
	input  [31:0] add_34_a_i;
	input  [31:0] add_34_b_i;
	input  [31:0] add_35_a_i;
	input  [31:0] add_35_b_i;	
	input  [31:0] add_36_a_i;
	input  [31:0] add_36_b_i;	
	input  [31:0] add_37_a_i;
	input  [31:0] add_37_b_i;
	input  [31:0] add_38_a_i;
	input  [31:0] add_38_b_i;	
	input  [31:0] add_39_a_i;
	input  [31:0] add_39_b_i;		
	input  [31:0] add_40_a_i;
	input  [31:0] add_40_b_i;
	input  [31:0] add_41_a_i;
	input  [31:0] add_41_b_i;
	input  [31:0] add_42_a_i;
	input  [31:0] add_42_b_i;
	input  [31:0] add_43_a_i;
	input  [31:0] add_43_b_i;
	input  [31:0] add_44_a_i;
	input  [31:0] add_44_b_i;
	input  [31:0] add_45_a_i;
	input  [31:0] add_45_b_i;	
	input  [31:0] add_46_a_i;
	input  [31:0] add_46_b_i;	
	input  [31:0] add_47_a_i;
	input  [31:0] add_47_b_i;
	input  [31:0] add_48_a_i;
	input  [31:0] add_48_b_i;	
	input  [31:0] add_49_a_i;
	input  [31:0] add_49_b_i;		
	input  [31:0] add_50_a_i;
	input  [31:0] add_50_b_i;
	input  [31:0] add_51_a_i;
	input  [31:0] add_51_b_i;
	input  [31:0] add_52_a_i;
	input  [31:0] add_52_b_i;
	input  [31:0] add_53_a_i;
	input  [31:0] add_53_b_i;
	input  [31:0] add_54_a_i;
	input  [31:0] add_54_b_i;
	input  [31:0] add_55_a_i;
	input  [31:0] add_55_b_i;	
	input  [31:0] add_56_a_i;
	input  [31:0] add_56_b_i;	
	input  [31:0] add_57_a_i;
	input  [31:0] add_57_b_i;
	input  [31:0] add_58_a_i;
	input  [31:0] add_58_b_i;	
	input  [31:0] add_59_a_i;
	input  [31:0] add_59_b_i;			
	input  [31:0] add_60_a_i;
	input  [31:0] add_60_b_i;
	input  [31:0] add_61_a_i;
	input  [31:0] add_61_b_i;
	input  [31:0] add_62_a_i;
	input  [31:0] add_62_b_i;
	input  [31:0] add_63_a_i;
	input  [31:0] add_63_b_i;
	
	output [31:0] add_0_res_o;
	output [31:0] add_1_res_o;
	output [31:0] add_2_res_o;
	output [31:0] add_3_res_o;
	output [31:0] add_4_res_o;
	output [31:0] add_5_res_o;
	output [31:0] add_6_res_o;
	output [31:0] add_7_res_o;
	output [31:0] add_8_res_o;
	output [31:0] add_9_res_o;	
	output [31:0] add_10_res_o;
	output [31:0] add_11_res_o;
	output [31:0] add_12_res_o;
	output [31:0] add_13_res_o;
	output [31:0] add_14_res_o;
	output [31:0] add_15_res_o;
	output [31:0] add_16_res_o;
	output [31:0] add_17_res_o;
	output [31:0] add_18_res_o;
	output [31:0] add_19_res_o;	
	output [31:0] add_20_res_o;
	output [31:0] add_21_res_o;
	output [31:0] add_22_res_o;
	output [31:0] add_23_res_o;
	output [31:0] add_24_res_o;
	output [31:0] add_25_res_o;
	output [31:0] add_26_res_o;
	output [31:0] add_27_res_o;
	output [31:0] add_28_res_o;
	output [31:0] add_29_res_o;	
	output [31:0] add_30_res_o;
	output [31:0] add_31_res_o;
	output [31:0] add_32_res_o;
	output [31:0] add_33_res_o;
	output [31:0] add_34_res_o;
	output [31:0] add_35_res_o;
	output [31:0] add_36_res_o;
	output [31:0] add_37_res_o;
	output [31:0] add_38_res_o;
	output [31:0] add_39_res_o;	
	output [31:0] add_40_res_o;
	output [31:0] add_41_res_o;
	output [31:0] add_42_res_o;
	output [31:0] add_43_res_o;
	output [31:0] add_44_res_o;
	output [31:0] add_45_res_o;
	output [31:0] add_46_res_o;
	output [31:0] add_47_res_o;
	output [31:0] add_48_res_o;
	output [31:0] add_49_res_o;	
	output [31:0] add_50_res_o;
	output [31:0] add_51_res_o;
	output [31:0] add_52_res_o;
	output [31:0] add_53_res_o;
	output [31:0] add_54_res_o;
	output [31:0] add_55_res_o;
	output [31:0] add_56_res_o;
	output [31:0] add_57_res_o;
	output [31:0] add_58_res_o;
	output [31:0] add_59_res_o;	
	output [31:0] add_60_res_o;
	output [31:0] add_61_res_o;
	output [31:0] add_62_res_o;
	output [31:0] add_63_res_o;
	
Floating_Add inst_Floating_Add_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_0_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_0_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_0_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_1_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_1_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_1_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_2_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_2_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_2_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_3_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_3_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_3_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_4_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_4_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_4_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_5_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_5_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_5_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_6_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_6_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_6_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_7_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_7_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_7_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_8_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_8_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_8_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_9_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_9_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_9_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_10_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_10_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_10_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_11_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_11_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_11_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_12_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_12_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_12_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_13_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_13_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_13_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_14_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_14_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_14_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_15_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_15_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_15_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_16_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_16_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_16_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_17_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_17_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_17_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_18_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_18_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_18_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_19_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_19_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_19_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_20_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_20_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_20_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_21_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_21_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_21_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_22_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_22_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_22_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_23_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_23_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_23_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_24_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_24_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_24_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_25_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_25_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_25_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_26_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_26_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_26_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_27_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_27_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_27_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_28_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_28_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_28_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_29_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_29_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_29_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_30_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_30_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_30_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_31_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_31_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_31_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_32_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_32_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_32_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_33_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_33_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_33_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_34_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_34_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_34_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_35_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_35_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_35_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_36_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_36_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_36_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_37_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_37_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_37_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_38 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_38_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_38_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_38_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_39 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_39_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_39_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_39_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_40 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_40_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_40_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_40_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_41 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_41_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_41_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_41_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_42 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_42_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_42_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_42_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_43 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_43_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_43_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_43_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_44 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_44_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_44_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_44_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_45 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_45_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_45_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_45_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_46 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_46_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_46_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_46_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_47 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_47_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_47_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_47_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_48 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_48_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_48_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_48_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_49 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_49_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_49_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_49_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_50 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_50_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_50_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_50_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_51 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_51_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_51_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_51_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_52 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_52_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_52_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_52_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_53 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_53_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_53_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_53_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_54 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_54_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_54_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_54_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_55 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_55_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_55_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_55_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_56 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_56_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_56_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_56_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_57 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_57_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_57_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_57_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_58 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_58_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_58_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_58_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_59 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_59_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_59_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_59_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_60 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_60_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_60_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_60_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_61 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_61_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_61_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_61_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_62 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_62_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_62_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_62_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );

Floating_Add inst_Floating_Add_63 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(add_63_a_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(add_63_b_i),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(add_63_res_o)    // output wire [31 : 0] m_axis_result_tdata
    );
	
endmodule