module C1_cpu(
    input wire clk,rst_n,
    output wire [31:0]pc_if_o,
    output wire [31:0]pc_id_o,
    output wire [31:0]pc_ex_o,
    output wire [31:0]pc_mem_o,
    output wire [31:0]pc_wb_o
);
wire [31:0] if_pc;
wire [31:0] if_inst;
wire [31:0] if_pc_plus4;
wire [31:0] if_next_pc;

wire flush;
wire stall;

wire [31:0] if_id_pc;
wire [31:0] if_id_inst;

wire [5:0] if_id_opcode;
wire [4:0] if_id_rs;
wire [4:0] if_id_rt;
wire [4:0] if_id_rd;
wire [4:0] if_id_shamt;

wire [3:0] id_alu_op;
wire id_reg_dst;
wire id_reg_write;
wire id_alu_src;
wire id_mem_write;
wire id_mem_to_reg;
wire id_branch;
wire id_jump;
wire [31:0]id_jump_target;

wire [31:0]id_imm;

wire [31:0]rs_reg_data;
wire [31:0]rt_reg_data;
wire [31:0]rs_value;
wire [31:0]rt_value;

wire id_branch_taken;
wire [31:0]id_branch_target;

wire [4:0]id_write_addr;

wire id_ex_alu_src;
wire id_ex_mem_to_reg;
wire id_ex_mem_write;
wire id_ex_reg_write;
wire [3:0]id_ex_alu_op;
wire [4:0]id_ex_rs;
wire [4:0]id_ex_rt;
wire [4:0]id_ex_write_addr;
wire [4:0]id_ex_shamt;
wire [31:0]id_ex_pc;
wire [31:0]id_ex_imm;
wire [31:0]id_ex_read_data1;
wire [31:0]id_ex_read_data2;

wire [31:0]ex_a_value;
wire [31:0]ex_b_value;
wire [1:0]forward_a;
wire [1:0]forward_b;
wire [31:0]alu_a;
wire [31:0]alu_b;
wire [31:0]ex_alu_result;
wire [31:0]ex_store_data;

wire ex_mem_mem_to_reg;
wire ex_mem_mem_write;
wire ex_mem_reg_write;
wire [31:0]ex_mem_write_data;
wire [31:0]ex_mem_store_data;
wire [31:0]ex_mem_pc;
wire [4:0]ex_mem_write_addr;

wire [31:0]mem_read_data;
wire [31:0]mem_real_data;

wire mem_wb_reg_write;
wire [4:0]mem_wb_write_addr;
wire [31:0]mem_wb_pc;
wire [31:0]mem_wb_write_data;


pc_reg u_pc_reg(
    .clk(clk),
    .rst_n(rst_n),
    .en(~stall),
    .next_pc(if_next_pc),
    .pc(if_pc)
);
inst_rom u_inst_rom(
    .addr(if_pc[11:2]),
    .inst(if_inst)
);
assign if_pc_plus4=if_pc+32'd4;
assign if_next_pc=(!stall&&id_jump)?id_jump_target:(!stall&&id_branch_taken)?id_branch_target:if_pc_plus4;
assign pc_if_o=if_pc;
assign flush=(id_branch_taken||id_jump)&&!stall;

assign if_id_opcode=if_id_inst[31:26];
assign if_id_rs=if_id_inst[25:21];
assign if_id_rt=if_id_inst[20:16];
assign if_id_rd=if_id_inst[15:11];
assign if_id_shamt=if_id_inst[10:6];

if_id_reg u_if_id_reg(
    .clk(clk),
    .rst_n(rst_n),
    .flush(flush),
    .stall(stall),
    .pc_d(if_pc),
    .inst_d(if_inst),
    .pc_q(if_id_pc),
    .inst_q(if_id_inst)
);

assign pc_id_o=if_id_pc;

ctrl u_ctrl(
    .inst(if_id_inst),
    .alu_op(id_alu_op),
    .reg_dst(id_reg_dst),
    .reg_write(id_reg_write),
    .alu_src(id_alu_src),
    .mem_write(id_mem_write),
    .mem_to_reg(id_mem_to_reg),
    .branch(id_branch),
    .jump(id_jump)
);
imm_execute u_imm_execute(
    .inst(if_id_inst),
    .imm(id_imm)
);

reg_file u_reg_file(
    .clk(clk),
    .rst_n(rst_n),
    .we(mem_wb_reg_write),
    .rs(if_id_rs),
    .rt(if_id_rt),
    .write_addr(mem_wb_write_addr),
    .wdata(mem_wb_write_data),
    .read_data1(rs_reg_data),
    .read_data2(rt_reg_data)
);
branch u_branch(
    .branch(id_branch),
    .opcode(if_id_opcode),
    .imm(id_imm),
    .pc(if_id_pc),
    .data1(rs_value),
    .data2(rt_value),
    .branch_taken(id_branch_taken),
    .branch_target(id_branch_target)
);
assign id_write_addr=id_reg_dst?if_id_rd:if_id_rt;

