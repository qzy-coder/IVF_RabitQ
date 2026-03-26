`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/01 20:53:35
// Design Name: 
// Module Name: dot_prod_1b_24b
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
module dot_prod_1b_24b(
    clk_i,
	ce_i,
	
	short_code_i,
	quant_query_i,
	
	dot_prod_o
    );

    input  clk_i;
	input  ce_i;
	
	input  [127:0]  short_code_i;
	input  [3071:0] quant_query_i;
	
	output [30:0]   dot_prod_o;

    wire   [23:0] s0_add_din_0;
    wire   [23:0] s0_add_din_1;
    wire   [23:0] s0_add_din_2;
    wire   [23:0] s0_add_din_3;
    wire   [23:0] s0_add_din_4;
    wire   [23:0] s0_add_din_5;
    wire   [23:0] s0_add_din_6;
    wire   [23:0] s0_add_din_7;
    wire   [23:0] s0_add_din_8;
    wire   [23:0] s0_add_din_9;

    wire   [23:0] s0_add_din_10;
    wire   [23:0] s0_add_din_11;
    wire   [23:0] s0_add_din_12;
    wire   [23:0] s0_add_din_13;
    wire   [23:0] s0_add_din_14;
    wire   [23:0] s0_add_din_15;
    wire   [23:0] s0_add_din_16;
    wire   [23:0] s0_add_din_17;
    wire   [23:0] s0_add_din_18;
    wire   [23:0] s0_add_din_19;

    wire   [23:0] s0_add_din_20;
    wire   [23:0] s0_add_din_21;
    wire   [23:0] s0_add_din_22;
    wire   [23:0] s0_add_din_23;
    wire   [23:0] s0_add_din_24;
    wire   [23:0] s0_add_din_25;
    wire   [23:0] s0_add_din_26;
    wire   [23:0] s0_add_din_27;
    wire   [23:0] s0_add_din_28;
    wire   [23:0] s0_add_din_29;

    wire   [23:0] s0_add_din_30;
    wire   [23:0] s0_add_din_31;
    wire   [23:0] s0_add_din_32;
    wire   [23:0] s0_add_din_33;
    wire   [23:0] s0_add_din_34;
    wire   [23:0] s0_add_din_35;
    wire   [23:0] s0_add_din_36;
    wire   [23:0] s0_add_din_37;
    wire   [23:0] s0_add_din_38;
    wire   [23:0] s0_add_din_39;

    wire   [23:0] s0_add_din_40;
    wire   [23:0] s0_add_din_41;
    wire   [23:0] s0_add_din_42;
    wire   [23:0] s0_add_din_43;
    wire   [23:0] s0_add_din_44;
    wire   [23:0] s0_add_din_45;
    wire   [23:0] s0_add_din_46;
    wire   [23:0] s0_add_din_47;
    wire   [23:0] s0_add_din_48;
    wire   [23:0] s0_add_din_49;

    wire   [23:0] s0_add_din_50;
    wire   [23:0] s0_add_din_51;
    wire   [23:0] s0_add_din_52;
    wire   [23:0] s0_add_din_53;
    wire   [23:0] s0_add_din_54;
    wire   [23:0] s0_add_din_55;
    wire   [23:0] s0_add_din_56;
    wire   [23:0] s0_add_din_57;
    wire   [23:0] s0_add_din_58;
    wire   [23:0] s0_add_din_59;

    wire   [23:0] s0_add_din_60;
    wire   [23:0] s0_add_din_61;
    wire   [23:0] s0_add_din_62;
    wire   [23:0] s0_add_din_63;
    wire   [23:0] s0_add_din_64;
    wire   [23:0] s0_add_din_65;
    wire   [23:0] s0_add_din_66;
    wire   [23:0] s0_add_din_67;
    wire   [23:0] s0_add_din_68;
    wire   [23:0] s0_add_din_69;

    wire   [23:0] s0_add_din_70;
    wire   [23:0] s0_add_din_71;
    wire   [23:0] s0_add_din_72;
    wire   [23:0] s0_add_din_73;
    wire   [23:0] s0_add_din_74;
    wire   [23:0] s0_add_din_75;
    wire   [23:0] s0_add_din_76;
    wire   [23:0] s0_add_din_77;
    wire   [23:0] s0_add_din_78;
    wire   [23:0] s0_add_din_79;

    wire   [23:0] s0_add_din_80;
    wire   [23:0] s0_add_din_81;
    wire   [23:0] s0_add_din_82;
    wire   [23:0] s0_add_din_83;
    wire   [23:0] s0_add_din_84;
    wire   [23:0] s0_add_din_85;
    wire   [23:0] s0_add_din_86;
    wire   [23:0] s0_add_din_87;
    wire   [23:0] s0_add_din_88;
    wire   [23:0] s0_add_din_89;

    wire   [23:0] s0_add_din_90;
    wire   [23:0] s0_add_din_91;
    wire   [23:0] s0_add_din_92;
    wire   [23:0] s0_add_din_93;
    wire   [23:0] s0_add_din_94;
    wire   [23:0] s0_add_din_95;
    wire   [23:0] s0_add_din_96;
    wire   [23:0] s0_add_din_97;
    wire   [23:0] s0_add_din_98;
    wire   [23:0] s0_add_din_99;

    wire   [23:0] s0_add_din_100;
    wire   [23:0] s0_add_din_101;
    wire   [23:0] s0_add_din_102;
    wire   [23:0] s0_add_din_103;
    wire   [23:0] s0_add_din_104;
    wire   [23:0] s0_add_din_105;
    wire   [23:0] s0_add_din_106;
    wire   [23:0] s0_add_din_107;
    wire   [23:0] s0_add_din_108;
    wire   [23:0] s0_add_din_109;

    wire   [23:0] s0_add_din_110;
    wire   [23:0] s0_add_din_111;
    wire   [23:0] s0_add_din_112;
    wire   [23:0] s0_add_din_113;
    wire   [23:0] s0_add_din_114;
    wire   [23:0] s0_add_din_115;
    wire   [23:0] s0_add_din_116;
    wire   [23:0] s0_add_din_117;
    wire   [23:0] s0_add_din_118;
    wire   [23:0] s0_add_din_119;

    wire   [23:0] s0_add_din_120;
    wire   [23:0] s0_add_din_121;
    wire   [23:0] s0_add_din_122;
    wire   [23:0] s0_add_din_123;
    wire   [23:0] s0_add_din_124;
    wire   [23:0] s0_add_din_125;
    wire   [23:0] s0_add_din_126;
    wire   [23:0] s0_add_din_127;

    wire   [23:0] s0_add_sum_0;
    wire   [23:0] s0_add_sum_1;
    wire   [23:0] s0_add_sum_2;
    wire   [23:0] s0_add_sum_3;
    wire   [23:0] s0_add_sum_4;
    wire   [23:0] s0_add_sum_5;
    wire   [23:0] s0_add_sum_6;
    wire   [23:0] s0_add_sum_7;
    wire   [23:0] s0_add_sum_8;
    wire   [23:0] s0_add_sum_9;

    wire   [23:0] s0_add_sum_10;
    wire   [23:0] s0_add_sum_11;
    wire   [23:0] s0_add_sum_12;
    wire   [23:0] s0_add_sum_13;
    wire   [23:0] s0_add_sum_14;
    wire   [23:0] s0_add_sum_15;
    wire   [23:0] s0_add_sum_16;
    wire   [23:0] s0_add_sum_17;
    wire   [23:0] s0_add_sum_18;
    wire   [23:0] s0_add_sum_19;

    wire   [23:0] s0_add_sum_20;
    wire   [23:0] s0_add_sum_21;
    wire   [23:0] s0_add_sum_22;
    wire   [23:0] s0_add_sum_23;
    wire   [23:0] s0_add_sum_24;
    wire   [23:0] s0_add_sum_25;
    wire   [23:0] s0_add_sum_26;
    wire   [23:0] s0_add_sum_27;
    wire   [23:0] s0_add_sum_28;
    wire   [23:0] s0_add_sum_29;

    wire   [23:0] s0_add_sum_30;
    wire   [23:0] s0_add_sum_31;
    wire   [23:0] s0_add_sum_32;
    wire   [23:0] s0_add_sum_33;
    wire   [23:0] s0_add_sum_34;
    wire   [23:0] s0_add_sum_35;
    wire   [23:0] s0_add_sum_36;
    wire   [23:0] s0_add_sum_37;
    wire   [23:0] s0_add_sum_38;
    wire   [23:0] s0_add_sum_39;

    wire   [23:0] s0_add_sum_40;
    wire   [23:0] s0_add_sum_41;
    wire   [23:0] s0_add_sum_42;
    wire   [23:0] s0_add_sum_43;
    wire   [23:0] s0_add_sum_44;
    wire   [23:0] s0_add_sum_45;
    wire   [23:0] s0_add_sum_46;
    wire   [23:0] s0_add_sum_47;
    wire   [23:0] s0_add_sum_48;
    wire   [23:0] s0_add_sum_49;

    wire   [23:0] s0_add_sum_50;
    wire   [23:0] s0_add_sum_51;
    wire   [23:0] s0_add_sum_52;
    wire   [23:0] s0_add_sum_53;
    wire   [23:0] s0_add_sum_54;
    wire   [23:0] s0_add_sum_55;
    wire   [23:0] s0_add_sum_56;
    wire   [23:0] s0_add_sum_57;
    wire   [23:0] s0_add_sum_58;
    wire   [23:0] s0_add_sum_59;

    wire   [23:0] s0_add_sum_60;
    wire   [23:0] s0_add_sum_61;
    wire   [23:0] s0_add_sum_62;
    wire   [23:0] s0_add_sum_63;
    wire   [23:0] s0_add_sum_64;
    wire   [23:0] s0_add_sum_65;
    wire   [23:0] s0_add_sum_66;
    wire   [23:0] s0_add_sum_67;
    wire   [23:0] s0_add_sum_68;
    wire   [23:0] s0_add_sum_69;

    wire   [23:0] s0_add_sum_70;
    wire   [23:0] s0_add_sum_71;
    wire   [23:0] s0_add_sum_72;
    wire   [23:0] s0_add_sum_73;
    wire   [23:0] s0_add_sum_74;
    wire   [23:0] s0_add_sum_75;
    wire   [23:0] s0_add_sum_76;
    wire   [23:0] s0_add_sum_77;
    wire   [23:0] s0_add_sum_78;
    wire   [23:0] s0_add_sum_79;

    wire   [23:0] s0_add_sum_80;
    wire   [23:0] s0_add_sum_81;
    wire   [23:0] s0_add_sum_82;
    wire   [23:0] s0_add_sum_83;
    wire   [23:0] s0_add_sum_84;
    wire   [23:0] s0_add_sum_85;
    wire   [23:0] s0_add_sum_86;
    wire   [23:0] s0_add_sum_87;
    wire   [23:0] s0_add_sum_88;
    wire   [23:0] s0_add_sum_89;

    wire   [23:0] s0_add_sum_90;
    wire   [23:0] s0_add_sum_91;
    wire   [23:0] s0_add_sum_92;
    wire   [23:0] s0_add_sum_93;
    wire   [23:0] s0_add_sum_94;
    wire   [23:0] s0_add_sum_95;
    wire   [23:0] s0_add_sum_96;
    wire   [23:0] s0_add_sum_97;
    wire   [23:0] s0_add_sum_98;
    wire   [23:0] s0_add_sum_99;

    wire   [23:0] s0_add_sum_100;
    wire   [23:0] s0_add_sum_101;
    wire   [23:0] s0_add_sum_102;
    wire   [23:0] s0_add_sum_103;
    wire   [23:0] s0_add_sum_104;
    wire   [23:0] s0_add_sum_105;
    wire   [23:0] s0_add_sum_106;
    wire   [23:0] s0_add_sum_107;
    wire   [23:0] s0_add_sum_108;
    wire   [23:0] s0_add_sum_109;

    wire   [23:0] s0_add_sum_110;
    wire   [23:0] s0_add_sum_111;
    wire   [23:0] s0_add_sum_112;
    wire   [23:0] s0_add_sum_113;
    wire   [23:0] s0_add_sum_114;
    wire   [23:0] s0_add_sum_115;
    wire   [23:0] s0_add_sum_116;
    wire   [23:0] s0_add_sum_117;
    wire   [23:0] s0_add_sum_118;
    wire   [23:0] s0_add_sum_119;

    wire   [23:0] s0_add_sum_120;
    wire   [23:0] s0_add_sum_121;
    wire   [23:0] s0_add_sum_122;
    wire   [23:0] s0_add_sum_123;
    wire   [23:0] s0_add_sum_124;
    wire   [23:0] s0_add_sum_125;
    wire   [23:0] s0_add_sum_126;
    wire   [23:0] s0_add_sum_127;

    wire   [24:0] s1_add_sum_0;
    wire   [24:0] s1_add_sum_1;
    wire   [24:0] s1_add_sum_2;
    wire   [24:0] s1_add_sum_3;
    wire   [24:0] s1_add_sum_4;
    wire   [24:0] s1_add_sum_5;
    wire   [24:0] s1_add_sum_6;
    wire   [24:0] s1_add_sum_7;
    wire   [24:0] s1_add_sum_8;
    wire   [24:0] s1_add_sum_9;

    wire   [24:0] s1_add_sum_10;
    wire   [24:0] s1_add_sum_11;
    wire   [24:0] s1_add_sum_12;
    wire   [24:0] s1_add_sum_13;
    wire   [24:0] s1_add_sum_14;
    wire   [24:0] s1_add_sum_15;
    wire   [24:0] s1_add_sum_16;
    wire   [24:0] s1_add_sum_17;
    wire   [24:0] s1_add_sum_18;
    wire   [24:0] s1_add_sum_19;

    wire   [24:0] s1_add_sum_20;
    wire   [24:0] s1_add_sum_21;
    wire   [24:0] s1_add_sum_22;
    wire   [24:0] s1_add_sum_23;
    wire   [24:0] s1_add_sum_24;
    wire   [24:0] s1_add_sum_25;
    wire   [24:0] s1_add_sum_26;
    wire   [24:0] s1_add_sum_27;
    wire   [24:0] s1_add_sum_28;
    wire   [24:0] s1_add_sum_29;

    wire   [24:0] s1_add_sum_30;
    wire   [24:0] s1_add_sum_31;
    wire   [24:0] s1_add_sum_32;
    wire   [24:0] s1_add_sum_33;
    wire   [24:0] s1_add_sum_34;
    wire   [24:0] s1_add_sum_35;
    wire   [24:0] s1_add_sum_36;
    wire   [24:0] s1_add_sum_37;
    wire   [24:0] s1_add_sum_38;
    wire   [24:0] s1_add_sum_39;

    wire   [24:0] s1_add_sum_40;
    wire   [24:0] s1_add_sum_41;
    wire   [24:0] s1_add_sum_42;
    wire   [24:0] s1_add_sum_43;
    wire   [24:0] s1_add_sum_44;
    wire   [24:0] s1_add_sum_45;
    wire   [24:0] s1_add_sum_46;
    wire   [24:0] s1_add_sum_47;
    wire   [24:0] s1_add_sum_48;
    wire   [24:0] s1_add_sum_49;

    wire   [24:0] s1_add_sum_50;
    wire   [24:0] s1_add_sum_51;
    wire   [24:0] s1_add_sum_52;
    wire   [24:0] s1_add_sum_53;
    wire   [24:0] s1_add_sum_54;
    wire   [24:0] s1_add_sum_55;
    wire   [24:0] s1_add_sum_56;
    wire   [24:0] s1_add_sum_57;
    wire   [24:0] s1_add_sum_58;
    wire   [24:0] s1_add_sum_59;

    wire   [24:0] s1_add_sum_60;
    wire   [24:0] s1_add_sum_61;
    wire   [24:0] s1_add_sum_62;
    wire   [24:0] s1_add_sum_63;

    wire   [25:0] s2_add_sum_0;
    wire   [25:0] s2_add_sum_1;
    wire   [25:0] s2_add_sum_2;
    wire   [25:0] s2_add_sum_3;
    wire   [25:0] s2_add_sum_4;
    wire   [25:0] s2_add_sum_5;
    wire   [25:0] s2_add_sum_6;
    wire   [25:0] s2_add_sum_7;
    wire   [25:0] s2_add_sum_8;
    wire   [25:0] s2_add_sum_9;

    wire   [25:0] s2_add_sum_10;
    wire   [25:0] s2_add_sum_11;
    wire   [25:0] s2_add_sum_12;
    wire   [25:0] s2_add_sum_13;
    wire   [25:0] s2_add_sum_14;
    wire   [25:0] s2_add_sum_15;
    wire   [25:0] s2_add_sum_16;
    wire   [25:0] s2_add_sum_17;
    wire   [25:0] s2_add_sum_18;
    wire   [25:0] s2_add_sum_19;

    wire   [25:0] s2_add_sum_20;
    wire   [25:0] s2_add_sum_21;
    wire   [25:0] s2_add_sum_22;
    wire   [25:0] s2_add_sum_23;
    wire   [25:0] s2_add_sum_24;
    wire   [25:0] s2_add_sum_25;
    wire   [25:0] s2_add_sum_26;
    wire   [25:0] s2_add_sum_27;
    wire   [25:0] s2_add_sum_28;
    wire   [25:0] s2_add_sum_29;

    wire   [25:0] s2_add_sum_30;
    wire   [25:0] s2_add_sum_31;

    wire   [26:0] s3_add_sum_0;
    wire   [26:0] s3_add_sum_1;
    wire   [26:0] s3_add_sum_2;
    wire   [26:0] s3_add_sum_3;
    wire   [26:0] s3_add_sum_4;
    wire   [26:0] s3_add_sum_5;
    wire   [26:0] s3_add_sum_6;
    wire   [26:0] s3_add_sum_7;
    wire   [26:0] s3_add_sum_8;
    wire   [26:0] s3_add_sum_9;

    wire   [26:0] s3_add_sum_10;
    wire   [26:0] s3_add_sum_11;
    wire   [26:0] s3_add_sum_12;
    wire   [26:0] s3_add_sum_13;
    wire   [26:0] s3_add_sum_14;
    wire   [26:0] s3_add_sum_15;

    wire   [27:0] s4_add_sum_0;
    wire   [27:0] s4_add_sum_1;
    wire   [27:0] s4_add_sum_2;
    wire   [27:0] s4_add_sum_3;
    wire   [27:0] s4_add_sum_4;
    wire   [27:0] s4_add_sum_5;
    wire   [27:0] s4_add_sum_6;
    wire   [27:0] s4_add_sum_7;

    wire   [28:0] s5_add_sum_0;
    wire   [28:0] s5_add_sum_1;
    wire   [28:0] s5_add_sum_2;
    wire   [28:0] s5_add_sum_3;

    wire   [29:0] s6_add_sum_0;
    wire   [29:0] s6_add_sum_1;

    assign s0_add_din_0 = {24{short_code_i[0]}} & quant_query_i[23:0];
    assign s0_add_din_1 = {24{short_code_i[1]}} & quant_query_i[47:24];
    assign s0_add_din_2 = {24{short_code_i[2]}} & quant_query_i[71:48];
    assign s0_add_din_3 = {24{short_code_i[3]}} & quant_query_i[95:72];
    assign s0_add_din_4 = {24{short_code_i[4]}} & quant_query_i[119:96];
    assign s0_add_din_5 = {24{short_code_i[5]}} & quant_query_i[143:120];
    assign s0_add_din_6 = {24{short_code_i[6]}} & quant_query_i[167:144];
    assign s0_add_din_7 = {24{short_code_i[7]}} & quant_query_i[191:168];
    assign s0_add_din_8 = {24{short_code_i[8]}} & quant_query_i[215:192];
    assign s0_add_din_9 = {24{short_code_i[9]}} & quant_query_i[239:216];

    assign s0_add_din_10 = {24{short_code_i[10]}} & quant_query_i[263:240];
    assign s0_add_din_11 = {24{short_code_i[11]}} & quant_query_i[287:264];
    assign s0_add_din_12 = {24{short_code_i[12]}} & quant_query_i[311:288];
    assign s0_add_din_13 = {24{short_code_i[13]}} & quant_query_i[335:312];
    assign s0_add_din_14 = {24{short_code_i[14]}} & quant_query_i[359:336];
    assign s0_add_din_15 = {24{short_code_i[15]}} & quant_query_i[383:360];
    assign s0_add_din_16 = {24{short_code_i[16]}} & quant_query_i[407:384];
    assign s0_add_din_17 = {24{short_code_i[17]}} & quant_query_i[431:408];
    assign s0_add_din_18 = {24{short_code_i[18]}} & quant_query_i[455:432];
    assign s0_add_din_19 = {24{short_code_i[19]}} & quant_query_i[479:456];

    assign s0_add_din_20 = {24{short_code_i[20]}} & quant_query_i[503:480];
    assign s0_add_din_21 = {24{short_code_i[21]}} & quant_query_i[527:504];
    assign s0_add_din_22 = {24{short_code_i[22]}} & quant_query_i[551:528];
    assign s0_add_din_23 = {24{short_code_i[23]}} & quant_query_i[575:552];
    assign s0_add_din_24 = {24{short_code_i[24]}} & quant_query_i[599:576];
    assign s0_add_din_25 = {24{short_code_i[25]}} & quant_query_i[623:600];
    assign s0_add_din_26 = {24{short_code_i[26]}} & quant_query_i[647:624];
    assign s0_add_din_27 = {24{short_code_i[27]}} & quant_query_i[671:648];
    assign s0_add_din_28 = {24{short_code_i[28]}} & quant_query_i[695:672];
    assign s0_add_din_29 = {24{short_code_i[29]}} & quant_query_i[719:696];

    assign s0_add_din_30 = {24{short_code_i[30]}} & quant_query_i[743:720];
    assign s0_add_din_31 = {24{short_code_i[31]}} & quant_query_i[767:744];
    assign s0_add_din_32 = {24{short_code_i[32]}} & quant_query_i[791:768];
    assign s0_add_din_33 = {24{short_code_i[33]}} & quant_query_i[815:792];
    assign s0_add_din_34 = {24{short_code_i[34]}} & quant_query_i[839:816];
    assign s0_add_din_35 = {24{short_code_i[35]}} & quant_query_i[863:840];
    assign s0_add_din_36 = {24{short_code_i[36]}} & quant_query_i[887:864];
    assign s0_add_din_37 = {24{short_code_i[37]}} & quant_query_i[911:888];
    assign s0_add_din_38 = {24{short_code_i[38]}} & quant_query_i[935:912];
    assign s0_add_din_39 = {24{short_code_i[39]}} & quant_query_i[959:936];

    assign s0_add_din_40 = {24{short_code_i[40]}} & quant_query_i[983:960];
    assign s0_add_din_41 = {24{short_code_i[41]}} & quant_query_i[1007:984];
    assign s0_add_din_42 = {24{short_code_i[42]}} & quant_query_i[1031:1008];
    assign s0_add_din_43 = {24{short_code_i[43]}} & quant_query_i[1055:1032];
    assign s0_add_din_44 = {24{short_code_i[44]}} & quant_query_i[1079:1056];
    assign s0_add_din_45 = {24{short_code_i[45]}} & quant_query_i[1103:1080];
    assign s0_add_din_46 = {24{short_code_i[46]}} & quant_query_i[1127:1104];
    assign s0_add_din_47 = {24{short_code_i[47]}} & quant_query_i[1151:1128];
    assign s0_add_din_48 = {24{short_code_i[48]}} & quant_query_i[1175:1152];
    assign s0_add_din_49 = {24{short_code_i[49]}} & quant_query_i[1199:1176];

    assign s0_add_din_50 = {24{short_code_i[50]}} & quant_query_i[1223:1200];
    assign s0_add_din_51 = {24{short_code_i[51]}} & quant_query_i[1247:1224];
    assign s0_add_din_52 = {24{short_code_i[52]}} & quant_query_i[1271:1248];
    assign s0_add_din_53 = {24{short_code_i[53]}} & quant_query_i[1295:1272];
    assign s0_add_din_54 = {24{short_code_i[54]}} & quant_query_i[1319:1296];
    assign s0_add_din_55 = {24{short_code_i[55]}} & quant_query_i[1343:1320];
    assign s0_add_din_56 = {24{short_code_i[56]}} & quant_query_i[1367:1344];
    assign s0_add_din_57 = {24{short_code_i[57]}} & quant_query_i[1391:1368];
    assign s0_add_din_58 = {24{short_code_i[58]}} & quant_query_i[1415:1392];
    assign s0_add_din_59 = {24{short_code_i[59]}} & quant_query_i[1439:1416];

    assign s0_add_din_60 = {24{short_code_i[60]}} & quant_query_i[1463:1440];
    assign s0_add_din_61 = {24{short_code_i[61]}} & quant_query_i[1487:1464];
    assign s0_add_din_62 = {24{short_code_i[62]}} & quant_query_i[1511:1488];
    assign s0_add_din_63 = {24{short_code_i[63]}} & quant_query_i[1535:1512];
    assign s0_add_din_64 = {24{short_code_i[64]}} & quant_query_i[1559:1536];
    assign s0_add_din_65 = {24{short_code_i[65]}} & quant_query_i[1583:1560];
    assign s0_add_din_66 = {24{short_code_i[66]}} & quant_query_i[1607:1584];
    assign s0_add_din_67 = {24{short_code_i[67]}} & quant_query_i[1631:1608];
    assign s0_add_din_68 = {24{short_code_i[68]}} & quant_query_i[1655:1632];
    assign s0_add_din_69 = {24{short_code_i[69]}} & quant_query_i[1679:1656];

    assign s0_add_din_70 = {24{short_code_i[70]}} & quant_query_i[1703:1680];
    assign s0_add_din_71 = {24{short_code_i[71]}} & quant_query_i[1727:1704];
    assign s0_add_din_72 = {24{short_code_i[72]}} & quant_query_i[1751:1728];
    assign s0_add_din_73 = {24{short_code_i[73]}} & quant_query_i[1775:1752];
    assign s0_add_din_74 = {24{short_code_i[74]}} & quant_query_i[1799:1776];
    assign s0_add_din_75 = {24{short_code_i[75]}} & quant_query_i[1823:1800];
    assign s0_add_din_76 = {24{short_code_i[76]}} & quant_query_i[1847:1824];
    assign s0_add_din_77 = {24{short_code_i[77]}} & quant_query_i[1871:1848];
    assign s0_add_din_78 = {24{short_code_i[78]}} & quant_query_i[1895:1872];
    assign s0_add_din_79 = {24{short_code_i[79]}} & quant_query_i[1919:1896];

    assign s0_add_din_80 = {24{short_code_i[80]}} & quant_query_i[1943:1920];
    assign s0_add_din_81 = {24{short_code_i[81]}} & quant_query_i[1967:1944];
    assign s0_add_din_82 = {24{short_code_i[82]}} & quant_query_i[1991:1968];
    assign s0_add_din_83 = {24{short_code_i[83]}} & quant_query_i[2015:1992];
    assign s0_add_din_84 = {24{short_code_i[84]}} & quant_query_i[2039:2016];
    assign s0_add_din_85 = {24{short_code_i[85]}} & quant_query_i[2063:2040];
    assign s0_add_din_86 = {24{short_code_i[86]}} & quant_query_i[2087:2064];
    assign s0_add_din_87 = {24{short_code_i[87]}} & quant_query_i[2111:2088];
    assign s0_add_din_88 = {24{short_code_i[88]}} & quant_query_i[2135:2112];
    assign s0_add_din_89 = {24{short_code_i[89]}} & quant_query_i[2159:2136];

    assign s0_add_din_90 = {24{short_code_i[90]}} & quant_query_i[2183:2160];
    assign s0_add_din_91 = {24{short_code_i[91]}} & quant_query_i[2207:2184];
    assign s0_add_din_92 = {24{short_code_i[92]}} & quant_query_i[2231:2208];
    assign s0_add_din_93 = {24{short_code_i[93]}} & quant_query_i[2255:2232];
    assign s0_add_din_94 = {24{short_code_i[94]}} & quant_query_i[2279:2256];
    assign s0_add_din_95 = {24{short_code_i[95]}} & quant_query_i[2303:2280];
    assign s0_add_din_96 = {24{short_code_i[96]}} & quant_query_i[2327:2304];
    assign s0_add_din_97 = {24{short_code_i[97]}} & quant_query_i[2351:2328];
    assign s0_add_din_98 = {24{short_code_i[98]}} & quant_query_i[2375:2352];
    assign s0_add_din_99 = {24{short_code_i[99]}} & quant_query_i[2399:2376];

    assign s0_add_din_100 = {24{short_code_i[100]}} & quant_query_i[2423:2400];
    assign s0_add_din_101 = {24{short_code_i[101]}} & quant_query_i[2447:2424];
    assign s0_add_din_102 = {24{short_code_i[102]}} & quant_query_i[2471:2448];
    assign s0_add_din_103 = {24{short_code_i[103]}} & quant_query_i[2495:2472];
    assign s0_add_din_104 = {24{short_code_i[104]}} & quant_query_i[2519:2496];
    assign s0_add_din_105 = {24{short_code_i[105]}} & quant_query_i[2543:2520];
    assign s0_add_din_106 = {24{short_code_i[106]}} & quant_query_i[2567:2544];
    assign s0_add_din_107 = {24{short_code_i[107]}} & quant_query_i[2591:2568];
    assign s0_add_din_108 = {24{short_code_i[108]}} & quant_query_i[2615:2592];
    assign s0_add_din_109 = {24{short_code_i[109]}} & quant_query_i[2639:2616];

    assign s0_add_din_110 = {24{short_code_i[110]}} & quant_query_i[2663:2640];
    assign s0_add_din_111 = {24{short_code_i[111]}} & quant_query_i[2687:2664];
    assign s0_add_din_112 = {24{short_code_i[112]}} & quant_query_i[2711:2688];
    assign s0_add_din_113 = {24{short_code_i[113]}} & quant_query_i[2735:2712];
    assign s0_add_din_114 = {24{short_code_i[114]}} & quant_query_i[2759:2736];
    assign s0_add_din_115 = {24{short_code_i[115]}} & quant_query_i[2783:2760];
    assign s0_add_din_116 = {24{short_code_i[116]}} & quant_query_i[2807:2784];
    assign s0_add_din_117 = {24{short_code_i[117]}} & quant_query_i[2831:2808];
    assign s0_add_din_118 = {24{short_code_i[118]}} & quant_query_i[2855:2832];
    assign s0_add_din_119 = {24{short_code_i[119]}} & quant_query_i[2879:2856];

    assign s0_add_din_120 = {24{short_code_i[120]}} & quant_query_i[2903:2880];
    assign s0_add_din_121 = {24{short_code_i[121]}} & quant_query_i[2927:2904];
    assign s0_add_din_122 = {24{short_code_i[122]}} & quant_query_i[2951:2928];
    assign s0_add_din_123 = {24{short_code_i[123]}} & quant_query_i[2975:2952];
    assign s0_add_din_124 = {24{short_code_i[124]}} & quant_query_i[2999:2976];
    assign s0_add_din_125 = {24{short_code_i[125]}} & quant_query_i[3023:3000];
    assign s0_add_din_126 = {24{short_code_i[126]}} & quant_query_i[3047:3024];
    assign s0_add_din_127 = {24{short_code_i[127]}} & quant_query_i[3071:3048];

DLY_1_24b inst_s0_add_sum_0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_0),
	.out_o(s0_add_sum_0)
    );
DLY_1_24b inst_s0_add_sum_1 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_1),
	.out_o(s0_add_sum_1)
    );
DLY_1_24b inst_s0_add_sum_2 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_2),
	.out_o(s0_add_sum_2)
    );
DLY_1_24b inst_s0_add_sum_3 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_3),
	.out_o(s0_add_sum_3)
    );
DLY_1_24b inst_s0_add_sum_4 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_4),
	.out_o(s0_add_sum_4)
    );
DLY_1_24b inst_s0_add_sum_5 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_5),
	.out_o(s0_add_sum_5)
    );	
DLY_1_24b inst_s0_add_sum_6 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_6),
	.out_o(s0_add_sum_6)
    );
DLY_1_24b inst_s0_add_sum_7 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_7),
	.out_o(s0_add_sum_7)
    );
DLY_1_24b inst_s0_add_sum_8 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_8),
	.out_o(s0_add_sum_8)
    );
DLY_1_24b inst_s0_add_sum_9 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_9),
	.out_o(s0_add_sum_9)
    );	
DLY_1_24b inst_s0_add_sum_10 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_10),
	.out_o(s0_add_sum_10)
    );
DLY_1_24b inst_s0_add_sum_11 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_11),
	.out_o(s0_add_sum_11)
    );
DLY_1_24b inst_s0_add_sum_12 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_12),
	.out_o(s0_add_sum_12)
    );
DLY_1_24b inst_s0_add_sum_13 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_13),
	.out_o(s0_add_sum_13)
    );
DLY_1_24b inst_s0_add_sum_14 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_14),
	.out_o(s0_add_sum_14)
    );
DLY_1_24b inst_s0_add_sum_15 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_15),
	.out_o(s0_add_sum_15)
    );	
DLY_1_24b inst_s0_add_sum_16 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_16),
	.out_o(s0_add_sum_16)
    );
DLY_1_24b inst_s0_add_sum_17 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_17),
	.out_o(s0_add_sum_17)
    );
DLY_1_24b inst_s0_add_sum_18 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_18),
	.out_o(s0_add_sum_18)
    );
DLY_1_24b inst_s0_add_sum_19 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_19),
	.out_o(s0_add_sum_19)
    );
DLY_1_24b inst_s0_add_sum_20 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_20),
	.out_o(s0_add_sum_20)
    );
DLY_1_24b inst_s0_add_sum_21 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_21),
	.out_o(s0_add_sum_21)
    );
DLY_1_24b inst_s0_add_sum_22 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_22),
	.out_o(s0_add_sum_22)
    );
DLY_1_24b inst_s0_add_sum_23 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_23),
	.out_o(s0_add_sum_23)
    );
DLY_1_24b inst_s0_add_sum_24 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_24),
	.out_o(s0_add_sum_24)
    );
DLY_1_24b inst_s0_add_sum_25 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_25),
	.out_o(s0_add_sum_25)
    );	
DLY_1_24b inst_s0_add_sum_26 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_26),
	.out_o(s0_add_sum_26)
    );
DLY_1_24b inst_s0_add_sum_27 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_27),
	.out_o(s0_add_sum_27)
    );
DLY_1_24b inst_s0_add_sum_28 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_28),
	.out_o(s0_add_sum_28)
    );
DLY_1_24b inst_s0_add_sum_29 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_29),
	.out_o(s0_add_sum_29)
    );
DLY_1_24b inst_s0_add_sum_30 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_30),
	.out_o(s0_add_sum_30)
    );
DLY_1_24b inst_s0_add_sum_31 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_31),
	.out_o(s0_add_sum_31)
    );
DLY_1_24b inst_s0_add_sum_32 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_32),
	.out_o(s0_add_sum_32)
    );
DLY_1_24b inst_s0_add_sum_33 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_33),
	.out_o(s0_add_sum_33)
    );
DLY_1_24b inst_s0_add_sum_34 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_34),
	.out_o(s0_add_sum_34)
    );
DLY_1_24b inst_s0_add_sum_35 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_35),
	.out_o(s0_add_sum_35)
    );	
DLY_1_24b inst_s0_add_sum_36 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_36),
	.out_o(s0_add_sum_36)
    );
DLY_1_24b inst_s0_add_sum_37 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_37),
	.out_o(s0_add_sum_37)
    );
DLY_1_24b inst_s0_add_sum_38 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_38),
	.out_o(s0_add_sum_38)
    );
DLY_1_24b inst_s0_add_sum_39 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_39),
	.out_o(s0_add_sum_39)
    );
DLY_1_24b inst_s0_add_sum_40 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_40),
	.out_o(s0_add_sum_40)
    );
DLY_1_24b inst_s0_add_sum_41 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_41),
	.out_o(s0_add_sum_41)
    );
DLY_1_24b inst_s0_add_sum_42 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_42),
	.out_o(s0_add_sum_42)
    );
DLY_1_24b inst_s0_add_sum_43 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_43),
	.out_o(s0_add_sum_43)
    );
DLY_1_24b inst_s0_add_sum_44 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_44),
	.out_o(s0_add_sum_44)
    );
DLY_1_24b inst_s0_add_sum_45 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_45),
	.out_o(s0_add_sum_45)
    );	
DLY_1_24b inst_s0_add_sum_46 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_46),
	.out_o(s0_add_sum_46)
    );
DLY_1_24b inst_s0_add_sum_47 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_47),
	.out_o(s0_add_sum_47)
    );
DLY_1_24b inst_s0_add_sum_48 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_48),
	.out_o(s0_add_sum_48)
    );
DLY_1_24b inst_s0_add_sum_49 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_49),
	.out_o(s0_add_sum_49)
    );
DLY_1_24b inst_s0_add_sum_50 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_50),
	.out_o(s0_add_sum_50)
    );
DLY_1_24b inst_s0_add_sum_51 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_51),
	.out_o(s0_add_sum_51)
    );
DLY_1_24b inst_s0_add_sum_52 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_52),
	.out_o(s0_add_sum_52)
    );
DLY_1_24b inst_s0_add_sum_53 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_53),
	.out_o(s0_add_sum_53)
    );
DLY_1_24b inst_s0_add_sum_54 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_54),
	.out_o(s0_add_sum_54)
    );
DLY_1_24b inst_s0_add_sum_55 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_55),
	.out_o(s0_add_sum_55)
    );	
DLY_1_24b inst_s0_add_sum_56 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_56),
	.out_o(s0_add_sum_56)
    );
DLY_1_24b inst_s0_add_sum_57 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_57),
	.out_o(s0_add_sum_57)
    );
DLY_1_24b inst_s0_add_sum_58 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_58),
	.out_o(s0_add_sum_58)
    );
DLY_1_24b inst_s0_add_sum_59 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_59),
	.out_o(s0_add_sum_59)
    );
DLY_1_24b inst_s0_add_sum_60 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_60),
	.out_o(s0_add_sum_60)
    );
DLY_1_24b inst_s0_add_sum_61 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_61),
	.out_o(s0_add_sum_61)
    );
DLY_1_24b inst_s0_add_sum_62 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_62),
	.out_o(s0_add_sum_62)
    );
DLY_1_24b inst_s0_add_sum_63 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_63),
	.out_o(s0_add_sum_63)
    );
DLY_1_24b inst_s0_add_sum_64 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_64),
	.out_o(s0_add_sum_64)
    );
DLY_1_24b inst_s0_add_sum_65 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_65),
	.out_o(s0_add_sum_65)
    );	
DLY_1_24b inst_s0_add_sum_66 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_66),
	.out_o(s0_add_sum_66)
    );
DLY_1_24b inst_s0_add_sum_67 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_67),
	.out_o(s0_add_sum_67)
    );
DLY_1_24b inst_s0_add_sum_68 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_68),
	.out_o(s0_add_sum_68)
    );
DLY_1_24b inst_s0_add_sum_69 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_69),
	.out_o(s0_add_sum_69)
    );	
DLY_1_24b inst_s0_add_sum_70 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_70),
	.out_o(s0_add_sum_70)
    );
DLY_1_24b inst_s0_add_sum_71 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_71),
	.out_o(s0_add_sum_71)
    );
DLY_1_24b inst_s0_add_sum_72 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_72),
	.out_o(s0_add_sum_72)
    );
DLY_1_24b inst_s0_add_sum_73 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_73),
	.out_o(s0_add_sum_73)
    );
DLY_1_24b inst_s0_add_sum_74 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_74),
	.out_o(s0_add_sum_74)
    );
DLY_1_24b inst_s0_add_sum_75 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_75),
	.out_o(s0_add_sum_75)
    );	
DLY_1_24b inst_s0_add_sum_76 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_76),
	.out_o(s0_add_sum_76)
    );
DLY_1_24b inst_s0_add_sum_77 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_77),
	.out_o(s0_add_sum_77)
    );
DLY_1_24b inst_s0_add_sum_78 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_78),
	.out_o(s0_add_sum_78)
    );
DLY_1_24b inst_s0_add_sum_79 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_79),
	.out_o(s0_add_sum_79)
    );
DLY_1_24b inst_s0_add_sum_80 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_80),
	.out_o(s0_add_sum_80)
    );
DLY_1_24b inst_s0_add_sum_81 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_81),
	.out_o(s0_add_sum_81)
    );
DLY_1_24b inst_s0_add_sum_82 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_82),
	.out_o(s0_add_sum_82)
    );
DLY_1_24b inst_s0_add_sum_83 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_83),
	.out_o(s0_add_sum_83)
    );
DLY_1_24b inst_s0_add_sum_84 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_84),
	.out_o(s0_add_sum_84)
    );
DLY_1_24b inst_s0_add_sum_85 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_85),
	.out_o(s0_add_sum_85)
    );	
DLY_1_24b inst_s0_add_sum_86 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_86),
	.out_o(s0_add_sum_86)
    );
DLY_1_24b inst_s0_add_sum_87 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_87),
	.out_o(s0_add_sum_87)
    );
DLY_1_24b inst_s0_add_sum_88 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_88),
	.out_o(s0_add_sum_88)
    );
DLY_1_24b inst_s0_add_sum_89 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_89),
	.out_o(s0_add_sum_89)
    );
DLY_1_24b inst_s0_add_sum_90 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_90),
	.out_o(s0_add_sum_90)
    );
DLY_1_24b inst_s0_add_sum_91 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_91),
	.out_o(s0_add_sum_91)
    );
DLY_1_24b inst_s0_add_sum_92 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_92),
	.out_o(s0_add_sum_92)
    );
DLY_1_24b inst_s0_add_sum_93 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_93),
	.out_o(s0_add_sum_93)
    );
DLY_1_24b inst_s0_add_sum_94 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_94),
	.out_o(s0_add_sum_94)
    );
DLY_1_24b inst_s0_add_sum_95 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_95),
	.out_o(s0_add_sum_95)
    );	
DLY_1_24b inst_s0_add_sum_96 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_96),
	.out_o(s0_add_sum_96)
    );
DLY_1_24b inst_s0_add_sum_97 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_97),
	.out_o(s0_add_sum_97)
    );
DLY_1_24b inst_s0_add_sum_98 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_98),
	.out_o(s0_add_sum_98)
    );
DLY_1_24b inst_s0_add_sum_99 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_99),
	.out_o(s0_add_sum_99)
    );
DLY_1_24b inst_s0_add_sum_100 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_100),
	.out_o(s0_add_sum_100)
    );
DLY_1_24b inst_s0_add_sum_101 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_101),
	.out_o(s0_add_sum_101)
    );
DLY_1_24b inst_s0_add_sum_102 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_102),
	.out_o(s0_add_sum_102)
    );
DLY_1_24b inst_s0_add_sum_103 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_103),
	.out_o(s0_add_sum_103)
    );
DLY_1_24b inst_s0_add_sum_104 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_104),
	.out_o(s0_add_sum_104)
    );
DLY_1_24b inst_s0_add_sum_105 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_105),
	.out_o(s0_add_sum_105)
    );	
DLY_1_24b inst_s0_add_sum_106 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_106),
	.out_o(s0_add_sum_106)
    );
DLY_1_24b inst_s0_add_sum_107 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_107),
	.out_o(s0_add_sum_107)
    );
DLY_1_24b inst_s0_add_sum_108 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_108),
	.out_o(s0_add_sum_108)
    );
DLY_1_24b inst_s0_add_sum_109 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_109),
	.out_o(s0_add_sum_109)
    );
DLY_1_24b inst_s0_add_sum_110 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_110),
	.out_o(s0_add_sum_110)
    );
DLY_1_24b inst_s0_add_sum_111 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_111),
	.out_o(s0_add_sum_111)
    );
DLY_1_24b inst_s0_add_sum_112 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_112),
	.out_o(s0_add_sum_112)
    );
DLY_1_24b inst_s0_add_sum_113 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_113),
	.out_o(s0_add_sum_113)
    );
DLY_1_24b inst_s0_add_sum_114 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_114),
	.out_o(s0_add_sum_114)
    );
DLY_1_24b inst_s0_add_sum_115 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_115),
	.out_o(s0_add_sum_115)
    );	
DLY_1_24b inst_s0_add_sum_116 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_116),
	.out_o(s0_add_sum_116)
    );
DLY_1_24b inst_s0_add_sum_117 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_117),
	.out_o(s0_add_sum_117)
    );
DLY_1_24b inst_s0_add_sum_118 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_118),
	.out_o(s0_add_sum_118)
    );
DLY_1_24b inst_s0_add_sum_119 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_119),
	.out_o(s0_add_sum_119)
    );
DLY_1_24b inst_s0_add_sum_120 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_120),
	.out_o(s0_add_sum_120)
    );
DLY_1_24b inst_s0_add_sum_121 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_121),
	.out_o(s0_add_sum_1)
    );
DLY_1_24b inst_s0_add_sum_122 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_122),
	.out_o(s0_add_sum_122)
    );
DLY_1_24b inst_s0_add_sum_123 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_123),
	.out_o(s0_add_sum_123)
    );
DLY_1_24b inst_s0_add_sum_124 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_124),
	.out_o(s0_add_sum_124)
    );
DLY_1_24b inst_s0_add_sum_125 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_125),
	.out_o(s0_add_sum_125)
    );	
DLY_1_24b inst_s0_add_sum_126 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_126),
	.out_o(s0_add_sum_126)
    );
DLY_1_24b inst_s0_add_sum_127 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(s0_add_din_127),
	.out_o(s0_add_sum_127)
    );

add_24b inst_s1_add_sum_0 (
    .A(s0_add_sum_0),      // input wire [23 : 0] A
    .B(s0_add_sum_1),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_0)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_1 (
    .A(s0_add_sum_2),      // input wire [23 : 0] A
    .B(s0_add_sum_3),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_1)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_2 (
    .A(s0_add_sum_4),      // input wire [23 : 0] A
    .B(s0_add_sum_5),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_2)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_3 (
    .A(s0_add_sum_6),      // input wire [23 : 0] A
    .B(s0_add_sum_7),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_3)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_4 (
    .A(s0_add_sum_8),      // input wire [23 : 0] A
    .B(s0_add_sum_9),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_4)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_5 (
    .A(s0_add_sum_10),      // input wire [23 : 0] A
    .B(s0_add_sum_11),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_5)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_6 (
    .A(s0_add_sum_12),      // input wire [23 : 0] A
    .B(s0_add_sum_13),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_6)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_7 (
    .A(s0_add_sum_14),      // input wire [23 : 0] A
    .B(s0_add_sum_15),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_7)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_8 (
    .A(s0_add_sum_16),      // input wire [23 : 0] A
    .B(s0_add_sum_17),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_8)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_9 (
    .A(s0_add_sum_18),      // input wire [23 : 0] A
    .B(s0_add_sum_19),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_9)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_10 (
    .A(s0_add_sum_20),      // input wire [23 : 0] A
    .B(s0_add_sum_21),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_10)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_11 (
    .A(s0_add_sum_22),      // input wire [23 : 0] A
    .B(s0_add_sum_23),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_11)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_12 (
    .A(s0_add_sum_24),      // input wire [23 : 0] A
    .B(s0_add_sum_25),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_12)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_13 (
    .A(s0_add_sum_26),      // input wire [23 : 0] A
    .B(s0_add_sum_27),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_13)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_14 (
    .A(s0_add_sum_28),      // input wire [23 : 0] A
    .B(s0_add_sum_29),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_14)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_15 (
    .A(s0_add_sum_30),      // input wire [23 : 0] A
    .B(s0_add_sum_31),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_15)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_16 (
    .A(s0_add_sum_32),      // input wire [23 : 0] A
    .B(s0_add_sum_33),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_16)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_17 (
    .A(s0_add_sum_34),      // input wire [23 : 0] A
    .B(s0_add_sum_35),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_17)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_18 (
    .A(s0_add_sum_36),      // input wire [23 : 0] A
    .B(s0_add_sum_37),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_18)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_19 (
    .A(s0_add_sum_38),      // input wire [23 : 0] A
    .B(s0_add_sum_39),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_19)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_20 (
    .A(s0_add_sum_40),      // input wire [23 : 0] A
    .B(s0_add_sum_41),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_20)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_21 (
    .A(s0_add_sum_42),      // input wire [23 : 0] A
    .B(s0_add_sum_43),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_21)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_22 (
    .A(s0_add_sum_44),      // input wire [23 : 0] A
    .B(s0_add_sum_45),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_22)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_23 (
    .A(s0_add_sum_46),      // input wire [23 : 0] A
    .B(s0_add_sum_47),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_23)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_24 (
    .A(s0_add_sum_48),      // input wire [23 : 0] A
    .B(s0_add_sum_49),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_24)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_25 (
    .A(s0_add_sum_50),      // input wire [23 : 0] A
    .B(s0_add_sum_51),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_25)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_26 (
    .A(s0_add_sum_52),      // input wire [23 : 0] A
    .B(s0_add_sum_53),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_26)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_27 (
    .A(s0_add_sum_54),      // input wire [23 : 0] A
    .B(s0_add_sum_55),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_27)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_28 (
    .A(s0_add_sum_56),      // input wire [23 : 0] A
    .B(s0_add_sum_57),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_28)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_29 (
    .A(s0_add_sum_58),      // input wire [23 : 0] A
    .B(s0_add_sum_59),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_29)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_30 (
    .A(s0_add_sum_60),      // input wire [23 : 0] A
    .B(s0_add_sum_61),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_30)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_31 (
    .A(s0_add_sum_62),      // input wire [23 : 0] A
    .B(s0_add_sum_63),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_31)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_32 (
    .A(s0_add_sum_64),      // input wire [23 : 0] A
    .B(s0_add_sum_65),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_32)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_33 (
    .A(s0_add_sum_66),      // input wire [23 : 0] A
    .B(s0_add_sum_67),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_33)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_34 (
    .A(s0_add_sum_68),      // input wire [23 : 0] A
    .B(s0_add_sum_69),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_34)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_35 (
    .A(s0_add_sum_70),      // input wire [23 : 0] A
    .B(s0_add_sum_71),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_35)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_36 (
    .A(s0_add_sum_72),      // input wire [23 : 0] A
    .B(s0_add_sum_73),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_36)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_37 (
    .A(s0_add_sum_74),      // input wire [23 : 0] A
    .B(s0_add_sum_75),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_37)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_38 (
    .A(s0_add_sum_76),      // input wire [23 : 0] A
    .B(s0_add_sum_77),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_38)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_39 (
    .A(s0_add_sum_78),      // input wire [23 : 0] A
    .B(s0_add_sum_79),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_39)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_40 (
    .A(s0_add_sum_80),      // input wire [23 : 0] A
    .B(s0_add_sum_81),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_40)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_41 (
    .A(s0_add_sum_82),      // input wire [23 : 0] A
    .B(s0_add_sum_83),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_41)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_42 (
    .A(s0_add_sum_84),      // input wire [23 : 0] A
    .B(s0_add_sum_85),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_42)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_43 (
    .A(s0_add_sum_86),      // input wire [23 : 0] A
    .B(s0_add_sum_87),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_43)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_44 (
    .A(s0_add_sum_88),      // input wire [23 : 0] A
    .B(s0_add_sum_89),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_44)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_45 (
    .A(s0_add_sum_90),      // input wire [23 : 0] A
    .B(s0_add_sum_91),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_45)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_46 (
    .A(s0_add_sum_92),      // input wire [23 : 0] A
    .B(s0_add_sum_93),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_46)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_47 (
    .A(s0_add_sum_94),      // input wire [23 : 0] A
    .B(s0_add_sum_95),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_47)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_48 (
    .A(s0_add_sum_96),      // input wire [23 : 0] A
    .B(s0_add_sum_97),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_48)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_49 (
    .A(s0_add_sum_98),      // input wire [23 : 0] A
    .B(s0_add_sum_99),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_49)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_50 (
    .A(s0_add_sum_100),      // input wire [23 : 0] A
    .B(s0_add_sum_101),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_50)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_51 (
    .A(s0_add_sum_102),      // input wire [23 : 0] A
    .B(s0_add_sum_103),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_51)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_52 (
    .A(s0_add_sum_104),      // input wire [23 : 0] A
    .B(s0_add_sum_105),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_52)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_53 (
    .A(s0_add_sum_106),      // input wire [23 : 0] A
    .B(s0_add_sum_107),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_53)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_54 (
    .A(s0_add_sum_108),      // input wire [23 : 0] A
    .B(s0_add_sum_109),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_54)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_55 (
    .A(s0_add_sum_110),      // input wire [23 : 0] A
    .B(s0_add_sum_111),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_55)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_56 (
    .A(s0_add_sum_112),      // input wire [23 : 0] A
    .B(s0_add_sum_113),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_56)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_57 (
    .A(s0_add_sum_114),      // input wire [23 : 0] A
    .B(s0_add_sum_115),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_57)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_58 (
    .A(s0_add_sum_116),      // input wire [23 : 0] A
    .B(s0_add_sum_117),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_58)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_59 (
    .A(s0_add_sum_118),      // input wire [23 : 0] A
    .B(s0_add_sum_119),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_59)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_60 (
    .A(s0_add_sum_120),      // input wire [23 : 0] A
    .B(s0_add_sum_121),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_60)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_61 (
    .A(s0_add_sum_122),      // input wire [23 : 0] A
    .B(s0_add_sum_123),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_61)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_62 (
    .A(s0_add_sum_124),      // input wire [23 : 0] A
    .B(s0_add_sum_125),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_62)      // output wire [24 : 0] S
    );
add_24b inst_s1_add_sum_63 (
    .A(s0_add_sum_126),      // input wire [23 : 0] A
    .B(s0_add_sum_127),      // input wire [23 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s1_add_sum_63)      // output wire [24 : 0] S
    );
	
add_25b inst_s2_add_sum_0 (
    .A(s1_add_sum_0),      // input wire [24 : 0] A
    .B(s1_add_sum_1),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_0)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_1 (
    .A(s1_add_sum_2),      // input wire [24 : 0] A
    .B(s1_add_sum_3),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_1)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_2 (
    .A(s1_add_sum_4),      // input wire [24 : 0] A
    .B(s1_add_sum_5),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_2)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_3 (
    .A(s1_add_sum_6),      // input wire [24 : 0] A
    .B(s1_add_sum_7),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_3)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_4 (
    .A(s1_add_sum_8),      // input wire [24 : 0] A
    .B(s1_add_sum_9),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_4)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_5 (
    .A(s1_add_sum_10),      // input wire [24 : 0] A
    .B(s1_add_sum_11),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_5)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_6 (
    .A(s1_add_sum_12),      // input wire [24 : 0] A
    .B(s1_add_sum_13),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_6)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_7 (
    .A(s1_add_sum_14),      // input wire [24 : 0] A
    .B(s1_add_sum_15),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_7)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_8 (
    .A(s1_add_sum_16),      // input wire [24 : 0] A
    .B(s1_add_sum_17),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_8)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_9 (
    .A(s1_add_sum_18),      // input wire [24 : 0] A
    .B(s1_add_sum_19),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_9)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_10 (
    .A(s1_add_sum_20),      // input wire [24 : 0] A
    .B(s1_add_sum_21),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_10)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_11 (
    .A(s1_add_sum_22),      // input wire [24 : 0] A
    .B(s1_add_sum_23),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_11)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_12 (
    .A(s1_add_sum_24),      // input wire [24 : 0] A
    .B(s1_add_sum_25),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_12)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_13 (
    .A(s1_add_sum_26),      // input wire [24 : 0] A
    .B(s1_add_sum_27),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_13)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_14 (
    .A(s1_add_sum_28),      // input wire [24 : 0] A
    .B(s1_add_sum_29),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_14)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_15 (
    .A(s1_add_sum_30),      // input wire [24 : 0] A
    .B(s1_add_sum_31),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_15)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_16 (
    .A(s1_add_sum_32),      // input wire [24 : 0] A
    .B(s1_add_sum_33),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_16)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_17 (
    .A(s1_add_sum_34),      // input wire [24 : 0] A
    .B(s1_add_sum_35),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_17)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_18 (
    .A(s1_add_sum_36),      // input wire [24 : 0] A
    .B(s1_add_sum_37),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_18)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_19 (
    .A(s1_add_sum_38),      // input wire [24 : 0] A
    .B(s1_add_sum_39),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_19)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_20 (
    .A(s1_add_sum_40),      // input wire [24 : 0] A
    .B(s1_add_sum_41),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_20)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_21 (
    .A(s1_add_sum_42),      // input wire [24 : 0] A
    .B(s1_add_sum_43),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_21)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_22 (
    .A(s1_add_sum_44),      // input wire [24 : 0] A
    .B(s1_add_sum_45),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_22)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_23 (
    .A(s1_add_sum_46),      // input wire [24 : 0] A
    .B(s1_add_sum_47),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_23)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_24 (
    .A(s1_add_sum_48),      // input wire [24 : 0] A
    .B(s1_add_sum_49),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_24)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_25 (
    .A(s1_add_sum_50),      // input wire [24 : 0] A
    .B(s1_add_sum_51),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_25)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_26 (
    .A(s1_add_sum_52),      // input wire [24 : 0] A
    .B(s1_add_sum_53),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_26)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_27 (
    .A(s1_add_sum_54),      // input wire [24 : 0] A
    .B(s1_add_sum_55),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_27)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_28 (
    .A(s1_add_sum_56),      // input wire [24 : 0] A
    .B(s1_add_sum_57),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_28)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_29 (
    .A(s1_add_sum_58),      // input wire [24 : 0] A
    .B(s1_add_sum_59),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_29)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_30 (
    .A(s1_add_sum_60),      // input wire [24 : 0] A
    .B(s1_add_sum_61),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_30)      // output wire [25 : 0] S
    );
add_25b inst_s2_add_sum_31 (
    .A(s1_add_sum_62),      // input wire [24 : 0] A
    .B(s1_add_sum_63),      // input wire [24 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s2_add_sum_31)      // output wire [25 : 0] S
    );
	
add_26b inst_s3_add_sum_0 (
    .A(s2_add_sum_0),      // input wire [25 : 0] A
    .B(s2_add_sum_1),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_0)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_1 (
    .A(s2_add_sum_2),      // input wire [25 : 0] A
    .B(s2_add_sum_3),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_1)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_2 (
    .A(s2_add_sum_4),      // input wire [25 : 0] A
    .B(s2_add_sum_5),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_2)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_3 (
    .A(s2_add_sum_6),      // input wire [25 : 0] A
    .B(s2_add_sum_7),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_3)      // output wire [26 : 0] S
    );	
add_26b inst_s3_add_sum_4 (
    .A(s2_add_sum_8),      // input wire [25 : 0] A
    .B(s2_add_sum_9),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_4)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_5 (
    .A(s2_add_sum_10),      // input wire [25 : 0] A
    .B(s2_add_sum_11),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_5)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_6 (
    .A(s2_add_sum_12),      // input wire [25 : 0] A
    .B(s2_add_sum_13),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_6)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_7 (
    .A(s2_add_sum_14),      // input wire [25 : 0] A
    .B(s2_add_sum_15),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_7)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_8 (
    .A(s2_add_sum_16),      // input wire [25 : 0] A
    .B(s2_add_sum_17),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_8)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_9 (
    .A(s2_add_sum_18),      // input wire [25 : 0] A
    .B(s2_add_sum_19),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_9)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_10 (
    .A(s2_add_sum_20),      // input wire [25 : 0] A
    .B(s2_add_sum_21),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_10)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_11 (
    .A(s2_add_sum_22),      // input wire [25 : 0] A
    .B(s2_add_sum_23),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_11)      // output wire [26 : 0] S
    );	
add_26b inst_s3_add_sum_12 (
    .A(s2_add_sum_24),      // input wire [25 : 0] A
    .B(s2_add_sum_25),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_12)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_13 (
    .A(s2_add_sum_26),      // input wire [25 : 0] A
    .B(s2_add_sum_27),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_13)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_14 (
    .A(s2_add_sum_28),      // input wire [25 : 0] A
    .B(s2_add_sum_29),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_14)      // output wire [26 : 0] S
    );
add_26b inst_s3_add_sum_15 (
    .A(s2_add_sum_30),      // input wire [25 : 0] A
    .B(s2_add_sum_31),      // input wire [25 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s3_add_sum_15)      // output wire [26 : 0] S
    );
	
add_27b inst_s4_add_sum_0 (
    .A(s3_add_sum_0),      // input wire [26 : 0] A
    .B(s3_add_sum_1),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_0)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_1 (
    .A(s3_add_sum_2),      // input wire [26 : 0] A
    .B(s3_add_sum_3),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_1)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_2 (
    .A(s3_add_sum_4),      // input wire [26 : 0] A
    .B(s3_add_sum_5),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_2)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_3 (
    .A(s3_add_sum_6),      // input wire [26 : 0] A
    .B(s3_add_sum_7),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_3)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_4 (
    .A(s3_add_sum_8),      // input wire [26 : 0] A
    .B(s3_add_sum_9),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_4)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_5 (
    .A(s3_add_sum_10),      // input wire [26 : 0] A
    .B(s3_add_sum_11),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_5)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_6 (
    .A(s3_add_sum_12),      // input wire [26 : 0] A
    .B(s3_add_sum_13),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_6)      // output wire [27 : 0] S
    );
add_27b inst_s4_add_sum_7 (
    .A(s3_add_sum_14),      // input wire [26 : 0] A
    .B(s3_add_sum_15),      // input wire [26 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s4_add_sum_7)      // output wire [27 : 0] S
    );	

add_28b inst_s5_add_sum_0 (
    .A(s4_add_sum_0),      // input wire [27 : 0] A
    .B(s4_add_sum_1),      // input wire [27 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s5_add_sum_0)      // output wire [28 : 0] S
    );
add_28b inst_s5_add_sum_1 (
    .A(s4_add_sum_2),      // input wire [27 : 0] A
    .B(s4_add_sum_3),      // input wire [27 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s5_add_sum_1)      // output wire [28 : 0] S
    );
add_28b inst_s5_add_sum_2 (
    .A(s4_add_sum_4),      // input wire [27 : 0] A
    .B(s4_add_sum_5),      // input wire [27 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s5_add_sum_2)      // output wire [28 : 0] S
    );
add_28b inst_s5_add_sum_3 (
    .A(s4_add_sum_6),      // input wire [27 : 0] A
    .B(s4_add_sum_7),      // input wire [27 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s5_add_sum_3)      // output wire [28 : 0] S
    );	

add_29b inst_s6_add_sum_0 (
    .A(s5_add_sum_0),      // input wire [28 : 0] A
    .B(s5_add_sum_1),      // input wire [28 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s6_add_sum_0)      // output wire [29 : 0] S
    );
add_29b inst_s6_add_sum_1 (
    .A(s5_add_sum_2),      // input wire [28 : 0] A
    .B(s5_add_sum_3),      // input wire [28 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(s6_add_sum_1)      // output wire [29 : 0] S
    );

add_30b inst_s7_add_sum (
    .A(s6_add_sum_0),      // input wire [29 : 0] A
    .B(s6_add_sum_1),      // input wire [29 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(ce_i),    // input wire CE
    .S(dot_prod_o)      // output wire [30 : 0] S
    );
	
endmodule
