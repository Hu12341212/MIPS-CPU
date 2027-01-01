`timescale 1ns / 1ps
module branch(
  input wire branch,
  input wire [5:0]opcode,
  input wire [31:0]imm,
  input wire [31:0]pc,
  input wire [31:0] data1,data2,
  output reg branch_taken,
  output wire [31:0] branch_target
    );
    assign branch_target=pc+imm+32'd4;
    always@(*)begin
        branch_taken=0;
        if(branch)begin
            case(opcode)
            6'b000100:branch_taken=(data1==data2);
            6'b000101:branch_taken=(data1!=data2);
            default:branch_taken=0; 
            endcase
        end
    end            
endmodule
