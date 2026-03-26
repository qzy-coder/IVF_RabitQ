`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_13_1b 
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
module DLY_13_1b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  in_i;
	 
	output out_o;
    
    wire   out;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_inst (
      .Q(out_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out)       // Data input
   );		

   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_inst (
      .Q(out),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_1011),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i)      // SRL data input
   );  	

endmodule

