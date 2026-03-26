//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Thu Dec 25 11:53:54 2025
//Host        : DESKTOP-4V7CTU6 running 64-bit major release  (build 9200)
//Command     : generate_target URAM_D4k_B64_16_wrapper.bd
//Design      : URAM_D4k_B64_16_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module URAM_D4k_B64_16_wrapper
   (BRAM_PORTA_0_addr,
    BRAM_PORTA_0_clk,
    BRAM_PORTA_0_din,
    BRAM_PORTA_0_dout,
    BRAM_PORTA_0_en,
    BRAM_PORTA_0_rst,
    BRAM_PORTA_0_we,
    BRAM_PORTB_0_addr,
    BRAM_PORTB_0_clk,
    BRAM_PORTB_0_din,
    BRAM_PORTB_0_dout,
    BRAM_PORTB_0_en,
    BRAM_PORTB_0_rst,
    BRAM_PORTB_0_we,
    regcea_0,
    regceb_0);
  input [11:0]BRAM_PORTA_0_addr;
  input BRAM_PORTA_0_clk;
  input [63:0]BRAM_PORTA_0_din;
  output [63:0]BRAM_PORTA_0_dout;
  input BRAM_PORTA_0_en;
  input BRAM_PORTA_0_rst;
  input [0:0]BRAM_PORTA_0_we;
  input [11:0]BRAM_PORTB_0_addr;
  input BRAM_PORTB_0_clk;
  input [63:0]BRAM_PORTB_0_din;
  output [63:0]BRAM_PORTB_0_dout;
  input BRAM_PORTB_0_en;
  input BRAM_PORTB_0_rst;
  input [0:0]BRAM_PORTB_0_we;
  input regcea_0;
  input regceb_0;

  wire [11:0]BRAM_PORTA_0_addr;
  wire BRAM_PORTA_0_clk;
  wire [63:0]BRAM_PORTA_0_din;
  wire [63:0]BRAM_PORTA_0_dout;
  wire BRAM_PORTA_0_en;
  wire BRAM_PORTA_0_rst;
  wire [0:0]BRAM_PORTA_0_we;
  wire [11:0]BRAM_PORTB_0_addr;
  wire BRAM_PORTB_0_clk;
  wire [63:0]BRAM_PORTB_0_din;
  wire [63:0]BRAM_PORTB_0_dout;
  wire BRAM_PORTB_0_en;
  wire BRAM_PORTB_0_rst;
  wire [0:0]BRAM_PORTB_0_we;
  wire regcea_0;
  wire regceb_0;

  URAM_D4k_B64_16 URAM_D4k_B64_16_i
       (.BRAM_PORTA_0_addr(BRAM_PORTA_0_addr),
        .BRAM_PORTA_0_clk(BRAM_PORTA_0_clk),
        .BRAM_PORTA_0_din(BRAM_PORTA_0_din),
        .BRAM_PORTA_0_dout(BRAM_PORTA_0_dout),
        .BRAM_PORTA_0_en(BRAM_PORTA_0_en),
        .BRAM_PORTA_0_rst(BRAM_PORTA_0_rst),
        .BRAM_PORTA_0_we(BRAM_PORTA_0_we),
        .BRAM_PORTB_0_addr(BRAM_PORTB_0_addr),
        .BRAM_PORTB_0_clk(BRAM_PORTB_0_clk),
        .BRAM_PORTB_0_din(BRAM_PORTB_0_din),
        .BRAM_PORTB_0_dout(BRAM_PORTB_0_dout),
        .BRAM_PORTB_0_en(BRAM_PORTB_0_en),
        .BRAM_PORTB_0_rst(BRAM_PORTB_0_rst),
        .BRAM_PORTB_0_we(BRAM_PORTB_0_we),
        .regcea_0(regcea_0),
        .regceb_0(regceb_0));
endmodule
