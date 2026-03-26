`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:52:16 03/20/2010 
// Design Name: 
// Module Name:    Mux_4I1O_1b_no_dly 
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
module Mux_4I1O_1b_no_dly(
    in_0_i,
	in_1_i,
	in_2_i,
	in_3_i,
	sel_i,
	 
	out_o	 
    );

    input  in_0_i;
	input  in_1_i;
	input  in_2_i;
	input  in_3_i;
	input  [1:0] sel_i;
	 
	output out_o;	 	

   LUT6 #(
      .INIT(64'hff00f0f0ccccaaaa)  // Specify LUT Contents
   ) LUT6_inst (
      .O(out_o),   // LUT general output
      .I0(in_0_i), // LUT input
      .I1(in_1_i), // LUT input
      .I2(in_2_i), // LUT input
      .I3(in_3_i), // LUT input
      .I4(sel_i[0]), // LUT input
      .I5(sel_i[1])  // LUT input
   );

endmodule
