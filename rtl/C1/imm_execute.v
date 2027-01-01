`timescale 1ns / 1ps
module imm_execute(
  input wire [31:0]inst,
  output reg [31:0]imm
    );
    wire [5:0] opcode=inst[31:26];
    always@(*)begin
      case(opcode)
      6'b001000,     //addi
      6'b100011,     //lw
      6'b101011:begin//sw
      imm={{16{inst[15]}},inst[15:0]};    
      end
      6'b000100,     //beq
      6'b000101:begin//bne
      imm={{14{inst[15]}},inst[15:0],2'b00};
      end
      6'b001101:begin//ori
      imm={16'b0,inst[15:0]};
      end
      default:imm=32'b0;
      endcase
    end
endmodule
