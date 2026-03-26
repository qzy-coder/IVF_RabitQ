`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:55:09 03/31/2015 
// Design Name: 
// Module Name:    DLY_5_1b 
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
module DLY_5_1b(
    clk_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  ce_i;
	 
	input  in_i;
	 
	output out_o;

    wire   in_dly_1;
	wire   in_dly_2;
	wire   in_dly_3;
	wire   in_dly_4;
	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_dly_5_inst (
      .Q(out_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_dly_4)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_dly_4_inst (
      .Q(in_dly_4),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_dly_3)       // Data input
   );   
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_dly_3_inst (
      .Q(in_dly_3),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_dly_2)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_dly_2_inst (
      .Q(in_dly_2),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_dly_1)       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_dly_1_inst (
      .Q(in_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(in_i)       // Data input
   );		

endmodule

