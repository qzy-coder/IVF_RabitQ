`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 08:19:52
// Design Name: 
// Module Name: find_max_ctrl
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module find_max_ctrl(
    clk_i,
	rst_i,
	
    din_vld_i,
    din_sof_i,
	din_eof_i,

    S4_din_wr_o,
    din_sel_o,
    max_128_sel_o,
	max_4096_sel_o,
    max_set_zero_o,
	max_128_wr_o,
	max_4096_wr_o,
	find_max_o
    );

    input  clk_i;
	input  rst_i;
	
    input  din_vld_i;
    input  din_sof_i;
	input  din_eof_i;
 
    output S4_din_wr_o;
    output [1:0] din_sel_o;
    output max_128_sel_o;
	output max_4096_sel_o;
    output max_set_zero_o;
	output max_128_wr_o;
	output max_4096_wr_o;
	output find_max_o;

    reg    S4_din_wr_o;
    reg    [1:0] din_sel_o;
    reg    max_128_sel_o;
	reg    max_4096_sel_o;
    reg    max_set_zero_o;
	reg    max_128_wr_o;
	reg    max_4096_wr_o;
    reg    find_max_o;

    reg    last_data_flag;
	reg    last_data_set;
	reg    last_data_clr;
	
	reg    pca_dim_is_128;
	reg    pca_dim_is_128_set;
	reg    pca_dim_is_128_clr;
	
    reg    cnt_5b_en;
	reg    cnt_5b_clr;

    wire   [4:0] cnt_5b;
    wire   cnt_5b_is_5;

    always @(posedge clk_i or posedge rst_i) 
	   begin
          if(rst_i)
             begin
			    last_data_flag <= 1'b0;
			 end		   
          else if(last_data_clr)
             begin
			    last_data_flag <= 1'b0;
			 end
          else if(last_data_set)
             begin
			    last_data_flag <= 1'b1;
			 end			 
          else
		     begin
                last_data_flag <= last_data_flag;
			 end
       end
    always @(posedge clk_i or posedge rst_i) 
	   begin
          if(rst_i)
             begin
			    pca_dim_is_128 <= 1'b0;
			 end	   
          else if(pca_dim_is_128_clr)
             begin
			    pca_dim_is_128 <= 1'b0;
			 end
          else if(pca_dim_is_128_set)
             begin
			    pca_dim_is_128 <= 1'b1;
			 end			 
          else
		     begin
                pca_dim_is_128 <= pca_dim_is_128;
			 end
       end
	   
cnt_5b inst_cnt_5b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_en),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b)        // output wire [4 : 0] Q
    );

    assign cnt_5b_is_5 = (cnt_5b == 5'b0_0101);

    reg    [8:0] c_state;
    reg    [8:0] n_state;

    parameter [8:0] s_idle      = 9'b0_0000_0001,
	                s_1st_32    = 9'b0_0000_0010,
                    s_2nd_32    = 9'b0_0000_0100,
					s_3rd_32    = 9'b0_0000_1000,
					s_4th_32    = 9'b0_0001_0000,
					s_max_128   = 9'b0_0010_0000,
					s_last_data = 9'b0_0100_0000,
					s_max_4096  = 9'b0_1000_0000,
					s_find_max  = 9'b1_0000_0000;

    always @(posedge clk_i or posedge rst_i) 
	   begin
          if(rst_i)
             begin
			    c_state <= s_idle;
			 end
          else
		     begin
                c_state <= n_state;
			 end
       end

    always @*
	   begin
	      S4_din_wr_o = 1'b0;
	      din_sel_o = 2'b00;
	      max_128_sel_o = 1'b0;
		  max_4096_sel_o = 1'b0;
	      max_set_zero_o = 1'b0;
		  max_128_wr_o = 1'b0;
		  max_4096_wr_o = 1'b0;
	      find_max_o = 1'b0;
		  last_data_set = 1'b0;
		  last_data_clr = 1'b0;	
		  pca_dim_is_128_set = 1'b0;
		  pca_dim_is_128_clr = 1'b0;			  
          cnt_5b_en = 1'b0;
	      cnt_5b_clr = 1'b0;		  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            casex({din_vld_i,din_sof_i,din_eof_i})
					3'b0xx:begin
                              n_state = s_idle;					
					       end
					3'b111:begin
							  max_set_zero_o = 1'b1;
							  pca_dim_is_128_set = 1'b1;
                              n_state = s_1st_32;					
					       end		
					3'b110:begin
                              max_set_zero_o = 1'b1;
                              n_state = s_1st_32;					
					       end	
					3'b101:begin
                              last_data_set = 1'b1;
                              n_state = s_1st_32;					
					       end		
					3'b100:begin
                              n_state = s_1st_32;					
					       end							   
					endcase			  
                 end
          s_1st_32:begin
		            S4_din_wr_o = 1'b1;
		            n_state = s_2nd_32;	   
                 end				 
          s_2nd_32:begin
		            S4_din_wr_o = 1'b1;
					din_sel_o = 2'b01;
		            n_state = s_3rd_32;	   
                 end		
          s_3rd_32:begin
		            S4_din_wr_o = 1'b1;
					din_sel_o = 2'b10;
		            n_state = s_4th_32;	   
                 end	
          s_4th_32:begin
		            S4_din_wr_o = 1'b1;
					din_sel_o = 2'b11;
					cnt_5b_clr = 1'b1;
		            n_state = s_max_128;	   
                 end	
          s_max_128:begin
		            if(cnt_5b[4])
					   begin   
                          max_128_sel_o = 1'b1;
                          cnt_5b_clr = 1'b1;						  
                          n_state = s_last_data;
                       end
                    else
					   begin		
                          cnt_5b_en = 1'b1;					   
                          n_state = s_max_128;
                       end 	
                 end
          s_last_data:begin
		            casex({cnt_5b_is_5,pca_dim_is_128,last_data_flag})
					3'b0xx:begin
							  cnt_5b_en = 1'b1;
                              n_state = s_last_data;					
					       end		
					3'b11x:begin
					          max_4096_wr_o = 1'b1;
							  pca_dim_is_128_clr = 1'b1;
                              find_max_o = 1'b1;
                              n_state = s_idle;					
					       end					   
					3'b100:begin
					          max_128_wr_o = 1'b1;
                              find_max_o = 1'b1;
                              n_state = s_idle;					
					       end		
					3'b101:begin
					          max_128_wr_o = 1'b1;
                              n_state = s_max_4096;					
					       end							   
					endcase				  
                 end
          s_max_4096:begin
		            max_4096_sel_o = 1'b1;
					cnt_5b_clr = 1'b1;
                    n_state = s_find_max;
                 end
          s_find_max:begin
		            if(cnt_5b == 5'b0_1110)
					   begin   
					      max_4096_wr_o = 1'b1;
						  last_data_clr = 1'b1;
                          find_max_o = 1'b1;						  
                          n_state = s_idle;
                       end
                    else
					   begin		
                          cnt_5b_en = 1'b1;					   
                          n_state = s_find_max;
                       end 	
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
