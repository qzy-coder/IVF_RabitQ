`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/12 16:50:16
// Design Name: 
// Module Name: max_abs_ctrl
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
module max_abs_ctrl(
    clk_i,
	rst_i,
	
	max_abs_en_i,
	nprobe_num_cnt_is_thr_i,
	find_max_i,
	
	nprobe_num_cnt_clr_o,
	prin_dim_cnt_clr_o,
	prin_dim_cnt_en_o,
	
	abs_qd_sub_c_rd_en_o,

    sqr_pre_cmptd_coef_2_rd_o,
	sum_of_qd_sub_c_rd_o,	
	max_abs_qd_sub_c_rd_o,
	
	max_abs_end_o
    );

    input  clk_i;
	input  rst_i;
	
	input  max_abs_en_i;
	input  nprobe_num_cnt_is_thr_i;
    input  find_max_i;

	output nprobe_num_cnt_clr_o;
	output prin_dim_cnt_clr_o;
	output prin_dim_cnt_en_o;
	
	output abs_qd_sub_c_rd_en_o;

    output sqr_pre_cmptd_coef_2_rd_o;
	output sum_of_qd_sub_c_rd_o;	
	output max_abs_qd_sub_c_rd_o;
	
	output max_abs_end_o;

	reg    nprobe_num_cnt_clr_o;
	reg    prin_dim_cnt_clr_o;
	reg    prin_dim_cnt_en_o;
	
	reg    abs_qd_sub_c_rd_en_o;

    reg    sqr_pre_cmptd_coef_2_rd_o;
	reg    sum_of_qd_sub_c_rd_o;	
	reg    max_abs_qd_sub_c_rd_o;
	
	reg    max_abs_end_o;

    reg    cnt_6b_en;
	reg    cnt_6b_clr;
	wire   [5:0] cnt_6b;
	wire   [5:0] nprobe_num;// 32
	wire   cnt_6b_is_thr;
	assign nprobe_num = 6'h20;
    assign cnt_6b_is_thr = (cnt_6b == nprobe_num);

cnt_6b inst_cnt_6b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_6b_en),      // input wire CE
    .SCLR(cnt_6b_clr),  // input wire SCLR
    .Q(cnt_6b)        // output wire [5 : 0] Q
    );

    reg    [3:0] c_state;
    reg    [3:0] n_state;

    parameter [3:0] s_idle  = 4'b0001,
	                s_judge = 4'b0010,
                    s_wait  = 4'b0100,
					s_coef  = 4'b1000;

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
	      nprobe_num_cnt_clr_o = 1'b0;
	      prin_dim_cnt_clr_o = 1'b0;
	      prin_dim_cnt_en_o = 1'b0;
		  abs_qd_sub_c_rd_en_o = 1'b0;
	      sqr_pre_cmptd_coef_2_rd_o = 1'b0;
		  sum_of_qd_sub_c_rd_o = 1'b0;
		  max_abs_qd_sub_c_rd_o = 1'b0;
	      max_abs_end_o = 1'b0;	  
		  cnt_6b_en = 1'b0;
		  cnt_6b_clr = 1'b0;
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(max_abs_en_i)
					   begin
					      nprobe_num_cnt_clr_o = 1'b1;
						  prin_dim_cnt_clr_o = 1'b1;
						  n_state = s_judge;
					   end					
					else
					   begin
					      n_state = s_idle;	
					   end
                 end
          s_judge:begin
		            if(nprobe_num_cnt_is_thr_i)
					   begin
					      cnt_6b_clr = 1'b1;
					      n_state = s_coef;
					   end					
					else
					   begin
					      abs_qd_sub_c_rd_en_o = 1'b1;
					      n_state = s_wait;
					   end  
                 end				 
          s_wait:begin
		            if(find_max_i)
					   begin
					      prin_dim_cnt_en_o = 1'b1;
					      n_state = s_judge;
					   end					
					else
					   begin
					      n_state = s_wait;
					   end 
                 end		
          s_coef:begin
		            if(cnt_6b_is_thr)
					   begin
					      max_abs_end_o = 1'b1;
					      n_state = s_idle;
					   end					
					else
					   begin
					      sqr_pre_cmptd_coef_2_rd_o = 1'b1;
	                      sum_of_qd_sub_c_rd_o = 1'b1;	
	                      max_abs_qd_sub_c_rd_o = 1'b1;
					      cnt_6b_en = 1'b1;
					      n_state = s_coef;
					   end    
                 end	
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
