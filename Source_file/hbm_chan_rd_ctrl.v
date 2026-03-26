`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/05 13:19:57
// Design Name: 
// Module Name: hbm_chan_rd_ctrl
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
module hbm_chan_rd_ctrl(
    clk_i,
	rst_i,

    coef_0_i,// coef_0 = 1 + 9 * pca_num
	coef_1_i,// coef_1 = 1 + pca_num
	coef_2_i,// coef_2 = pca_num
	
    base_addr_i,
	vec_num_i,

    filtered_base_addr_i,
    vec_ID_i,
	
    chan_rd_mode_i,
	chan_rd_init_i,
	no_more_data_i,
	
	wr_fifo_0_full_i,
	wr_fifo_1_full_i,
	
	rd_fifo_0_empty_i,
	rd_fifo_1_empty_i,

	fifo_0_wr_en_o,
	fifo_1_wr_en_o,
	
	fifo_0_rd_en_o,
	fifo_1_rd_en_o,
	vec_ID_sel_o,
	
	rd_addr_rdy_i,
	rd_addr_vld_o,
	AXI_rd_addr_o,
	AXI_rd_length_o,
	
	rd_data_vld_i,
	rd_data_last_i,
	rd_data_rdy_o,
	
    chan_rd_end_set_o	
    );

    input  clk_i;
	input  rst_i;

    input  [7:0] coef_0_i;// coef_0 = 1 + 9 * pca_num
	input  [4:0] coef_1_i;// coef_1 = 1 + pca_num
	input  [4:0] coef_2_i;// coef_2 = pca_num
	
    input  [31:0] base_addr_i;
	input  [15:0] vec_num_i;
    input  [31:0] filtered_base_addr_i;
    input  [9:0] vec_ID_i;
	
	// offset = (coef_0 * vec_ID_i[9:4] + coef_1) * 16 + coef_2 * vec_ID_i[3:0] * 8
	//           8_bit    6_bit                          5_bit    4_bit
	
    input  [1:0] chan_rd_mode_i;
	input  chan_rd_init_i;
	input  no_more_data_i;

	input  [2:0] wr_fifo_0_full_i;
	input  [2:0] wr_fifo_1_full_i;
	
	input  rd_fifo_0_empty_i;
	input  rd_fifo_1_empty_i;
	
	output [2:0] fifo_0_wr_en_o;
	output [2:0] fifo_1_wr_en_o;
	
	output fifo_0_rd_en_o;
	output fifo_1_rd_en_o;
    output vec_ID_sel_o;
	
	input  rd_addr_rdy_i;
	output rd_addr_vld_o;
	output [63:0] AXI_rd_addr_o;
	output [7:0] AXI_rd_length_o;
	
	input  rd_data_vld_i;
	input  rd_data_last_i;
	output rd_data_rdy_o;
	
    output chan_rd_end_set_o;

	reg    [2:0] fifo_0_wr_en_o;
	reg    [2:0] fifo_1_wr_en_o;
	
	reg    fifo_0_rd_en_o;
	reg    fifo_1_rd_en_o;
    reg    vec_ID_sel_o;
	
	reg    rd_addr_vld_o;
	reg    rd_data_rdy_o;
	
    reg    chan_rd_end_set_o;

    reg    base_addr_vec_num_ce;
	
    reg    [31:0] base_addr_r;
	reg    [15:0] vec_num_r;
	wire   [4:0] vec_num_step;
	
	reg    vec_num_updt;
	
    wire   vec_num_is_zero;
	wire   vec_num_less_than_16;
	
    reg    mul_8b_5b_B_sel;
	reg    mul_5b_5b_B_sel;
	wire   [4:0] mul_8b_5b_B;
	wire   [4:0] mul_5b_5b_B;
	
    wire   [12:0] exact_rd_length;
	reg    exact_rd_length_r_ce;
	
    reg    [12:0] exact_rd_length_r;
    reg    [12:0] exact_rd_length_sub_one_r;	
	reg    [31:0] exact_rd_addr_r;
	wire   [8:0] exact_addr_length_step;
	
	reg    exact_addr_length_updt;
	
    wire   exact_rd_length_is_zero;
	wire   exact_rd_length_less_than_256;

    wire   [9:0] approx_rd_length;
	reg    approx_rd_length_r_ce;
	
    reg    [9:0] approx_rd_length_r;
	reg    [9:0] approx_rd_length_sub_one_r;
	reg    [31:0] approx_rd_addr_r;
	wire   [8:0] approx_addr_length_step;
	
	reg    approx_addr_length_updt0;
	reg    approx_addr_length_updt1;
	
    wire   approx_rd_length_is_zero;
	wire   approx_rd_length_less_than_256;

    wire   [13:0] coef_0_mul_vec_ID;
	wire   [8:0] coef_2_mul_vec_ID;
    wire   [31:0] filtered_base_addr_add_coef_1;   
	wire   [31:0] filtered_addr;
	reg    filtered_addr_ce;

    reg    [1:0] axi_addr_length_sel;

    wire   [4:0] exact_factor_rd_length;
    wire   [9:0] exact_short_rd_length;
	
    wire   [4:0] approx_factor_rd_length;	
	wire   [9:0] approx_short_rd_length;
	
	wire   [15:0] axi_rd_param_fifo_din;
	wire   [15:0] axi_rd_param_fifo_dout;

    reg    axi_rd_param_fifo_wr_en;
	wire   axi_rd_param_fifo_wr_en_dly_1;
	reg    [1:0] axi_rd_param_fifo_din_sel;
	
	reg    axi_rd_param_fifo_rd_en;
	wire   axi_rd_param_fifo_empty;
	
	reg    factor_thr_ce;
	reg    short_thr_ce;
	reg    long_thr_ce0;
	reg    long_thr_ce1;
	
    always @(posedge clk_i) 
	   begin
          if(base_addr_vec_num_ce)
             begin
			    base_addr_r <= base_addr_i;
			 end
          else
		     begin
                base_addr_r <= base_addr_r;
			 end
       end
	   
    always @(posedge clk_i) 
	   begin
          if(base_addr_vec_num_ce)
             begin
			    vec_num_r <= vec_num_i;
			 end
          else if(vec_num_updt)
		     begin
                vec_num_r <= vec_num_r - {11'h000,vec_num_step};
			 end
       end

    assign vec_num_is_zero = | vec_num_r;
	assign vec_num_less_than_16 = | vec_num_r[15:4];
	assign vec_num_step = vec_num_less_than_16 ? 5'h10 : vec_num_r[4:0];

    assign mul_8b_5b_B = mul_8b_5b_B_sel ? {1'b0,vec_num_r[3:0]} : 5'b1_0000;
    assign mul_5b_5b_B = mul_5b_5b_B_sel ? {1'b0,vec_num_r[3:0]} : 5'b1_0000;
	
mul_8b_5b inst_exact_rd_length (
    .CLK(clk_i),  // input wire CLK
    .A(coef_0_i),      // input wire [7 : 0] A
    .B(mul_8b_5b_B),      // input wire [4 : 0] B
    .CE(1'b1),    // input wire CE	
    .P(exact_rd_length)      // output wire [12 : 0] P
    );

mul_5b_5b inst_approx_rd_length (
    .CLK(clk_i),  // input wire CLK
    .A(coef_1_i),      // input wire [4 : 0] A
    .B(mul_5b_5b_B),      // input wire [4 : 0] B
    .CE(1'b1),    // input wire CE	
    .P(approx_rd_length)      // output wire [9 : 0] P
    );

    always @(posedge clk_i) 
	   begin
          if(exact_rd_length_r_ce)
             begin
			    exact_rd_length_r <= exact_rd_length;
			 end
          else if(exact_addr_length_updt)
		     begin
                exact_rd_length_r <= exact_rd_length_r - {4'b0000,exact_addr_length_step};
			 end
       end
    always @(posedge clk_i) 
	   begin
          if(exact_rd_length_r_ce)
             begin
			    exact_rd_length_sub_one_r <= exact_rd_length - 1'b1;
			 end
          else 
		     begin
                exact_rd_length_sub_one_r <= exact_rd_length_sub_one_r;
			 end
       end	   
    always @(posedge clk_i) 
	   begin
          if(exact_rd_length_r_ce)
             begin
			    exact_rd_addr_r <= base_addr_r;
			 end
          else if(exact_addr_length_updt)
		     begin
                exact_rd_addr_r <= exact_rd_addr_r + {23'h00_0000,exact_addr_length_step};
			 end
       end

    assign exact_rd_length_is_zero = | exact_rd_length_r;
	assign exact_rd_length_less_than_256 = | exact_rd_length_r[12:8];

	assign exact_addr_length_step = exact_rd_length_less_than_256 ? 9'h100 : exact_rd_length_r[8:0];

    always @(posedge clk_i) 
	   begin
          if(approx_rd_length_r_ce)
             begin
			    approx_rd_length_r <= approx_rd_length;
			 end
          else if(approx_addr_length_updt0)
		     begin
                approx_rd_length_r <= approx_rd_length_r - {1'b0,approx_addr_length_step};
			 end
       end
    always @(posedge clk_i) 
	   begin
          if(approx_rd_length_r_ce)
             begin
			    approx_rd_length_sub_one_r <= approx_rd_length - 1'b1;
			 end
          else
		     begin
                approx_rd_length_sub_one_r <= approx_rd_length_sub_one_r;
			 end
       end	   
    always @(posedge clk_i) 
	   begin
          if(approx_rd_length_r_ce)
             begin
			    approx_rd_addr_r <= base_addr_r;
			 end
          else if(approx_addr_length_updt0)
		     begin
                approx_rd_addr_r <= approx_rd_addr_r + {23'h00_0000,approx_addr_length_step};
			 end
          else if(approx_addr_length_updt1)
		     begin
                approx_rd_addr_r <= approx_rd_addr_r + {20'h0_0000,coef_2_i,7'h00};
			 end			 
       end

    assign approx_rd_length_is_zero = | approx_rd_length_r;
	assign approx_rd_length_less_than_256 = | approx_rd_length_r[9:8];

	assign approx_addr_length_step = approx_rd_length_less_than_256 ? 9'h100 : approx_rd_length_r[8:0];

    assign exact_axi_rd_length = exact_rd_length_less_than_256 ? 8'hff : exact_rd_length_sub_one_r[7:0];
    assign approx_axi_rd_length = approx_rd_length_less_than_256 ? 8'hff : approx_rd_length_sub_one_r[7:0];
	
    // Latency = 3
mul_8b_6b inst_coef_0_mul_vec_ID (
    .CLK(clk_i),  // input wire CLK
    .A(coef_0_i),      // input wire [7 : 0] A
    .B(vec_ID_i[9:4]),      // input wire [5 : 0] B
    .CE(1'b1),    // input wire CE
    .P(coef_0_mul_vec_ID)      // output wire [13 : 0] P
    );

mul_5b_4b inst_coef_2_mul_vec_ID (
    .CLK(clk_i),  // input wire CLK
    .A(coef_2_i),      // input wire [4 : 0] A
    .B(vec_ID_i[3:0]),      // input wire [3 : 0] B
    .CE(1'b1),    // input wire CE
    .P(coef_2_mul_vec_ID)      // output wire [8 : 0] P
    );

add_32b_unsigned inst_filtered_base_addr_add_coef_1 (
    .A(filtered_base_addr_i),      // input wire [31 : 0] A
    .B({23'h00_0000,coef_1_i,4'b0000}),      // input wire [31 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(1'b1),    // input wire CE
    .S(filtered_base_addr_add_coef_1)      // output wire [31 : 0] S
    );

add_32b_unsigned inst_coef_0_mul_vec_ID_add_coef_2_mul_vec_ID (
    .A({14'h0000,coef_0_mul_vec_ID,4'b0000}),      // input wire [31 : 0] A
    .B({20'h0_0000,coef_2_mul_vec_ID,3'b000}),      // input wire [31 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(1'b1),    // input wire CE
    .S(coef_0_mul_vec_ID_add_coef_2_mul_vec_ID)      // output wire [31 : 0] S
    );

add_32b_unsigned inst_filtered_addr (
    .A(filtered_base_addr_add_coef_1),      // input wire [31 : 0] A
    .B(coef_0_mul_vec_ID_add_coef_2_mul_vec_ID),      // input wire [31 : 0] B
    .CLK(clk_i),  // input wire CLK
    .CE(filtered_addr_ce),    // input wire CE
    .S(filtered_addr)      // output wire [31 : 0] S
    );

    assign AXI_rd_addr_o[63:32] = 32'h0000_0000;

Mux_4I1O_32b_no_dly inst_AXI_rd_addr_b31_to_0 (
	.in_0_i(exact_rd_addr_r),
	.in_1_i(approx_rd_addr_r),
	.in_2_i(filtered_addr),
	.in_3_i(filtered_addr),
	.sel_i(axi_addr_length_sel),
	.out_o(AXI_rd_addr_o[31:0])	 
    );

Mux_4I1O_8b_no_dly inst_AXI_rd_length (
	.in_0_i(exact_axi_rd_length),
	.in_1_i(approx_axi_rd_length),
	.in_2_i({coef_2_i,3'b000}),
	.in_3_i({coef_2_i,3'b000}),
	.sel_i(axi_addr_length_sel),
	.out_o(AXI_rd_length_o)	 
    );

    reg    [15:0] c_state;
    reg    [15:0] n_state;

    parameter [15:0] s_idle    = 16'b0000_0000_0000_0001,
	                 s_exact   = 16'b0000_0000_0000_0010,
					 s_length0 = 16'b0000_0000_0000_0100,
					 s_addr0   = 16'b0000_0000_0000_1000,
					 s_approx  = 16'b0000_0000_0001_0000,
					 s_length1 = 16'b0000_0000_0010_0000,
					 s_addr1   = 16'b0000_0000_0100_0000,					
					 s_filter  = 16'b0000_0000_1000_0000,
					 s_id0     = 16'b0000_0001_0000_0000,
					 s_off0    = 16'b0000_0010_0000_0000,
					 s_off1    = 16'b0000_0100_0000_0000,
					 s_addr2   = 16'b0000_1000_0000_0000,
					 s_id1     = 16'b0001_0000_0000_0000,
					 s_off2    = 16'b0010_0000_0000_0000,
					 s_off3    = 16'b0100_0000_0000_0000,
					 s_addr3   = 16'b1000_0000_0000_0000;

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
	      fifo_0_rd_en_o = 1'b0;
	      fifo_1_rd_en_o = 1'b0;	 
          vec_ID_sel_o = 1'b0;		  
	      rd_addr_vld_o = 1'b0;
          chan_rd_end_set_o = 1'b0;
	      base_addr_vec_num_ce = 1'b0;	
          vec_num_updt = 1'b0;		  
	      mul_8b_5b_B_sel = 1'b0;
		  mul_5b_5b_B_sel = 1'b0;
		  exact_rd_length_r_ce = 1'b0;
		  exact_addr_length_updt = 1'b0;
		  approx_rd_length_r_ce = 1'b0;
		  approx_addr_length_updt0 = 1'b0;		  
		  approx_addr_length_updt1 = 1'b0;
          filtered_addr_ce = 1'b0;		 
          axi_addr_length_sel = 2'b00;		  
		  axi_rd_param_fifo_wr_en = 1'b0;
		  axi_rd_param_fifo_din_sel = 2'b00;
	      n_state = s_idle;
	      case(c_state)
          s_idle:begin
		            casex({chan_rd_init_i,chan_rd_mode_i})
					3'b0xx,3'b111:begin
					          n_state = s_idle;
					       end
					3'b100:begin
                              base_addr_vec_num_ce = 1'b1;					
					          n_state = s_exact;
					       end
					3'b101:begin
                              base_addr_vec_num_ce = 1'b1;					
					          n_state = s_approx;
					       end
					3'b110:begin
					          n_state = s_filter;
					       end
					endcase
                 end
          s_exact:begin
		            casex({vec_num_is_zero,vec_num_less_than_16})
					2'b0x:begin
					         chan_rd_end_set_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b10:begin
					         mul_8b_5b_B_sel = 1'b1;
                             n_state = s_length0;					
					      end		
					2'b11:begin
                             n_state = s_length0;					
					      end							
					endcase		   
                 end	
          s_length0:begin
                    exact_rd_length_r_ce = 1'b1;
					axi_rd_param_fifo_wr_en = 1'b1;
					n_state = s_addr0;
                 end		  
		  s_addr0:begin
		            casex({exact_rd_length_is_zero,rd_addr_rdy_i})
					2'b0x:begin
					         vec_num_updt = 1'b1;
					         n_state = s_exact;					
					      end
					2'b10:begin
                             n_state = s_addr0;					
					      end		
					2'b11:begin
					         rd_addr_vld_o = 1'b1;
							 exact_addr_length_updt = 1'b1;
                             n_state = s_addr0;					
					      end							   
					endcase			            
		         end
          s_approx:begin
		            casex({vec_num_is_zero,vec_num_less_than_16})
					2'b0x:begin
					         chan_rd_end_set_o = 1'b1;
                             n_state = s_idle;					
					      end
					2'b10:begin
					         mul_5b_5b_B_sel = 1'b1;
                             n_state = s_length1;					
					      end		
					2'b11:begin
                             n_state = s_length1;					
					      end							
					endcase		
                 end  
          s_length1:begin
                    approx_rd_length_r_ce = 1'b1;
                    axi_rd_param_fifo_wr_en = 1'b1;
		            axi_rd_param_fifo_din_sel = 2'b01;					
					n_state = s_addr1;
                 end		  
		  s_addr1:begin
		            casex({approx_rd_length_is_zero,rd_addr_rdy_i})
					2'b0x:begin
					         vec_num_updt = 1'b1;
							 approx_addr_length_updt1 = 1'b1;
					         n_state = s_approx;					
					      end
					2'b10:begin
                             n_state = s_addr1;					
					      end		
					2'b11:begin
					         rd_addr_vld_o = 1'b1;
							 approx_addr_length_updt0 = 1'b1;
							 axi_addr_length_sel = 2'b01;
                             n_state = s_addr1;					
					      end							   
					endcase			            
		         end				 
		  s_filter:begin
		            casex({no_more_data_i,rd_fifo_0_empty_i,rd_fifo_1_empty_i})
					3'b1xx:begin
                              n_state = s_idle;					
					       end
					3'b00x:begin
					          fifo_0_rd_en_o = 1'b1;
                              n_state = s_id0;	
					       end	
					3'b010:begin
					          fifo_1_rd_en_o = 1'b1;
                              n_state = s_id1;	
					       end							   
					3'b011:begin
                              n_state = s_filter;					
					       end		
					endcase	
		         end
          s_id0:begin  // vec_ID
                    n_state = s_off0;
                 end					 
          s_off0:begin // base_addr, coef_0_mul_vec_ID, coef_2_mul_vec_ID
                    n_state = s_off1;
                 end	
          s_off1:begin
		            filtered_addr_ce = 1'b1;
                    axi_rd_param_fifo_wr_en = 1'b1;
		            axi_rd_param_fifo_din_sel = 2'b10;						
                    n_state = s_addr2;
                 end				 
          s_addr2:begin
		            casex({rd_addr_rdy_i,rd_fifo_1_empty_i})
					2'b0x:begin
					         n_state = s_addr2;					
					      end
					2'b10:begin
					         fifo_1_rd_en_o = 1'b1;
					         rd_addr_vld_o = 1'b1;
							 axi_addr_length_sel = 2'b10;
                             n_state = s_id1;					
					      end		
					2'b11:begin
					         rd_addr_vld_o = 1'b1;
							 axi_addr_length_sel = 2'b10;
                             n_state = s_filter;					
					      end							   
					endcase						   
                 end	
          s_id1:begin
		            vec_ID_sel_o = 1'b1;
                    n_state = s_off2;
                 end					 
          s_off2:begin
		            vec_ID_sel_o = 1'b1;
                    n_state = s_off3;
                 end	
          s_off3:begin
		            vec_ID_sel_o = 1'b1;
		            filtered_addr_ce = 1'b1;
                    axi_rd_param_fifo_wr_en = 1'b1;
		            axi_rd_param_fifo_din_sel = 2'b11;						
                    n_state = s_addr3;
                 end	
          s_addr3:begin
		            vec_ID_sel_o = 1'b1;
		            casex({rd_addr_rdy_i,rd_fifo_0_empty_i})
					2'b0x:begin
					         n_state = s_addr3;					
					      end
					2'b10:begin
					         fifo_0_rd_en_o = 1'b1;
					         rd_addr_vld_o = 1'b1;
							 axi_addr_length_sel = 2'b11;
                             n_state = s_id0;					
					      end		
					2'b11:begin
					         rd_addr_vld_o = 1'b1;
							 axi_addr_length_sel = 2'b11;
                             n_state = s_filter;					
					      end							   
					endcase		
                 end					 
          default:begin
                    n_state = s_idle;
                 end		  
		  endcase
	   end

////////////////////////////////////////////////////////////////////////////////////////////////

DLY_1_5b inst_exact_factor_rd_length (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(mul_8b_5b_B),
	.out_o(exact_factor_rd_length)
    );

DLY_1_5b inst_approx_factor_rd_length (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_i(mul_5b_5b_B),
	.out_o(approx_factor_rd_length)
    );

mul_5b_5b inst_exact_short_rd_length (
    .CLK(clk_i),  // input wire CLK
    .A(coef_2_i),      // input wire [4 : 0] A
    .B(mul_8b_5b_B),      // input wire [4 : 0] B
    .CE(1'b1),    // input wire CE	
    .P(exact_short_rd_length)      // output wire [9 : 0] P
    );

mul_5b_5b inst_approx_short_rd_length (
    .CLK(clk_i),  // input wire CLK
    .A(coef_2_i),      // input wire [4 : 0] A
    .B(mul_5b_5b_B),      // input wire [4 : 0] B
    .CE(1'b1),    // input wire CE	
    .P(approx_short_rd_length)      // output wire [9 : 0] P
    );

Mux_4I1O_16b_dly inst_axi_rd_param_fifo_din (
    .clk_i(clk_i),
	.ce_i(1'b1),
	.in_0_i({2'b00,exact_factor_rd_length,exact_short_rd_length[8:0]}),
	.in_1_i({2'b01,approx_factor_rd_length,approx_short_rd_length[8:0]}),
	.in_2_i({2'b10,coef_2_i,9'h000}),
	.in_3_i({2'b11,coef_2_i,9'h000}),
	.sel_i(axi_rd_param_fifo_din_sel),
	.out_o(axi_rd_param_fifo_din)	 
    );

   FDE #(
      .INIT(1'b0) // Initial value of register (1'b0 or 1'b1)
   ) axi_rd_param_fifo_wr_en_dly_1_inst (
      .Q(axi_rd_param_fifo_wr_en_dly_1),      // Data output
      .C(clk_i),      // Clock input
      .CE(1'b1),    // Clock enable input
      .D(axi_rd_param_fifo_wr_en)       // Data input
   );

FIFO_D64_B64_wrapper inst_axi_rd_param_fifo (
    .FIFO_READ_0_empty(axi_rd_param_fifo_empty),
    .FIFO_READ_0_rd_data(axi_rd_param_fifo_dout),
    .FIFO_READ_0_rd_en(axi_rd_param_fifo_rd_en),
    .FIFO_WRITE_0_full(),
    .FIFO_WRITE_0_wr_data(axi_rd_param_fifo_din),
    .FIFO_WRITE_0_wr_en(axi_rd_param_fifo_wr_en_dly_1),
    .rd_data_count_0(),
    .rd_rst_busy_0(),
    .rst_0(rst_i),
    .wr_clk_0(clk_i),
    .wr_data_count_0(),
    .wr_rst_busy_0()
	);

////////////////////////////////////////////////////////////////////////////////////////////////

    reg    cnt_12b_ce;
    reg    cnt_12b_clr;

    wire   factor_is_thr;
	wire   short_is_thr;
	wire   long0_is_thr;
	wire   long1_is_thr;

    wire   [11:0] factor_thr;
	wire   [11:0] short_thr;
	wire   [11:0] long0_thr;
	wire   [11:0] long1_thr;

DLY_1_12b inst_factor_thr (
    .clk_i(clk_i),
	.ce_i(factor_thr_ce),
	.in_i({7'h00,axi_rd_param_fifo_dout[13:9]}),
	.out_o(factor_thr)
    );

DLY_1_12b inst_short_thr (
    .clk_i(clk_i),
	.ce_i(short_thr_ce),
	.in_i({3'b000,axi_rd_param_fifo_dout[8:0]}),
	.out_o(short_thr)
    );
	
DLY_1_12b inst_long0_thr (
    .clk_i(clk_i),
	.ce_i(long_thr_ce0),
	.in_i({axi_rd_param_fifo_dout[8:0],3'b000}),
	.out_o(long0_thr)
    );

DLY_1_12b inst_long1_thr (
    .clk_i(clk_i),
	.ce_i(long_thr_ce1),
	.in_i({4'b0000,axi_rd_param_fifo_dout[13:9],3'b000}),
	.out_o(long1_thr)
    );	

cnt_12b inst_cnt_12b (
    .CLK(clk_i),    // input wire CLK
    .CE(cnt_12b_ce),      // input wire CE
    .SCLR(cnt_12b_clr),  // input wire SCLR
    .Q(cnt_12b)        // output wire [11 : 0] Q
    );

    assign factor_is_thr = (cnt_12b == factor_thr);
	assign short_is_thr = (cnt_12b == short_thr);
	assign long0_is_thr = (cnt_12b == long0_thr);
	assign long1_is_thr = (cnt_12b == long1_thr);

    reg    [8:0] cur_state;
    reg    [8:0] nxt_state;

    parameter [8:0] s0_idle    = 9'b0_0000_0001,
	                s0_judge   = 9'b0_0000_0010,
					s0_factor0 = 9'b0_0000_0100,
					s0_short0  = 9'b0_0000_1000,
					s0_long0   = 9'b0_0001_0000,
					s0_factor1 = 9'b0_0010_0000,
					s0_short1  = 9'b0_0100_0000,					
					s0_long1   = 9'b0_1000_0000,
					s0_long2   = 9'b1_0000_0000;

    always @(posedge clk_i or posedge rst_i) 
	   begin
          if(rst_i)
             begin
			    cur_state <= s0_idle;
			 end
          else
		     begin
                cur_state <= nxt_state;
			 end
       end

    always @*
	   begin
	      rd_data_rdy_o = 1'b0;
		  fifo_0_wr_en_o = 3'b000;
		  fifo_1_wr_en_o = 3'b000;
	      cnt_12b_ce = 1'b0;
		  cnt_12b_clr = 1'b0;	   
	      factor_thr_ce = 1'b0;
		  short_thr_ce = 1'b0;
		  long_thr_ce0 = 1'b0;
		  long_thr_ce1 = 1'b0;		  
	      axi_rd_param_fifo_rd_en = 1'b0;
	      nxt_state = s0_idle;
	      case(cur_state)
		  s0_idle:begin
		             if(axi_rd_param_fifo_empty)
					    begin
						   nxt_state = s0_idle;
						end
				     else
					    begin
						   axi_rd_param_fifo_rd_en = 1'b1;
						   nxt_state = s0_judge;
						end
				  end
          s0_judge:begin
		             cnt_12b_clr = 1'b1;
                     case(axi_rd_param_fifo_dout[15:14])
					 2'b00:begin
					          factor_thr_ce = 1'b1;
							  short_thr_ce = 1'b1;
							  long_thr_ce0 = 1'b1;
					          nxt_state = s0_factor0;
					       end
					 2'b01:begin
					          factor_thr_ce = 1'b1;
							  short_thr_ce = 1'b1;					 
					          nxt_state = s0_factor1;
					       end
					 2'b10:begin
							  long_thr_ce1 = 1'b1;					 
					          nxt_state = s0_long1;
					       end
					 2'b11:begin
							  long_thr_ce1 = 1'b1;						 
					          nxt_state = s0_long2;
					       end						  
					 endcase 
                  end
          s0_factor0:begin
                     casex({factor_is_thr,(wr_fifo_0_full_i[0] | wr_fifo_1_full_i[0])})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_short0;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[0] = rd_data_vld_i;
                              fifo_1_wr_en_o[0] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_factor0;
					       end
					 2'b01:begin
					          nxt_state = s0_factor0;
					       end						   
					 endcase
                  end
          s0_short0:begin
                     casex({short_is_thr,(wr_fifo_0_full_i[1] | wr_fifo_1_full_i[1])})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_long0;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[1] = rd_data_vld_i;
                              fifo_1_wr_en_o[1] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_short0;
					       end
					 2'b01:begin
					          nxt_state = s0_short0;
					       end						   
					 endcase
                  end
          s0_long0:begin
                     casex({long0_is_thr,(wr_fifo_0_full_i[2] | wr_fifo_1_full_i[2])})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_idle;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[2] = rd_data_vld_i;
                              fifo_1_wr_en_o[2] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_long0;
					       end
					 2'b01:begin
					          nxt_state = s0_long0;
					       end						   
					 endcase
                  end				  
          s0_factor1:begin
                     casex({factor_is_thr,(wr_fifo_0_full_i[0] | wr_fifo_1_full_i[0])})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_short1;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[0] = rd_data_vld_i;
                              fifo_1_wr_en_o[0] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_factor1;
					       end
					 2'b01:begin
					          nxt_state = s0_factor1;
					       end						   
					 endcase
                  end
          s0_short1:begin
                     casex({short_is_thr,(wr_fifo_0_full_i[1] | wr_fifo_1_full_i[1])})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_idle;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[1] = rd_data_vld_i;
                              fifo_1_wr_en_o[1] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_short1;
					       end
					 2'b01:begin
					          nxt_state = s0_short1;
					       end						   
					 endcase
                  end
          s0_long1:begin
                     casex({long1_is_thr,wr_fifo_0_full_i[2]})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_idle;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_0_wr_en_o[2] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_long1;
					       end
					 2'b01:begin
					          nxt_state = s0_long1;
					       end						   
					 endcase
                  end
          s0_long2:begin
                     casex({long1_is_thr,wr_fifo_1_full_i[2]})
					 2'b1x:begin
					          cnt_12b_clr = 1'b1;
							  nxt_state = s0_idle;
					       end
					 2'b00:begin
					          rd_data_rdy_o = 1'b1;
                              fifo_1_wr_en_o[2] = rd_data_vld_i;
                              cnt_12b_ce = rd_data_vld_i;							  
					          nxt_state = s0_long2;
					       end
					 2'b01:begin
					          nxt_state = s0_long2;
					       end						   
					 endcase
                  end				  
          default:begin
                     nxt_state = s0_idle;
                  end		  
		  endcase
	   end
	
endmodule
