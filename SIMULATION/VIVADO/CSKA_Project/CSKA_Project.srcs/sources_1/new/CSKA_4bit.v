`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.02.2026 15:01:24
// Design Name: 
// Module Name: CSKA_4bit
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


module carry_skip_4bit(
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] Sum,
    output       Cout
);

wire C4;
wire [3:0] P;
wire P_block;

// Instantiate 4-bit RCA
ripple_carry_4bit rca (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(C4)
);

// Bit propagate
assign P = A ^ B;

// Block propagate (AND of all P bits)
assign P_block = &P;

// Skip logic (MUX)
assign Cout = (P_block) ? Cin : C4;

endmodule