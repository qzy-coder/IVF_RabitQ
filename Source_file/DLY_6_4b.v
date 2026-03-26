`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_6_4b 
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
module DLY_6_4b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [3:0] in_i;
	 
	output [3:0] out_o;
    
    wire   [3:0] out;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_3_inst (
      .Q(out_o[3]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[3])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_2_inst (
      .Q(out_o[2]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[2])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_1_inst (
      .Q(out_o[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_0_inst (
      .Q(out_o[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[0])       // Data input
   );		

   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_3 (
      .Q(out[3]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0100),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[3])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_2 (
      .Q(out[2]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0100),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[2])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_1 (
      .Q(out[1]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0100),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[1])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_0 (
      .Q(out[0]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0100),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[0])      // SRL data input
   );  	

endmodule

