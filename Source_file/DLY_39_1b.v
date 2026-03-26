`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:01:42 03/27/2015 
// Design Name: 
// Module Name:    DLY_39_1b 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module DLY_39_1b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  in_i;
	 
	output out_o;

    wire   out_0;
	wire   out_0_dly_1;
	wire   out_1;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_inst (
      .Q(out_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out_1)       // Data input
   );		

   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_1_inst (
      .Q(out_1),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0100),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(out_0_dly_1)      // SRL data input
   );  	

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_0_dly_1_inst (
      .Q(out_0_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out_0)       // Data input
   );		

   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_0_inst (
      .Q(out_0),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b1_1111),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i)      // SRL data input
   );  	

endmodule


