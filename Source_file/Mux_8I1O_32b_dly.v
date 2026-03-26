`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:02:48 05/05/2016 
// Design Name: 
// Module Name:    Mux_8I1O_32b_dly 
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
module Mux_8I1O_32b_dly(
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

    input  [31:0] in_0_i;
	input  [31:0] in_1_i;
	input  [31:0] in_2_i;
	input  [31:0] in_3_i;
    input  [31:0] in_4_i;
	input  [31:0] in_5_i;
	input  [31:0] in_6_i;
	input  [31:0] in_7_i;
	 
	input  [2:0]  sel_i;
	 
	output [31:0] out_o;	 	

    wire   [31:0] out;

// Instantiate the module
Mux_8I1O_1b_no_dly mux_0 (
    .in_0_i(in_0_i[0]), 
    .in_1_i(in_1_i[0]), 
    .in_2_i(in_2_i[0]), 
    .in_3_i(in_3_i[0]), 
    .in_4_i(in_4_i[0]), 
    .in_5_i(in_5_i[0]), 
    .in_6_i(in_6_i[0]), 
    .in_7_i(in_7_i[0]), 	 
    .sel_i(sel_i), 
    .out_o(out[0])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_1 (
    .in_0_i(in_0_i[1]), 
    .in_1_i(in_1_i[1]), 
    .in_2_i(in_2_i[1]), 
    .in_3_i(in_3_i[1]), 
    .in_4_i(in_4_i[1]), 
    .in_5_i(in_5_i[1]), 
    .in_6_i(in_6_i[1]), 
    .in_7_i(in_7_i[1]), 	 
    .sel_i(sel_i), 
    .out_o(out[1])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_2 (
    .in_0_i(in_0_i[2]), 
    .in_1_i(in_1_i[2]), 
    .in_2_i(in_2_i[2]), 
    .in_3_i(in_3_i[2]), 
    .in_4_i(in_4_i[2]), 
    .in_5_i(in_5_i[2]), 
    .in_6_i(in_6_i[2]), 
    .in_7_i(in_7_i[2]), 	 
    .sel_i(sel_i), 
    .out_o(out[2])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_3 (
    .in_0_i(in_0_i[3]), 
    .in_1_i(in_1_i[3]), 
    .in_2_i(in_2_i[3]), 
    .in_3_i(in_3_i[3]), 
    .in_4_i(in_4_i[3]), 
    .in_5_i(in_5_i[3]), 
    .in_6_i(in_6_i[3]), 
    .in_7_i(in_7_i[3]), 	 
    .sel_i(sel_i), 
    .out_o(out[3])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_4 (
    .in_0_i(in_0_i[4]), 
    .in_1_i(in_1_i[4]), 
    .in_2_i(in_2_i[4]), 
    .in_3_i(in_3_i[4]), 
    .in_4_i(in_4_i[4]), 
    .in_5_i(in_5_i[4]), 
    .in_6_i(in_6_i[4]), 
    .in_7_i(in_7_i[4]), 	 
    .sel_i(sel_i), 
    .out_o(out[4])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_5 (
    .in_0_i(in_0_i[5]), 
    .in_1_i(in_1_i[5]), 
    .in_2_i(in_2_i[5]), 
    .in_3_i(in_3_i[5]), 
    .in_4_i(in_4_i[5]), 
    .in_5_i(in_5_i[5]), 
    .in_6_i(in_6_i[5]), 
    .in_7_i(in_7_i[5]), 	 
    .sel_i(sel_i), 
    .out_o(out[5])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_6 (
    .in_0_i(in_0_i[6]), 
    .in_1_i(in_1_i[6]), 
    .in_2_i(in_2_i[6]), 
    .in_3_i(in_3_i[6]), 
    .in_4_i(in_4_i[6]), 
    .in_5_i(in_5_i[6]), 
    .in_6_i(in_6_i[6]), 
    .in_7_i(in_7_i[6]), 	 
    .sel_i(sel_i), 
    .out_o(out[6])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_7 (
    .in_0_i(in_0_i[7]), 
    .in_1_i(in_1_i[7]), 
    .in_2_i(in_2_i[7]), 
    .in_3_i(in_3_i[7]), 
    .in_4_i(in_4_i[7]), 
    .in_5_i(in_5_i[7]), 
    .in_6_i(in_6_i[7]), 
    .in_7_i(in_7_i[7]), 	 
    .sel_i(sel_i), 
    .out_o(out[7])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_8 (
    .in_0_i(in_0_i[8]), 
    .in_1_i(in_1_i[8]), 
    .in_2_i(in_2_i[8]), 
    .in_3_i(in_3_i[8]), 
    .in_4_i(in_4_i[8]), 
    .in_5_i(in_5_i[8]), 
    .in_6_i(in_6_i[8]), 
    .in_7_i(in_7_i[8]), 	 
    .sel_i(sel_i), 
    .out_o(out[8])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_9 (
    .in_0_i(in_0_i[9]), 
    .in_1_i(in_1_i[9]), 
    .in_2_i(in_2_i[9]), 
    .in_3_i(in_3_i[9]), 
    .in_4_i(in_4_i[9]), 
    .in_5_i(in_5_i[9]), 
    .in_6_i(in_6_i[9]), 
    .in_7_i(in_7_i[9]), 	 
    .sel_i(sel_i), 
    .out_o(out[9])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_10 (
    .in_0_i(in_0_i[10]), 
    .in_1_i(in_1_i[10]), 
    .in_2_i(in_2_i[10]), 
    .in_3_i(in_3_i[10]), 
    .in_4_i(in_4_i[10]), 
    .in_5_i(in_5_i[10]), 
    .in_6_i(in_6_i[10]), 
    .in_7_i(in_7_i[10]), 	 
    .sel_i(sel_i), 
    .out_o(out[10])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_11 (
    .in_0_i(in_0_i[11]), 
    .in_1_i(in_1_i[11]), 
    .in_2_i(in_2_i[11]), 
    .in_3_i(in_3_i[11]), 
    .in_4_i(in_4_i[11]), 
    .in_5_i(in_5_i[11]), 
    .in_6_i(in_6_i[11]), 
    .in_7_i(in_7_i[11]), 	 
    .sel_i(sel_i), 
    .out_o(out[11])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_12 (
    .in_0_i(in_0_i[12]), 
    .in_1_i(in_1_i[12]), 
    .in_2_i(in_2_i[12]), 
    .in_3_i(in_3_i[12]), 
    .in_4_i(in_4_i[12]), 
    .in_5_i(in_5_i[12]), 
    .in_6_i(in_6_i[12]), 
    .in_7_i(in_7_i[12]), 	 
    .sel_i(sel_i), 
    .out_o(out[12])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_13 (
    .in_0_i(in_0_i[13]), 
    .in_1_i(in_1_i[13]), 
    .in_2_i(in_2_i[13]), 
    .in_3_i(in_3_i[13]), 
    .in_4_i(in_4_i[13]), 
    .in_5_i(in_5_i[13]), 
    .in_6_i(in_6_i[13]), 
    .in_7_i(in_7_i[13]), 	 
    .sel_i(sel_i), 
    .out_o(out[13])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_14 (
    .in_0_i(in_0_i[14]), 
    .in_1_i(in_1_i[14]), 
    .in_2_i(in_2_i[14]), 
    .in_3_i(in_3_i[14]), 
    .in_4_i(in_4_i[14]), 
    .in_5_i(in_5_i[14]), 
    .in_6_i(in_6_i[14]), 
    .in_7_i(in_7_i[14]), 	 
    .sel_i(sel_i), 
    .out_o(out[14])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_15 (
    .in_0_i(in_0_i[15]), 
    .in_1_i(in_1_i[15]), 
    .in_2_i(in_2_i[15]), 
    .in_3_i(in_3_i[15]), 
    .in_4_i(in_4_i[15]), 
    .in_5_i(in_5_i[15]), 
    .in_6_i(in_6_i[15]), 
    .in_7_i(in_7_i[15]), 	 
    .sel_i(sel_i), 
    .out_o(out[15])
    );

// Instantiate the module
Mux_8I1O_1b_no_dly mux_16 (
    .in_0_i(in_0_i[16]), 
    .in_1_i(in_1_i[16]), 
    .in_2_i(in_2_i[16]), 
    .in_3_i(in_3_i[16]), 
    .in_4_i(in_4_i[16]), 
    .in_5_i(in_5_i[16]), 
    .in_6_i(in_6_i[16]), 
    .in_7_i(in_7_i[16]), 	 
    .sel_i(sel_i), 
    .out_o(out[16])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_17 (
    .in_0_i(in_0_i[17]), 
    .in_1_i(in_1_i[17]), 
    .in_2_i(in_2_i[17]), 
    .in_3_i(in_3_i[17]), 
    .in_4_i(in_4_i[17]), 
    .in_5_i(in_5_i[17]), 
    .in_6_i(in_6_i[17]), 
    .in_7_i(in_7_i[17]), 	 
    .sel_i(sel_i), 
    .out_o(out[17])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_18 (
    .in_0_i(in_0_i[18]), 
    .in_1_i(in_1_i[18]), 
    .in_2_i(in_2_i[18]), 
    .in_3_i(in_3_i[18]), 
    .in_4_i(in_4_i[18]), 
    .in_5_i(in_5_i[18]), 
    .in_6_i(in_6_i[18]), 
    .in_7_i(in_7_i[18]), 	 
    .sel_i(sel_i), 
    .out_o(out[18])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_19 (
    .in_0_i(in_0_i[19]), 
    .in_1_i(in_1_i[19]), 
    .in_2_i(in_2_i[19]), 
    .in_3_i(in_3_i[19]), 
    .in_4_i(in_4_i[19]), 
    .in_5_i(in_5_i[19]), 
    .in_6_i(in_6_i[19]), 
    .in_7_i(in_7_i[19]), 	 
    .sel_i(sel_i), 
    .out_o(out[19])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_20 (
    .in_0_i(in_0_i[20]), 
    .in_1_i(in_1_i[20]), 
    .in_2_i(in_2_i[20]), 
    .in_3_i(in_3_i[20]), 
    .in_4_i(in_4_i[20]), 
    .in_5_i(in_5_i[20]), 
    .in_6_i(in_6_i[20]), 
    .in_7_i(in_7_i[20]), 	 
    .sel_i(sel_i), 
    .out_o(out[20])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_21 (
    .in_0_i(in_0_i[21]), 
    .in_1_i(in_1_i[21]), 
    .in_2_i(in_2_i[21]), 
    .in_3_i(in_3_i[21]), 
    .in_4_i(in_4_i[21]), 
    .in_5_i(in_5_i[21]), 
    .in_6_i(in_6_i[21]), 
    .in_7_i(in_7_i[21]), 	 
    .sel_i(sel_i), 
    .out_o(out[21])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_22 (
    .in_0_i(in_0_i[22]), 
    .in_1_i(in_1_i[22]), 
    .in_2_i(in_2_i[22]), 
    .in_3_i(in_3_i[22]), 
    .in_4_i(in_4_i[22]), 
    .in_5_i(in_5_i[22]), 
    .in_6_i(in_6_i[22]), 
    .in_7_i(in_7_i[22]), 	 
    .sel_i(sel_i), 
    .out_o(out[22])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_23 (
    .in_0_i(in_0_i[23]), 
    .in_1_i(in_1_i[23]), 
    .in_2_i(in_2_i[23]), 
    .in_3_i(in_3_i[23]), 
    .in_4_i(in_4_i[23]), 
    .in_5_i(in_5_i[23]), 
    .in_6_i(in_6_i[23]), 
    .in_7_i(in_7_i[23]), 	 
    .sel_i(sel_i), 
    .out_o(out[23])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_24 (
    .in_0_i(in_0_i[24]), 
    .in_1_i(in_1_i[24]), 
    .in_2_i(in_2_i[24]), 
    .in_3_i(in_3_i[24]), 
    .in_4_i(in_4_i[24]), 
    .in_5_i(in_5_i[24]), 
    .in_6_i(in_6_i[24]), 
    .in_7_i(in_7_i[24]), 	 
    .sel_i(sel_i), 
    .out_o(out[24])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_25 (
    .in_0_i(in_0_i[25]), 
    .in_1_i(in_1_i[25]), 
    .in_2_i(in_2_i[25]), 
    .in_3_i(in_3_i[25]), 
    .in_4_i(in_4_i[25]), 
    .in_5_i(in_5_i[25]), 
    .in_6_i(in_6_i[25]), 
    .in_7_i(in_7_i[25]), 	 
    .sel_i(sel_i), 
    .out_o(out[25])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_26 (
    .in_0_i(in_0_i[26]), 
    .in_1_i(in_1_i[26]), 
    .in_2_i(in_2_i[26]), 
    .in_3_i(in_3_i[26]), 
    .in_4_i(in_4_i[26]), 
    .in_5_i(in_5_i[26]), 
    .in_6_i(in_6_i[26]), 
    .in_7_i(in_7_i[26]), 	 
    .sel_i(sel_i), 
    .out_o(out[26])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_27 (
    .in_0_i(in_0_i[27]), 
    .in_1_i(in_1_i[27]), 
    .in_2_i(in_2_i[27]), 
    .in_3_i(in_3_i[27]), 
    .in_4_i(in_4_i[27]), 
    .in_5_i(in_5_i[27]), 
    .in_6_i(in_6_i[27]), 
    .in_7_i(in_7_i[27]), 	 
    .sel_i(sel_i), 
    .out_o(out[27])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_28 (
    .in_0_i(in_0_i[28]), 
    .in_1_i(in_1_i[28]), 
    .in_2_i(in_2_i[28]), 
    .in_3_i(in_3_i[28]), 
    .in_4_i(in_4_i[28]), 
    .in_5_i(in_5_i[28]), 
    .in_6_i(in_6_i[28]), 
    .in_7_i(in_7_i[28]), 	 
    .sel_i(sel_i), 
    .out_o(out[28])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_29 (
    .in_0_i(in_0_i[29]), 
    .in_1_i(in_1_i[29]), 
    .in_2_i(in_2_i[29]), 
    .in_3_i(in_3_i[29]), 
    .in_4_i(in_4_i[29]), 
    .in_5_i(in_5_i[29]), 
    .in_6_i(in_6_i[29]), 
    .in_7_i(in_7_i[29]), 	 
    .sel_i(sel_i), 
    .out_o(out[29])
    );
// Instantiate the module
Mux_8I1O_1b_no_dly mux_30 (
    .in_0_i(in_0_i[30]), 
    .in_1_i(in_1_i[30]), 
    .in_2_i(in_2_i[30]), 
    .in_3_i(in_3_i[30]), 
    .in_4_i(in_4_i[30]), 
    .in_5_i(in_5_i[30]), 
    .in_6_i(in_6_i[30]), 
    .in_7_i(in_7_i[30]), 	 
    .sel_i(sel_i), 
    .out_o(out[30])
    );	 
// Instantiate the module
Mux_8I1O_1b_no_dly mux_31 (
    .in_0_i(in_0_i[31]), 
    .in_1_i(in_1_i[31]), 
    .in_2_i(in_2_i[31]), 
    .in_3_i(in_3_i[31]), 
    .in_4_i(in_4_i[31]), 
    .in_5_i(in_5_i[31]), 
    .in_6_i(in_6_i[31]), 
    .in_7_i(in_7_i[31]), 	 
    .sel_i(sel_i), 
    .out_o(out[31])
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_31_inst (
      .Q(out_o[31]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[31])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_30_inst (
      .Q(out_o[30]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[30])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_29_inst (
      .Q(out_o[29]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[29])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_28_inst (
      .Q(out_o[28]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[28])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_27_inst (
      .Q(out_o[27]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[27])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_26_inst (
      .Q(out_o[26]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[26])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_25_inst (
      .Q(out_o[25]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[25])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_24_inst (
      .Q(out_o[24]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[24])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_23_inst (
      .Q(out_o[23]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[23])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_22_inst (
      .Q(out_o[22]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[22])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_21_inst (
      .Q(out_o[21]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[21])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_20_inst (
      .Q(out_o[20]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[20])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_19_inst (
      .Q(out_o[19]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[19])       // Data input
   );
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_18_inst (
      .Q(out_o[18]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[18])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_17_inst (
      .Q(out_o[17]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[17])       // Data input
   );	
   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_16_inst (
      .Q(out_o[16]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
      .D(out[16])       // Data input
   );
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

endmodule


