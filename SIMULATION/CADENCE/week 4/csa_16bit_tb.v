`timescale 1ns / 1ps

module carry_skip_adder_16bit_tb;

    reg  [15:0] A, B;
    reg         Cin;
    wire [15:0] Sum;
    wire        Cout;

    carry_skip_adder_16bit DUT (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("csa_16bit.vcd");
        $dumpvars(0, carry_skip_adder_16bit_tb);

        // Test cases
        A = 16'h0000; B = 16'h0000; Cin = 0; #10;
        A = 16'h000F; B = 16'h0001; Cin = 0; #10;
        A = 16'h00FF; B = 16'h0001; Cin = 0; #10;
        A = 16'h0FFF; B = 16'h0001; Cin = 0; #10;
        A = 16'hFFFF; B = 16'h0001; Cin = 0; #10;
        A = 16'h1234; B = 16'h4321; Cin = 1; #10;

        $finish;
    end

endmodule
