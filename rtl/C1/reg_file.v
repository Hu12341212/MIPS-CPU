`timescale 1ns / 1ps
module reg_file(
  input wire clk,
  input wire rst_n,
  input wire we,
  input wire [4:0]rs,rt,
  input wire [4:0]write_addr,
  input wire [31:0]wdata,
  output wire[31:0]read_data1,read_data2
    );
    integer i;
    reg [31:0] regs[0:31];
    assign read_data1=(rs==5'b0)?32'b0:(we&&write_addr==rs)?wdata:regs[rs];
    assign read_data2=(rt==5'b0)?32'b0:(we&&write_addr==rt)?wdata:regs[rt];
    always @(posedge clk or negedge rst_n)begin
      if(!rst_n)begin
        for(i=0;i<32;i=i+1)
        regs[i]<=32'b0;
      end
      else if(we&write_addr!=5'b0)begin
        regs[write_addr]<=wdata;
      end
    end
endmodule
