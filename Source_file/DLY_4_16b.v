`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:37:44 04/05/2010 
// Design Name: 
// Module Name:    DLY_4_16b 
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
module DLY_4_16b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [15:0] in_i;
	 
	output [15:0] out_o;
    
    wire   [15:0] out;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_15_inst (
      .Q(out_o[15]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[15])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_14_inst (
      .Q(out_o[14]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[14])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_13_inst (
      .Q(out_o[13]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[13])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_12_inst (
      .Q(out_o[12]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[12])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_11_inst (
      .Q(out_o[11]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[11])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_10_inst (
      .Q(out_o[10]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[10])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_9_inst (
      .Q(out_o[9]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[9])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_8_inst (
      .Q(out_o[8]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[8])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_7_inst (
      .Q(out_o[7]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[7])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_6_inst (
      .Q(out_o[6]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[6])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_5_inst (
      .Q(out_o[5]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[5])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_4_inst (
      .Q(out_o[4]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[4])       // Data input
   );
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
   ) out_15 (
      .Q(out[15]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[15])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_14 (
      .Q(out[14]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[14])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_13 (
      .Q(out[13]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[13])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_12 (
      .Q(out[12]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[12])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_11 (
      .Q(out[11]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[11])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_10 (
      .Q(out[10]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[10])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_9 (
      .Q(out[9]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[9])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_8 (
      .Q(out[8]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[8])      // SRL data input
   );  
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_7 (
      .Q(out[7]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[7])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_6 (
      .Q(out[6]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[6])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_5 (
      .Q(out[5]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[5])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_4 (
      .Q(out[4]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[4])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_3 (
      .Q(out[3]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[3])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_2 (
      .Q(out[2]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[2])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_1 (
      .Q(out[1]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[1])      // SRL data input
   );   
   SRLC32E #(
      .INIT(32'h00000000) // Initial Value of Shift Register
   ) out_0 (
      .Q(out[0]),     // SRL data output
      .Q31(), // SRL cascade output pin
      .A(5'b0_0010),     // 5-bit shift depth select input
      .CE(ce_i),   // Clock enable input
      .CLK(clk_i), // Clock input
      .D(in_i[0])      // SRL data input
   );  	

endmodule

