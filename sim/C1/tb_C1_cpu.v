`timescale 1ns/1ps

module tb_C1_cpu;
reg clk;
reg rst_n;
wire [31:0]pc_if_o;
wire [31:0]pc_id_o;
wire [31:0]pc_ex_o;
wire [31:0]pc_mem_o;
wire [31:0]pc_wb_o;

integer pass_cnt;
integer fail_cnt;
integer stall_cnt;

C1_cpu u_C1(
    .clk(clk),
    .rst_n(rst_n),
    .pc_if_o(pc_if_o),
    .pc_id_o(pc_id_o),
    .pc_ex_o(pc_ex_o),
    .pc_mem_o(pc_mem_o),
    .pc_wb_o(pc_wb_o)
);

initial begin 
clk=1'b0;
rst_n=1'b0;
pass_cnt=0;
fail_cnt=0;
stall_cnt=0;
end

always #10 clk=~clk;

task wait_clk;
input integer i;
begin
    repeat(i)@(negedge clk);
end
endtask

task check_reg;
input [4:0]r;
input [31:0]expected;
begin
if(u_C1.u_reg_file.regs[r]===expected)begin
    $display("[PASS]r%0d=%0d,expected=%0d",r,u_C1.u_reg_file.regs[r],expected);
    pass_cnt=pass_cnt+1;
end
if(u_C1.u_reg_file.regs[r]!==expected)begin
    $display("[ERROR]r%0d=%0d,expected=%0d",r,u_C1.u_reg_file.regs[r],expected);
    fail_cnt=fail_cnt+1;
end
end
endtask

task check_mem;
input [9:0]addr;
input [31:0]expected;
begin
    if(u_C1.u_data_rom.mem[addr]===expected)begin
        $display("[PASS]mem[%0d]=%0d,expected=%0d",addr,u_C1.u_data_rom.mem[addr],expected);
        pass_cnt=pass_cnt+1;
    end
    if(u_C1.u_data_rom.mem[addr]!==expected)begin
        $display("[ERROR]mem[%0d]=%0d,expected=%0d",addr,u_C1.u_data_rom.mem[addr],expected);
        fail_cnt=fail_cnt+1;
    end
end
endtask

task check_stall;
input integer expected;
begin
    if(stall_cnt!==expected)begin
        $display("[ERROR]stall_cnt is %0d,expected is%0d",stall_cnt,expected);
        fail_cnt=fail_cnt+1;
    end
    else begin
        $display("[PASS] stall_cnt is %0d,expected is %0d",stall_cnt,expected);
        pass_cnt=pass_cnt+1;
    end
end
endtask

task check_reg_mem;
input integer addr_start;
input integer addr_end;
integer i;
begin
    for(i=1;i<32;i=i+1)begin
        if(u_C1.u_reg_file.regs[i]!==32'd0)
        $display("r%0d",i,u_C1.u_reg_file.regs[i]);
    end
    for(i=addr_start;i<=addr_end;i=i+1)begin
        if(u_C1.u_data_rom.mem[i]!==32'd0)
        $display("mem[%0d] is %0d",i,u_C1.u_data_rom.mem[i]);
    end
end
endtask

always @(posedge clk)begin
    if(rst_n)
    $display("[%0t] if=%h id=%h ex=%h mem=%h wb=%h |stall=%0b",
    $time,pc_if_o,pc_id_o,pc_ex_o,pc_mem_o,pc_wb_o,u_C1.stall);
    if(rst_n&&u_C1.stall)
    stall_cnt<=stall_cnt+1;
end

initial begin
    $display("===SIM START===");
    #100 rst_n=1;
    wait_clk(30);

    check_reg(5'd1,32'd65535); 
    check_reg(5'd2,32'd240); 
    check_reg(5'd3,32'd255); 
    check_reg(5'd4,32'd65790); 
    check_reg(5'd5,32'd65790); 
    check_reg(5'd6,32'd4660); 
    check_reg(5'd7,32'd131580); 
    check_reg(5'd8,32'd0); 
    check_reg(5'd9,32'd0);
    check_reg(5'd10,32'd4369); 
    check_mem(10'd0, 32'd65790); 
    check_stall(1); 

    check_reg_mem(0,3);
    $display("[SUMMARY]PASS=%0d FAIL=%0d",pass_cnt,fail_cnt,stall_cnt);
    if(fail_cnt===0)
    $display("[RESULT] PIPELINE WORKS!");
    else
    $display("[RESULT] FAILED");
    $display("===SIM END===");
    #100;
    $finish;
end
endmodule
