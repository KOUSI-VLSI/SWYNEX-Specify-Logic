`timescale 1ns/1ps

module unknown_test_tb;

reg reset, enable, input_a, input_b;
wire out;

controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .out(out)
);

initial begin
    reset = 1'bx;
    enable = 1'b1;
    input_a = 1'b1;
    input_b = 1'b1;

    #10;

    $display("T03: RESET=%b ENABLE=%b A=%b B=%b OUT=%b",
             reset, enable, input_a, input_b, out);

    $finish;
end

endmodule
