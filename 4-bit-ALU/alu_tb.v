
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [2:0] opcode;
wire [3:0] result;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

initial begin
    $monitor("A=%d B=%d Opcode=%b Result=%d",
              A, B, opcode, result);

    A = 4'd8; B = 4'd4;

    opcode = 3'b000; #10; // Addition
    opcode = 3'b001; #10; // Subtraction
    opcode = 3'b010; #10; // AND
    opcode = 3'b011; #10; // OR
    opcode = 3'b100; #10; // XOR
    opcode = 3'b101; #10; // NOT

    $finish;
end

endmodule
