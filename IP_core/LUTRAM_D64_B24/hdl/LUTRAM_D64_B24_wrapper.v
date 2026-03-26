//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Fri Jan  9 16:48:45 2026
//Host        : DESKTOP-4V7CTU6 running 64-bit major release  (build 9200)
//Command     : generate_target LUTRAM_D64_B24_wrapper.bd
//Design      : LUTRAM_D64_B24_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module LUTRAM_D64_B24_wrapper
   (BRAM_PORTA_0_addr,
    BRAM_PORTA_0_clk,
    BRAM_PORTA_0_din,
    BRAM_PORTA_0_en,
    BRAM_PORTA_0_rst,
    BRAM_PORTA_0_we,
    BRAM_PORTB_0_addr,
    BRAM_PORTB_0_clk,
    BRAM_PORTB_0_dout,
    BRAM_PORTB_0_en,
    BRAM_PORTB_0_rst,
    regceb_0);
  input [5:0]BRAM_PORTA_0_addr;
  input BRAM_PORTA_0_clk;
  input [23:0]BRAM_PORTA_0_din;
  input BRAM_PORTA_0_en;
  input BRAM_PORTA_0_rst;
  input [0:0]BRAM_PORTA_0_we;
  input [5:0]BRAM_PORTB_0_addr;
  input BRAM_PORTB_0_clk;
  output [23:0]BRAM_PORTB_0_dout;
  input BRAM_PORTB_0_en;
  input BRAM_PORTB_0_rst;
  input regceb_0;

  wire [5:0]BRAM_PORTA_0_addr;
  wire BRAM_PORTA_0_clk;
  wire [23:0]BRAM_PORTA_0_din;
  wire BRAM_PORTA_0_en;
  wire BRAM_PORTA_0_rst;
  wire [0:0]BRAM_PORTA_0_we;
  wire [5:0]BRAM_PORTB_0_addr;
  wire BRAM_PORTB_0_clk;
  wire [23:0]BRAM_PORTB_0_dout;
  wire BRAM_PORTB_0_en;
  wire BRAM_PORTB_0_rst;
  wire regceb_0;

  LUTRAM_D64_B24 LUTRAM_D64_B24_i
       (.BRAM_PORTA_0_addr(BRAM_PORTA_0_addr),
        .BRAM_PORTA_0_clk(BRAM_PORTA_0_clk),
        .BRAM_PORTA_0_din(BRAM_PORTA_0_din),
        .BRAM_PORTA_0_en(BRAM_PORTA_0_en),
        .BRAM_PORTA_0_rst(BRAM_PORTA_0_rst),
        .BRAM_PORTA_0_we(BRAM_PORTA_0_we),
        .BRAM_PORTB_0_addr(BRAM_PORTB_0_addr),
        .BRAM_PORTB_0_clk(BRAM_PORTB_0_clk),
        .BRAM_PORTB_0_dout(BRAM_PORTB_0_dout),
        .BRAM_PORTB_0_en(BRAM_PORTB_0_en),
        .BRAM_PORTB_0_rst(BRAM_PORTB_0_rst),
        .regceb_0(regceb_0));
endmodule
