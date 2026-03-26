`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/31 19:45:16
// Design Name: 
// Module Name: factor_buffer_rd_ctrl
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
module factor_buffer_rd_ctrl(
    clk_i,
	rst_i,
	
	vec_num_i,
	
	rd_init_i,
	fifo_empty_i,
	
	fifo_rd_en_o,
	data_vld_o,
	rd_end_set_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [15:0] vec_num_i;//if the num of vector in clustering is 1024, vec_num_i = 1024/64 = 16
	
	input  rd_init_i;
	input  fifo_empty_i;
	
	output fifo_rd_en_o;
	output data_vld_o;
	output rd_end_set_o;
	
	reg    fifo_rd_en_o;
	reg    rd_end_set_o;	

    reg    cnt_16b_en;
	reg    cnt_16b_clr;
	
	wire   [15:0] cnt_16b;
    wire   cnt_16b_is_thr;
	
cnt_16b inst_cnt_16b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_16b_en),      // input wire CE
    .SCLR(cnt_16b_clr),  // input wire SCLR
    .Q(cnt_16b)        // output wire [4 : 0] Q
    );

    assign cnt_16b_is_thr = (cnt_16b == vec_num_i);

    reg    [1:0] c_state;
    reg    [1:0] n_state;

    parameter [1:0] s_idle = 2'b01,
	                s_data = 2'b10;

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
          fifo_rd_en_o = 1'b0;
          rd_end_set_o = 1'b0;
          cnt_16b_en = 1'b0;
	      cnt_16b_clr = 1'b0;		  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(rd_init_i)
					   begin
						  cnt_16b_clr = 1'b1;
                          n_state = s_data;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_data:begin
		            casex({cnt_16b_is_thr,fifo_empty_i})
					2'b1x:begin
					         rd_end_set_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b01:begin
                             n_state = s_data;					
					      end		
					2'b00:begin
					         fifo_rd_en_o = 1'b1;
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

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) data_vld_inst (
      .Q(data_vld_o),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(fifo_rd_en_o)       // Data input
   );	
	
endmodule
