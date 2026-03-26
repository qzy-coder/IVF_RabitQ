//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Sat Feb  7 22:55:40 2026
//Host        : DESKTOP-4V7CTU6 running 64-bit major release  (build 9200)
//Command     : generate_target Async_FIFO_D512_B128_wrapper.bd
//Design      : Async_FIFO_D512_B128_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Async_FIFO_D512_B128_wrapper
   (FIFO_READ_0_empty,
    FIFO_READ_0_rd_data,
    FIFO_READ_0_rd_en,
    FIFO_WRITE_0_full,
    FIFO_WRITE_0_wr_data,
    FIFO_WRITE_0_wr_en,
    data_count_0,
    rd_clk_0,
    rd_rst_busy_0,
    rst_0,
    wr_clk_0,
    wr_rst_busy_0);
  output FIFO_READ_0_empty;
  output [31:0]FIFO_READ_0_rd_data;
  input FIFO_READ_0_rd_en;
  output FIFO_WRITE_0_full;
  input [31:0]FIFO_WRITE_0_wr_data;
  input FIFO_WRITE_0_wr_en;
  output [0:0]data_count_0;
  input rd_clk_0;
  output rd_rst_busy_0;
  input rst_0;
  input wr_clk_0;
  output wr_rst_busy_0;

  wire FIFO_READ_0_empty;
  wire [31:0]FIFO_READ_0_rd_data;
  wire FIFO_READ_0_rd_en;
  wire FIFO_WRITE_0_full;
  wire [31:0]FIFO_WRITE_0_wr_data;
  wire FIFO_WRITE_0_wr_en;
  wire [0:0]data_count_0;
  wire rd_clk_0;
  wire rd_rst_busy_0;
  wire rst_0;
  wire wr_clk_0;
  wire wr_rst_busy_0;

  Async_FIFO_D512_B128 Async_FIFO_D512_B128_i
       (.FIFO_READ_0_empty(FIFO_READ_0_empty),
        .FIFO_READ_0_rd_data(FIFO_READ_0_rd_data),
        .FIFO_READ_0_rd_en(FIFO_READ_0_rd_en),
        .FIFO_WRITE_0_full(FIFO_WRITE_0_full),
        .FIFO_WRITE_0_wr_data(FIFO_WRITE_0_wr_data),
        .FIFO_WRITE_0_wr_en(FIFO_WRITE_0_wr_en),
        .data_count_0(data_count_0),
        .rd_clk_0(rd_clk_0),
        .rd_rst_busy_0(rd_rst_busy_0),
        .rst_0(rst_0),
        .wr_clk_0(wr_clk_0),
        .wr_rst_busy_0(wr_rst_busy_0));
endmodule
