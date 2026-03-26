`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/01 23:02:36
// Design Name: 
// Module Name: Nearest_vector_search_ctrl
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
module Nearest_vector_search_ctrl(
    clk_i,
	rst_i,
	
	EXACT_NUM_i,
	APROX_NUM_i,
	
    search_en_i,
	quant_query_wr_addr_is_thr_i,
	factor_short_code_long_code_rd_end_i,
	factor_short_code_rd_end_i,
	approx_dist_rd_end_i,
	filtered_data_rd_end_i,
	find_min_end_i,
	
    quant_query_rd_en_o,
	quant_query_wr_addr_en_o,
	quant_query_wr_addr_clr_o,
	pre_cmptd_coef_rd_en_o,
	exact_approx_dcu_mode_o,
	exact_dist_init_o,
	find_min_en_o,
	no_more_data_o,
	factor_short_long_code_rd_end_clr_o,
	factor_rd_init_o,
	short_code_rd_init_o,
	long_code_rd_init_o,
	long_code_rd_cmpl_o,
	cluster_vec_num_wr_en_o,
	search_end_o,
	buffered_id_index_o
    );

    input  clk_i;
	input  rst_i;	
	
    input  [7:0] EXACT_NUM_i;
	input  [7:0] APROX_NUM_i;
	
    input  search_en_i;
	input  quant_query_wr_addr_is_thr_i;
	input  factor_short_code_long_code_rd_end_i;
	input  factor_short_code_rd_end_i;
	input  approx_dist_rd_end_i;
	input  filtered_data_rd_end_i;
	input  find_min_end_i;
	
    output quant_query_rd_en_o;
	output quant_query_wr_addr_en_o;
	output quant_query_wr_addr_clr_o;	
	output pre_cmptd_coef_rd_en_o;	
	output [1:0] exact_approx_dcu_mode_o;
	output [1:0] exact_dist_init_o;
	output find_min_en_o;
	output no_more_data_o;
	output factor_short_long_code_rd_end_clr_o;
	output factor_rd_init_o;
	output short_code_rd_init_o;
	output long_code_rd_init_o;	
	output long_code_rd_cmpl_o;
	output cluster_vec_num_wr_en_o;
	output search_end_o;
    output [5:0] buffered_id_index_o;
	
    reg    quant_query_rd_en_o;
	reg    quant_query_wr_addr_en_o;
	reg    quant_query_wr_addr_clr_o;		
	reg    pre_cmptd_coef_rd_en_o;	
	reg    [1:0] exact_approx_dcu_mode_o;
	reg    [1:0] exact_dist_init_o;
	reg    find_min_en_o;
	reg    no_more_data_o;
	reg    factor_short_long_code_rd_end_clr_o;
	reg    factor_rd_init_o;
	reg    short_code_rd_init_o;
	reg    long_code_rd_init_o;		
	reg    long_code_rd_cmpl_o;
	reg    cluster_vec_num_wr_en_o;
	reg    search_end_o;

    wire   [7:0] cnt_8b;
	wire   cnt_8b_is_exact_thr;
	wire   cnt_8b_is_aprox_thr;
	
    reg    cnt_8b_en;
	reg    cnt_8b_clr;

cnt_8b inst_cnt_8b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_8b_en),      // input wire CE
    .SCLR(cnt_8b_clr),  // input wire SCLR
    .Q(cnt_8b)        // output wire [7 : 0] Q
    );

    assign cnt_8b_is_exact_thr = (cnt_8b == EXACT_NUM_i);
    assign cnt_8b_is_aprox_thr = (cnt_8b == APROX_NUM_i);

    wire   [5:0] cnt_6b;
    reg    cnt_6b_en;
	reg    cnt_6b_clr;

cnt_6b inst_cnt_6b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_6b_en),      // input wire CE
    .SCLR(cnt_6b_clr),  // input wire SCLR
    .Q(cnt_6b)        // output wire [7 : 0] Q
    );

DLY_1_6b inst_buffered_id_index (
    .clk_i(clk_i),
	.ce_i(cnt_6b_en),
	.in_i(cnt_6b),
	.out_o(buffered_id_index_o)
    );
	
    reg    [11:0] c_state;
    reg    [11:0] n_state;

    parameter [11:0] s_idle   = 12'b0000_0000_0001,
	                 s_quary  = 12'b0000_0000_0010,
					 s_coef0  = 12'b0000_0000_0100,
					 s_exact0 = 12'b0000_0000_1000,
					 s_wait0  = 12'b0000_0001_0000,
					 s_coef1  = 12'b0000_0010_0100,
					 s_approx = 12'b0000_0100_0000,
					 s_wait1  = 12'b0000_1000_0000,
					 s_filter = 12'b0001_0000_0000,
					 s_exact1 = 12'b0010_0000_0000,
					 s_wait2  = 12'b0100_0000_0000,
					 s_min10  = 12'b1000_0000_0000;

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
	      quant_query_rd_en_o = 1'b0;
		  quant_query_wr_addr_en_o = 1'b0;
		  quant_query_wr_addr_clr_o = 1'b0;
		  pre_cmptd_coef_rd_en_o = 1'b0;
	      exact_approx_dcu_mode_o = 2'b00;
		  exact_dist_init_o = 2'b00;
		  find_min_en_o = 1'b0;
		  no_more_data_o = 1'b0;
		  factor_short_long_code_rd_end_clr_o = 1'b0;
	      factor_rd_init_o = 1'b0;
	      short_code_rd_init_o = 1'b0;
	      long_code_rd_init_o = 1'b0;
          long_code_rd_cmpl_o = 1'b0;		  
          cluster_vec_num_wr_en_o = 1'b0;		  
		  search_end_o = 1'b0;
		  cnt_8b_en = 1'b0;
		  cnt_8b_clr = 1'b0;
		  cnt_6b_en = 1'b0;
		  cnt_6b_clr = 1'b0;		  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(search_en_i)
					   begin
						  quant_query_wr_addr_clr_o = 1'b1;
						  cnt_6b_clr = 1'b1;
						  n_state = s_quary;
					   end					
					else
					   begin
					      n_state = s_idle;
					   end
                 end
          s_quary:begin	    
                    quant_query_rd_en_o = 1'b1;		  
					quant_query_wr_addr_en_o = 1'b1;
		            if(quant_query_wr_addr_is_thr_i)
					   begin
					      pre_cmptd_coef_rd_en_o = 1'b1;
		                  exact_dist_init_o = 2'b01;
					      find_min_en_o = 1'b1;
		                  cnt_8b_clr = 1'b1;	
                          cnt_6b_en = 1'b1;						  
						  n_state = s_coef0;
					   end					
					else
					   begin
					      n_state = s_quary;
					   end		   
                 end			
          s_coef0:begin
                    n_state = s_exact0;
                 end  
		  s_exact0:begin
					factor_short_long_code_rd_end_clr_o = 1'b1;
					factor_rd_init_o = 1'b1;
					short_code_rd_init_o = 1'b1;
					long_code_rd_init_o = 1'b1;
					cnt_8b_en = 1'b1;
					n_state = s_wait0;		  		  
		         end
		  s_wait0:begin
		            casex({factor_short_code_long_code_rd_end_i,cnt_8b_is_exact_thr})
					2'b0x:begin
					         n_state = s_wait0;
					      end
					2'b10:begin
					         pre_cmptd_coef_rd_en_o = 1'b1; 
                             cnt_6b_en = 1'b1;							 
						     n_state = s_coef0;
					      end
					2'b11:begin
					         pre_cmptd_coef_rd_en_o = 1'b1;
							 no_more_data_o = 1'b1;
		                     cnt_8b_clr = 1'b1;			
                             cnt_6b_en = 1'b1;							 
					         n_state = s_coef1;
					      end
					endcase
		         end
          s_coef1:begin
		            exact_approx_dcu_mode_o = 2'b01;
                    n_state = s_approx;
                 end 
          s_approx:begin
		            exact_approx_dcu_mode_o = 2'b01;
					factor_short_long_code_rd_end_clr_o = 1'b1;
					factor_rd_init_o = 1'b1;
					short_code_rd_init_o = 1'b1;
					cluster_vec_num_wr_en_o = 1'b1;
					cnt_8b_en = 1'b1;
                    n_state = s_wait1;
                 end 
          s_wait1:begin
		            exact_approx_dcu_mode_o = 2'b01;
		            casex({factor_short_code_rd_end_i,cnt_8b_is_aprox_thr})
					2'b0x:begin
					         n_state = s_wait1;
					      end
					2'b10:begin
					         pre_cmptd_coef_rd_en_o = 1'b1;  
							 cnt_6b_en = 1'b1;
						     n_state = s_coef1;
					      end
					2'b11:begin
					         n_state = s_filter;
					      end
					endcase		  
                 end 				 
          s_filter:begin
		            if(approx_dist_rd_end_i)
					   begin
		                  exact_dist_init_o = 2'b10;
					      find_min_en_o = 1'b1;		  
						  n_state = s_exact1;
					   end					
					else
					   begin
					      n_state = s_filter;
					   end			  
                 end
          s_exact1:begin
		            exact_approx_dcu_mode_o = 2'b10;
					long_code_rd_init_o = 1'b1;
                    n_state = s_wait2;
                 end 	 
          s_wait2:begin
                    exact_approx_dcu_mode_o = 2'b10;
		            if(filtered_data_rd_end_i)
					   begin
					      no_more_data_o = 1'b1;
					      long_code_rd_cmpl_o = 1'b1;		  
						  n_state = s_min10;
					   end					
					else
					   begin
					      n_state = s_wait2;
					   end						
                 end	
          s_min10:begin
                    exact_approx_dcu_mode_o = 2'b10;
		            if(find_min_end_i)
					   begin  
						  n_state = s_idle;
					   end					
					else
					   begin
					      n_state = s_min10;
					   end	
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
