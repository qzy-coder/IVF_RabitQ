`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/22 00:21:01
// Design Name: 
// Module Name: floating_point_mul_256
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
module floating_point_mul_256(
    clk_i,
	rst_i,
	
	din_i,
	
	dout_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [31:0] din_i;
	
	output [31:0] dout_o;

    wire   [23:0] din_dly_1;
    wire   [8:0]  add_sum;

DLY_1_24b inst_din_dly_1 (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i({din_i[31],din_i[22:0]}),
	.out_o(din_dly_1)
    );

add_9b inst_add_9b (
    .A({1'b0,din_i[30:23]}),        // input wire [8 : 0] A
    .B(9'b0_0000_1000),        // input wire [8 : 0] B
    .CLK(clk_i),    // input wire CLK
    .CE(1'b1),      // input wire CE
    .SCLR(rst_i),  // input wire SCLR
    .S(add_sum)        // output wire [8 : 0] S
    );
	
	assign dout_o = {din_dly_1[23],add_sum[7:0],din_dly_1[22:0]};
	
endmodule
