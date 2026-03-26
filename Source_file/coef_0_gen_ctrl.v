`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/16 00:22:37
// Design Name: 
// Module Name: coef_0_gen_ctrl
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
module coef_0_gen_ctrl(
    clk_i,
	rst_i,
	
	gen_en_i,
	
	fifo_empty_i,
	
	fifo_rd_en_o
    );

    input  clk_i;
	input  rst_i;
	
	input  gen_en_i;
	
	input  fifo_empty_i;
	
	output fifo_rd_en_o;
	
	reg    fifo_rd_en_o;
	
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
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            if(gen_en_i)
					   begin
                          n_state = s_data;
                       end
                    else
					   begin
                          n_state = s_idle;
                       end  
                 end
          s_data:begin
		            if(fifo_empty_i)
					   begin
                          n_state = s_idle;
                       end
                    else
					   begin
					      fifo_rd_en_o = 1'b1;
                          n_state = s_data;
                       end  
                 end				 			 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end
	
endmodule
