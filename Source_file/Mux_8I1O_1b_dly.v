`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:05:23 03/26/2015 
// Design Name: 
// Module Name:    Mux_8I1O_1b_dly 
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
module Mux_8I1O_1b_dly(
    clk_i,
	ce_i,

    in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
    in_4_i,
	in_5_i,
	in_6_i,
	in_7_i,	 
	sel_i,
	 
	out_o	 
    );

    input  clk_i;
	input  ce_i;

    input  in_0_i;
	input  in_1_i;
	input  in_2_i;
	input  in_3_i;
    input  in_4_i;
	input  in_5_i;
	input  in_6_i;
	input  in_7_i;	 
	input  [2:0] sel_i;
	 
	output out_o;	 	

    wire   lut_0_out;
	wire   lut_1_out;
    wire   mux_out;	
	
//mux_4_to_1

   LUT6 #(
      .INIT(64'hff00f0f0ccccaaaa)  // Specify LUT Contents
   ) LUT_0 (
      .O(lut_0_out),   // LUT general output
      .I0(in_0_i), // LUT input
      .I1(in_1_i), // LUT input
      .I2(in_2_i), // LUT input
      .I3(in_3_i), // LUT input
      .I4(sel_i[0]), // LUT input
      .I5(sel_i[1])  // LUT input
   );

   LUT6 #(
      .INIT(64'hff00f0f0ccccaaaa)  // Specify LUT Contents
   ) LUT_1 (
      .O(lut_1_out),   // LUT general output
      .I0(in_4_i), // LUT input
      .I1(in_5_i), // LUT input
      .I2(in_6_i), // LUT input
      .I3(in_7_i), // LUT input
      .I4(sel_i[0]), // LUT input
      .I5(sel_i[1])  // LUT input
   );
		
//mux_4_to_1
   MUXF5 MUX (
      .O(mux_out),    // Output of MUX to general routing
      .I0(lut_0_out),  // Input (tie directly to the output of LUT4)
      .I1(lut_1_out),  // Input (tie directoy to the output of LUT4)
      .S(sel_i[2])     // Input select to MUX
   );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_inst (
      .Q(out_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(mux_out)       // Data input
   );	
	 
endmodule


