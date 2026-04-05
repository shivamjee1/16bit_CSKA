`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.02.2026 01:02:19
// Design Name: 
// Module Name: full_adder_tb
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

module full_adder_tb;

    reg A;
    reg B;
    reg Cin;
    wire Sum;
    wire Cout;

    // Instantiate the Unit Under Test (UUT)
    full_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $display("A B Cin | Sum Cout");
        $display("-------------------");

        A=0; B=0; Cin=0; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=0; B=0; Cin=1; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=0; B=1; Cin=0; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=0; B=1; Cin=1; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=1; B=0; Cin=0; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=1; B=0; Cin=1; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=1; B=1; Cin=0; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        A=1; B=1; Cin=1; #10;
        $display("%b %b  %b  |  %b    %b", A,B,Cin,Sum,Cout);

        $finish;
    end

endmodule