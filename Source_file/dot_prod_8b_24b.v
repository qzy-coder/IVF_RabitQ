`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/01 22:07:49
// Design Name: 
// Module Name: dot_prod_8b_24b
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
module dot_prod_8b_24b(
    clk_i,
	rst_i,
	ce_i,
	
    cnt_thr_i,
	long_vld_i,
	long_code_i,
	quant_query_i,
	
	dot_prod_o	
    );

    input  clk_i;
	input  rst_i;
	input  ce_i;
	
	input  [7:0] cnt_thr_i;
	input  long_vld_i;
	input  [127:0] long_code_i;
	input  [3071:0] quant_query_i;
	
	output [37:0] dot_prod_o;

    wire   [127:0] long_code_dly_1;

    wire   [2:0]  mul_ain_sel;

    wire   [23:0] mul_ain_0;
    wire   [23:0] mul_ain_1;
    wire   [23:0] mul_ain_2;
    wire   [23:0] mul_ain_3;
    wire   [23:0] mul_ain_4;
    wire   [23:0] mul_ain_5;
    wire   [23:0] mul_ain_6;
    wire   [23:0] mul_ain_7;
    wire   [23:0] mul_ain_8;
    wire   [23:0] mul_ain_9;
    wire   [23:0] mul_ain_10;
    wire   [23:0] mul_ain_11;
    wire   [23:0] mul_ain_12;
    wire   [23:0] mul_ain_13;
    wire   [23:0] mul_ain_14;
    wire   [23:0] mul_ain_15;

    wire   [23:0] mul_ain_1_dly_1;
    wire   [23:0] mul_ain_2_dly_2;
    wire   [23:0] mul_ain_3_dly_3;
    wire   [23:0] mul_ain_4_dly_4;
    wire   [23:0] mul_ain_5_dly_5;
    wire   [23:0] mul_ain_6_dly_6;
    wire   [23:0] mul_ain_7_dly_7;
    wire   [23:0] mul_ain_8_dly_8;
    wire   [23:0] mul_ain_9_dly_9;
    wire   [23:0] mul_ain_10_dly_10;
    wire   [23:0] mul_ain_11_dly_11;
    wire   [23:0] mul_ain_12_dly_12;
    wire   [23:0] mul_ain_13_dly_13;
    wire   [23:0] mul_ain_14_dly_14;
    wire   [23:0] mul_ain_15_dly_15;

    wire   [7:0]  mul_bin_1_dly_1;
    wire   [7:0]  mul_bin_2_dly_2;
    wire   [7:0]  mul_bin_3_dly_3;
    wire   [7:0]  mul_bin_4_dly_4;
    wire   [7:0]  mul_bin_5_dly_5;
    wire   [7:0]  mul_bin_6_dly_6;
    wire   [7:0]  mul_bin_7_dly_7;
    wire   [7:0]  mul_bin_8_dly_8;
    wire   [7:0]  mul_bin_9_dly_9;
    wire   [7:0]  mul_bin_10_dly_10;
    wire   [7:0]  mul_bin_11_dly_11;
    wire   [7:0]  mul_bin_12_dly_12;
    wire   [7:0]  mul_bin_13_dly_13;
    wire   [7:0]  mul_bin_14_dly_14;
    wire   [7:0]  mul_bin_15_dly_15;

    wire   [48:0] mul_add_0_prod;
    wire   [48:0] mul_add_1_prod;
    wire   [48:0] mul_add_2_prod;
    wire   [48:0] mul_add_3_prod;
    wire   [48:0] mul_add_4_prod;
    wire   [48:0] mul_add_5_prod;
    wire   [48:0] mul_add_6_prod;
    wire   [48:0] mul_add_7_prod;
    wire   [48:0] mul_add_8_prod;
    wire   [48:0] mul_add_9_prod;
    wire   [48:0] mul_add_10_prod;    
	wire   [48:0] mul_add_11_prod;	
    wire   [48:0] mul_add_12_prod;
    wire   [48:0] mul_add_13_prod;
    wire   [48:0] mul_add_14_prod;    
	wire   [48:0] mul_add_15_prod;	

    wire   [7:0] cnt_8b_q;


cnt_8b inst_cnt_8b (
    .CLK(clk_i),    // input wire CLK
    .CE(long_vld_i),      // input wire CE
    .SCLR(rst_i | (cnt_8b_q == cnt_thr_i)),  // input wire SCLR
    .Q(cnt_8b_q)        // output wire [7 : 0] Q
    );

    assign mul_ain_sel = cnt_8b_q[2:0];

DLY_1_128b inst_long_code_dly_1 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_i(long_code_i),
	.out_o(long_code_dly_1)
    );
	
Mux_8I1O_24b_dly inst_mul_ain_0 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[23:0]),
	.in_1_i(quant_query_i[407:384]),
	.in_2_i(quant_query_i[791:768]),
	.in_3_i(quant_query_i[1175:1152]),
	.in_4_i(quant_query_i[1559:1536]),
	.in_5_i(quant_query_i[1943:1920]),
	.in_6_i(quant_query_i[2327:2304]),
	.in_7_i(quant_query_i[2711:2688]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_0)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_1 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[47:24]),
	.in_1_i(quant_query_i[431:408]),
	.in_2_i(quant_query_i[815:792]),
	.in_3_i(quant_query_i[1199:1176]),
	.in_4_i(quant_query_i[1583:1560]),
	.in_5_i(quant_query_i[1967:1944]),
	.in_6_i(quant_query_i[2351:2328]),
	.in_7_i(quant_query_i[2735:2712]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_1)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_2 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[71:48]),
	.in_1_i(quant_query_i[455:432]),
	.in_2_i(quant_query_i[839:816]),
	.in_3_i(quant_query_i[1223:1200]),
	.in_4_i(quant_query_i[1607:1584]),
	.in_5_i(quant_query_i[1991:1968]),
	.in_6_i(quant_query_i[2375:2352]),
	.in_7_i(quant_query_i[2759:2736]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_2)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_3 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[95:72]),
	.in_1_i(quant_query_i[479:456]),
	.in_2_i(quant_query_i[863:840]),
	.in_3_i(quant_query_i[1247:1224]),
	.in_4_i(quant_query_i[1631:1608]),
	.in_5_i(quant_query_i[2015:1992]),
	.in_6_i(quant_query_i[2399:2376]),
	.in_7_i(quant_query_i[2783:2760]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_3)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_4 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[119:96]),
	.in_1_i(quant_query_i[503:480]),
	.in_2_i(quant_query_i[887:864]),
	.in_3_i(quant_query_i[1271:1248]),
	.in_4_i(quant_query_i[1655:1632]),
	.in_5_i(quant_query_i[2039:2016]),
	.in_6_i(quant_query_i[2423:2400]),
	.in_7_i(quant_query_i[2807:2784]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_4)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_5 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[143:120]),
	.in_1_i(quant_query_i[527:504]),
	.in_2_i(quant_query_i[911:888]),
	.in_3_i(quant_query_i[1295:1272]),
	.in_4_i(quant_query_i[1679:1656]),
	.in_5_i(quant_query_i[2063:2040]),
	.in_6_i(quant_query_i[2447:2424]),
	.in_7_i(quant_query_i[2831:2808]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_5)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_6 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[167:144]),
	.in_1_i(quant_query_i[551:528]),
	.in_2_i(quant_query_i[935:912]),
	.in_3_i(quant_query_i[1319:1296]),
	.in_4_i(quant_query_i[1703:1680]),
	.in_5_i(quant_query_i[2087:2064]),
	.in_6_i(quant_query_i[2471:2448]),
	.in_7_i(quant_query_i[2855:2832]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_6)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_7 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[191:168]),
	.in_1_i(quant_query_i[575:552]),
	.in_2_i(quant_query_i[959:936]),
	.in_3_i(quant_query_i[1343:1320]),
	.in_4_i(quant_query_i[1727:1704]),
	.in_5_i(quant_query_i[2111:2088]),
	.in_6_i(quant_query_i[2495:2472]),
	.in_7_i(quant_query_i[2879:2856]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_7)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_8 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[215:192]),
	.in_1_i(quant_query_i[599:576]),
	.in_2_i(quant_query_i[983:960]),
	.in_3_i(quant_query_i[1367:1344]),
	.in_4_i(quant_query_i[1751:1728]),
	.in_5_i(quant_query_i[2135:2112]),
	.in_6_i(quant_query_i[2519:2496]),
	.in_7_i(quant_query_i[2903:2880]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_8)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_9 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[239:216]),
	.in_1_i(quant_query_i[623:600]),
	.in_2_i(quant_query_i[1007:984]),
	.in_3_i(quant_query_i[1391:1368]),
	.in_4_i(quant_query_i[1775:1752]),
	.in_5_i(quant_query_i[2159:2136]),
	.in_6_i(quant_query_i[2543:2520]),
	.in_7_i(quant_query_i[2927:2904]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_9)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_10 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[263:240]),
	.in_1_i(quant_query_i[647:624]),
	.in_2_i(quant_query_i[1031:1008]),
	.in_3_i(quant_query_i[1415:1392]),
	.in_4_i(quant_query_i[1799:1776]),
	.in_5_i(quant_query_i[2183:2160]),
	.in_6_i(quant_query_i[2567:2544]),
	.in_7_i(quant_query_i[2951:2928]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_10)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_11 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[287:264]),
	.in_1_i(quant_query_i[671:648]),
	.in_2_i(quant_query_i[1055:1032]),
	.in_3_i(quant_query_i[1439:1416]),
	.in_4_i(quant_query_i[1823:1800]),
	.in_5_i(quant_query_i[2207:2184]),
	.in_6_i(quant_query_i[2591:2568]),
	.in_7_i(quant_query_i[2975:2952]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_11)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_12 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[311:288]),
	.in_1_i(quant_query_i[695:672]),
	.in_2_i(quant_query_i[1079:1056]),
	.in_3_i(quant_query_i[1463:1440]),
	.in_4_i(quant_query_i[1847:1824]),
	.in_5_i(quant_query_i[2231:2208]),
	.in_6_i(quant_query_i[2615:2592]),
	.in_7_i(quant_query_i[2999:2976]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_12)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_13 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[335:312]),
	.in_1_i(quant_query_i[719:696]),
	.in_2_i(quant_query_i[1103:1080]),
	.in_3_i(quant_query_i[1487:1464]),
	.in_4_i(quant_query_i[1871:1848]),
	.in_5_i(quant_query_i[2255:2232]),
	.in_6_i(quant_query_i[2639:2616]),
	.in_7_i(quant_query_i[3023:3000]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_13)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_14 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[359:336]),
	.in_1_i(quant_query_i[743:720]),
	.in_2_i(quant_query_i[1127:1104]),
	.in_3_i(quant_query_i[1511:1488]),
	.in_4_i(quant_query_i[1895:1872]),
	.in_5_i(quant_query_i[2279:2256]),
	.in_6_i(quant_query_i[2663:2640]),
	.in_7_i(quant_query_i[3047:3024]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_14)	 
    );
Mux_8I1O_24b_dly inst_mul_ain_15 (
    .clk_i(clk_i),
	.ce_i(ce_i),
	.in_0_i(quant_query_i[383:360]),
	.in_1_i(quant_query_i[767:744]),
	.in_2_i(quant_query_i[1151:1128]),
	.in_3_i(quant_query_i[1535:1512]),
	.in_4_i(quant_query_i[1919:1896]),
	.in_5_i(quant_query_i[2303:2280]),
	.in_6_i(quant_query_i[2687:2664]),
	.in_7_i(quant_query_i[3071:3048]),	 
	.sel_i(mul_ain_sel),
	.out_o(mul_ain_15)	 
    );

DLY_1_24b inst_mul_ain_1_dly_1 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_1),
	.out_o(mul_ain_1_dly_1)
    );
DLY_2_24b inst_mul_ain_2_dly_2 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_2),
	.out_o(mul_ain_2_dly_2)
    );
DLY_3_24b inst_mul_ain_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_3),
	.out_o(mul_ain_3_dly_3)
    );
DLY_4_24b inst_mul_ain_4_dly_4 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_4),
	.out_o(mul_ain_4_dly_4)
    );
DLY_5_24b inst_mul_ain_5_dly_5 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_5),
	.out_o(mul_ain_5_dly_5)
    );
DLY_6_24b inst_mul_ain_6_dly_6 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_6),
	.out_o(mul_ain_6_dly_6)
    );
DLY_7_24b inst_mul_ain_7_dly_7 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_7),
	.out_o(mul_ain_7_dly_7)
    );
DLY_8_24b inst_mul_ain_8_dly_8 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_8),
	.out_o(mul_ain_8_dly_8)
    );
DLY_9_24b inst_mul_ain_9_dly_9 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_9),
	.out_o(mul_ain_9_dly_9)
    );
DLY_10_24b inst_mul_ain_10_dly_10 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_10),
	.out_o(mul_ain_10_dly_10)
    );
DLY_11_24b inst_mul_ain_11_dly_11 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_11),
	.out_o(mul_ain_11_dly_11)
    );
DLY_12_24b inst_mul_ain_12_dly_12 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_12),
	.out_o(mul_ain_12_dly_12)
    );
DLY_13_24b inst_mul_ain_13_dly_13 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_13),
	.out_o(mul_ain_13_dly_13)
    );
DLY_14_24b inst_mul_ain_14_dly_14 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_14),
	.out_o(mul_ain_14_dly_14)
    );
DLY_15_24b inst_mul_ain_15_dly_15 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(mul_ain_15),
	.out_o(mul_ain_15_dly_15)
    );

DLY_1_8b inst_mul_bin_1_dly_1 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[15:8]),
	.out_o(mul_bin_1_dly_1)
    );
DLY_2_8b inst_mul_bin_2_dly_2 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[23:16]),
	.out_o(mul_bin_2_dly_2)
    );
DLY_3_8b inst_mul_bin_3_dly_3 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[31:24]),
	.out_o(mul_bin_3_dly_3)
    );
DLY_4_8b inst_mul_bin_4_dly_4 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[39:32]),
	.out_o(mul_bin_4_dly_4)
    );
DLY_5_8b inst_mul_bin_5_dly_5 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[47:40]),
	.out_o(mul_bin_5_dly_5)
    );
DLY_6_8b inst_mul_bin_6_dly_6 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[55:48]),
	.out_o(mul_bin_6_dly_6)
    );
DLY_7_8b inst_mul_bin_7_dly_7 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[63:56]),
	.out_o(mul_bin_7_dly_7)
    );
DLY_8_8b inst_mul_bin_8_dly_8 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[71:64]),
	.out_o(mul_bin_8_dly_8)
    );
DLY_9_8b inst_mul_bin_9_dly_9 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[79:72]),
	.out_o(mul_bin_9_dly_9)
    );
DLY_10_8b inst_mul_bin_10_dly_10 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[87:80]),
	.out_o(mul_bin_10_dly_10)
    );
DLY_11_8b inst_mul_bin_11_dly_11 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[95:88]),
	.out_o(mul_bin_11_dly_11)
    );
DLY_12_8b inst_mul_bin_12_dly_12 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[103:96]),
	.out_o(mul_bin_12_dly_12)
    );
DLY_13_8b inst_mul_bin_13_dly_13 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[111:104]),
	.out_o(mul_bin_13_dly_13)
    );
DLY_14_8b inst_mul_bin_14_dly_14 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[119:112]),
	.out_o(mul_bin_14_dly_14)
    );
DLY_15_8b inst_mul_bin_15_dly_15 (
    .clk_i(clk_i),
	.ce_i(ce_i), 
	.in_i(long_code_dly_1[127:120]),
	.out_o(mul_bin_15_dly_15)
    );
	
Mul_Add_27b_18b inst_mul_add_0 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_0[23],mul_ain_0[23],mul_ain_0[23],mul_ain_0}),      // input wire [26 : 0] A
    .B({10'h000,long_code_dly_1[7:0]}),      // input wire [17 : 0] B
    .C(48'h0000_0000_0000),      // input wire [47 : 0] C
    .P(mul_add_0_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_1 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_1_dly_1[23],mul_ain_1_dly_1[23],mul_ain_1_dly_1[23],mul_ain_1_dly_1}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_1_dly_1}),      // input wire [17 : 0] B
    .C(mul_add_0_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_1_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_2 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_2_dly_2[23],mul_ain_2_dly_2[23],mul_ain_2_dly_2[23],mul_ain_2_dly_2}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_2_dly_2}),      // input wire [17 : 0] B
    .C(mul_add_1_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_2_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_3 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_3_dly_3[23],mul_ain_3_dly_3[23],mul_ain_3_dly_3[23],mul_ain_3_dly_3}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_3_dly_3}),      // input wire [17 : 0] B
    .C(mul_add_2_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_3_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_4 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_4_dly_4[23],mul_ain_4_dly_4[23],mul_ain_4_dly_4[23],mul_ain_4_dly_4}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_4_dly_4}),      // input wire [17 : 0] B
    .C(mul_add_3_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_4_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_5 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_5_dly_5[23],mul_ain_5_dly_5[23],mul_ain_5_dly_5[23],mul_ain_5_dly_5}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_5_dly_5}),      // input wire [17 : 0] B
    .C(mul_add_4_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_5_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_6 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_6_dly_6[23],mul_ain_6_dly_6[23],mul_ain_6_dly_6[23],mul_ain_6_dly_6}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_6_dly_6}),      // input wire [17 : 0] B
    .C(mul_add_5_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_6_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_7 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_7_dly_7[23],mul_ain_7_dly_7[23],mul_ain_7_dly_7[23],mul_ain_7_dly_7}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_7_dly_7}),      // input wire [17 : 0] B
    .C(mul_add_6_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_7_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_8 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_8_dly_8[23],mul_ain_8_dly_8[23],mul_ain_8_dly_8[23],mul_ain_8_dly_8}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_8_dly_8}),      // input wire [17 : 0] B
    .C(mul_add_7_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_8_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_9 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_9_dly_9[23],mul_ain_9_dly_9[23],mul_ain_9_dly_9[23],mul_ain_9_dly_9}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_9_dly_9}),      // input wire [17 : 0] B
    .C(mul_add_8_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_9_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_10 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_10_dly_10[23],mul_ain_10_dly_10[23],mul_ain_10_dly_10[23],mul_ain_10_dly_10}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_10_dly_10}),      // input wire [17 : 0] B
    .C(mul_add_9_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_10_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_11 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_11_dly_11[23],mul_ain_11_dly_11[23],mul_ain_11_dly_11[23],mul_ain_11_dly_11}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_11_dly_11}),      // input wire [17 : 0] B
    .C(mul_add_10_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_11_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_12 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_12_dly_12[23],mul_ain_12_dly_12[23],mul_ain_12_dly_12[23],mul_ain_12_dly_12}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_12_dly_12}),      // input wire [17 : 0] B
    .C(mul_add_11_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_12_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_13 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_13_dly_13[23],mul_ain_13_dly_13[23],mul_ain_13_dly_13[23],mul_ain_13_dly_13}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_13_dly_13}),      // input wire [17 : 0] B
    .C(mul_add_12_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_13_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_14 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_14_dly_14[23],mul_ain_14_dly_14[23],mul_ain_14_dly_14[23],mul_ain_14_dly_14}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_14_dly_14}),      // input wire [17 : 0] B
    .C(mul_add_13_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_14_prod)      // output wire [48 : 0] P
    );
Mul_Add_27b_18b inst_mul_add_15 (
    .CLK(clk_i),  // input wire CLK
    .A({mul_ain_15_dly_15[23],mul_ain_15_dly_15[23],mul_ain_15_dly_15[23],mul_ain_15_dly_15}),      // input wire [26 : 0] A
    .B({10'h000,mul_bin_15_dly_15}),      // input wire [17 : 0] B
    .C(mul_add_14_prod[47:0]),      // input wire [47 : 0] C
    .P(mul_add_15_prod)      // output wire [48 : 0] P
    );

	assign dot_prod_o = mul_add_15_prod[37:0];
	
endmodule
