`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/07 11:25:13
// Design Name: 
// Module Name: cluster_filter_ctrl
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
module cluster_filter_ctrl(
    clk_i,
	rst_i,
	
	Nprobe_NUM_i,
	filter_en_i,
	cnt_11b_q_is_thr_i,
	Reg_group_dout_sel_i,
	
	cnt_11b_clr_o,
	cnt_2b_clr_o,
	cnt_5b_clr_o,
	cnt_5b_ce0_o,
	cnt_5b_ce1_o,
	cnt_5b_ce2_o,
	cnt_5b_ce3_o,	
    cluster_id_vld_o,	
	filter_end_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [5:0] Nprobe_NUM_i;
	input  filter_en_i;
    input  cnt_11b_q_is_thr_i;
	input  [1:0] Reg_group_dout_sel_i;
	
	output cnt_11b_clr_o;
	output cnt_2b_clr_o;	
	output cnt_5b_clr_o;	
	output cnt_5b_ce0_o;
	output cnt_5b_ce1_o;
	output cnt_5b_ce2_o;
	output cnt_5b_ce3_o;		
	output cluster_id_vld_o;
	output filter_end_o;

	reg    cnt_11b_clr_o;
	reg    cnt_2b_clr_o;	
	reg    cnt_5b_clr_o;	
	reg    cnt_5b_ce;
	reg    cluster_id_vld_o;
    reg    filter_end_o;
    reg    cnt_clr;
	reg    cnt_ce;

    wire   [5:0] cnt_q;
	wire   cnt_is_7;
	wire   cnt_is_thr;

cnt_6b inst_cnt_6b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_ce),      // input wire CE
    .SCLR(cnt_clr),  // input wire SCLR
    .Q(cnt_q)        // output wire [5 : 0] Q
    );

    assign cnt_is_7 = (cnt_q == 6'b00_0111);
    assign cnt_is_thr = (cnt_q == Nprobe_NUM_i);

    reg    [8:0] c_state;
    reg    [8:0] n_state;

    parameter [8:0] s_idle        = 9'b0_0000_0001,
	                s_insert_sort = 9'b0_0000_0010,
                    s_wait        = 9'b0_0000_0100,
					s_merge_sort1 = 9'b0_0000_1000,
					s_merge_sort2 = 9'b0_0001_0000,
					s_merge_sort3 = 9'b0_0010_0000,
					s_merge_sort4 = 9'b0_0100_0000,
					s_merge_sort5 = 9'b0_1000_0000,
					s_merge_sort6 = 9'b1_0000_0000;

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
	      cnt_11b_clr_o = 1'b0;
	      cnt_2b_clr_o = 1'b0;	
	      cnt_5b_clr_o = 1'b0;	
	      cnt_5b_ce = 1'b0;
	      cluster_id_vld_o = 1'b0;
          filter_end_o = 1'b0;
          cnt_clr = 1'b0;
	      cnt_ce = 1'b0;
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(filter_en_i)
					   begin
					      cnt_11b_clr_o = 1'b1;
						  cnt_2b_clr_o = 1'b1;
                          n_state = s_insert_sort;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_insert_sort:begin
		            if(cnt_11b_q_is_thr_i)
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
		            if(cnt_is_7)
					   begin
					      cnt_5b_clr_o = 1'b1;
						  cnt_clr = 1'b1;
                          n_state = s_merge_sort1;
                       end
                    else
					   begin
					      cnt_ce = 1'b1;
                          n_state = s_wait;
                       end  
                 end		
          s_merge_sort1:begin
		            if(cnt_is_thr)
					   begin
					      filter_end_o = 1'b1;
                          n_state = s_idle;
                       end
                    else
					   begin
                          n_state = s_merge_sort2;
                       end  	  
                 end
          s_merge_sort2:begin
                    n_state = s_merge_sort3;
                 end	
          s_merge_sort3:begin
                    n_state = s_merge_sort4;
                 end
          s_merge_sort4:begin
                    n_state = s_merge_sort5;
                 end
          s_merge_sort5:begin
                    n_state = s_merge_sort6;
                 end
          s_merge_sort6:begin
		            cnt_5b_ce = 1'b1;
		            cluster_id_vld_o = 1'b1;
		            cnt_ce = 1'b1;
                    n_state = s_merge_sort1;
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
 
	assign cnt_5b_ce0_o = (cnt_5b_ce & (Reg_group_dout_sel_i == 2'b00));
	assign cnt_5b_ce1_o = (cnt_5b_ce & (Reg_group_dout_sel_i == 2'b01));
	assign cnt_5b_ce2_o = (cnt_5b_ce & (Reg_group_dout_sel_i == 2'b10));
	assign cnt_5b_ce3_o = (cnt_5b_ce & (Reg_group_dout_sel_i == 2'b11));	
 
endmodule