id_ex_reg u_id_ex_reg(
    .clk(clk),
    .rst_n(rst_n),
    .flush(stall),
    .alu_src_d(id_alu_src),
    .mem_to_reg_d(id_mem_to_reg),
    .mem_write_d(id_mem_write),
    .reg_write_d(id_reg_write),
    .alu_op_d(id_alu_op),
    .rs_d(if_id_rs),
    .rt_d(if_id_rt),
    .write_addr_d(id_write_addr),
    .shamt_d(if_id_shamt),
    .pc_d(if_id_pc),
    .imm_d(id_imm),
    .read_data1_d(rs_reg_data),
    .read_data2_d(rt_reg_data),
    .alu_src_q(id_ex_alu_src),
    .mem_to_reg_q(id_ex_mem_to_reg),
    .mem_write_q(id_ex_mem_write),
    .reg_write_q(id_ex_reg_write),
    .alu_op_q(id_ex_alu_op),
    .rs_q(id_ex_rs),
    .rt_q(id_ex_rt),
    .write_addr_q(id_ex_write_addr),
    .shamt_q(id_ex_shamt),
    .pc_q(id_ex_pc),
    .imm_q(id_ex_imm),
    .read_data1_q(id_ex_read_data1),
    .read_data2_q(id_ex_read_data2)
);
assign pc_ex_o=id_ex_pc;

assign ex_a_value=(forward_a==2'b10)?ex_mem_write_data:(forward_a==2'b01)?mem_wb_write_data:id_ex_read_data1;
assign ex_b_value=(forward_b==2'b10)?ex_mem_write_data:(forward_b==2'b01)?mem_wb_write_data:id_ex_read_data2;

assign alu_a = ex_a_value;    
assign alu_b = id_ex_alu_src ? id_ex_imm : ex_b_value;
assign ex_store_data = ex_b_value;

alu u_alu(
    .alu_op(id_ex_alu_op),
    .shamt(id_ex_shamt),
    .alu_a(alu_a),
    .alu_b(alu_b),
    .alu_result(ex_alu_result)
);
ex_mem_reg u_ex_mem_reg(
    .clk(clk),
    .rst_n(rst_n),
    .mem_to_reg_d(id_ex_mem_to_reg),
    .mem_write_d(id_ex_mem_write),
    .reg_write_d(id_ex_reg_write),
    .write_data_d(ex_alu_result),
    .store_data_d(ex_store_data),
    .pc_d(id_ex_pc),
    .write_addr_d(id_ex_write_addr),
    .mem_to_reg_q(ex_mem_mem_to_reg),
    .mem_write_q(ex_mem_mem_write),
    .reg_write_q(ex_mem_reg_write),
    .write_data_q(ex_mem_write_data),
    .store_data_q(ex_mem_store_data),
    .pc_q(ex_mem_pc),
    .write_addr_q(ex_mem_write_addr)
);
assign pc_mem_o=ex_mem_pc;

data_rom u_data_rom(
    .clk(clk),
    .we(ex_mem_mem_write),
    .addr(ex_mem_write_data[11:2]),
    .wdata(ex_mem_store_data),
    .read_data(mem_read_data)
);
assign mem_real_data = ex_mem_mem_to_reg ? mem_read_data : ex_mem_write_data;

mem_wb_reg u_mem_wb_reg(
    .clk(clk),
    .rst_n(rst_n),
    .reg_write_d(ex_mem_reg_write),
    .write_addr_d(ex_mem_write_addr),
    .pc_d(ex_mem_pc),
    .write_data_d(mem_real_data),
    .reg_write_q(mem_wb_reg_write),
    .write_addr_q(mem_wb_write_addr),
    .pc_q(mem_wb_pc),
    .write_data_q(mem_wb_write_data)
);
assign pc_wb_o=mem_wb_pc;

assign rs_value=(id_ex_reg_write&&!id_ex_mem_to_reg&&id_ex_write_addr!=5'b0&&id_ex_write_addr==if_id_rs)?ex_alu_result:(ex_mem_reg_write&&ex_mem_write_addr!=5'b0&&ex_mem_write_addr==if_id_rs)?mem_real_data:(mem_wb_reg_write&&mem_wb_write_addr!=5'b0&&mem_wb_write_addr==if_id_rs)?mem_wb_write_data:rs_reg_data;
assign rt_value=(id_ex_reg_write&&!id_ex_mem_to_reg&&id_ex_write_addr!=5'b0&&id_ex_write_addr==if_id_rt)?ex_alu_result:(ex_mem_reg_write&&ex_mem_write_addr!=5'b0&&ex_mem_write_addr==if_id_rt)?mem_real_data:(mem_wb_reg_write&&mem_wb_write_addr!=5'b0&&mem_wb_write_addr==if_id_rt)?mem_wb_write_data:rt_reg_data;

assign id_jump_target={if_id_pc[31:28],if_id_inst[25:0],2'b00};

forward_unit u_forward_unit(
    .ex_mem_mem_to_reg(ex_mem_mem_to_reg),
    .ex_mem_reg_write(ex_mem_reg_write),
    .mem_wb_reg_write(mem_wb_reg_write),
    .ex_mem_write_addr(ex_mem_write_addr),
    .mem_wb_write_addr(mem_wb_write_addr),
    .id_ex_rs(id_ex_rs),
    .id_ex_rt(id_ex_rt),
    .forward_a(forward_a),
    .forward_b(forward_b)
);
hazard_unit u_hazard_unit(
    .if_id_rs(if_id_rs),
    .if_id_rt(if_id_rt),
    .id_ex_write_addr(id_ex_write_addr),
    .id_ex_mem_to_reg(id_ex_mem_to_reg),
    .stall(stall)
);

endmodule