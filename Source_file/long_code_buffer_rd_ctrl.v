`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/31 19:46:12
// Design Name: 
// Module Name: long_code_buffer_rd_ctrl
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
module long_code_buffer_rd_ctrl(
    clk_i,
	rst_i,
	
	vec_num_i,
	pca_num_i,
	
	mode_i,
	
	rd_init_i,
	rd_cmpl_i,
	
	fifo_empty_i,
	
	fifo_rd_en_o,

	data_vld_o,
	data_sof_o,
	data_eof_o,
	addr_clr_o,
	addr_ce_o,
	rd_end_set_o
    );

    input  clk_i;
	input  rst_i;
	
	input  [15:0] vec_num_i;
	input  [4:0] pca_num_i;
	
	input  mode_i;
	
	input  rd_init_i;
	input  rd_cmpl_i;
	
	input  [63:0] fifo_empty_i;
	
	output [63:0] fifo_rd_en_o;
	
	output [63:0] data_vld_o;
	output [63:0] data_sof_o;
	output [63:0] data_eof_o;
	
	output addr_clr_o;
	output addr_ce_o;
	output rd_end_set_o;
	
	reg    fifo_rd_en;

	reg    addr_clr_o;
	reg    addr_ce_o;	
	reg    rd_end_set_o;	

    wire   cnt_16b_en;
	reg    cnt_16b_clr;
    reg    cnt_8b_en;
	reg    cnt_8b_clr;
	
	wire   [15:0] cnt_16b;
    wire   cnt_16b_is_thr;
	
	wire   [7:0] cnt_8b;
    wire   cnt_8b_is_thr;
	
	wire   one_fifo_is_empty;
	wire   one_fifo_is_not_empty;
	
	reg    empty_mask_en;
	wire   [63:0] empty_mask;
	wire   [63:0] fifo_not_empty_after_mask;
	wire   all_fifo_not_empty_after_mask;
	
	wire   single_data_sof;
	wire   single_data_eof;
	
	wire   [63:0] data_sof;
	wire   [63:0] data_eof;
	
cnt_16b inst_cnt_16b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_16b_en),      // input wire CE
    .SCLR(cnt_16b_clr),  // input wire SCLR
    .Q(cnt_16b)        // output wire [4 : 0] Q
    );

cnt_8b inst_cnt_8b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_8b_en),      // input wire CE
    .SCLR(cnt_8b_clr | (cnt_8b_is_thr & cnt_8b_en)),  // input wire SCLR
    .Q(cnt_8b)        // output wire [4 : 0] Q
    );

    assign cnt_16b_is_thr = (cnt_16b == vec_num_i);
    assign cnt_8b_is_thr = (cnt_8b == {pca_num_i,3'b111});
    assign cnt_16b_en = (cnt_8b_is_thr & cnt_8b_en);

    assign one_fifo_is_empty = | fifo_empty_i;
	assign one_fifo_is_not_empty = & fifo_empty_i;

DLY_1_64b inst_empty_mask (
    .clk_i(clk_i),
	.ce_i(empty_mask_en),
	.in_i(fifo_empty_i),
	.out_o(empty_mask)
    );
	
	assign fifo_not_empty_after_mask = (~fifo_empty_i) | empty_mask;
	assign all_fifo_not_empty_after_mask = & fifo_not_empty_after_mask;
	
    reg    [3:0] c_state;
    reg    [3:0] n_state;

    parameter [3:0] s_idle    = 4'b0001,
	                s_cluster = 4'b0010,
					s_judge   = 4'b0100,
					s_data    = 4'b1000;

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
          fifo_rd_en = 1'b0;
          addr_clr_o = 1'b0;
          addr_ce_o = 1'b0;		  
          rd_end_set_o = 1'b0;
	      cnt_16b_clr = 1'b0;		
          cnt_8b_en = 1'b0;	
	      cnt_8b_clr = 1'b0;
          empty_mask_en = 1'b0;		  
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            casex({rd_init_i,mode_i})
					2'b0x:begin
					         n_state = s_idle;
					      end
					2'b10:begin
						     addr_clr_o = 1'b1;
						     cnt_16b_clr = 1'b1;
						     cnt_8b_clr = 1'b1;					
					         n_state = s_cluster;
					      end
					2'b11:begin				
					         n_state = s_judge;
					      end
					endcase
                 end
          s_cluster:begin
		            casex({cnt_16b_is_thr,one_fifo_is_empty})
					2'b1x:begin
					         rd_end_set_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b01:begin
                             n_state = s_cluster;					
					      end		
					2'b00:begin
					         fifo_rd_en = 1'b1;
							 addr_ce_o = 1'b1;
							 cnt_8b_en = 1'b1;
                             n_state = s_cluster;					
					      end							
					endcase		   
                 end			
          s_judge:begin
                    casex({rd_cmpl_i,one_fifo_is_not_empty})
					2'b1x:begin
					         n_state = s_idle;
					      end
					2'b00:begin
						     addr_clr_o = 1'b1;
						     cnt_8b_clr = 1'b1;	
                             empty_mask_en = 1'b1;							 
					         n_state = s_data;
					      end
					2'b01:begin				
					         n_state = s_judge;
					      end					
					endcase
                 end  
		  s_data:begin
		            casex({all_fifo_not_empty_after_mask,cnt_8b_is_thr})
					2'b0x:begin
                             n_state = s_data;					
					      end
					2'b10:begin
					         fifo_rd_en = 1'b1;
							 addr_ce_o = 1'b1;
							 cnt_8b_en = 1'b1;
                             n_state = s_data;					
					      end		
					2'b11:begin
					         fifo_rd_en = 1'b1;
							 addr_ce_o = 1'b1;
							 cnt_8b_en = 1'b1;
                             n_state = s_judge;	
					      end							
					endcase	
		         end
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end

   assign fifo_rd_en_o = mode_i ? ({64{fifo_rd_en}} & (~empty_mask)) : {64{fifo_rd_en}};

DLY_1_64b inst_data_vld (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(fifo_rd_en_o),
	.out_o(data_vld_o)
    );
   
   assign single_data_sof = (cnt_8b_en & (cnt_8b == 8'b0000_0000));
   assign single_data_eof = (cnt_8b_en & (cnt_8b == {pca_num_i,3'b111}));  
   
   assign data_sof = ({64{single_data_sof}} & (~empty_mask));
   assign data_eof = ({64{single_data_eof}} & (~empty_mask));
   
DLY_1_64b inst_data_sof (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(data_sof),
	.out_o(data_sof_o)
    );
	
DLY_1_64b inst_data_eof (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(data_eof),
	.out_o(data_eof_o)
    );	

endmodule
