<CodeBlock language="verilog" editable>
`timescale 1ns/1ps


module alu_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;

alu uut (
.A(A),
.B(B),
.opcode(opcode),
.result(result)
);

initial begin

$display("--------------------------------");
$display("       4-BIT ALU TESTING");
$display("--------------------------------");

// Addition: 8 + 4 = 12
A = 4'b1000;
B = 4'b0100;
opcode = 3'b000;
#10;
$display("Addition       : %d", result);

// Subtraction: 8 - 4 = 4
A = 4'b1000;
B = 4'b0100;
opcode = 3'b001;
#10;
$display("Subtraction    : %d", result);

// AND: 8 & 4 = 0
A = 4'b1000;
B = 4'b0100;
opcode = 3'b010;
#10;
$display("AND            : %d", result);

// OR: 8 | 4 = 12
A = 4'b1000;
B = 4'b0100;
opcode = 3'b011;
#10;
$display("OR             : %d", result);

// XOR: 8 ^ 4 = 12
A = 4'b1000;
B = 4'b0100;
opcode = 3'b100;
#10;
$display("XOR            : %d", result);

// NOT: ~8 = 7 (4-bit result)
A = 4'b1000;
B = 4'b0000;
opcode = 3'b101;
#10;
$display("NOT            : %d", result);

$display("--------------------------------");
$display("       TESTING COMPLETED");
$display("--------------------------------");

$finish;

end

endmodule
