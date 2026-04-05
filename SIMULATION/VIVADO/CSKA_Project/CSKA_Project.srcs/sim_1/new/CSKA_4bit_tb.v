`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.02.2026 15:07:42
// Design Name: 
// Module Name: CSKA_4bit_tb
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

module carry_skip_4bit_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    // Instantiate DUT
    carry_skip_4bit dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // Task for checking result
    task check_result;
        input [4:0] expected;
        begin
            #1; // wait for propagation
            if ({Cout, Sum} == expected)
                $display("PASS : A=%b B=%b Cin=%b -> Sum=%b Cout=%b",
                          A, B, Cin, Sum, Cout);
            else
                $display("FAIL : A=%b B=%b Cin=%b -> Sum=%b Cout=%b (Expected=%b)",
                          A, B, Cin, Sum, Cout, expected);
        end
    endtask

    initial begin

        $display("----- 4-bit Carry Skip Adder Test -----");

        // Case 1: Normal Addition
        A = 4'd3; B = 4'd2; Cin = 0;
        check_result(5'd5);

        // Case 2: With Carry-In
        A = 4'd4; B = 4'd3; Cin = 1;
        check_result(5'd8);

        // Case 3: Overflow
        A = 4'd15; B = 4'd1; Cin = 0;
        check_result(5'd16);

        // Case 4: Worst-Case Propagate (Skip Active)
        A = 4'b1111; B = 4'b0000; Cin = 1;
        check_result(5'd16);

        // Case 5: Random Test
        A = 4'd9; B = 4'd5; Cin = 0;
        check_result(5'd14);

        $display("----- Simulation Finished -----");
        $stop;

    end

endmodule