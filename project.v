
//Full adder 1 bit
module FullAdder (
input A,
input B,
input Cin,
output Sum,
output Cout
);
assign Sum = A ^ B ^ Cin;
assign Cout = (A & B) | (B & Cin) | (A & Cin);
endmodule
//4-bit Ripple Carry Adder:
module RippleCarryAdder_4bit (
input [3:0] A,
input [3:0] B,
input Cin,
output [3:0] Sum,
output Cout,
output Pblock
);
wire [3:0] Carry;
// Instantiate 4 Full Adders
FullAdder FA0 (A[0], B[0], Cin, Sum[0], Carry[0]);
FullAdder FA1 (A[1], B[1], Carry[0], Sum[1], Carry[1]);
FullAdder FA2 (A[2], B[2], Carry[1], Sum[2], Carry[2]);
FullAdder FA3 (A[3], B[3], Carry[2], Sum[3], Carry[3]);
assign Cout = Carry[3];
assign Pblock = (A[0] ^ B[0]) & (A[1] ^ B[1]) & (A[2] ^ B[2]) & (A[3] ^ B[3]);
endmodule
//Carry-Skip Block:
module CarrySkipBlock (
input [3:0] A,
input [3:0] B,
input Cin,
output [3:0] Sum,
output Cout
);
wire Cout_RCA, Pblock;
// Instantiate 4-bit Ripple Carry Adder
RippleCarryAdder_4bit RCA (A, B, Cin, Sum, Cout_RCA, Pblock);
// Multiplexer for carry-skip logic
assign Cout = Pblock ? Cin : Cout_RCA;
endmodule
//32-bit Carry-Skip Adder:
module CarrySkipAdder_32bit (
input [31:0] A,
input [31:0] B,
input Cin,
output [31:0] Sum,
output Cout
);
wire [7:0] Carry; // Carry signals between blocks
// Instantiate 8 Carry-Skip Blocks
CarrySkipBlock CSB0 (A[3:0], B[3:0], Cin, Sum[3:0], Carry[0]);
CarrySkipBlock CSB1 (A[7:4], B[7:4], Carry[0], Sum[7:4], Carry[1]);
CarrySkipBlock CSB2 (A[11:8], B[11:8], Carry[1], Sum[11:8], Carry[2]);
CarrySkipBlock CSB3 (A[15:12], B[15:12], Carry[2], Sum[15:12], Carry[3]);
CarrySkipBlock CSB4 (A[19:16], B[19:16], Carry[3], Sum[19:16], Carry[4]);
CarrySkipBlock CSB5 (A[23:20], B[23:20], Carry[4], Sum[23:20], Carry[5]);
CarrySkipBlock CSB6 (A[27:24], B[27:24], Carry[5], Sum[27:24], Carry[6]);
CarrySkipBlock CSB7 (A[31:28], B[31:28], Carry[6], Sum[31:28], Cout);
endmodule
