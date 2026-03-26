`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/16 14:08:00
// Design Name: 
// Module Name: Min_Exact_Dist_ctrl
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
module Min_Exact_Dist_ctrl(
    clk_i,
	rst_i,
	
	find_min_en_i,
	no_more_data_i,
	
	cnt_2b_clr_o,
	cnt_2b_clr8_o,
	cnt_2b_ce8_o,
	
	cnt_4b_clr_o,
	cnt_4b_ce_o,
	
	min_32_sel_o,
	S4_din_wr_o,
	min_32_wr_o,
	
    top_out_vld_o,	
	find_min_end_o
    );

    input  clk_i;
	input  rst_i;
	
	input  find_min_en_i;
	input  no_more_data_i;	
	
	output cnt_2b_clr_o;	
	output cnt_2b_clr8_o;
	output cnt_2b_ce8_o;
	
	output cnt_4b_clr_o;	
	output cnt_4b_ce_o;

	output min_32_sel_o;
	output S4_din_wr_o;
	output min_32_wr_o;	
	
	output top_out_vld_o;
	output find_min_end_o;

	reg    cnt_2b_clr_o;	
	reg    cnt_2b_clr8_o;
	reg    cnt_2b_ce8_o;
	
	reg    cnt_4b_clr_o;	
	reg    cnt_4b_ce_o;
	
	reg    min_32_sel_o;
	reg    S4_din_wr_o;
	reg    min_32_wr_o;	
	
	reg    top_out_vld_o;
	reg    find_min_end_o;
	
    reg    cnt_clr;
	reg    cnt_ce;

    wire   [4:0] cnt_q;

	reg    min_cnt_clr;
	reg    min_cnt_ce;

    wire   [4:0] min_cnt;
	
	wire   min_cnt_is_thr;

cnt_5b inst_cnt_5b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_ce),      // input wire CE
    .SCLR(cnt_clr),  // input wire SCLR
    .Q(cnt_q)        // output wire [4 : 0] Q
    );

cnt_5b inst_min_cnt (
    .CLK(clk_i),    // input wire CLK
    .CE(min_cnt_ce),      // input wire CE
    .SCLR(min_cnt_clr),  // input wire SCLR
    .Q(min_cnt)        // output wire [4 : 0] Q
    );

    assign min_cnt_is_thr = (min_cnt == 5'b0_1001);

    reg    [8:0] c_state;
    reg    [8:0] n_state;

    parameter [8:0] s_idle        = 9'b0_0000_0001,
	                s_insert_sort = 9'b0_0000_0010,
                    s_wait        = 9'b0_0000_0100,
					s_1st_8       = 9'b0_0000_1000,
					s_2nd_8       = 9'b0_0001_0000,
					s_3rd_8       = 9'b0_0010_0000,
					s_4th_8       = 9'b0_0100_0000,
					s_min_32      = 9'b0_1000_0000,
					s_last_data   = 9'b1_0000_0000;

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
	      cnt_2b_clr_o = 1'b0;
          cnt_2b_clr8_o = 1'b0;	
          cnt_2b_ce8_o = 1'b0;		  
		  cnt_4b_clr_o = 1'b0;
		  cnt_4b_ce_o = 1'b0;			  
	      min_32_sel_o = 1'b0;
	      S4_din_wr_o = 1'b0;
	      min_32_wr_o = 1'b0;	
	      top_out_vld_o = 1'b0;
	      find_min_end_o = 1'b0;		  	  
          cnt_clr = 1'b0;
		  cnt_ce = 1'b0;
		  min_cnt_clr = 1'b0;
		  min_cnt_ce = 1'b0;
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(find_min_en_i)
					   begin
						  cnt_2b_clr_o = 1'b1;
						  min_cnt_clr = 1'b1;
                          n_state = s_insert_sort;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_insert_sort:begin
		            if(no_more_data_i)
					   begin
					      cnt_clr = 1'b1;						  
                          n_state = s_wait;
                       end
                    else
					   begin
                          n_state = s_insert_sort;
                       end  
                 end				 
          s_wait:begin
		            if(cnt_q[2])
					   begin
					      cnt_2b_clr8_o = 1'b1;
						  cnt_4b_clr_o = 1'b1;
                          n_state = s_1st_8;
                       end
                    else
					   begin
					      cnt_ce = 1'b1;
                          n_state = s_wait;
                       end  
                 end		
          s_1st_8:begin
		            cnt_2b_ce8_o = 1'b1;
		            S4_din_wr_o = 1'b1;
		            n_state = s_2nd_8;	  
                 end
          s_2nd_8:begin
		            cnt_2b_ce8_o = 1'b1;
		            S4_din_wr_o = 1'b1;
		            n_state = s_3rd_8;	  
                 end	
          s_3rd_8:begin
		            cnt_2b_ce8_o = 1'b1;
		            S4_din_wr_o = 1'b1;
		            n_state = s_4th_8;	  
                 end	
          s_4th_8:begin
		            cnt_2b_ce8_o = 1'b1;
		            S4_din_wr_o = 1'b1;
					cnt_clr = 1'b1;
		            n_state = s_min_32;	  
                 end	
          s_min_32:begin
		            if(cnt_q[4])
					   begin  
                          min_32_sel_o = 1'b1;					   
                          min_32_wr_o = 1'b1;
                          cnt_clr = 1'b1;						  
                          n_state = s_last_data;
                       end
                    else
					   begin		
                          cnt_ce = 1'b1;					   
                          n_state = s_min_32;
                       end 			  
                 end
          s_last_data:begin
		            casex({cnt_q[3],min_cnt_is_thr})
					2'b0x:begin
							 cnt_ce = 1'b1;
                             n_state = s_last_data;					
					      end					   
					2'b10:begin
					         cnt_2b_clr8_o = 1'b1;
							 cnt_4b_ce_o = 1'b1;	
                             min_cnt_ce = 1'b1;
                             n_state = s_1st_8;					
					      end		
					2'b11:begin
					         top_out_vld_o = 1'b1;
							 find_min_end_o = 1'b1;
                             n_state = s_idle;					
					      end							   
					endcase	
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
 
endmodule

