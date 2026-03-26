`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:37:02 04/24/2010 
// Design Name: 
// Module Name:    DLY_1_12b 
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
module DLY_1_12b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [11:0] in_i;
	 
	output [11:0] out_o;

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_11_inst (
      .Q(out_o[11]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[11])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_10_inst (
      .Q(out_o[10]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[10])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_9_inst (
      .Q(out_o[9]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[9])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_8_inst (
      .Q(out_o[8]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[8])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_7_inst (
      .Q(out_o[7]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[7])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_6_inst (
      .Q(out_o[6]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[6])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_5_inst (
      .Q(out_o[5]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[5])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_4_inst (
      .Q(out_o[4]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[4])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_3_inst (
      .Q(out_o[3]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[3])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_2_inst (
      .Q(out_o[2]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[2])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_1_inst (
      .Q(out_o[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_0_inst (
      .Q(out_o[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[0])       // Data input
   );		

endmodule

