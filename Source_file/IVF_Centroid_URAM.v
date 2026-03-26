`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/06 14:46:01
// Design Name: 
// Module Name: IVF_Centroid_URAM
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
module IVF_Centroid_URAM(
    clk_i,
	rst_i,
	
	addr_i,
	data_i,
	data_o,
	wr_i
    );

    input  clk_i;
	input  rst_i;

	input  [10:0]   addr_i;
	input  [4095:0] data_i;
	output [4095:0] data_o;
	input  wr_i;    

    wire   [10:0]  BRAM_0_addr;
    wire   [127:0] BRAM_0_din;
    wire   [127:0] BRAM_0_dout;
    wire   BRAM_0_we;

    wire   [10:0]  BRAM_1_addr;
    wire   [127:0] BRAM_1_din;
    wire   [127:0] BRAM_1_dout;
    wire   BRAM_1_we;

    wire   [10:0]  BRAM_2_addr;
    wire   [127:0] BRAM_2_din;
    wire   [127:0] BRAM_2_dout;
    wire   BRAM_2_we;

    wire   [10:0]  BRAM_3_addr;
    wire   [127:0] BRAM_3_din;
    wire   [127:0] BRAM_3_dout;
    wire   BRAM_3_we;

    wire   [10:0]  BRAM_4_addr;
    wire   [127:0] BRAM_4_din;
    wire   [127:0] BRAM_4_dout;
    wire   BRAM_4_we;

    wire   [10:0]  BRAM_5_addr;
    wire   [127:0] BRAM_5_din;
    wire   [127:0] BRAM_5_dout;
    wire   BRAM_5_we;

    wire   [10:0]  BRAM_6_addr;
    wire   [127:0] BRAM_6_din;
    wire   [127:0] BRAM_6_dout;
    wire   BRAM_6_we;

    wire   [10:0]  BRAM_7_addr;
    wire   [127:0] BRAM_7_din;
    wire   [127:0] BRAM_7_dout;
    wire   BRAM_7_we;

    wire   [10:0]  BRAM_8_addr;
    wire   [127:0] BRAM_8_din;
    wire   [127:0] BRAM_8_dout;
    wire   BRAM_8_we;

    wire   [10:0]  BRAM_9_addr;
    wire   [127:0] BRAM_9_din;
    wire   [127:0] BRAM_9_dout;
    wire   BRAM_9_we;

    wire   [10:0]  BRAM_10_addr;
    wire   [127:0] BRAM_10_din;
    wire   [127:0] BRAM_10_dout;
    wire   BRAM_10_we;

    wire   [10:0]  BRAM_11_addr;
    wire   [127:0] BRAM_11_din;
    wire   [127:0] BRAM_11_dout;
    wire   BRAM_11_we;

    wire   [10:0]  BRAM_12_addr;
    wire   [127:0] BRAM_12_din;
    wire   [127:0] BRAM_12_dout;
    wire   BRAM_12_we;

    wire   [10:0]  BRAM_13_addr;
    wire   [127:0] BRAM_13_din;
    wire   [127:0] BRAM_13_dout;
    wire   BRAM_13_we;

    wire   [10:0]  BRAM_14_addr;
    wire   [127:0] BRAM_14_din;
    wire   [127:0] BRAM_14_dout;
    wire   BRAM_14_we;

    wire   [10:0]  BRAM_15_addr;
    wire   [127:0] BRAM_15_din;
    wire   [127:0] BRAM_15_dout;
    wire   BRAM_15_we;

    wire   [10:0]  BRAM_16_addr;
    wire   [127:0] BRAM_16_din;
    wire   [127:0] BRAM_16_dout;
    wire   BRAM_16_we;

    wire   [10:0]  BRAM_17_addr;
    wire   [127:0] BRAM_17_din;
    wire   [127:0] BRAM_17_dout;
    wire   BRAM_17_we;

    wire   [10:0]  BRAM_18_addr;
    wire   [127:0] BRAM_18_din;
    wire   [127:0] BRAM_18_dout;
    wire   BRAM_18_we;

    wire   [10:0]  BRAM_19_addr;
    wire   [127:0] BRAM_19_din;
    wire   [127:0] BRAM_19_dout;
    wire   BRAM_19_we;

    wire   [10:0]  BRAM_20_addr;
    wire   [127:0] BRAM_20_din;
    wire   [127:0] BRAM_20_dout;
    wire   BRAM_20_we;

    wire   [10:0]  BRAM_21_addr;
    wire   [127:0] BRAM_21_din;
    wire   [127:0] BRAM_21_dout;
    wire   BRAM_21_we;

    wire   [10:0]  BRAM_22_addr;
    wire   [127:0] BRAM_22_din;
    wire   [127:0] BRAM_22_dout;
    wire   BRAM_22_we;

    wire   [10:0]  BRAM_23_addr;
    wire   [127:0] BRAM_23_din;
    wire   [127:0] BRAM_23_dout;
    wire   BRAM_23_we;

    wire   [10:0]  BRAM_24_addr;
    wire   [127:0] BRAM_24_din;
    wire   [127:0] BRAM_24_dout;
    wire   BRAM_24_we;

    wire   [10:0]  BRAM_25_addr;
    wire   [127:0] BRAM_25_din;
    wire   [127:0] BRAM_25_dout;
    wire   BRAM_25_we;

    wire   [10:0]  BRAM_26_addr;
    wire   [127:0] BRAM_26_din;
    wire   [127:0] BRAM_26_dout;
    wire   BRAM_26_we;

    wire   [10:0]  BRAM_27_addr;
    wire   [127:0] BRAM_27_din;
    wire   [127:0] BRAM_27_dout;
    wire   BRAM_27_we;

    wire   [10:0]  BRAM_28_addr;
    wire   [127:0] BRAM_28_din;
    wire   [127:0] BRAM_28_dout;
    wire   BRAM_28_we;

    wire   [10:0]  BRAM_29_addr;
    wire   [127:0] BRAM_29_din;
    wire   [127:0] BRAM_29_dout;
    wire   BRAM_29_we;

    wire   [10:0]  BRAM_30_addr;
    wire   [127:0] BRAM_30_din;
    wire   [127:0] BRAM_30_dout;
    wire   BRAM_30_we;

    wire   [10:0]  BRAM_31_addr;
    wire   [127:0] BRAM_31_din;
    wire   [127:0] BRAM_31_dout;
    wire   BRAM_31_we;

    assign BRAM_0_addr = addr_i;
    assign BRAM_0_din = data_i[127:0];
    assign BRAM_0_we = wr_i;

    assign BRAM_1_addr = addr_i;
    assign BRAM_1_din = data_i[255:128];
    assign BRAM_1_we = wr_i;

    assign BRAM_2_addr = addr_i;
    assign BRAM_2_din = data_i[383:256];
    assign BRAM_2_we = wr_i;

    assign BRAM_3_addr = addr_i;
    assign BRAM_3_din = data_i[511:384];
    assign BRAM_3_we = wr_i;

    assign BRAM_4_addr = addr_i;
    assign BRAM_4_din = data_i[639:512];
    assign BRAM_4_we = wr_i;

    assign BRAM_5_addr = addr_i;
    assign BRAM_5_din = data_i[767:640];
    assign BRAM_5_we = wr_i;

    assign BRAM_6_addr = addr_i;
    assign BRAM_6_din = data_i[895:768];
    assign BRAM_6_we = wr_i;

    assign BRAM_7_addr = addr_i;
    assign BRAM_7_din = data_i[1023:896];
    assign BRAM_7_we = wr_i;

    assign BRAM_8_addr = addr_i;
    assign BRAM_8_din = data_i[1151:1024];
    assign BRAM_8_we = wr_i;

    assign BRAM_9_addr = addr_i;
    assign BRAM_9_din = data_i[1279:1152];
    assign BRAM_9_we = wr_i;

    assign BRAM_10_addr = addr_i;
    assign BRAM_10_din = data_i[1407:1280];
    assign BRAM_10_we = wr_i;

    assign BRAM_11_addr = addr_i;
    assign BRAM_11_din = data_i[1535:1408];
    assign BRAM_11_we = wr_i;

    assign BRAM_12_addr = addr_i;
    assign BRAM_12_din = data_i[1663:1536];
    assign BRAM_12_we = wr_i;

    assign BRAM_13_addr = addr_i;
    assign BRAM_13_din = data_i[1791:1664];
    assign BRAM_13_we = wr_i;

    assign BRAM_14_addr = addr_i;
    assign BRAM_14_din = data_i[1919:1792];
    assign BRAM_14_we = wr_i;

    assign BRAM_15_addr = addr_i;
    assign BRAM_15_din = data_i[2047:1920];
    assign BRAM_15_we = wr_i;

    assign BRAM_16_addr = addr_i;
    assign BRAM_16_din = data_i[2175:2048];
    assign BRAM_16_we = wr_i;

    assign BRAM_17_addr = addr_i;
    assign BRAM_17_din = data_i[2303:2176];
    assign BRAM_17_we = wr_i;

    assign BRAM_18_addr = addr_i;
    assign BRAM_18_din = data_i[2431:2304];
    assign BRAM_18_we = wr_i;

    assign BRAM_19_addr = addr_i;
    assign BRAM_19_din = data_i[2559:2432];
    assign BRAM_19_we = wr_i;

    assign BRAM_20_addr = addr_i;
    assign BRAM_20_din = data_i[2687:2560];
    assign BRAM_20_we = wr_i;

    assign BRAM_21_addr = addr_i;
    assign BRAM_21_din = data_i[2815:2688];
    assign BRAM_21_we = wr_i;

    assign BRAM_22_addr = addr_i;
    assign BRAM_22_din = data_i[2943:2816];
    assign BRAM_22_we = wr_i;

    assign BRAM_23_addr = addr_i;
    assign BRAM_23_din = data_i[3071:2944];
    assign BRAM_23_we = wr_i;

    assign BRAM_24_addr = addr_i;
    assign BRAM_24_din = data_i[3199:3072];
    assign BRAM_24_we = wr_i;

    assign BRAM_25_addr = addr_i;
    assign BRAM_25_din = data_i[3327:3200];
    assign BRAM_25_we = wr_i;

    assign BRAM_26_addr = addr_i;
    assign BRAM_26_din = data_i[3455:3328];
    assign BRAM_26_we = wr_i;

    assign BRAM_27_addr = addr_i;
    assign BRAM_27_din = data_i[3583:3456];
    assign BRAM_27_we = wr_i;

    assign BRAM_28_addr = addr_i;
    assign BRAM_28_din = data_i[3711:3584];
    assign BRAM_28_we = wr_i;

    assign BRAM_29_addr = addr_i;
    assign BRAM_29_din = data_i[3839:3712];
    assign BRAM_29_we = wr_i;

    assign BRAM_30_addr = addr_i;
    assign BRAM_30_din = data_i[3967:3840];
    assign BRAM_30_we = wr_i;

    assign BRAM_31_addr = addr_i;
    assign BRAM_31_din = data_i[4095:3968];
    assign BRAM_31_we = wr_i;
	
	assign data_o = {BRAM_31_dout,BRAM_30_dout,BRAM_29_dout,BRAM_28_dout,BRAM_27_dout,BRAM_26_dout,BRAM_25_dout,BRAM_24_dout,
	                 BRAM_23_dout,BRAM_22_dout,BRAM_21_dout,BRAM_20_dout,BRAM_19_dout,BRAM_18_dout,BRAM_17_dout,BRAM_16_dout,
					 BRAM_15_dout,BRAM_14_dout,BRAM_13_dout,BRAM_12_dout,BRAM_11_dout,BRAM_10_dout,BRAM_9_dout, BRAM_8_dout,
					 BRAM_7_dout, BRAM_6_dout, BRAM_5_dout, BRAM_4_dout, BRAM_3_dout, BRAM_2_dout, BRAM_1_dout, BRAM_0_dout};
	
URAM_D4k_B64_0_wrapper inst_URAM_D4k_B64_0 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_0_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_0_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_0_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_0_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_0_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_0_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_0_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_0_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_1_wrapper inst_URAM_D4k_B64_1 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_1_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_1_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_1_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_1_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_1_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_1_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_1_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_1_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_2_wrapper inst_URAM_D4k_B64_2 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_2_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_2_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_2_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_2_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_2_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_2_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_2_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_2_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_3_wrapper inst_URAM_D4k_B64_3 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_3_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_3_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_3_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_3_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_3_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_3_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_3_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_3_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_4_wrapper inst_URAM_D4k_B64_4 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_4_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_4_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_4_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_4_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_4_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_4_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_4_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_4_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_5_wrapper inst_URAM_D4k_B64_5 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_5_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_5_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_5_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_5_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_5_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_5_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_5_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_5_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_6_wrapper inst_URAM_D4k_B64_6 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_6_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_6_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_6_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_6_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_6_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_6_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_6_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_6_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_7_wrapper inst_URAM_D4k_B64_7 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_7_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_7_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_7_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_7_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_7_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_7_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_7_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_7_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_8_wrapper inst_URAM_D4k_B64_8 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_8_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_8_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_8_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_8_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_8_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_8_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_8_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_8_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_9_wrapper inst_URAM_D4k_B64_9 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_9_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_9_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_9_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_9_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_9_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_9_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_9_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_9_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_10_wrapper inst_URAM_D4k_B64_10 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_10_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_10_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_10_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_10_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_10_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_10_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_10_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_10_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_11_wrapper inst_URAM_D4k_B64_11 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_11_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_11_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_11_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_11_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_11_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_11_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_11_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_11_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_12_wrapper inst_URAM_D4k_B64_12 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_12_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_12_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_12_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_12_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_12_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_12_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_12_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_12_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_13_wrapper inst_URAM_D4k_B64_13 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_13_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_13_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_13_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_13_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_13_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_13_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_13_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_13_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_14_wrapper inst_URAM_D4k_B64_14 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_14_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_14_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_14_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_14_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_14_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_14_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_14_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_14_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_15_wrapper inst_URAM_D4k_B64_15 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_15_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_15_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_15_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_15_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_15_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_15_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_15_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_15_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_16_wrapper inst_URAM_D4k_B64_16 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_16_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_16_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_16_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_16_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_16_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_16_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_16_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_16_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_17_wrapper inst_URAM_D4k_B64_17 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_17_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_17_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_17_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_17_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_17_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_17_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_17_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_17_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_18_wrapper inst_URAM_D4k_B64_18 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_18_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_18_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_18_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_18_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_18_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_18_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_18_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_18_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_19_wrapper inst_URAM_D4k_B64_19 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_19_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_19_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_19_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_19_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_19_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_19_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_19_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_19_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_20_wrapper inst_URAM_D4k_B64_20 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_20_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_20_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_20_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_20_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_20_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_20_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_20_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_20_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_21_wrapper inst_URAM_D4k_B64_21 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_21_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_21_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_21_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_21_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_21_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_21_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_21_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_21_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_22_wrapper inst_URAM_D4k_B64_22 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_22_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_22_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_22_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_22_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_22_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_22_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_22_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_22_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_23_wrapper inst_URAM_D4k_B64_23 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_23_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_23_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_23_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_23_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_23_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_23_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_23_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_23_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_24_wrapper inst_URAM_D4k_B64_24 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_24_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_24_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_24_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_24_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_24_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_24_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_24_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_24_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_25_wrapper inst_URAM_D4k_B64_25 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_25_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_25_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_25_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_25_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_25_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_25_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_25_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_25_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_26_wrapper inst_URAM_D4k_B64_26 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_26_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_26_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_26_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_26_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_26_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_26_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_26_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_26_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_27_wrapper inst_URAM_D4k_B64_27 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_27_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_27_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_27_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_27_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_27_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_27_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_27_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_27_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_28_wrapper inst_URAM_D4k_B64_28 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_28_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_28_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_28_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_28_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_28_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_28_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_28_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_28_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_29_wrapper inst_URAM_D4k_B64_29 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_29_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_29_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_29_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_29_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_29_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_29_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_29_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_29_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_30_wrapper inst_URAM_D4k_B64_30 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_30_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_30_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_30_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_30_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_30_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_30_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_30_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_30_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	

URAM_D4k_B64_31_wrapper inst_URAM_D4k_B64_31 (
    .BRAM_PORTA_0_addr({1'b0,BRAM_31_addr}),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(BRAM_31_din[63:0]),
    .BRAM_PORTA_0_dout(BRAM_31_dout[63:0]),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(BRAM_31_we),
    .BRAM_PORTB_0_addr({1'b1,BRAM_31_addr}),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_din(BRAM_31_din[127:64]),
    .BRAM_PORTB_0_dout(BRAM_31_dout[127:64]),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .BRAM_PORTB_0_we(BRAM_31_we),
    .regcea_0(1'b1),
    .regceb_0(1'b1)
	);	
	
endmodule
