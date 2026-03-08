// SWAP Testbench — 4-element dot product verification
// Verifies pruned output matches reference calculation
// Astropelion Labs — Nicholas Corvino — 2026

`timescale 1ns/1ps

module swap_dot4_tb;

    reg signed [7:0] in0, in1, in2, in3;
    wire signed [23:0] out;

    swap_dot4 dut (
        .in0(in0),
        .in1(in1),
        .in2(in2),
        .in3(in3),
        .out(out)
    );

    // Reference calculation in Verilog
    reg signed [23:0] expected;
    integer errors;
    integer i;

    initial begin
        errors = 0;
        $display("SWAP dot4 testbench starting...");
        $display("Weights: w0=37 w1=-31 w2=0(pruned) w3=29");
        $display("----------------------------------------");

        // Test 1: all ones
        in0=1; in1=1; in2=1; in3=1;
        #10;
        expected = (1*37) + (1*-31) + (1*0) + (1*29);
        if (out !== expected) begin
            $display("FAIL test1: got %0d expected %0d", out, expected);
            errors = errors + 1;
        end else
            $display("PASS test1: in=[1,1,1,1] out=%0d", out);

        // Test 2: all zeros
        in0=0; in1=0; in2=0; in3=0;
        #10;
        expected = 0;
        if (out !== expected) begin
            $display("FAIL test2: got %0d expected %0d", out, expected);
            errors = errors + 1;
        end else
            $display("PASS test2: in=[0,0,0,0] out=%0d", out);

        // Test 3: w2 input varies but pruned weight=0 so output unchanged
        in0=5; in1=3; in2=127; in3=2;
        #10;
        expected = (5*37) + (3*-31) + (127*0) + (2*29);
        if (out !== expected) begin
            $display("FAIL test3: got %0d expected %0d", out, expected);
            errors = errors + 1;
        end else
            $display("PASS test3: in=[5,3,127,2] out=%0d (w2=0 confirmed no effect)", out);

        // Test 4: negative inputs
        in0=-10; in1=20; in2=-5; in3=15;
        #10;
        expected = (-10*37) + (20*-31) + (-5*0) + (15*29);
        if (out !== expected) begin
            $display("FAIL test4: got %0d expected %0d", out, expected);
            errors = errors + 1;
        end else
            $display("PASS test4: in=[-10,20,-5,15] out=%0d", out);

        // Test 5: max positive inputs
        in0=127; in1=127; in2=127; in3=127;
        #10;
        expected = (127*37) + (127*-31) + (127*0) + (127*29);
        if (out !== expected) begin
            $display("FAIL test5: got %0d expected %0d", out, expected);
            errors = errors + 1;
        end else
            $display("PASS test5: in=[127,127,127,127] out=%0d", out);

        $display("----------------------------------------");
        if (errors == 0)
            $display("ALL TESTS PASSED — SWAP dot4 verified correct");
        else
            $display("FAILED: %0d errors", errors);

        $finish;
    end

endmodule
