`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.02.2026 00:34:58
// Design Name: 
// Module Name: CSKA_16bit_tb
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


`timescale 1ns / 1ps

module carry_skip_16bit_tb;

    reg  [15:0] A;
    reg  [15:0] B;
    reg         Cin;
    wire [15:0] Sum;
    wire        Cout;

    // Instantiate DUT (Device Under Test)
    carry_skip_16bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $display("-----------------------------------------------------------");
        $display("    A        B       Cin  |       Sum        Cout");
        $display("-----------------------------------------------------------");

        // Case 1: Zero addition
        A = 16'h0000; B = 16'h0000; Cin = 0; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        // Case 2: Simple addition
        A = 16'h0003; B = 16'h0005; Cin = 0; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        // Case 3: Carry generation in first block
        A = 16'h000F; B = 16'h0001; Cin = 0; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        // Case 4: Carry propagation across multiple blocks
        A = 16'h00FF; B = 16'h0001; Cin = 0; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        // Case 5: Worst-case full propagation
        A = 16'hFFFF; B = 16'h0001; Cin = 0; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        // Case 6: Maximum overflow case
        A = 16'hFFFF; B = 16'hFFFF; Cin = 1; #10;
        $display("%h  %h   %b   |   %h      %b", A, B, Cin, Sum, Cout);

        $display("-----------------------------------------------------------");
        $finish;

    end

endmodule