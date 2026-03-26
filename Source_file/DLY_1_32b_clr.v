`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:37:02 04/24/2010 
// Design Name: 
// Module Name:    DLY_1_32b_clr 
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
module DLY_1_32b_clr(
    clk_i,
	rst_i,
	ce_i,
	 
	in_i,
	 
	out_o
    );

    input  clk_i;
	input  rst_i;
	input  ce_i;
	 
	input  [31:0] in_i;
	 
	output [31:0] out_o;

   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_31_inst (
      .Q(out_o[31]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),
      .D(in_i[31])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_30_inst (
      .Q(out_o[30]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[30])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_29_inst (
      .Q(out_o[29]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[29])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_28_inst (
      .Q(out_o[28]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[28])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_27_inst (
      .Q(out_o[27]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[27])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_26_inst (
      .Q(out_o[26]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[26])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_25_inst (
      .Q(out_o[25]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[25])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_24_inst (
      .Q(out_o[24]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[24])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_23_inst (
      .Q(out_o[23]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[23])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_22_inst (
      .Q(out_o[22]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[22])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_21_inst (
      .Q(out_o[21]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[21])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_20_inst (
      .Q(out_o[20]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[20])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_19_inst (
      .Q(out_o[19]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[19])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_18_inst (
      .Q(out_o[18]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[18])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_17_inst (
      .Q(out_o[17]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[17])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_16_inst (
      .Q(out_o[16]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[16])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_15_inst (
      .Q(out_o[15]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[15])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_14_inst (
      .Q(out_o[14]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[14])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_13_inst (
      .Q(out_o[13]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[13])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_12_inst (
      .Q(out_o[12]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[12])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_11_inst (
      .Q(out_o[11]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[11])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_10_inst (
      .Q(out_o[10]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[10])       // Data input
   );	
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_9_inst (
      .Q(out_o[9]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[9])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_8_inst (
      .Q(out_o[8]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[8])       // Data input
   );	
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_7_inst (
      .Q(out_o[7]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[7])       // Data input
   );	
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_6_inst (
      .Q(out_o[6]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[6])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_5_inst (
      .Q(out_o[5]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[5])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_4_inst (
      .Q(out_o[4]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[4])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_3_inst (
      .Q(out_o[3]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[3])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_2_inst (
      .Q(out_o[2]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[2])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_1_inst (
      .Q(out_o[1]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[1])       // Data input
   );
   FDRE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) in_reg_0_inst (
      .Q(out_o[0]),      // Data output
      .C(clk_i),      // Clock input
      .CE(ce_i),    // Clock enable input
	  .R(rst_i),	  
      .D(in_i[0])       // Data input
   );		

endmodule

