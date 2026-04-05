`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.02.2026 01:30:20
// Design Name: 
// Module Name: RCA_4bit_tb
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


`timescale 1ns/1ps

module ripple_carry_4bit_tb;

reg  [3:0] A;
reg  [3:0] B;
reg        Cin;
wire [3:0] Sum;
wire       Cout;

integer expected;

// Instantiate DUT
ripple_carry_4bit uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    // -------------------------
    // Test Case 1: Basic test
    // -------------------------
    A = 4'd3; B = 4'd2; Cin = 0;
    expected = A + B + Cin;
    #10;

    // -------------------------
    // Test Case 2: Zero case
    // -------------------------
    A = 4'd0; B = 4'd0; Cin = 0;
    expected = A + B + Cin;
    #10;

    // -------------------------
    // Test Case 3: With carry in
    // -------------------------
    A = 4'd4; B = 4'd3; Cin = 1;
    expected = A + B + Cin;
    #10;

    // -------------------------
    // Test Case 4: Max without overflow
    // -------------------------
    A = 4'd7; B = 4'd8; Cin = 0;
    expected = A + B + Cin;
    #10;

    // -------------------------
    // Test Case 5: Overflow case
    // -------------------------
    A = 4'd15; B = 4'd1; Cin = 0;
    expected = A + B + Cin;
    #10;

    // -------------------------
    // Test Case 6: WORST CASE
    // Full carry propagation
    // -------------------------
    A = 4'b1111; 
    B = 4'b0000; 
    Cin = 1'b1;
    expected = A + B + Cin;
    #10;

    $finish;
end

endmodule