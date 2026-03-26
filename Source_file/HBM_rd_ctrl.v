`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/05 13:19:19
// Design Name: 
// Module Name: HBM_rd_ctrl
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
module HBM_rd_ctrl(
    clk_i,
	rst_i,
	
	EXACT_NUM_i,
	APROX_NUM_i,
	
    hbm_rd_init_i,
	hbm_chan_rd_end_i,
	filter_fifo_empty_i,
	ID_fifo_empty_i,

	cluster_id_rd_en_o,
	base_addr_en_o,
	hbm_chan_rd_end_clr_o,	
	
	hbm_chan_rd_mode_o,
	hbm_chan_rd_init_o,
	no_more_data_o,
	hbm_rd_end_o,
	cluster_id_cnt_en_o,
	cluster_id_cnt_clr_o
    );

    input  clk_i;
	input  rst_i;	
	
    input  [7:0] EXACT_NUM_i;
	input  [7:0] APROX_NUM_i;
	
    input  hbm_rd_init_i;
	input  hbm_chan_rd_end_i;
	input  filter_fifo_empty_i;
	input  ID_fifo_empty_i;
	
    output cluster_id_rd_en_o;
	output base_addr_en_o;
	output hbm_chan_rd_end_clr_o;

	output [1:0] hbm_chan_rd_mode_o;
	output hbm_chan_rd_init_o;
	output no_more_data_o;		
	output hbm_rd_end_o;	
	output cluster_id_cnt_en_o;
	output cluster_id_cnt_clr_o;
	
    reg    cluster_id_rd_en_o;
	reg    base_addr_en_o;
	reg    hbm_chan_rd_end_clr_o;

	reg    [1:0] hbm_chan_rd_mode_o;
	reg    hbm_chan_rd_init_o;
	reg    no_more_data_o;		
	reg    hbm_rd_end_o;	
	reg    cluster_id_cnt_en_o;
	reg    cluster_id_cnt_clr_o;
	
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

    reg    [11:0] c_state;
    reg    [11:0] n_state;

    parameter [11:0] s_idle   = 12'b0000_0000_0001,
	                 s_exact  = 12'b0000_0000_0010,
					 s_id0    = 12'b0000_0000_0100,
					 s_addr0  = 12'b0000_0000_1000,
					 s_wait0  = 12'b0000_0001_0000,
					 s_approx = 12'b0000_0010_0000,
					 s_id1    = 12'b0000_0100_0000,
					 s_addr1  = 12'b0000_1000_0000,
					 s_wait1  = 12'b0001_0000_0000,
					 s_filter = 12'b0010_0000_0000,
					 s_wait2  = 12'b0100_0000_0000,
					 s_end    = 12'b1000_0000_0000;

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
	      cluster_id_rd_en_o = 1'b0;
		  base_addr_en_o = 1'b0;
		  hbm_chan_rd_end_clr_o = 1'b0;
		  hbm_chan_rd_mode_o = 2'b00;
          hbm_chan_rd_init_o = 1'b0;		  
          no_more_data_o = 1'b0;		  
		  hbm_rd_end_o = 1'b0;  
	      cluster_id_cnt_en_o = 1'b0;
	      cluster_id_cnt_clr_o = 1'b0;		  
		  cnt_8b_en = 1'b0;
		  cnt_8b_clr = 1'b0;  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(hbm_rd_init_i)
					   begin
					      cluster_id_cnt_clr_o = 1'b1;
						  cnt_8b_clr = 1'b1;
						  n_state = s_exact;
					   end					
					else
					   begin
					      n_state = s_idle;
					   end
                 end
          s_exact:begin	    
		            if(cnt_8b_is_exact_thr)
					   begin
						  cnt_8b_clr = 1'b1;
						  n_state = s_approx;
					   end					
					else
					   begin
					      cluster_id_rd_en_o = 1'b1;
					      n_state = s_id0;
					   end		    
                 end			
          s_id0:begin
                    n_state = s_addr0;
                 end  
		  s_addr0:begin
		            base_addr_en_o = 1'b1;
					hbm_chan_rd_end_clr_o = 1'b1;
					hbm_chan_rd_init_o = 1'b1;
					n_state = s_wait0;		  		  
		         end
		  s_wait0:begin
		            if(hbm_chan_rd_end_i)
					   begin
					      cluster_id_cnt_en_o = 1'b1;
						  cnt_8b_en = 1'b1;
						  n_state = s_exact;
					   end					
					else
					   begin
					      n_state = s_wait0;
					   end	
		         end
          s_approx:begin
		            if(cnt_8b_is_aprox_thr)
					   begin
						  n_state = s_filter;
					   end					
					else
					   begin
					      cluster_id_rd_en_o = 1'b1;
					      n_state = s_id1;
					   end	
                 end 
          s_id1:begin
                    n_state = s_addr1;
                 end 	
          s_addr1:begin
		            base_addr_en_o = 1'b1;
					hbm_chan_rd_end_clr_o = 1'b1;
					hbm_chan_rd_mode_o = 2'b01;
					hbm_chan_rd_init_o = 1'b1;
					n_state = s_wait1;	
                 end 					 
          s_wait1:begin
		            if(hbm_chan_rd_end_i)
					   begin
					      cluster_id_cnt_en_o = 1'b1;
						  cnt_8b_en = 1'b1;
						  n_state = s_approx;
					   end					
					else
					   begin
					      n_state = s_wait1;
					   end		  
                 end 				 
          s_filter:begin
					hbm_chan_rd_end_clr_o = 1'b1;
					hbm_chan_rd_mode_o = 2'b10;
					hbm_chan_rd_init_o = 1'b1;
					n_state = s_wait2;			  		  
                 end
          s_wait2:begin
		            if(filter_fifo_empty_i)
					   begin
						  n_state = s_wait2;
					   end					
					else
					   begin
					      n_state = s_end;
					   end						
                 end					 
          s_end:begin
		            if(ID_fifo_empty_i)
					   begin 
                          no_more_data_o = 1'b1;		  
		                  hbm_rd_end_o = 1'b1; 					   
						  n_state = s_idle;
					   end					
					else
					   begin
					      n_state = s_end;
					   end	
                 end				 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
