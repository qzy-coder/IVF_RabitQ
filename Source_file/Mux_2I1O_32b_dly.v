`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:00:45 12/03/2015 
// Design Name: 
// Module Name:    Mux_2I1O_32b_dly 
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
module Mux_2I1O_32b_dly(
    clk_i,
	ce_i,
	 
	in_0_i,
	in_1_i,
	 
	out_o,
	sel_i
    );

    input  clk_i;
	input  ce_i;
	 
	input  [31:0] in_0_i;
	input  [31:0] in_1_i;
	 
	output [31:0] out_o;
	input  sel_i;

    wire   [31:0] out;

   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_31 (
      .O(out[31]),   // LUT general output
      .I0(in_0_i[31]), // LUT input
      .I1(in_1_i[31]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_30 (
      .O(out[30]),   // LUT general output
      .I0(in_0_i[30]), // LUT input
      .I1(in_1_i[30]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_29 (
      .O(out[29]),   // LUT general output
      .I0(in_0_i[29]), // LUT input
      .I1(in_1_i[29]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_28 (
      .O(out[28]),   // LUT general output
      .I0(in_0_i[28]), // LUT input
      .I1(in_1_i[28]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_27 (
      .O(out[27]),   // LUT general output
      .I0(in_0_i[27]), // LUT input
      .I1(in_1_i[27]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_26 (
      .O(out[26]),   // LUT general output
      .I0(in_0_i[26]), // LUT input
      .I1(in_1_i[26]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_25 (
      .O(out[25]),   // LUT general output
      .I0(in_0_i[25]), // LUT input
      .I1(in_1_i[25]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_24 (
      .O(out[24]),   // LUT general output
      .I0(in_0_i[24]), // LUT input
      .I1(in_1_i[24]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_23 (
      .O(out[23]),   // LUT general output
      .I0(in_0_i[23]), // LUT input
      .I1(in_1_i[23]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_22 (
      .O(out[22]),   // LUT general output
      .I0(in_0_i[22]), // LUT input
      .I1(in_1_i[22]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_21 (
      .O(out[21]),   // LUT general output
      .I0(in_0_i[21]), // LUT input
      .I1(in_1_i[21]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_20 (
      .O(out[20]),   // LUT general output
      .I0(in_0_i[20]), // LUT input
      .I1(in_1_i[20]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_19 (
      .O(out[19]),   // LUT general output
      .I0(in_0_i[19]), // LUT input
      .I1(in_1_i[19]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_18 (
      .O(out[18]),   // LUT general output
      .I0(in_0_i[18]), // LUT input
      .I1(in_1_i[18]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_17 (
      .O(out[17]),   // LUT general output
      .I0(in_0_i[17]), // LUT input
      .I1(in_1_i[17]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_16 (
      .O(out[16]),   // LUT general output
      .I0(in_0_i[16]), // LUT input
      .I1(in_1_i[16]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_15 (
      .O(out[15]),   // LUT general output
      .I0(in_0_i[15]), // LUT input
      .I1(in_1_i[15]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_14 (
      .O(out[14]),   // LUT general output
      .I0(in_0_i[14]), // LUT input
      .I1(in_1_i[14]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_13 (
      .O(out[13]),   // LUT general output
      .I0(in_0_i[13]), // LUT input
      .I1(in_1_i[13]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_12 (
      .O(out[12]),   // LUT general output
      .I0(in_0_i[12]), // LUT input
      .I1(in_1_i[12]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_11 (
      .O(out[11]),   // LUT general output
      .I0(in_0_i[11]), // LUT input
      .I1(in_1_i[11]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_10 (
      .O(out[10]),   // LUT general output
      .I0(in_0_i[10]), // LUT input
      .I1(in_1_i[10]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_9 (
      .O(out[9]),   // LUT general output
      .I0(in_0_i[9]), // LUT input
      .I1(in_1_i[9]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_8 (
      .O(out[8]),   // LUT general output
      .I0(in_0_i[8]), // LUT input
      .I1(in_1_i[8]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_7 (
      .O(out[7]),   // LUT general output
      .I0(in_0_i[7]), // LUT input
      .I1(in_1_i[7]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_6 (
      .O(out[6]),   // LUT general output
      .I0(in_0_i[6]), // LUT input
      .I1(in_1_i[6]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_5 (
      .O(out[5]),   // LUT general output
      .I0(in_0_i[5]), // LUT input
      .I1(in_1_i[5]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_4 (
      .O(out[4]),   // LUT general output
      .I0(in_0_i[4]), // LUT input
      .I1(in_1_i[4]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_3 (
      .O(out[3]),   // LUT general output
      .I0(in_0_i[3]), // LUT input
      .I1(in_1_i[3]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_2 (
      .O(out[2]),   // LUT general output
      .I0(in_0_i[2]), // LUT input
      .I1(in_1_i[2]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_1 (
      .O(out[1]),   // LUT general output
      .I0(in_0_i[1]), // LUT input
      .I1(in_1_i[1]), // LUT input
      .I2(sel_i)  // LUT input
   );
   LUT3 #(
      .INIT(8'hca)  // Specify LUT Contents
   ) mux_0 (
      .O(out[0]),   // LUT general output
      .I0(in_0_i[0]), // LUT input
      .I1(in_1_i[0]), // LUT input
      .I2(sel_i)  // LUT input
   );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_31_inst (
      .Q(out_o[31]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[31])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_30_inst (
      .Q(out_o[30]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[30])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_29_inst (
      .Q(out_o[29]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[29])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_28_inst (
      .Q(out_o[28]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[28])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_27_inst (
      .Q(out_o[27]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[27])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_26_inst (
      .Q(out_o[26]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[26])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_25_inst (
      .Q(out_o[25]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[25])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_24_inst (
      .Q(out_o[24]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[24])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_23_inst (
      .Q(out_o[23]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[23])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_22_inst (
      .Q(out_o[22]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[22])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_21_inst (
      .Q(out_o[21]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[21])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_20_inst (
      .Q(out_o[20]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[20])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_19_inst (
      .Q(out_o[19]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[19])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_18_inst (
      .Q(out_o[18]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[18])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_17_inst (
      .Q(out_o[17]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[17])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_16_inst (
      .Q(out_o[16]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[16])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_15_inst (
      .Q(out_o[15]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[15])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_14_inst (
      .Q(out_o[14]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[14])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_13_inst (
      .Q(out_o[13]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[13])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_12_inst (
      .Q(out_o[12]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[12])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_11_inst (
      .Q(out_o[11]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[11])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_10_inst (
      .Q(out_o[10]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[10])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_9_inst (
      .Q(out_o[9]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[9])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_8_inst (
      .Q(out_o[8]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[8])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_7_inst (
      .Q(out_o[7]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[7])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_6_inst (
      .Q(out_o[6]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[6])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_5_inst (
      .Q(out_o[5]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[5])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_4_inst (
      .Q(out_o[4]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[4])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_3_inst (
      .Q(out_o[3]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[3])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_2_inst (
      .Q(out_o[2]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[2])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_1_inst (
      .Q(out_o[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[1])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) out_0_inst (
      .Q(out_o[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[0])       // Data input
   );		

endmodule


