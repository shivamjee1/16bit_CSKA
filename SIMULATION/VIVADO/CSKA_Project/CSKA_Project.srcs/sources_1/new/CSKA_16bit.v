`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.02.2026 00:25:52
// Design Name: 
// Module Name: CSKA_16bit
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


module carry_skip_16bit (
    input  [15:0] A,
    input  [15:0] B,
    input         Cin,
    output [15:0] Sum,
    output        Cout
);

wire C4, C8, C12;

// Instantiate 4-bit CSKA Blocks

carry_skip_4bit block0 (
    .A(A[3:0]),
    .B(B[3:0]),
    .Cin(Cin),
    .Sum(Sum[3:0]),
    .Cout(C4)
);

carry_skip_4bit block1 (
    .A(A[7:4]),
    .B(B[7:4]),
    .Cin(C4),
    .Sum(Sum[7:4]),
    .Cout(C8)
);

carry_skip_4bit block2 (
    .A(A[11:8]),
    .B(B[11:8]),
    .Cin(C8),
    .Sum(Sum[11:8]),
    .Cout(C12)
);

carry_skip_4bit block3 (
    .A(A[15:12]),
    .B(B[15:12]),
    .Cin(C12),
    .Sum(Sum[15:12]),
    .Cout(Cout)
);

endmodule