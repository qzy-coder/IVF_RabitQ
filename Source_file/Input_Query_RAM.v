`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/07 12:13:45
// Design Name: 
// Module Name: Input_Query_RAM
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
module Input_Query_RAM(
    clk_i,
	rst_i,
	
	rd_addr_i,
	wr_addr_i,
	data_i,
	data_o,
	wr_i
    );

    input  clk_i;
	input  rst_i;

	input  [8:0]    rd_addr_i;
	input  [8:0]    wr_addr_i;
	input  [4095:0] data_i;
	output [4095:0] data_o;
	input  wr_i;    

BRAM_D512_B4096_wrapper inst_BRAM_D512_B4096 (
    .BRAM_PORTA_0_addr(wr_addr_i),
    .BRAM_PORTA_0_clk(clk_i),
    .BRAM_PORTA_0_din(data_i),
    .BRAM_PORTA_0_en(1'b1),
    .BRAM_PORTA_0_rst(rst_i),
    .BRAM_PORTA_0_we(wr_i),
    .BRAM_PORTB_0_addr(rd_addr_i),
    .BRAM_PORTB_0_clk(clk_i),
    .BRAM_PORTB_0_dout(data_o),
    .BRAM_PORTB_0_en(1'b1),
    .BRAM_PORTB_0_rst(rst_i),
    .regceb_0(1'b1)
	);
	
endmodule
