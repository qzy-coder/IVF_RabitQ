`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/06 09:52:57
// Design Name: 
// Module Name: cluster_filter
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
module cluster_filter(
    clk_i,
	rst_i,

    Centroid_NUM_i,
	Nprobe_NUM_i,
	
    Euc_dist_init_i,
    filter_en_i,

    Euc_dist_i,
    Euc_dist_vld_i,
    cluster_id_i,
	
    cluster_id_vld_o,
    cluster_id_o,
	filter_end_o
    );

    input  clk_i;
	input  rst_i;

    input  [15:0] Centroid_NUM_i;
	input  [4:0]  Nprobe_NUM_i;
	
    input  Euc_dist_init_i;
    input  filter_en_i;

    input  [31:0] Euc_dist_i;
    input  Euc_dist_vld_i;
    input  [15:0] cluster_id_i;
	
    output cluster_id_vld_o;
    output [15:0] cluster_id_o;
    output filter_end_o;

    wire   [31:0] Cmp_0_b;
    wire   [31:0] Cmp_1_b;
    wire   [31:0] Cmp_2_b;
    wire   [31:0] Cmp_3_b;
    wire   [31:0] Cmp_4_b;
    wire   [31:0] Cmp_5_b;
    wire   [31:0] Cmp_6_b;
    wire   [31:0] Cmp_7_b;
    wire   [31:0] Cmp_8_b;
    wire   [31:0] Cmp_9_b;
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
	
    wire   Reg_group_0_ce;
    wire   Reg_group_1_ce;
    wire   Reg_group_2_ce;
    wire   Reg_group_3_ce;
	
    wire   [47:0] Reg_group_0_din_0;
    wire   [47:0] Reg_group_0_din_1;
    wire   [47:0] Reg_group_0_din_2;
    wire   [47:0] Reg_group_0_din_3;
    wire   [47:0] Reg_group_0_din_4;
    wire   [47:0] Reg_group_0_din_5;    
	wire   [47:0] Reg_group_0_din_6;
    wire   [47:0] Reg_group_0_din_7;	
    wire   [47:0] Reg_group_0_din_8;
    wire   [47:0] Reg_group_0_din_9;
    wire   [47:0] Reg_group_0_din_10;
    wire   [47:0] Reg_group_0_din_11;
    wire   [47:0] Reg_group_0_din_12;
    wire   [47:0] Reg_group_0_din_13;
    wire   [47:0] Reg_group_0_din_14;
    wire   [47:0] Reg_group_0_din_15;    
	wire   [47:0] Reg_group_0_din_16;
    wire   [47:0] Reg_group_0_din_17;	
    wire   [47:0] Reg_group_0_din_18;
    wire   [47:0] Reg_group_0_din_19;
	wire   [47:0] Reg_group_0_din_20;
    wire   [47:0] Reg_group_0_din_21;
    wire   [47:0] Reg_group_0_din_22;
    wire   [47:0] Reg_group_0_din_23;
    wire   [47:0] Reg_group_0_din_24;
    wire   [47:0] Reg_group_0_din_25;    
	wire   [47:0] Reg_group_0_din_26;
    wire   [47:0] Reg_group_0_din_27;	
    wire   [47:0] Reg_group_0_din_28;
    wire   [47:0] Reg_group_0_din_29;
    wire   [47:0] Reg_group_0_din_30;
    wire   [47:0] Reg_group_0_din_31;

    wire   [47:0] Reg_group_0_dout_0;
    wire   [47:0] Reg_group_0_dout_1;
    wire   [47:0] Reg_group_0_dout_2;
    wire   [47:0] Reg_group_0_dout_3;
    wire   [47:0] Reg_group_0_dout_4;
    wire   [47:0] Reg_group_0_dout_5;    
	wire   [47:0] Reg_group_0_dout_6;
    wire   [47:0] Reg_group_0_dout_7;	
    wire   [47:0] Reg_group_0_dout_8;
    wire   [47:0] Reg_group_0_dout_9;
    wire   [47:0] Reg_group_0_dout_10;
    wire   [47:0] Reg_group_0_dout_11;
    wire   [47:0] Reg_group_0_dout_12;
    wire   [47:0] Reg_group_0_dout_13;
    wire   [47:0] Reg_group_0_dout_14;
    wire   [47:0] Reg_group_0_dout_15;    
	wire   [47:0] Reg_group_0_dout_16;
    wire   [47:0] Reg_group_0_dout_17;	
    wire   [47:0] Reg_group_0_dout_18;
    wire   [47:0] Reg_group_0_dout_19;
	wire   [47:0] Reg_group_0_dout_20;
    wire   [47:0] Reg_group_0_dout_21;
    wire   [47:0] Reg_group_0_dout_22;
    wire   [47:0] Reg_group_0_dout_23;
    wire   [47:0] Reg_group_0_dout_24;
    wire   [47:0] Reg_group_0_dout_25;    
	wire   [47:0] Reg_group_0_dout_26;
    wire   [47:0] Reg_group_0_dout_27;	
    wire   [47:0] Reg_group_0_dout_28;
    wire   [47:0] Reg_group_0_dout_29;
    wire   [47:0] Reg_group_0_dout_30;
    wire   [47:0] Reg_group_0_dout_31;

    wire   [47:0] Reg_group_1_din_0;
    wire   [47:0] Reg_group_1_din_1;
    wire   [47:0] Reg_group_1_din_2;
    wire   [47:0] Reg_group_1_din_3;
    wire   [47:0] Reg_group_1_din_4;
    wire   [47:0] Reg_group_1_din_5;    
	wire   [47:0] Reg_group_1_din_6;
    wire   [47:0] Reg_group_1_din_7;	
    wire   [47:0] Reg_group_1_din_8;
    wire   [47:0] Reg_group_1_din_9;
    wire   [47:0] Reg_group_1_din_10;
    wire   [47:0] Reg_group_1_din_11;
    wire   [47:0] Reg_group_1_din_12;
    wire   [47:0] Reg_group_1_din_13;
    wire   [47:0] Reg_group_1_din_14;
    wire   [47:0] Reg_group_1_din_15;    
	wire   [47:0] Reg_group_1_din_16;
    wire   [47:0] Reg_group_1_din_17;	
    wire   [47:0] Reg_group_1_din_18;
    wire   [47:0] Reg_group_1_din_19;
	wire   [47:0] Reg_group_1_din_20;
    wire   [47:0] Reg_group_1_din_21;
    wire   [47:0] Reg_group_1_din_22;
    wire   [47:0] Reg_group_1_din_23;
    wire   [47:0] Reg_group_1_din_24;
    wire   [47:0] Reg_group_1_din_25;    
	wire   [47:0] Reg_group_1_din_26;
    wire   [47:0] Reg_group_1_din_27;	
    wire   [47:0] Reg_group_1_din_28;
    wire   [47:0] Reg_group_1_din_29;
    wire   [47:0] Reg_group_1_din_30;
    wire   [47:0] Reg_group_1_din_31;

    wire   [47:0] Reg_group_1_dout_0;
    wire   [47:0] Reg_group_1_dout_1;
    wire   [47:0] Reg_group_1_dout_2;
    wire   [47:0] Reg_group_1_dout_3;
    wire   [47:0] Reg_group_1_dout_4;
    wire   [47:0] Reg_group_1_dout_5;    
	wire   [47:0] Reg_group_1_dout_6;
    wire   [47:0] Reg_group_1_dout_7;	
    wire   [47:0] Reg_group_1_dout_8;
    wire   [47:0] Reg_group_1_dout_9;
    wire   [47:0] Reg_group_1_dout_10;
    wire   [47:0] Reg_group_1_dout_11;
    wire   [47:0] Reg_group_1_dout_12;
    wire   [47:0] Reg_group_1_dout_13;
    wire   [47:0] Reg_group_1_dout_14;
    wire   [47:0] Reg_group_1_dout_15;    
	wire   [47:0] Reg_group_1_dout_16;
    wire   [47:0] Reg_group_1_dout_17;	
    wire   [47:0] Reg_group_1_dout_18;
    wire   [47:0] Reg_group_1_dout_19;
	wire   [47:0] Reg_group_1_dout_20;
    wire   [47:0] Reg_group_1_dout_21;
    wire   [47:0] Reg_group_1_dout_22;
    wire   [47:0] Reg_group_1_dout_23;
    wire   [47:0] Reg_group_1_dout_24;
    wire   [47:0] Reg_group_1_dout_25;    
	wire   [47:0] Reg_group_1_dout_26;
    wire   [47:0] Reg_group_1_dout_27;	
    wire   [47:0] Reg_group_1_dout_28;
    wire   [47:0] Reg_group_1_dout_29;
    wire   [47:0] Reg_group_1_dout_30;
    wire   [47:0] Reg_group_1_dout_31;

    wire   [47:0] Reg_group_2_din_0;
    wire   [47:0] Reg_group_2_din_1;
    wire   [47:0] Reg_group_2_din_2;
    wire   [47:0] Reg_group_2_din_3;
    wire   [47:0] Reg_group_2_din_4;
    wire   [47:0] Reg_group_2_din_5;    
	wire   [47:0] Reg_group_2_din_6;
    wire   [47:0] Reg_group_2_din_7;	
    wire   [47:0] Reg_group_2_din_8;
    wire   [47:0] Reg_group_2_din_9;
    wire   [47:0] Reg_group_2_din_10;
    wire   [47:0] Reg_group_2_din_11;
    wire   [47:0] Reg_group_2_din_12;
    wire   [47:0] Reg_group_2_din_13;
    wire   [47:0] Reg_group_2_din_14;
    wire   [47:0] Reg_group_2_din_15;    
	wire   [47:0] Reg_group_2_din_16;
    wire   [47:0] Reg_group_2_din_17;	
    wire   [47:0] Reg_group_2_din_18;
    wire   [47:0] Reg_group_2_din_19;
	wire   [47:0] Reg_group_2_din_20;
    wire   [47:0] Reg_group_2_din_21;
    wire   [47:0] Reg_group_2_din_22;
    wire   [47:0] Reg_group_2_din_23;
    wire   [47:0] Reg_group_2_din_24;
    wire   [47:0] Reg_group_2_din_25;    
	wire   [47:0] Reg_group_2_din_26;
    wire   [47:0] Reg_group_2_din_27;	
    wire   [47:0] Reg_group_2_din_28;
    wire   [47:0] Reg_group_2_din_29;
    wire   [47:0] Reg_group_2_din_30;
    wire   [47:0] Reg_group_2_din_31;

    wire   [47:0] Reg_group_2_dout_0;
    wire   [47:0] Reg_group_2_dout_1;
    wire   [47:0] Reg_group_2_dout_2;
    wire   [47:0] Reg_group_2_dout_3;
    wire   [47:0] Reg_group_2_dout_4;
    wire   [47:0] Reg_group_2_dout_5;    
	wire   [47:0] Reg_group_2_dout_6;
    wire   [47:0] Reg_group_2_dout_7;	
    wire   [47:0] Reg_group_2_dout_8;
    wire   [47:0] Reg_group_2_dout_9;
    wire   [47:0] Reg_group_2_dout_10;
    wire   [47:0] Reg_group_2_dout_11;
    wire   [47:0] Reg_group_2_dout_12;
    wire   [47:0] Reg_group_2_dout_13;
    wire   [47:0] Reg_group_2_dout_14;
    wire   [47:0] Reg_group_2_dout_15;    
	wire   [47:0] Reg_group_2_dout_16;
    wire   [47:0] Reg_group_2_dout_17;	
    wire   [47:0] Reg_group_2_dout_18;
    wire   [47:0] Reg_group_2_dout_19;
	wire   [47:0] Reg_group_2_dout_20;
    wire   [47:0] Reg_group_2_dout_21;
    wire   [47:0] Reg_group_2_dout_22;
    wire   [47:0] Reg_group_2_dout_23;
    wire   [47:0] Reg_group_2_dout_24;
    wire   [47:0] Reg_group_2_dout_25;    
	wire   [47:0] Reg_group_2_dout_26;
    wire   [47:0] Reg_group_2_dout_27;	
    wire   [47:0] Reg_group_2_dout_28;
    wire   [47:0] Reg_group_2_dout_29;
    wire   [47:0] Reg_group_2_dout_30;
    wire   [47:0] Reg_group_2_dout_31;
	
    wire   [47:0] Reg_group_3_din_0;
    wire   [47:0] Reg_group_3_din_1;
    wire   [47:0] Reg_group_3_din_2;
    wire   [47:0] Reg_group_3_din_3;
    wire   [47:0] Reg_group_3_din_4;
    wire   [47:0] Reg_group_3_din_5;    
	wire   [47:0] Reg_group_3_din_6;
    wire   [47:0] Reg_group_3_din_7;	
    wire   [47:0] Reg_group_3_din_8;
    wire   [47:0] Reg_group_3_din_9;
    wire   [47:0] Reg_group_3_din_10;
    wire   [47:0] Reg_group_3_din_11;
    wire   [47:0] Reg_group_3_din_12;
    wire   [47:0] Reg_group_3_din_13;
    wire   [47:0] Reg_group_3_din_14;
    wire   [47:0] Reg_group_3_din_15;    
	wire   [47:0] Reg_group_3_din_16;
    wire   [47:0] Reg_group_3_din_17;	
    wire   [47:0] Reg_group_3_din_18;
    wire   [47:0] Reg_group_3_din_19;
	wire   [47:0] Reg_group_3_din_20;
    wire   [47:0] Reg_group_3_din_21;
    wire   [47:0] Reg_group_3_din_22;
    wire   [47:0] Reg_group_3_din_23;
    wire   [47:0] Reg_group_3_din_24;
    wire   [47:0] Reg_group_3_din_25;    
	wire   [47:0] Reg_group_3_din_26;
    wire   [47:0] Reg_group_3_din_27;	
    wire   [47:0] Reg_group_3_din_28;
    wire   [47:0] Reg_group_3_din_29;
    wire   [47:0] Reg_group_3_din_30;
    wire   [47:0] Reg_group_3_din_31;

    wire   [47:0] Reg_group_3_dout_0;
    wire   [47:0] Reg_group_3_dout_1;
    wire   [47:0] Reg_group_3_dout_2;
    wire   [47:0] Reg_group_3_dout_3;
    wire   [47:0] Reg_group_3_dout_4;
    wire   [47:0] Reg_group_3_dout_5;    
	wire   [47:0] Reg_group_3_dout_6;
    wire   [47:0] Reg_group_3_dout_7;	
    wire   [47:0] Reg_group_3_dout_8;
    wire   [47:0] Reg_group_3_dout_9;
    wire   [47:0] Reg_group_3_dout_10;
    wire   [47:0] Reg_group_3_dout_11;
    wire   [47:0] Reg_group_3_dout_12;
    wire   [47:0] Reg_group_3_dout_13;
    wire   [47:0] Reg_group_3_dout_14;
    wire   [47:0] Reg_group_3_dout_15;    
	wire   [47:0] Reg_group_3_dout_16;
    wire   [47:0] Reg_group_3_dout_17;	
    wire   [47:0] Reg_group_3_dout_18;
    wire   [47:0] Reg_group_3_dout_19;
	wire   [47:0] Reg_group_3_dout_20;
    wire   [47:0] Reg_group_3_dout_21;
    wire   [47:0] Reg_group_3_dout_22;
    wire   [47:0] Reg_group_3_dout_23;
    wire   [47:0] Reg_group_3_dout_24;
    wire   [47:0] Reg_group_3_dout_25;    
	wire   [47:0] Reg_group_3_dout_26;
    wire   [47:0] Reg_group_3_dout_27;	
    wire   [47:0] Reg_group_3_dout_28;
    wire   [47:0] Reg_group_3_dout_29;
    wire   [47:0] Reg_group_3_dout_30;
    wire   [47:0] Reg_group_3_dout_31;	

    wire   cnt_11b_ce;
	wire   cnt_11b_clr;
	
    wire   [10:0] cnt_11b_q;
	wire   cnt_11b_q_is_thr;

    wire   [1:0]  Cmp_b_sel;

    wire   cnt_2b_ce;
	wire   cnt_2b_clr;
	
    wire   [1:0]  cnt_2b_q;
    wire   [1:0]  cnt_2b_q_dly_3;

    wire   [31:0] Euc_dist_dly_3;	
	wire   Euc_dist_vld_dly_3;

    wire   [15:0] cluster_id_dly_3;

	wire   [4:0]  cnt_5b_q0;
	wire   [4:0]  cnt_5b_q1;
	wire   [4:0]  cnt_5b_q2;
	wire   [4:0]  cnt_5b_q3;

	wire   cnt_5b_clr;

    wire   cnt_5b_ce0;
    wire   cnt_5b_ce1;
    wire   cnt_5b_ce2;	
    wire   cnt_5b_ce3;
	
    wire   [4:0]  Reg_group_0_dout_sel;
    wire   [4:0]  Reg_group_1_dout_sel;
    wire   [4:0]  Reg_group_2_dout_sel;
    wire   [4:0]  Reg_group_3_dout_sel;

    wire   [47:0] Reg_group_0_dout;
    wire   [47:0] Reg_group_1_dout;
    wire   [47:0] Reg_group_2_dout;
    wire   [47:0] Reg_group_3_dout;

	wire   [7:0]  Cmp_32_res;
	wire   [7:0]  Cmp_33_res;
	wire   [7:0]  Cmp_34_res;
	wire   [7:0]  Cmp_35_res;	
	wire   [7:0]  Cmp_36_res;
	wire   [7:0]  Cmp_37_res;

    wire   [15:0] Reg_group_0_dout_dly_4;
    wire   [15:0] Reg_group_1_dout_dly_4;
    wire   [15:0] Reg_group_2_dout_dly_4;
    wire   [15:0] Reg_group_3_dout_dly_4;
	
    wire   [1:0]  Reg_group_dout_sel;
    wire   [1:0]  Reg_group_dout_sel_dly_1;
    wire   [1:0]  Reg_group_dout_sel_dly_2;
	
cnt_11b inst_cnt_11b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_11b_ce),      // input wire CE
    .SCLR(cnt_11b_clr),  // input wire SCLR
    .Q(cnt_11b_q)        // output wire [10 : 0] Q
    );

	assign cnt_11b_q_is_thr = ({5'b0_0000,cnt_11b_q} == Centroid_NUM_i);

cnt_2b inst_cnt_2b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_2b_ce),      // input wire CE
    .SCLR(cnt_2b_clr),  // input wire SCLR
    .Q(cnt_2b_q)        // output wire [1 : 0] Q
    );

    assign cnt_11b_ce = Euc_dist_vld_i;
    assign cnt_2b_ce = Euc_dist_vld_i;
    assign Cmp_b_sel = cnt_2b_q;

DLY_3_2b inst_cnt_2b_q_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(cnt_2b_q),
	.out_o(cnt_2b_q_dly_3)
    );

Mux_4I1O_32b_no_dly inst_Cmp_0_b (
	.in_0_i(Reg_group_0_dout_0[31:0]),
	.in_1_i(Reg_group_1_dout_0[31:0]),
	.in_2_i(Reg_group_2_dout_0[31:0]),
	.in_3_i(Reg_group_3_dout_0[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_0_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_1_b (
	.in_0_i(Reg_group_0_dout_1[31:0]),
	.in_1_i(Reg_group_1_dout_1[31:0]),
	.in_2_i(Reg_group_2_dout_1[31:0]),
	.in_3_i(Reg_group_3_dout_1[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_1_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_2_b (
	.in_0_i(Reg_group_0_dout_2[31:0]),
	.in_1_i(Reg_group_1_dout_2[31:0]),
	.in_2_i(Reg_group_2_dout_2[31:0]),
	.in_3_i(Reg_group_3_dout_2[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_2_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_3_b (
	.in_0_i(Reg_group_0_dout_3[31:0]),
	.in_1_i(Reg_group_1_dout_3[31:0]),
	.in_2_i(Reg_group_2_dout_3[31:0]),
	.in_3_i(Reg_group_3_dout_3[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_3_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_4_b (
	.in_0_i(Reg_group_0_dout_4[31:0]),
	.in_1_i(Reg_group_1_dout_4[31:0]),
	.in_2_i(Reg_group_2_dout_4[31:0]),
	.in_3_i(Reg_group_3_dout_4[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_4_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_5_b (
	.in_0_i(Reg_group_0_dout_5[31:0]),
	.in_1_i(Reg_group_1_dout_5[31:0]),
	.in_2_i(Reg_group_2_dout_5[31:0]),
	.in_3_i(Reg_group_3_dout_5[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_5_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_6_b (
	.in_0_i(Reg_group_0_dout_6[31:0]),
	.in_1_i(Reg_group_1_dout_6[31:0]),
	.in_2_i(Reg_group_2_dout_6[31:0]),
	.in_3_i(Reg_group_3_dout_6[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_6_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_7_b (
	.in_0_i(Reg_group_0_dout_7[31:0]),
	.in_1_i(Reg_group_1_dout_7[31:0]),
	.in_2_i(Reg_group_2_dout_7[31:0]),
	.in_3_i(Reg_group_3_dout_7[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_7_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_8_b (
	.in_0_i(Reg_group_0_dout_8[31:0]),
	.in_1_i(Reg_group_1_dout_8[31:0]),
	.in_2_i(Reg_group_2_dout_8[31:0]),
	.in_3_i(Reg_group_3_dout_8[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_8_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_9_b (
	.in_0_i(Reg_group_0_dout_9[31:0]),
	.in_1_i(Reg_group_1_dout_9[31:0]),
	.in_2_i(Reg_group_2_dout_9[31:0]),
	.in_3_i(Reg_group_3_dout_9[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_9_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_10_b (
	.in_0_i(Reg_group_0_dout_10[31:0]),
	.in_1_i(Reg_group_1_dout_10[31:0]),
	.in_2_i(Reg_group_2_dout_10[31:0]),
	.in_3_i(Reg_group_3_dout_10[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_10_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_11_b (
	.in_0_i(Reg_group_0_dout_11[31:0]),
	.in_1_i(Reg_group_1_dout_11[31:0]),
	.in_2_i(Reg_group_2_dout_11[31:0]),
	.in_3_i(Reg_group_3_dout_11[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_11_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_12_b (
	.in_0_i(Reg_group_0_dout_12[31:0]),
	.in_1_i(Reg_group_1_dout_12[31:0]),
	.in_2_i(Reg_group_2_dout_12[31:0]),
	.in_3_i(Reg_group_3_dout_12[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_12_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_13_b (
	.in_0_i(Reg_group_0_dout_13[31:0]),
	.in_1_i(Reg_group_1_dout_13[31:0]),
	.in_2_i(Reg_group_2_dout_13[31:0]),
	.in_3_i(Reg_group_3_dout_13[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_13_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_14_b (
	.in_0_i(Reg_group_0_dout_14[31:0]),
	.in_1_i(Reg_group_1_dout_14[31:0]),
	.in_2_i(Reg_group_2_dout_14[31:0]),
	.in_3_i(Reg_group_3_dout_14[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_14_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_15_b (
	.in_0_i(Reg_group_0_dout_15[31:0]),
	.in_1_i(Reg_group_1_dout_15[31:0]),
	.in_2_i(Reg_group_2_dout_15[31:0]),
	.in_3_i(Reg_group_3_dout_15[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_15_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_16_b (
	.in_0_i(Reg_group_0_dout_16[31:0]),
	.in_1_i(Reg_group_1_dout_16[31:0]),
	.in_2_i(Reg_group_2_dout_16[31:0]),
	.in_3_i(Reg_group_3_dout_16[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_16_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_17_b (
	.in_0_i(Reg_group_0_dout_17[31:0]),
	.in_1_i(Reg_group_1_dout_17[31:0]),
	.in_2_i(Reg_group_2_dout_17[31:0]),
	.in_3_i(Reg_group_3_dout_17[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_17_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_18_b (
	.in_0_i(Reg_group_0_dout_18[31:0]),
	.in_1_i(Reg_group_1_dout_18[31:0]),
	.in_2_i(Reg_group_2_dout_18[31:0]),
	.in_3_i(Reg_group_3_dout_18[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_18_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_19_b (
	.in_0_i(Reg_group_0_dout_19[31:0]),
	.in_1_i(Reg_group_1_dout_19[31:0]),
	.in_2_i(Reg_group_2_dout_19[31:0]),
	.in_3_i(Reg_group_3_dout_19[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_19_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_20_b (
	.in_0_i(Reg_group_0_dout_20[31:0]),
	.in_1_i(Reg_group_1_dout_20[31:0]),
	.in_2_i(Reg_group_2_dout_20[31:0]),
	.in_3_i(Reg_group_3_dout_20[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_20_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_21_b (
	.in_0_i(Reg_group_0_dout_21[31:0]),
	.in_1_i(Reg_group_1_dout_21[31:0]),
	.in_2_i(Reg_group_2_dout_21[31:0]),
	.in_3_i(Reg_group_3_dout_21[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_21_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_22_b (
	.in_0_i(Reg_group_0_dout_22[31:0]),
	.in_1_i(Reg_group_1_dout_22[31:0]),
	.in_2_i(Reg_group_2_dout_22[31:0]),
	.in_3_i(Reg_group_3_dout_22[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_22_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_23_b (
	.in_0_i(Reg_group_0_dout_23[31:0]),
	.in_1_i(Reg_group_1_dout_23[31:0]),
	.in_2_i(Reg_group_2_dout_23[31:0]),
	.in_3_i(Reg_group_3_dout_23[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_23_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_24_b (
	.in_0_i(Reg_group_0_dout_24[31:0]),
	.in_1_i(Reg_group_1_dout_24[31:0]),
	.in_2_i(Reg_group_2_dout_24[31:0]),
	.in_3_i(Reg_group_3_dout_24[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_24_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_25_b (
	.in_0_i(Reg_group_0_dout_25[31:0]),
	.in_1_i(Reg_group_1_dout_25[31:0]),
	.in_2_i(Reg_group_2_dout_25[31:0]),
	.in_3_i(Reg_group_3_dout_25[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_25_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_26_b (
	.in_0_i(Reg_group_0_dout_26[31:0]),
	.in_1_i(Reg_group_1_dout_26[31:0]),
	.in_2_i(Reg_group_2_dout_26[31:0]),
	.in_3_i(Reg_group_3_dout_26[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_26_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_27_b (
	.in_0_i(Reg_group_0_dout_27[31:0]),
	.in_1_i(Reg_group_1_dout_27[31:0]),
	.in_2_i(Reg_group_2_dout_27[31:0]),
	.in_3_i(Reg_group_3_dout_27[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_27_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_28_b (
	.in_0_i(Reg_group_0_dout_28[31:0]),
	.in_1_i(Reg_group_1_dout_28[31:0]),
	.in_2_i(Reg_group_2_dout_28[31:0]),
	.in_3_i(Reg_group_3_dout_28[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_28_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_29_b (
	.in_0_i(Reg_group_0_dout_29[31:0]),
	.in_1_i(Reg_group_1_dout_29[31:0]),
	.in_2_i(Reg_group_2_dout_29[31:0]),
	.in_3_i(Reg_group_3_dout_29[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_29_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_30_b (
	.in_0_i(Reg_group_0_dout_30[31:0]),
	.in_1_i(Reg_group_1_dout_30[31:0]),
	.in_2_i(Reg_group_2_dout_30[31:0]),
	.in_3_i(Reg_group_3_dout_30[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_30_b)	 
    );
Mux_4I1O_32b_no_dly inst_Cmp_31_b (
	.in_0_i(Reg_group_0_dout_31[31:0]),
	.in_1_i(Reg_group_1_dout_31[31:0]),
	.in_2_i(Reg_group_2_dout_31[31:0]),
	.in_3_i(Reg_group_3_dout_31[31:0]),
	.sel_i(Cmp_b_sel),
	.out_o(Cmp_31_b)	 
    );
	
Floating_Cmp inst_Floating_Cmp_0 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_0_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_0_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_1 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_1_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_1_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_2 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_2_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_2_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_3 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_3_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_3_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_4 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_4_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_4_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_5 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_5_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_5_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_6 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_6_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_6_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_7 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_7_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_7_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_8 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_8_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_8_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_9 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_9_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_9_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_10 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_10_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_10_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_11 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_11_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_11_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_12 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_12_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_12_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_13 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_13_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_13_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_14 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_14_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_14_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_15 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_15_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_15_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_16 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_16_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_16_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_17 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_17_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_17_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_18 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_18_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_18_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_19 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_19_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_19_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_20 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_20_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_20_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_21 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_21_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_21_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_22 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_22_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_22_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_23 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_23_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_23_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_24 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_24_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_24_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_25 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_25_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_25_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_26 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_26_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_26_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_27 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_27_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_27_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_28 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_28_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_28_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_29 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_29_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_29_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_30 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_30_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_30_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_31 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(Euc_dist_vld_i),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Euc_dist_i),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Cmp_31_b),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_31_res)    // output wire [7 : 0] m_axis_result_tdata
    );

DLY_3_1b inst_Euc_dist_vld_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Euc_dist_vld_i),
	.out_o(Euc_dist_vld_dly_3)
    );

DLY_3_48b inst_cluster_id_Euc_dist_dly_3 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({cluster_id_i,Euc_dist_i}),
	.out_o({cluster_id_dly_3,Euc_dist_dly_3})
    );

    assign Reg_group_0_ce = Euc_dist_vld_dly_3 & (cnt_2b_q_dly_3 == 2'b00);
    assign Reg_group_1_ce = Euc_dist_vld_dly_3 & (cnt_2b_q_dly_3 == 2'b01);
    assign Reg_group_2_ce = Euc_dist_vld_dly_3 & (cnt_2b_q_dly_3 == 2'b10);
    assign Reg_group_3_ce = Euc_dist_vld_dly_3 & (cnt_2b_q_dly_3 == 2'b11);

Mux_4I1O_48b_no_dly inst_Reg_group_0_din_0 (
	.in_0_i(Reg_group_0_dout_0),
	.in_1_i(Reg_group_0_dout_0),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.sel_i({Cmp_0_res[0],1'b0}),
	.out_o(Reg_group_0_din_0)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_1 (
	.in_0_i(Reg_group_0_dout_1),
	.in_1_i(Reg_group_0_dout_1),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_0),
	.sel_i({Cmp_1_res[0],Cmp_0_res[0]}),
	.out_o(Reg_group_0_din_1)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_2 (
	.in_0_i(Reg_group_0_dout_2),
	.in_1_i(Reg_group_0_dout_2),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_1),
	.sel_i({Cmp_2_res[0],Cmp_1_res[0]}),
	.out_o(Reg_group_0_din_2)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_3 (
	.in_0_i(Reg_group_0_dout_3),
	.in_1_i(Reg_group_0_dout_3),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_2),
	.sel_i({Cmp_3_res[0],Cmp_2_res[0]}),
	.out_o(Reg_group_0_din_3)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_4 (
	.in_0_i(Reg_group_0_dout_4),
	.in_1_i(Reg_group_0_dout_4),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_3),
	.sel_i({Cmp_4_res[0],Cmp_3_res[0]}),
	.out_o(Reg_group_0_din_4)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_5 (
	.in_0_i(Reg_group_0_dout_5),
	.in_1_i(Reg_group_0_dout_5),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_4),
	.sel_i({Cmp_5_res[0],Cmp_4_res[0]}),
	.out_o(Reg_group_0_din_5)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_6 (
	.in_0_i(Reg_group_0_dout_6),
	.in_1_i(Reg_group_0_dout_6),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_5),
	.sel_i({Cmp_6_res[0],Cmp_5_res[0]}),
	.out_o(Reg_group_0_din_6)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_7 (
	.in_0_i(Reg_group_0_dout_7),
	.in_1_i(Reg_group_0_dout_7),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_6),
	.sel_i({Cmp_7_res[0],Cmp_6_res[0]}),
	.out_o(Reg_group_0_din_7)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_8 (
	.in_0_i(Reg_group_0_dout_8),
	.in_1_i(Reg_group_0_dout_8),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_7),
	.sel_i({Cmp_8_res[0],Cmp_7_res[0]}),
	.out_o(Reg_group_0_din_8)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_9 (
	.in_0_i(Reg_group_0_dout_9),
	.in_1_i(Reg_group_0_dout_9),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_8),
	.sel_i({Cmp_9_res[0],Cmp_8_res[0]}),
	.out_o(Reg_group_0_din_9)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_10 (
	.in_0_i(Reg_group_0_dout_10),
	.in_1_i(Reg_group_0_dout_10),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_9),
	.sel_i({Cmp_10_res[0],Cmp_9_res[0]}),
	.out_o(Reg_group_0_din_10)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_11 (
	.in_0_i(Reg_group_0_dout_11),
	.in_1_i(Reg_group_0_dout_11),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_10),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_0_din_11)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_12 (
	.in_0_i(Reg_group_0_dout_12),
	.in_1_i(Reg_group_0_dout_12),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_11),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_0_din_12)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_13 (
	.in_0_i(Reg_group_0_dout_13),
	.in_1_i(Reg_group_0_dout_13),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_12),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_0_din_13)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_14 (
	.in_0_i(Reg_group_0_dout_14),
	.in_1_i(Reg_group_0_dout_14),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_13),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_0_din_14)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_15 (
	.in_0_i(Reg_group_0_dout_15),
	.in_1_i(Reg_group_0_dout_15),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_14),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_0_din_15)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_16 (
	.in_0_i(Reg_group_0_dout_16),
	.in_1_i(Reg_group_0_dout_16),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_15),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_0_din_16)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_17 (
	.in_0_i(Reg_group_0_dout_17),
	.in_1_i(Reg_group_0_dout_17),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_16),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_0_din_17)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_18 (
	.in_0_i(Reg_group_0_dout_18),
	.in_1_i(Reg_group_0_dout_18),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_17),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_0_din_18)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_19 (
	.in_0_i(Reg_group_0_dout_19),
	.in_1_i(Reg_group_0_dout_19),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_18),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_0_din_19)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_20 (
	.in_0_i(Reg_group_0_dout_20),
	.in_1_i(Reg_group_0_dout_20),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_19),
	.sel_i({Cmp_20_res[0],Cmp_19_res[0]}),
	.out_o(Reg_group_0_din_20)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_21 (
	.in_0_i(Reg_group_0_dout_21),
	.in_1_i(Reg_group_0_dout_21),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_20),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_0_din_21)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_22 (
	.in_0_i(Reg_group_0_dout_22),
	.in_1_i(Reg_group_0_dout_22),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_21),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_0_din_22)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_23 (
	.in_0_i(Reg_group_0_dout_23),
	.in_1_i(Reg_group_0_dout_23),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_22),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_0_din_23)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_24 (
	.in_0_i(Reg_group_0_dout_24),
	.in_1_i(Reg_group_0_dout_24),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_23),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_0_din_24)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_25 (
	.in_0_i(Reg_group_0_dout_25),
	.in_1_i(Reg_group_0_dout_25),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_24),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_0_din_25)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_26 (
	.in_0_i(Reg_group_0_dout_26),
	.in_1_i(Reg_group_0_dout_26),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_25),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_0_din_26)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_27 (
	.in_0_i(Reg_group_0_dout_27),
	.in_1_i(Reg_group_0_dout_27),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_26),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_0_din_27)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_28 (
	.in_0_i(Reg_group_0_dout_28),
	.in_1_i(Reg_group_0_dout_28),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_27),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_0_din_28)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_29 (
	.in_0_i(Reg_group_0_dout_29),
	.in_1_i(Reg_group_0_dout_29),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_28),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_0_din_29)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_30 (
	.in_0_i(Reg_group_0_dout_30),
	.in_1_i(Reg_group_0_dout_30),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_29),
	.sel_i({Cmp_30_res[0],Cmp_29_res[0]}),
	.out_o(Reg_group_0_din_30)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_0_din_31 (
	.in_0_i(Reg_group_0_dout_31),
	.in_1_i(Reg_group_0_dout_31),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_0_dout_30),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0 ]}),
	.out_o(Reg_group_0_din_31)	 
    );

Mux_4I1O_48b_no_dly inst_Reg_group_1_din_0 (
	.in_0_i(Reg_group_1_dout_0),
	.in_1_i(Reg_group_1_dout_0),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.sel_i({Cmp_0_res[0],1'b0}),
	.out_o(Reg_group_1_din_0)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_1 (
	.in_0_i(Reg_group_1_dout_1),
	.in_1_i(Reg_group_1_dout_1),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_0),
	.sel_i({Cmp_1_res[0],Cmp_0_res[0]}),
	.out_o(Reg_group_1_din_1)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_2 (
	.in_0_i(Reg_group_1_dout_2),
	.in_1_i(Reg_group_1_dout_2),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_1),
	.sel_i({Cmp_2_res[0],Cmp_1_res[0]}),
	.out_o(Reg_group_1_din_2)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_3 (
	.in_0_i(Reg_group_1_dout_3),
	.in_1_i(Reg_group_1_dout_3),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_2),
	.sel_i({Cmp_3_res[0],Cmp_2_res[0]}),
	.out_o(Reg_group_1_din_3)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_4 (
	.in_0_i(Reg_group_1_dout_4),
	.in_1_i(Reg_group_1_dout_4),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_3),
	.sel_i({Cmp_4_res[0],Cmp_3_res[0]}),
	.out_o(Reg_group_1_din_4)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_5 (
	.in_0_i(Reg_group_1_dout_5),
	.in_1_i(Reg_group_1_dout_5),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_4),
	.sel_i({Cmp_5_res[0],Cmp_4_res[0]}),
	.out_o(Reg_group_1_din_5)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_6 (
	.in_0_i(Reg_group_1_dout_6),
	.in_1_i(Reg_group_1_dout_6),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_5),
	.sel_i({Cmp_6_res[0],Cmp_5_res[0]}),
	.out_o(Reg_group_1_din_6)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_7 (
	.in_0_i(Reg_group_1_dout_7),
	.in_1_i(Reg_group_1_dout_7),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_6),
	.sel_i({Cmp_7_res[0],Cmp_6_res[0]}),
	.out_o(Reg_group_1_din_7)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_8 (
	.in_0_i(Reg_group_1_dout_8),
	.in_1_i(Reg_group_1_dout_8),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_7),
	.sel_i({Cmp_8_res[0],Cmp_7_res[0]}),
	.out_o(Reg_group_1_din_8)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_9 (
	.in_0_i(Reg_group_1_dout_9),
	.in_1_i(Reg_group_1_dout_9),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_8),
	.sel_i({Cmp_9_res[0],Cmp_8_res[0]}),
	.out_o(Reg_group_1_din_9)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_10 (
	.in_0_i(Reg_group_1_dout_10),
	.in_1_i(Reg_group_1_dout_10),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_9),
	.sel_i({Cmp_10_res[0],Cmp_9_res[0]}),
	.out_o(Reg_group_1_din_10)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_11 (
	.in_0_i(Reg_group_1_dout_11),
	.in_1_i(Reg_group_1_dout_11),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_10),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_1_din_11)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_12 (
	.in_0_i(Reg_group_1_dout_12),
	.in_1_i(Reg_group_1_dout_12),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_11),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_1_din_12)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_13 (
	.in_0_i(Reg_group_1_dout_13),
	.in_1_i(Reg_group_1_dout_13),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_12),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_1_din_13)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_14 (
	.in_0_i(Reg_group_1_dout_14),
	.in_1_i(Reg_group_1_dout_14),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_13),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_1_din_14)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_15 (
	.in_0_i(Reg_group_1_dout_15),
	.in_1_i(Reg_group_1_dout_15),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_14),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_1_din_15)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_16 (
	.in_0_i(Reg_group_1_dout_16),
	.in_1_i(Reg_group_1_dout_16),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_15),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_1_din_16)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_17 (
	.in_0_i(Reg_group_1_dout_17),
	.in_1_i(Reg_group_1_dout_17),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_16),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_1_din_17)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_18 (
	.in_0_i(Reg_group_1_dout_18),
	.in_1_i(Reg_group_1_dout_18),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_17),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_1_din_18)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_19 (
	.in_0_i(Reg_group_1_dout_19),
	.in_1_i(Reg_group_1_dout_19),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_18),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_1_din_19)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_20 (
	.in_0_i(Reg_group_1_dout_20),
	.in_1_i(Reg_group_1_dout_20),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_19),
	.sel_i({Cmp_20_res[0],Cmp_19_res[0]}),
	.out_o(Reg_group_1_din_20)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_21 (
	.in_0_i(Reg_group_1_dout_21),
	.in_1_i(Reg_group_1_dout_21),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_20),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_1_din_21)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_22 (
	.in_0_i(Reg_group_1_dout_22),
	.in_1_i(Reg_group_1_dout_22),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_21),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_1_din_22)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_23 (
	.in_0_i(Reg_group_1_dout_23),
	.in_1_i(Reg_group_1_dout_23),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_22),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_1_din_23)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_24 (
	.in_0_i(Reg_group_1_dout_24),
	.in_1_i(Reg_group_1_dout_24),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_23),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_1_din_24)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_25 (
	.in_0_i(Reg_group_1_dout_25),
	.in_1_i(Reg_group_1_dout_25),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_24),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_1_din_25)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_26 (
	.in_0_i(Reg_group_1_dout_26),
	.in_1_i(Reg_group_1_dout_26),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_25),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_1_din_26)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_27 (
	.in_0_i(Reg_group_1_dout_27),
	.in_1_i(Reg_group_1_dout_27),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_26),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_1_din_27)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_28 (
	.in_0_i(Reg_group_1_dout_28),
	.in_1_i(Reg_group_1_dout_28),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_27),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_1_din_28)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_29 (
	.in_0_i(Reg_group_1_dout_29),
	.in_1_i(Reg_group_1_dout_29),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_28),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_1_din_29)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_30 (
	.in_0_i(Reg_group_1_dout_30),
	.in_1_i(Reg_group_1_dout_30),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_29),
	.sel_i({Cmp_30_res[0],Cmp_29_res[0]}),
	.out_o(Reg_group_1_din_30)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_1_din_31 (
	.in_0_i(Reg_group_1_dout_31),
	.in_1_i(Reg_group_1_dout_31),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_1_dout_30),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_1_din_31)	 
    );
	
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_0 (
	.in_0_i(Reg_group_2_dout_0),
	.in_1_i(Reg_group_2_dout_0),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.sel_i({Cmp_0_res[0],1'b0}),
	.out_o(Reg_group_2_din_0)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_1 (
	.in_0_i(Reg_group_2_dout_1),
	.in_1_i(Reg_group_2_dout_1),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_0),
	.sel_i({Cmp_1_res[0],Cmp_0_res[0]}),
	.out_o(Reg_group_2_din_1)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_2 (
	.in_0_i(Reg_group_2_dout_2),
	.in_1_i(Reg_group_2_dout_2),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_1),
	.sel_i({Cmp_2_res[0],Cmp_1_res[0]}),
	.out_o(Reg_group_2_din_2)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_3 (
	.in_0_i(Reg_group_2_dout_3),
	.in_1_i(Reg_group_2_dout_3),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_2),
	.sel_i({Cmp_3_res[0],Cmp_2_res[0]}),
	.out_o(Reg_group_2_din_3)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_4 (
	.in_0_i(Reg_group_2_dout_4),
	.in_1_i(Reg_group_2_dout_4),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_3),
	.sel_i({Cmp_4_res[0],Cmp_3_res[0]}),
	.out_o(Reg_group_2_din_4)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_5 (
	.in_0_i(Reg_group_2_dout_5),
	.in_1_i(Reg_group_2_dout_5),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_4),
	.sel_i({Cmp_5_res[0],Cmp_4_res[0]}),
	.out_o(Reg_group_2_din_5)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_6 (
	.in_0_i(Reg_group_2_dout_6),
	.in_1_i(Reg_group_2_dout_6),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_5),
	.sel_i({Cmp_6_res[0],Cmp_5_res[0]}),
	.out_o(Reg_group_2_din_6)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_7 (
	.in_0_i(Reg_group_2_dout_7),
	.in_1_i(Reg_group_2_dout_7),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_6),
	.sel_i({Cmp_7_res[0],Cmp_6_res[0]}),
	.out_o(Reg_group_2_din_7)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_8 (
	.in_0_i(Reg_group_2_dout_8),
	.in_1_i(Reg_group_2_dout_8),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_7),
	.sel_i({Cmp_8_res[0],Cmp_7_res[0]}),
	.out_o(Reg_group_2_din_8)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_9 (
	.in_0_i(Reg_group_2_dout_9),
	.in_1_i(Reg_group_2_dout_9),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_8),
	.sel_i({Cmp_9_res[0],Cmp_8_res[0]}),
	.out_o(Reg_group_2_din_9)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_10 (
	.in_0_i(Reg_group_2_dout_10),
	.in_1_i(Reg_group_2_dout_10),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_9),
	.sel_i({Cmp_10_res[0],Cmp_9_res[0]}),
	.out_o(Reg_group_2_din_10)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_11 (
	.in_0_i(Reg_group_2_dout_11),
	.in_1_i(Reg_group_2_dout_11),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_10),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_2_din_11)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_12 (
	.in_0_i(Reg_group_2_dout_12),
	.in_1_i(Reg_group_2_dout_12),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_11),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_2_din_12)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_13 (
	.in_0_i(Reg_group_2_dout_13),
	.in_1_i(Reg_group_2_dout_13),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_12),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_2_din_13)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_14 (
	.in_0_i(Reg_group_2_dout_14),
	.in_1_i(Reg_group_2_dout_14),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_13),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_2_din_14)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_15 (
	.in_0_i(Reg_group_2_dout_15),
	.in_1_i(Reg_group_2_dout_15),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_14),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_2_din_15)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_16 (
	.in_0_i(Reg_group_2_dout_16),
	.in_1_i(Reg_group_2_dout_16),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_15),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_2_din_16)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_17 (
	.in_0_i(Reg_group_2_dout_17),
	.in_1_i(Reg_group_2_dout_17),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_16),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_2_din_17)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_18 (
	.in_0_i(Reg_group_2_dout_18),
	.in_1_i(Reg_group_2_dout_18),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_17),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_2_din_18)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_19 (
	.in_0_i(Reg_group_2_dout_19),
	.in_1_i(Reg_group_2_dout_19),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_18),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_2_din_19)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_20 (
	.in_0_i(Reg_group_2_dout_20),
	.in_1_i(Reg_group_2_dout_20),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_19),
	.sel_i({Cmp_20_res[0],Cmp_19_res[0]}),
	.out_o(Reg_group_2_din_20)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_21 (
	.in_0_i(Reg_group_2_dout_21),
	.in_1_i(Reg_group_2_dout_21),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_20),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_2_din_21)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_22 (
	.in_0_i(Reg_group_2_dout_22),
	.in_1_i(Reg_group_2_dout_22),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_21),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_2_din_22)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_23 (
	.in_0_i(Reg_group_2_dout_23),
	.in_1_i(Reg_group_2_dout_23),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_22),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_2_din_23)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_24 (
	.in_0_i(Reg_group_2_dout_24),
	.in_1_i(Reg_group_2_dout_24),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_23),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_2_din_24)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_25 (
	.in_0_i(Reg_group_2_dout_25),
	.in_1_i(Reg_group_2_dout_25),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_24),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_2_din_25)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_26 (
	.in_0_i(Reg_group_2_dout_26),
	.in_1_i(Reg_group_2_dout_26),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_25),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_2_din_26)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_27 (
	.in_0_i(Reg_group_2_dout_27),
	.in_1_i(Reg_group_2_dout_27),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_26),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_2_din_27)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_28 (
	.in_0_i(Reg_group_2_dout_28),
	.in_1_i(Reg_group_2_dout_28),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_27),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_2_din_28)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_29 (
	.in_0_i(Reg_group_2_dout_29),
	.in_1_i(Reg_group_2_dout_29),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_28),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_2_din_29)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_30 (
	.in_0_i(Reg_group_2_dout_30),
	.in_1_i(Reg_group_2_dout_30),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_29),
	.sel_i({Cmp_30_res[0],Cmp_29_res[0]}),
	.out_o(Reg_group_2_din_30)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_2_din_31 (
	.in_0_i(Reg_group_2_dout_31),
	.in_1_i(Reg_group_2_dout_31),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_2_dout_30),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_2_din_31)	 
    );

Mux_4I1O_48b_no_dly inst_Reg_group_3_din_0 (
	.in_0_i(Reg_group_3_dout_0),
	.in_1_i(Reg_group_3_dout_0),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.sel_i({Cmp_0_res[0],1'b0}),
	.out_o(Reg_group_3_din_0)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_1 (
	.in_0_i(Reg_group_3_dout_1),
	.in_1_i(Reg_group_3_dout_1),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_0),
	.sel_i({Cmp_1_res[0],Cmp_0_res[0]}),
	.out_o(Reg_group_3_din_1)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_2 (
	.in_0_i(Reg_group_3_dout_2),
	.in_1_i(Reg_group_3_dout_2),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_1),
	.sel_i({Cmp_2_res[0],Cmp_1_res[0]}),
	.out_o(Reg_group_3_din_2)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_3 (
	.in_0_i(Reg_group_3_dout_3),
	.in_1_i(Reg_group_3_dout_3),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_2),
	.sel_i({Cmp_3_res[0],Cmp_2_res[0]}),
	.out_o(Reg_group_3_din_3)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_4 (
	.in_0_i(Reg_group_3_dout_4),
	.in_1_i(Reg_group_3_dout_4),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_3),
	.sel_i({Cmp_4_res[0],Cmp_3_res[0]}),
	.out_o(Reg_group_3_din_4)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_5 (
	.in_0_i(Reg_group_3_dout_5),
	.in_1_i(Reg_group_3_dout_5),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_4),
	.sel_i({Cmp_5_res[0],Cmp_4_res[0]}),
	.out_o(Reg_group_3_din_5)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_6 (
	.in_0_i(Reg_group_3_dout_6),
	.in_1_i(Reg_group_3_dout_6),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_5),
	.sel_i({Cmp_6_res[0],Cmp_5_res[0]}),
	.out_o(Reg_group_3_din_6)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_7 (
	.in_0_i(Reg_group_3_dout_7),
	.in_1_i(Reg_group_3_dout_7),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_6),
	.sel_i({Cmp_7_res[0],Cmp_6_res[0]}),
	.out_o(Reg_group_3_din_7)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_8 (
	.in_0_i(Reg_group_3_dout_8),
	.in_1_i(Reg_group_3_dout_8),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_7),
	.sel_i({Cmp_8_res[0],Cmp_7_res[0]}),
	.out_o(Reg_group_3_din_8)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_9 (
	.in_0_i(Reg_group_3_dout_9),
	.in_1_i(Reg_group_3_dout_9),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_8),
	.sel_i({Cmp_9_res[0],Cmp_8_res[0]}),
	.out_o(Reg_group_3_din_9)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_10 (
	.in_0_i(Reg_group_3_dout_10),
	.in_1_i(Reg_group_3_dout_10),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_9),
	.sel_i({Cmp_10_res[0],Cmp_9_res[0]}),
	.out_o(Reg_group_3_din_10)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_11 (
	.in_0_i(Reg_group_3_dout_11),
	.in_1_i(Reg_group_3_dout_11),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_10),
	.sel_i({Cmp_11_res[0],Cmp_10_res[0]}),
	.out_o(Reg_group_3_din_11)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_12 (
	.in_0_i(Reg_group_3_dout_12),
	.in_1_i(Reg_group_3_dout_12),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_11),
	.sel_i({Cmp_12_res[0],Cmp_11_res[0]}),
	.out_o(Reg_group_3_din_12)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_13 (
	.in_0_i(Reg_group_3_dout_13),
	.in_1_i(Reg_group_3_dout_13),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_12),
	.sel_i({Cmp_13_res[0],Cmp_12_res[0]}),
	.out_o(Reg_group_3_din_13)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_14 (
	.in_0_i(Reg_group_3_dout_14),
	.in_1_i(Reg_group_3_dout_14),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_13),
	.sel_i({Cmp_14_res[0],Cmp_13_res[0]}),
	.out_o(Reg_group_3_din_14)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_15 (
	.in_0_i(Reg_group_3_dout_15),
	.in_1_i(Reg_group_3_dout_15),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_14),
	.sel_i({Cmp_15_res[0],Cmp_14_res[0]}),
	.out_o(Reg_group_3_din_15)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_16 (
	.in_0_i(Reg_group_3_dout_16),
	.in_1_i(Reg_group_3_dout_16),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_15),
	.sel_i({Cmp_16_res[0],Cmp_15_res[0]}),
	.out_o(Reg_group_3_din_16)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_17 (
	.in_0_i(Reg_group_3_dout_17),
	.in_1_i(Reg_group_3_dout_17),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_16),
	.sel_i({Cmp_17_res[0],Cmp_16_res[0]}),
	.out_o(Reg_group_3_din_17)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_18 (
	.in_0_i(Reg_group_3_dout_18),
	.in_1_i(Reg_group_3_dout_18),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_17),
	.sel_i({Cmp_18_res[0],Cmp_17_res[0]}),
	.out_o(Reg_group_3_din_18)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_19 (
	.in_0_i(Reg_group_3_dout_19),
	.in_1_i(Reg_group_3_dout_19),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_18),
	.sel_i({Cmp_19_res[0],Cmp_18_res[0]}),
	.out_o(Reg_group_3_din_19)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_20 (
	.in_0_i(Reg_group_3_dout_20),
	.in_1_i(Reg_group_3_dout_20),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_19),
	.sel_i({Cmp_20_res[0],Cmp_19_res[0]}),
	.out_o(Reg_group_3_din_20)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_21 (
	.in_0_i(Reg_group_3_dout_21),
	.in_1_i(Reg_group_3_dout_21),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_20),
	.sel_i({Cmp_21_res[0],Cmp_20_res[0]}),
	.out_o(Reg_group_3_din_21)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_22 (
	.in_0_i(Reg_group_3_dout_22),
	.in_1_i(Reg_group_3_dout_22),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_21),
	.sel_i({Cmp_22_res[0],Cmp_21_res[0]}),
	.out_o(Reg_group_3_din_22)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_23 (
	.in_0_i(Reg_group_3_dout_23),
	.in_1_i(Reg_group_3_dout_23),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_22),
	.sel_i({Cmp_23_res[0],Cmp_22_res[0]}),
	.out_o(Reg_group_3_din_23)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_24 (
	.in_0_i(Reg_group_3_dout_24),
	.in_1_i(Reg_group_3_dout_24),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_23),
	.sel_i({Cmp_24_res[0],Cmp_23_res[0]}),
	.out_o(Reg_group_3_din_24)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_25 (
	.in_0_i(Reg_group_3_dout_25),
	.in_1_i(Reg_group_3_dout_25),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_24),
	.sel_i({Cmp_25_res[0],Cmp_24_res[0]}),
	.out_o(Reg_group_3_din_25)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_26 (
	.in_0_i(Reg_group_3_dout_26),
	.in_1_i(Reg_group_3_dout_26),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_25),
	.sel_i({Cmp_26_res[0],Cmp_25_res[0]}),
	.out_o(Reg_group_3_din_26)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_27 (
	.in_0_i(Reg_group_3_dout_27),
	.in_1_i(Reg_group_3_dout_27),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_26),
	.sel_i({Cmp_27_res[0],Cmp_26_res[0]}),
	.out_o(Reg_group_3_din_27)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_28 (
	.in_0_i(Reg_group_3_dout_28),
	.in_1_i(Reg_group_3_dout_28),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_27),
	.sel_i({Cmp_28_res[0],Cmp_27_res[0]}),
	.out_o(Reg_group_3_din_28)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_29 (
	.in_0_i(Reg_group_3_dout_29),
	.in_1_i(Reg_group_3_dout_29),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_28),
	.sel_i({Cmp_29_res[0],Cmp_28_res[0]}),
	.out_o(Reg_group_3_din_29)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_30 (
	.in_0_i(Reg_group_3_dout_30),
	.in_1_i(Reg_group_3_dout_30),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_29),
	.sel_i({Cmp_30_res[0],Cmp_29_res[0]}),
	.out_o(Reg_group_3_din_30)	 
    );
Mux_4I1O_48b_no_dly inst_Reg_group_3_din_31 (
	.in_0_i(Reg_group_3_dout_31),
	.in_1_i(Reg_group_3_dout_31),
	.in_2_i({cluster_id_dly_3,Euc_dist_dly_3}),
	.in_3_i(Reg_group_3_dout_30),
	.sel_i({Cmp_31_res[0],Cmp_30_res[0]}),
	.out_o(Reg_group_3_din_31)	 
    );	
	
Top_32_reg_group inst_Top_32_reg_group_0 (
    .clk_i(clk_i),
	.init_i(Euc_dist_init_i),	
	.ce_i(Reg_group_0_ce),
    .din_0_i(Reg_group_0_din_0),
    .din_1_i(Reg_group_0_din_1),
    .din_2_i(Reg_group_0_din_2),
    .din_3_i(Reg_group_0_din_3),
    .din_4_i(Reg_group_0_din_4),
    .din_5_i(Reg_group_0_din_5),
    .din_6_i(Reg_group_0_din_6),
    .din_7_i(Reg_group_0_din_7),
    .din_8_i(Reg_group_0_din_8),
    .din_9_i(Reg_group_0_din_9),
    .din_10_i(Reg_group_0_din_10),
    .din_11_i(Reg_group_0_din_11),
    .din_12_i(Reg_group_0_din_12),
    .din_13_i(Reg_group_0_din_13),
    .din_14_i(Reg_group_0_din_14),
    .din_15_i(Reg_group_0_din_15),
    .din_16_i(Reg_group_0_din_16),
    .din_17_i(Reg_group_0_din_17),
    .din_18_i(Reg_group_0_din_18),
    .din_19_i(Reg_group_0_din_19),
    .din_20_i(Reg_group_0_din_20),
    .din_21_i(Reg_group_0_din_21),
    .din_22_i(Reg_group_0_din_22),
    .din_23_i(Reg_group_0_din_23),
    .din_24_i(Reg_group_0_din_24),
    .din_25_i(Reg_group_0_din_25),
    .din_26_i(Reg_group_0_din_26),
    .din_27_i(Reg_group_0_din_27),
    .din_28_i(Reg_group_0_din_28),
    .din_29_i(Reg_group_0_din_29),
    .din_30_i(Reg_group_0_din_30),
    .din_31_i(Reg_group_0_din_31),
	.dout_0_o(Reg_group_0_dout_0),
	.dout_1_o(Reg_group_0_dout_1),	
	.dout_2_o(Reg_group_0_dout_2),
	.dout_3_o(Reg_group_0_dout_3),	
	.dout_4_o(Reg_group_0_dout_4),
	.dout_5_o(Reg_group_0_dout_5),	
	.dout_6_o(Reg_group_0_dout_6),
	.dout_7_o(Reg_group_0_dout_7),	
	.dout_8_o(Reg_group_0_dout_8),
	.dout_9_o(Reg_group_0_dout_9),		
	.dout_10_o(Reg_group_0_dout_10),
	.dout_11_o(Reg_group_0_dout_11),	
	.dout_12_o(Reg_group_0_dout_12),
	.dout_13_o(Reg_group_0_dout_13),	
	.dout_14_o(Reg_group_0_dout_14),
	.dout_15_o(Reg_group_0_dout_15),	
	.dout_16_o(Reg_group_0_dout_16),
	.dout_17_o(Reg_group_0_dout_17),	
	.dout_18_o(Reg_group_0_dout_18),
	.dout_19_o(Reg_group_0_dout_19),	
	.dout_20_o(Reg_group_0_dout_20),
	.dout_21_o(Reg_group_0_dout_21),	
	.dout_22_o(Reg_group_0_dout_22),
	.dout_23_o(Reg_group_0_dout_23),	
	.dout_24_o(Reg_group_0_dout_24),
	.dout_25_o(Reg_group_0_dout_25),	
	.dout_26_o(Reg_group_0_dout_26),
	.dout_27_o(Reg_group_0_dout_27),	
	.dout_28_o(Reg_group_0_dout_28),
	.dout_29_o(Reg_group_0_dout_29),	
	.dout_30_o(Reg_group_0_dout_30),
	.dout_31_o(Reg_group_0_dout_31)	
    );

Top_32_reg_group inst_Top_32_reg_group_1 (
    .clk_i(clk_i),
	.init_i(Euc_dist_init_i),	
	.ce_i(Reg_group_1_ce),
    .din_0_i(Reg_group_1_din_0),
    .din_1_i(Reg_group_1_din_1),
    .din_2_i(Reg_group_1_din_2),
    .din_3_i(Reg_group_1_din_3),
    .din_4_i(Reg_group_1_din_4),
    .din_5_i(Reg_group_1_din_5),
    .din_6_i(Reg_group_1_din_6),
    .din_7_i(Reg_group_1_din_7),
    .din_8_i(Reg_group_1_din_8),
    .din_9_i(Reg_group_1_din_9),
    .din_10_i(Reg_group_1_din_10),
    .din_11_i(Reg_group_1_din_11),
    .din_12_i(Reg_group_1_din_12),
    .din_13_i(Reg_group_1_din_13),
    .din_14_i(Reg_group_1_din_14),
    .din_15_i(Reg_group_1_din_15),
    .din_16_i(Reg_group_1_din_16),
    .din_17_i(Reg_group_1_din_17),
    .din_18_i(Reg_group_1_din_18),
    .din_19_i(Reg_group_1_din_19),
    .din_20_i(Reg_group_1_din_20),
    .din_21_i(Reg_group_1_din_21),
    .din_22_i(Reg_group_1_din_22),
    .din_23_i(Reg_group_1_din_23),
    .din_24_i(Reg_group_1_din_24),
    .din_25_i(Reg_group_1_din_25),
    .din_26_i(Reg_group_1_din_26),
    .din_27_i(Reg_group_1_din_27),
    .din_28_i(Reg_group_1_din_28),
    .din_29_i(Reg_group_1_din_29),
    .din_30_i(Reg_group_1_din_30),
    .din_31_i(Reg_group_1_din_31),
	.dout_0_o(Reg_group_1_dout_0),
	.dout_1_o(Reg_group_1_dout_1),	
	.dout_2_o(Reg_group_1_dout_2),
	.dout_3_o(Reg_group_1_dout_3),	
	.dout_4_o(Reg_group_1_dout_4),
	.dout_5_o(Reg_group_1_dout_5),	
	.dout_6_o(Reg_group_1_dout_6),
	.dout_7_o(Reg_group_1_dout_7),	
	.dout_8_o(Reg_group_1_dout_8),
	.dout_9_o(Reg_group_1_dout_9),		
	.dout_10_o(Reg_group_1_dout_10),
	.dout_11_o(Reg_group_1_dout_11),	
	.dout_12_o(Reg_group_1_dout_12),
	.dout_13_o(Reg_group_1_dout_13),	
	.dout_14_o(Reg_group_1_dout_14),
	.dout_15_o(Reg_group_1_dout_15),	
	.dout_16_o(Reg_group_1_dout_16),
	.dout_17_o(Reg_group_1_dout_17),	
	.dout_18_o(Reg_group_1_dout_18),
	.dout_19_o(Reg_group_1_dout_19),	
	.dout_20_o(Reg_group_1_dout_20),
	.dout_21_o(Reg_group_1_dout_21),	
	.dout_22_o(Reg_group_1_dout_22),
	.dout_23_o(Reg_group_1_dout_23),	
	.dout_24_o(Reg_group_1_dout_24),
	.dout_25_o(Reg_group_1_dout_25),	
	.dout_26_o(Reg_group_1_dout_26),
	.dout_27_o(Reg_group_1_dout_27),	
	.dout_28_o(Reg_group_1_dout_28),
	.dout_29_o(Reg_group_1_dout_29),	
	.dout_30_o(Reg_group_1_dout_30),
	.dout_31_o(Reg_group_1_dout_31)	
    );

Top_32_reg_group inst_Top_32_reg_group_2 (
    .clk_i(clk_i),
	.init_i(Euc_dist_init_i),	
	.ce_i(Reg_group_2_ce),
    .din_0_i(Reg_group_2_din_0),
    .din_1_i(Reg_group_2_din_1),
    .din_2_i(Reg_group_2_din_2),
    .din_3_i(Reg_group_2_din_3),
    .din_4_i(Reg_group_2_din_4),
    .din_5_i(Reg_group_2_din_5),
    .din_6_i(Reg_group_2_din_6),
    .din_7_i(Reg_group_2_din_7),
    .din_8_i(Reg_group_2_din_8),
    .din_9_i(Reg_group_2_din_9),
    .din_10_i(Reg_group_2_din_10),
    .din_11_i(Reg_group_2_din_11),
    .din_12_i(Reg_group_2_din_12),
    .din_13_i(Reg_group_2_din_13),
    .din_14_i(Reg_group_2_din_14),
    .din_15_i(Reg_group_2_din_15),
    .din_16_i(Reg_group_2_din_16),
    .din_17_i(Reg_group_2_din_17),
    .din_18_i(Reg_group_2_din_18),
    .din_19_i(Reg_group_2_din_19),
    .din_20_i(Reg_group_2_din_20),
    .din_21_i(Reg_group_2_din_21),
    .din_22_i(Reg_group_2_din_22),
    .din_23_i(Reg_group_2_din_23),
    .din_24_i(Reg_group_2_din_24),
    .din_25_i(Reg_group_2_din_25),
    .din_26_i(Reg_group_2_din_26),
    .din_27_i(Reg_group_2_din_27),
    .din_28_i(Reg_group_2_din_28),
    .din_29_i(Reg_group_2_din_29),
    .din_30_i(Reg_group_2_din_30),
    .din_31_i(Reg_group_2_din_31),
	.dout_0_o(Reg_group_2_dout_0),
	.dout_1_o(Reg_group_2_dout_1),	
	.dout_2_o(Reg_group_2_dout_2),
	.dout_3_o(Reg_group_2_dout_3),	
	.dout_4_o(Reg_group_2_dout_4),
	.dout_5_o(Reg_group_2_dout_5),	
	.dout_6_o(Reg_group_2_dout_6),
	.dout_7_o(Reg_group_2_dout_7),	
	.dout_8_o(Reg_group_2_dout_8),
	.dout_9_o(Reg_group_2_dout_9),		
	.dout_10_o(Reg_group_2_dout_10),
	.dout_11_o(Reg_group_2_dout_11),	
	.dout_12_o(Reg_group_2_dout_12),
	.dout_13_o(Reg_group_2_dout_13),	
	.dout_14_o(Reg_group_2_dout_14),
	.dout_15_o(Reg_group_2_dout_15),	
	.dout_16_o(Reg_group_2_dout_16),
	.dout_17_o(Reg_group_2_dout_17),	
	.dout_18_o(Reg_group_2_dout_18),
	.dout_19_o(Reg_group_2_dout_19),	
	.dout_20_o(Reg_group_2_dout_20),
	.dout_21_o(Reg_group_2_dout_21),	
	.dout_22_o(Reg_group_2_dout_22),
	.dout_23_o(Reg_group_2_dout_23),	
	.dout_24_o(Reg_group_2_dout_24),
	.dout_25_o(Reg_group_2_dout_25),	
	.dout_26_o(Reg_group_2_dout_26),
	.dout_27_o(Reg_group_2_dout_27),	
	.dout_28_o(Reg_group_2_dout_28),
	.dout_29_o(Reg_group_2_dout_29),	
	.dout_30_o(Reg_group_2_dout_30),
	.dout_31_o(Reg_group_2_dout_31)	
    );

Top_32_reg_group inst_Top_32_reg_group_3 (
    .clk_i(clk_i),
	.init_i(Euc_dist_init_i),	
	.ce_i(Reg_group_3_ce),
    .din_0_i(Reg_group_3_din_0),
    .din_1_i(Reg_group_3_din_1),
    .din_2_i(Reg_group_3_din_2),
    .din_3_i(Reg_group_3_din_3),
    .din_4_i(Reg_group_3_din_4),
    .din_5_i(Reg_group_3_din_5),
    .din_6_i(Reg_group_3_din_6),
    .din_7_i(Reg_group_3_din_7),
    .din_8_i(Reg_group_3_din_8),
    .din_9_i(Reg_group_3_din_9),
    .din_10_i(Reg_group_3_din_10),
    .din_11_i(Reg_group_3_din_11),
    .din_12_i(Reg_group_3_din_12),
    .din_13_i(Reg_group_3_din_13),
    .din_14_i(Reg_group_3_din_14),
    .din_15_i(Reg_group_3_din_15),
    .din_16_i(Reg_group_3_din_16),
    .din_17_i(Reg_group_3_din_17),
    .din_18_i(Reg_group_3_din_18),
    .din_19_i(Reg_group_3_din_19),
    .din_20_i(Reg_group_3_din_20),
    .din_21_i(Reg_group_3_din_21),
    .din_22_i(Reg_group_3_din_22),
    .din_23_i(Reg_group_3_din_23),
    .din_24_i(Reg_group_3_din_24),
    .din_25_i(Reg_group_3_din_25),
    .din_26_i(Reg_group_3_din_26),
    .din_27_i(Reg_group_3_din_27),
    .din_28_i(Reg_group_3_din_28),
    .din_29_i(Reg_group_3_din_29),
    .din_30_i(Reg_group_3_din_30),
    .din_31_i(Reg_group_3_din_31),
	.dout_0_o(Reg_group_3_dout_0),
	.dout_1_o(Reg_group_3_dout_1),	
	.dout_2_o(Reg_group_3_dout_2),
	.dout_3_o(Reg_group_3_dout_3),	
	.dout_4_o(Reg_group_3_dout_4),
	.dout_5_o(Reg_group_3_dout_5),	
	.dout_6_o(Reg_group_3_dout_6),
	.dout_7_o(Reg_group_3_dout_7),	
	.dout_8_o(Reg_group_3_dout_8),
	.dout_9_o(Reg_group_3_dout_9),		
	.dout_10_o(Reg_group_3_dout_10),
	.dout_11_o(Reg_group_3_dout_11),	
	.dout_12_o(Reg_group_3_dout_12),
	.dout_13_o(Reg_group_3_dout_13),	
	.dout_14_o(Reg_group_3_dout_14),
	.dout_15_o(Reg_group_3_dout_15),	
	.dout_16_o(Reg_group_3_dout_16),
	.dout_17_o(Reg_group_3_dout_17),	
	.dout_18_o(Reg_group_3_dout_18),
	.dout_19_o(Reg_group_3_dout_19),	
	.dout_20_o(Reg_group_3_dout_20),
	.dout_21_o(Reg_group_3_dout_21),	
	.dout_22_o(Reg_group_3_dout_22),
	.dout_23_o(Reg_group_3_dout_23),	
	.dout_24_o(Reg_group_3_dout_24),
	.dout_25_o(Reg_group_3_dout_25),	
	.dout_26_o(Reg_group_3_dout_26),
	.dout_27_o(Reg_group_3_dout_27),	
	.dout_28_o(Reg_group_3_dout_28),
	.dout_29_o(Reg_group_3_dout_29),	
	.dout_30_o(Reg_group_3_dout_30),
	.dout_31_o(Reg_group_3_dout_31)	
    );

cnt_5b inst_cnt_5b_0 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_ce0),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b_q0)        // output wire [4 : 0] Q
    );
cnt_5b inst_cnt_5b_1 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_ce1),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b_q1)        // output wire [4 : 0] Q
    );
cnt_5b inst_cnt_5b_2 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_ce2),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b_q2)        // output wire [4 : 0] Q
    );
cnt_5b inst_cnt_5b_3 (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_ce3),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b_q3)        // output wire [4 : 0] Q
    );	

    assign Reg_group_0_dout_sel = cnt_5b_q0;
    assign Reg_group_1_dout_sel = cnt_5b_q1;
    assign Reg_group_2_dout_sel = cnt_5b_q2;
    assign Reg_group_3_dout_sel = cnt_5b_q3;
	
Mux_32I1O_48b_dly inst_Reg_group_0_dout (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(Reg_group_0_dout_0),
	.din_1_i(Reg_group_0_dout_1),
	.din_2_i(Reg_group_0_dout_2),
	.din_3_i(Reg_group_0_dout_3),	
	.din_4_i(Reg_group_0_dout_4),
	.din_5_i(Reg_group_0_dout_5),
	.din_6_i(Reg_group_0_dout_6),
	.din_7_i(Reg_group_0_dout_7),	 
	.din_8_i(Reg_group_0_dout_8),
	.din_9_i(Reg_group_0_dout_9),
	.din_10_i(Reg_group_0_dout_10),
	.din_11_i(Reg_group_0_dout_11),	
	.din_12_i(Reg_group_0_dout_12),
	.din_13_i(Reg_group_0_dout_13),
	.din_14_i(Reg_group_0_dout_14),
	.din_15_i(Reg_group_0_dout_15),
	.din_16_i(Reg_group_0_dout_16),
	.din_17_i(Reg_group_0_dout_17),
	.din_18_i(Reg_group_0_dout_18),
	.din_19_i(Reg_group_0_dout_19),	
	.din_20_i(Reg_group_0_dout_20),
	.din_21_i(Reg_group_0_dout_21),
	.din_22_i(Reg_group_0_dout_22),
	.din_23_i(Reg_group_0_dout_23),	 
	.din_24_i(Reg_group_0_dout_24),
	.din_25_i(Reg_group_0_dout_25),
	.din_26_i(Reg_group_0_dout_26),
	.din_27_i(Reg_group_0_dout_27),	
	.din_28_i(Reg_group_0_dout_28),
	.din_29_i(Reg_group_0_dout_29),
	.din_30_i(Reg_group_0_dout_30),
	.din_31_i(Reg_group_0_dout_31),	
    .sel_i(Reg_group_0_dout_sel), 
    .dout_o(Reg_group_0_dout)
    );
Mux_32I1O_48b_dly inst_Reg_group_1_dout (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(Reg_group_1_dout_0),
	.din_1_i(Reg_group_1_dout_1),
	.din_2_i(Reg_group_1_dout_2),
	.din_3_i(Reg_group_1_dout_3),	
	.din_4_i(Reg_group_1_dout_4),
	.din_5_i(Reg_group_1_dout_5),
	.din_6_i(Reg_group_1_dout_6),
	.din_7_i(Reg_group_1_dout_7),	 
	.din_8_i(Reg_group_1_dout_8),
	.din_9_i(Reg_group_1_dout_9),
	.din_10_i(Reg_group_1_dout_10),
	.din_11_i(Reg_group_1_dout_11),	
	.din_12_i(Reg_group_1_dout_12),
	.din_13_i(Reg_group_1_dout_13),
	.din_14_i(Reg_group_1_dout_14),
	.din_15_i(Reg_group_1_dout_15),
	.din_16_i(Reg_group_1_dout_16),
	.din_17_i(Reg_group_1_dout_17),
	.din_18_i(Reg_group_1_dout_18),
	.din_19_i(Reg_group_1_dout_19),	
	.din_20_i(Reg_group_1_dout_20),
	.din_21_i(Reg_group_1_dout_21),
	.din_22_i(Reg_group_1_dout_22),
	.din_23_i(Reg_group_1_dout_23),	 
	.din_24_i(Reg_group_1_dout_24),
	.din_25_i(Reg_group_1_dout_25),
	.din_26_i(Reg_group_1_dout_26),
	.din_27_i(Reg_group_1_dout_27),	
	.din_28_i(Reg_group_1_dout_28),
	.din_29_i(Reg_group_1_dout_29),
	.din_30_i(Reg_group_1_dout_30),
	.din_31_i(Reg_group_1_dout_31),	
    .sel_i(Reg_group_1_dout_sel), 
    .dout_o(Reg_group_1_dout)
    );
Mux_32I1O_48b_dly inst_Reg_group_2_dout (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(Reg_group_2_dout_0),
	.din_1_i(Reg_group_2_dout_1),
	.din_2_i(Reg_group_2_dout_2),
	.din_3_i(Reg_group_2_dout_3),	
	.din_4_i(Reg_group_2_dout_4),
	.din_5_i(Reg_group_2_dout_5),
	.din_6_i(Reg_group_2_dout_6),
	.din_7_i(Reg_group_2_dout_7),	 
	.din_8_i(Reg_group_2_dout_8),
	.din_9_i(Reg_group_2_dout_9),
	.din_10_i(Reg_group_2_dout_10),
	.din_11_i(Reg_group_2_dout_11),	
	.din_12_i(Reg_group_2_dout_12),
	.din_13_i(Reg_group_2_dout_13),
	.din_14_i(Reg_group_2_dout_14),
	.din_15_i(Reg_group_2_dout_15),
	.din_16_i(Reg_group_2_dout_16),
	.din_17_i(Reg_group_2_dout_17),
	.din_18_i(Reg_group_2_dout_18),
	.din_19_i(Reg_group_2_dout_19),	
	.din_20_i(Reg_group_2_dout_20),
	.din_21_i(Reg_group_2_dout_21),
	.din_22_i(Reg_group_2_dout_22),
	.din_23_i(Reg_group_2_dout_23),	 
	.din_24_i(Reg_group_2_dout_24),
	.din_25_i(Reg_group_2_dout_25),
	.din_26_i(Reg_group_2_dout_26),
	.din_27_i(Reg_group_2_dout_27),	
	.din_28_i(Reg_group_2_dout_28),
	.din_29_i(Reg_group_2_dout_29),
	.din_30_i(Reg_group_2_dout_30),
	.din_31_i(Reg_group_2_dout_31),	
    .sel_i(Reg_group_2_dout_sel), 
    .dout_o(Reg_group_2_dout)
    );	
Mux_32I1O_48b_dly inst_Reg_group_3_dout (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.din_0_i(Reg_group_3_dout_0),
	.din_1_i(Reg_group_3_dout_1),
	.din_2_i(Reg_group_3_dout_2),
	.din_3_i(Reg_group_3_dout_3),	
	.din_4_i(Reg_group_3_dout_4),
	.din_5_i(Reg_group_3_dout_5),
	.din_6_i(Reg_group_3_dout_6),
	.din_7_i(Reg_group_3_dout_7),	 
	.din_8_i(Reg_group_3_dout_8),
	.din_9_i(Reg_group_3_dout_9),
	.din_10_i(Reg_group_3_dout_10),
	.din_11_i(Reg_group_3_dout_11),	
	.din_12_i(Reg_group_3_dout_12),
	.din_13_i(Reg_group_3_dout_13),
	.din_14_i(Reg_group_3_dout_14),
	.din_15_i(Reg_group_3_dout_15),
	.din_16_i(Reg_group_3_dout_16),
	.din_17_i(Reg_group_3_dout_17),
	.din_18_i(Reg_group_3_dout_18),
	.din_19_i(Reg_group_3_dout_19),	
	.din_20_i(Reg_group_3_dout_20),
	.din_21_i(Reg_group_3_dout_21),
	.din_22_i(Reg_group_3_dout_22),
	.din_23_i(Reg_group_3_dout_23),	 
	.din_24_i(Reg_group_3_dout_24),
	.din_25_i(Reg_group_3_dout_25),
	.din_26_i(Reg_group_3_dout_26),
	.din_27_i(Reg_group_3_dout_27),	
	.din_28_i(Reg_group_3_dout_28),
	.din_29_i(Reg_group_3_dout_29),
	.din_30_i(Reg_group_3_dout_30),
	.din_31_i(Reg_group_3_dout_31),	
    .sel_i(Reg_group_3_dout_sel), 
    .dout_o(Reg_group_3_dout)
    );

Floating_Cmp inst_Floating_Cmp_32 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_0_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_1_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_32_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_33 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_0_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_2_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_33_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_34 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_0_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_3_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_34_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_35 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_1_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_2_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_35_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_36 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_1_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_3_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_36_res)    // output wire [7 : 0] m_axis_result_tdata
    );
Floating_Cmp inst_Floating_Cmp_37 (
    .aclk(clk_i),                                  // input wire aclk
    .s_axis_a_tvalid(1'b1),            // input wire s_axis_a_tvalid
    .s_axis_a_tready(),            // output wire s_axis_a_tready
    .s_axis_a_tdata(Reg_group_2_dout[31:0]),              // input wire [31 : 0] s_axis_a_tdata
    .s_axis_b_tvalid(1'b1),            // input wire s_axis_b_tvalid
    .s_axis_b_tready(),            // output wire s_axis_b_tready
    .s_axis_b_tdata(Reg_group_3_dout[31:0]),              // input wire [31 : 0] s_axis_b_tdata
    .m_axis_result_tvalid(),  // output wire m_axis_result_tvalid
    .m_axis_result_tready(1'b1),  // input wire m_axis_result_tready
    .m_axis_result_tdata(Cmp_37_res)    // output wire [7 : 0] m_axis_result_tdata
    );

   RAM64X1S #(
      .INIT(64'b0101_0101_0000_0000_0000_0000_0000_0000_0101_0101_0000_0000_0000_1111_0000_1111), // Initial contents of RAM
      .IS_WCLK_INVERTED(1'b0)      // Specifies active high/low WCLK
   ) inst_Reg_group_dout_sel_b0 (
      .O(Reg_group_dout_sel[0]),        // 1-bit data output
      .A0(Cmp_32_res[0]),      // Address[0] input bit
      .A1(Cmp_33_res[0]),      // Address[1] input bit
      .A2(Cmp_34_res[0]),      // Address[2] input bit
      .A3(Cmp_35_res[0]),      // Address[3] input bit
      .A4(Cmp_36_res[0]),      // Address[4] input bit
      .A5(Cmp_37_res[0]),      // Address[5] input bit
      .D(1'b0),        // 1-bit data input
      .WCLK(clk_i),  // Write clock input
      .WE(1'b0)       // Write enable input
   );
   RAM64X1S #(
      .INIT(64'b0000_0000_0011_0011_0000_0000_0011_0011_0000_0000_0000_0000_0000_1111_0000_1111), // Initial contents of RAM
      .IS_WCLK_INVERTED(1'b0)      // Specifies active high/low WCLK
   ) inst_Reg_group_dout_sel_b1 (
      .O(Reg_group_dout_sel[1]),        // 1-bit data output
      .A0(Cmp_32_res[0]),      // Address[0] input bit
      .A1(Cmp_33_res[0]),      // Address[1] input bit
      .A2(Cmp_34_res[0]),      // Address[2] input bit
      .A3(Cmp_35_res[0]),      // Address[3] input bit
      .A4(Cmp_36_res[0]),      // Address[4] input bit
      .A5(Cmp_37_res[0]),      // Address[5] input bit
      .D(1'b0),        // 1-bit data input
      .WCLK(clk_i),  // Write clock input
      .WE(1'b0)       // Write enable input
   );

DLY_4_16b inst_Reg_group_0_dout_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_0_dout[47:32]),
	.out_o(Reg_group_0_dout_dly_4)
    );
DLY_4_16b inst_Reg_group_1_dout_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_1_dout[47:32]),
	.out_o(Reg_group_1_dout_dly_4)
    );
DLY_4_16b inst_Reg_group_2_dout_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_2_dout[47:32]),
	.out_o(Reg_group_2_dout_dly_4)
    );
DLY_4_16b inst_Reg_group_3_dout_dly_4 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_3_dout[47:32]),
	.out_o(Reg_group_3_dout_dly_4)
    );

DLY_1_2b inst_Reg_group_dout_sel_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_dout_sel),
	.out_o(Reg_group_dout_sel_dly_1)
    );

DLY_1_2b inst_Reg_group_dout_sel_dly_2 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(Reg_group_dout_sel_dly_1),
	.out_o(Reg_group_dout_sel_dly_2)
    );
	
Mux_4I1O_16b_dly inst_cluster_id_out (
    .clk_i(clk_i),
	.ce_i(1'b1),	
	.in_0_i(Reg_group_0_dout_dly_4),
	.in_1_i(Reg_group_1_dout_dly_4),
	.in_2_i(Reg_group_2_dout_dly_4),
	.in_3_i(Reg_group_3_dout_dly_4),
	.sel_i(Reg_group_dout_sel_dly_1),	 
	.out_o(cluster_id_o)	 
    );

cluster_filter_ctrl inst_cluster_filter_ctrl (
    .clk_i(clk_i),
	.rst_i(rst_i),
	.Nprobe_NUM_i(Nprobe_NUM_i),
	.filter_en_i(filter_en_i),
	.cnt_11b_q_is_thr_i(cnt_11b_q_is_thr),
	.Reg_group_dout_sel_i(Reg_group_dout_sel_dly_2),
    .cnt_11b_clr_o(cnt_11b_clr),	
	.cnt_2b_clr_o(cnt_2b_clr),
	.cnt_5b_clr_o(cnt_5b_clr),
	.cnt_5b_ce0_o(cnt_5b_ce0),
	.cnt_5b_ce1_o(cnt_5b_ce1),
	.cnt_5b_ce2_o(cnt_5b_ce2),
	.cnt_5b_ce3_o(cnt_5b_ce3),		
	.cluster_id_vld_o(cluster_id_vld_o),
	.filter_end_o(filter_end_o)
    );

endmodule
