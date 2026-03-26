`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:24:03 06/03/2015 
// Design Name: 
// Module Name:    DLY_3_2b 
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
module DLY_3_2b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  [1:0] in_i;
	 
	output [1:0] out_o;

    wire   [1:0] dly_2_out;
    wire   [1:0] dly_1_out;	 

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_1_inst (
      .Q(out_o[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(dly_2_out[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_0_inst (
      .Q(out_o[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(dly_2_out[0])       // Data input
   );		
	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) dly_2_out_1_inst (
      .Q(dly_2_out[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(dly_1_out[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) dly_2_out_0_inst (
      .Q(dly_2_out[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(dly_1_out[0])       // Data input
   );		

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) dly_1_out_1_inst (
      .Q(dly_1_out[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) dly_1_out_0_inst (
      .Q(dly_1_out[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i[0])       // Data input
   );		

endmodule




