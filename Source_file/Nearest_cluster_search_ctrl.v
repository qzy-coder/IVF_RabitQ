`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/01 22:43:33
// Design Name: 
// Module Name: Nearest_cluster_search_ctrl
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
module Nearest_cluster_search_ctrl(
    clk_i,
	rst_i,
 
	search_en_i,
	
	centroid_num_dim_cnt_is_thr_i,
	nprobe_num_dim_cnt_is_thr_i,
	qr_Sq_num_dim_cnt_is_thr_i,
	query_num_dim_cnt_is_thr_i,
	
	filter_end_i,
    max_abs_end_i,
	
	query_non_prin_addr_is_thr_i,
	query_all_prin_comp_i,
	
    centroid_vld_o,
    centroid_num_dim_cnt_en_o,
	centroid_num_dim_cnt_clr_o,
	centroid_dim_cnt_clr_o,
	query_RAM_base_addr_clr_o,
	query_RAM_base_addr_en_o,
	centroid_id_cnt_clr_o,
	coef_end_o,

    PE_sub_data_sel_o,
	PE_mul_data_sel_o,
	
	Euc_dist_init_o,
	filter_en_o,
	
    selected_cluster_id_wr_addr_clr_o,
	filter_or_coef_gen_o,
	selected_centroid_addr_RAM_rd_o,
	
	max_abs_en_o,
	query_non_prin_addr_set_o,
	query_non_prin_addr_en_o,
	qr_Sq_fifo_wr_en_o,
	qr_Sq_fifo_rd_en_o,
	search_end_o
    );
	
    input  clk_i;
	input  rst_i;	
	
	input  search_en_i;
	
	input  centroid_num_dim_cnt_is_thr_i;
	input  nprobe_num_dim_cnt_is_thr_i;
	input  qr_Sq_num_dim_cnt_is_thr_i;
	input  query_num_dim_cnt_is_thr_i;	
	
	input  filter_end_i;
    input  max_abs_end_i;

	input  query_non_prin_addr_is_thr_i;
	input  query_all_prin_comp_i;
	
	output centroid_vld_o;
    output centroid_num_dim_cnt_en_o;
	output centroid_num_dim_cnt_clr_o;
	output centroid_dim_cnt_clr_o;
	output query_RAM_base_addr_clr_o;
	output query_RAM_base_addr_en_o;
	output centroid_id_cnt_clr_o;	
	
	output [1:0] PE_sub_data_sel_o;
	output [1:0] PE_mul_data_sel_o;
	
	output Euc_dist_init_o;
	output filter_en_o;
	
    output selected_cluster_id_wr_addr_clr_o;
	output filter_or_coef_gen_o;
	output selected_centroid_addr_RAM_rd_o;
	
	output max_abs_en_o;
	output query_non_prin_addr_set_o;
	output query_non_prin_addr_en_o;
	output qr_Sq_fifo_wr_en_o;
	output qr_Sq_fifo_rd_en_o;	
	output search_end_o;
	output coef_end_o;

	reg    centroid_vld_o;
    reg    centroid_num_dim_cnt_en_o;
	reg    centroid_num_dim_cnt_clr_o;
	reg    centroid_dim_cnt_clr_o;
	reg    query_RAM_base_addr_clr_o;
	reg    query_RAM_base_addr_en_o;
	reg    centroid_id_cnt_clr_o;	
	
	reg    [1:0] PE_sub_data_sel_o;
	reg    [1:0] PE_mul_data_sel_o;
	
	reg    Euc_dist_init_o;
	reg    filter_en_o;
	
    reg    selected_cluster_id_wr_addr_clr_o;
	reg    filter_or_coef_gen_o;	
	reg    selected_centroid_addr_RAM_rd_o;
	
	reg    max_abs_en_o;
	reg    query_non_prin_addr_set_o;
	reg    query_non_prin_addr_en_o;	
	reg    qr_Sq_fifo_wr_en_o;
	reg    qr_Sq_fifo_rd_en_o;	
	
	reg    search_end_o;

    reg    cnt_5b_en;
	reg    cnt_5b_clr;

	reg    coef_end_o;
	wire   [4:0] cnt_5b;

cnt_5b inst_cnt_5b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_5b_en),      // input wire CE
    .SCLR(cnt_5b_clr),  // input wire SCLR
    .Q(cnt_5b)        // output wire [4 : 0] Q
    );

    reg    [8:0] c_state;
    reg    [8:0] n_state;

    parameter [8:0] s_idle   = 9'b0_0000_0001,
	                s_judge  = 9'b0_0000_0010,
                    s_filter = 9'b0_0000_0100,
					s_step1  = 9'b0_0000_1000,
					s_step2  = 9'b0_0001_0000,
					s_step3  = 9'b0_0010_0000,
					s_step4  = 9'b0_0100_0000,
					s_wait   = 9'b0_1000_0000,
					s_step5  = 9'b1_0000_0000;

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
          centroid_vld_o = 1'b0;
          centroid_num_dim_cnt_en_o = 1'b0;
	      centroid_num_dim_cnt_clr_o = 1'b0;
	      centroid_dim_cnt_clr_o = 1'b0;
	      query_RAM_base_addr_clr_o = 1'b0;
	      query_RAM_base_addr_en_o = 1'b0;
	      centroid_id_cnt_clr_o = 1'b0;
          PE_sub_data_sel_o = 2'b00;
	      PE_mul_data_sel_o = 2'b00;
	      Euc_dist_init_o = 1'b0;
	      filter_en_o = 1'b0;
		  selected_cluster_id_wr_addr_clr_o = 1'b0;
		  filter_or_coef_gen_o = 1'b0;
		  selected_centroid_addr_RAM_rd_o = 1'b0;
		  max_abs_en_o = 1'b0;
	      query_non_prin_addr_set_o = 1'b0;
	      query_non_prin_addr_en_o = 1'b0;	
	      qr_Sq_fifo_wr_en_o = 1'b0;	
	      qr_Sq_fifo_rd_en_o = 1'b0;
          cnt_5b_en = 1'b0;
	      cnt_5b_clr = 1'b0;		  
	      search_end_o = 1'b0;
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(search_en_i)
					   begin
					      centroid_num_dim_cnt_clr_o = 1'b1;
						  centroid_dim_cnt_clr_o = 1'b1;
						  query_RAM_base_addr_clr_o = 1'b1;
						  centroid_id_cnt_clr_o = 1'b1;
                          n_state = s_judge;
						  Euc_dist_init_o = 1'b1;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_judge:begin
		            casex({query_num_dim_cnt_is_thr_i,centroid_num_dim_cnt_is_thr_i})
					2'b1x:begin
					         search_end_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b01:begin
					         
							 selected_cluster_id_wr_addr_clr_o = 1'b1;
                             n_state = s_filter;					
					      end		
					2'b00:begin
					         centroid_vld_o = 1'b1;
							 centroid_num_dim_cnt_en_o = 1'b1;
							 filter_en_o = 1'b1;
                             n_state = s_judge;					
					      end							
					endcase		   
                 end				 
          s_filter:begin
		            if(filter_end_i)
					   begin
					      centroid_num_dim_cnt_clr_o = 1'b1;
						  centroid_dim_cnt_clr_o = 1'b1;
						  centroid_id_cnt_clr_o = 1'b1;					   
                          n_state = s_step1;
                       end
                    else
					   begin
                          n_state = s_filter;
                       end  
                 end		
          s_step1:begin // (1) ||q_d - c||^2
		            if(nprobe_num_dim_cnt_is_thr_i)
					   begin   
					      centroid_num_dim_cnt_clr_o = 1'b1;
						  centroid_dim_cnt_clr_o = 1'b1;
						  centroid_id_cnt_clr_o = 1'b1;						   
                          n_state = s_step2;
                       end
                    else
					   begin
					      centroid_vld_o = 1'b1;
		                  centroid_num_dim_cnt_en_o = 1'b1;
					      selected_centroid_addr_RAM_rd_o = 1'b1;
		                  filter_or_coef_gen_o = 1'b1;					   
                          n_state = s_step1;
                       end 		  
                 end
          s_step2:begin // (2) sum(q_d - c)
		            if(nprobe_num_dim_cnt_is_thr_i)
					   begin   	
                          max_abs_en_o = 1'b1;					   
                          n_state = s_step3;
                       end
                    else
					   begin
					      centroid_vld_o = 1'b1;
		                  centroid_num_dim_cnt_en_o = 1'b1;
						  PE_mul_data_sel_o = 2'b01;
					      selected_centroid_addr_RAM_rd_o = 1'b1;
		                  filter_or_coef_gen_o = 1'b1;					   
                          n_state = s_step2;
                       end 	
                 end	
          s_step3:begin // (3) max(|q_d - c|)
		            casex({max_abs_end_i,query_all_prin_comp_i})
					2'b0x:begin
					         n_state = s_step3;
					      end
					2'b10:begin
					         query_non_prin_addr_set_o = 1'b1;
					         n_state = s_step4;
					      end
					2'b11:begin
					         centroid_num_dim_cnt_clr_o = 1'b1;
						     centroid_dim_cnt_clr_o = 1'b1;
						     query_RAM_base_addr_en_o = 1'b1;
						     centroid_id_cnt_clr_o = 1'b1;
							 coef_end_o = 1'b1;					
					         n_state = s_judge;
					      end						  
					endcase	
                 end
          s_step4:begin // (4) ||q_r||^2
		            PE_sub_data_sel_o = 2'b10;
		            query_non_prin_addr_en_o = 1'b1;
					qr_Sq_fifo_wr_en_o = 1'b1;
		            if(query_non_prin_addr_is_thr_i)
					   begin	
                          cnt_5b_clr = 1'b1;					   
                          n_state = s_wait;
                       end
                    else
					   begin
                          n_state = s_step4;
                       end  		            
                 end
          s_wait:begin 
		            if(cnt_5b == 5'b1_1100)
					   begin	
					      centroid_num_dim_cnt_clr_o = 1'b1;
						  centroid_dim_cnt_clr_o = 1'b1;					      
                          n_state = s_step5;
                       end
                    else
					   begin
                          cnt_5b_en = 1'b1;						   
                          n_state = s_wait;
                       end  
                 end
          s_step5:begin // (5) ||q_r||^2 - epsilon_d
		            centroid_num_dim_cnt_en_o = 1'b1;
		            PE_sub_data_sel_o = 2'b11;
					PE_mul_data_sel_o = 2'b10;
					qr_Sq_fifo_rd_en_o = 1'b1;
		            if(qr_Sq_num_dim_cnt_is_thr_i)
					   begin	
					      centroid_num_dim_cnt_clr_o = 1'b1;
						  centroid_dim_cnt_clr_o = 1'b1;
						  query_RAM_base_addr_en_o = 1'b1;
						  centroid_id_cnt_clr_o = 1'b1;		
						  coef_end_o = 1'b1;					      
                          n_state = s_judge;
                       end
                    else
					   begin
                          n_state = s_step5;
                       end 		  
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
