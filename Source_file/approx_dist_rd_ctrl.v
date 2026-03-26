`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/03 16:14:45
// Design Name: 
// Module Name: approx_dist_rd_ctrl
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
module approx_dist_rd_ctrl(
    clk_i,
	rst_i,
	
	APROX_NUM_i,
	vec_num_i,
	
	dist_rd_en_i,
	
	vec_num_fifo_empty_i,
	approx_dist_fifo_empty_i,
	
	vec_num_fifo_rd_en_o,
	approx_dist_fifo_rd_en_o,
	approx_dist_rd_end_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [7:0] APROX_NUM_i;
	input  [15:0] vec_num_i;
	
	input  dist_rd_en_i;
	
	input  vec_num_fifo_empty_i;
	input  approx_dist_fifo_empty_i;
	
	output vec_num_fifo_rd_en_o;
	output approx_dist_fifo_rd_en_o;
	output approx_dist_rd_end_o;

	reg    vec_num_fifo_rd_en_o;
	reg    approx_dist_fifo_rd_en_o;
    reg    approx_dist_rd_end_o;
	
    reg    cnt_16b_en;
	reg    cnt_16b_clr;
    reg    cnt_8b_en;
	reg    cnt_8b_clr;
	
	wire   [15:0] cnt_16b;
    wire   cnt_16b_is_thr;
	
	wire   [7:0] cnt_8b;
    wire   cnt_8b_is_thr;
	
cnt_16b inst_cnt_16b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_16b_en),      // input wire CE
    .SCLR(cnt_16b_clr),  // input wire SCLR
    .Q(cnt_16b)        // output wire [4 : 0] Q
    );

cnt_8b inst_cnt_8b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_8b_en),      // input wire CE
    .SCLR(cnt_8b_clr),  // input wire SCLR
    .Q(cnt_8b)        // output wire [4 : 0] Q
    );

    assign cnt_16b_is_thr = (cnt_16b == vec_num_i);
    assign cnt_8b_is_thr = (cnt_8b == APROX_NUM_i);

    reg    [2:0] c_state;
    reg    [2:0] n_state;

    parameter [2:0] s_idle = 3'b001,
	                s_num  = 3'b010,
					s_data = 3'b100;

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
          vec_num_fifo_rd_en_o = 1'b0;
          approx_dist_fifo_rd_en_o = 1'b0;
		  approx_dist_rd_end_o = 1'b0;
          cnt_16b_en = 1'b0;			  
	      cnt_16b_clr = 1'b0;		
          cnt_8b_en = 1'b0;	
	      cnt_8b_clr = 1'b0;			  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(dist_rd_en_i)
					   begin
						  cnt_8b_clr = 1'b1;
                          n_state = s_num;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_num:begin
		            casex({cnt_8b_is_thr,vec_num_fifo_empty_i})
					2'b1x:begin
					         approx_dist_rd_end_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b01:begin
                             n_state = s_num;					
					      end		
					2'b00:begin
					         vec_num_fifo_rd_en_o = 1'b1;
							 cnt_16b_clr = 1'b1;
                             n_state = s_data;					
					      end							
					endcase		   
                 end				 
          s_data:begin
		            casex({cnt_16b_is_thr,approx_dist_fifo_empty_i})
					2'b1x:begin
					         cnt_8b_en = 1'b1;
                             n_state = s_num;					
					      end
					2'b01:begin
                             n_state = s_data;					
					      end		
					2'b00:begin
					         approx_dist_fifo_rd_en_o = 1'b1;
							 cnt_16b_en = 1'b1;
                             n_state = s_data;					
					      end							
					endcase		   
                 end				 		 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
