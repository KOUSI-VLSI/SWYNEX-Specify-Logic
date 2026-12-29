`timescale 1ns/1ps

module controller_tb;

    reg reset, enable, input_a, input_b;
    reg expected;
    wire out;

    integer r, e, a, b;
    integer passed, failed;

    controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    initial begin
        passed = 0;
        failed = 0;

        for (r = 0; r < 2; r = r + 1) begin
            for (e = 0; e < 2; e = e + 1) begin
                for (a = 0; a < 2; a = a + 1) begin
                    for (b = 0; b < 2; b = b + 1) begin

                        reset = r;
                        enable = e;
                        input_a = a;
                        input_b = b;

                        expected = (r == 0 && e == 1 &&
                                    a == 1 && b == 1);

                        #10;

                        if (out === expected) begin
                            passed = passed + 1;
                            $display("PASS: R=%b EN=%b A=%b B=%b OUT=%b",
                                     reset, enable, input_a, input_b, out);
                        end
                        else begin
                            failed = failed + 1;
                            $display("FAIL: R=%b EN=%b A=%b B=%b OUT=%b EXPECTED=%b",
                                     reset, enable, input_a, input_b,
                                     out, expected);
                        end
                    end
                end
            end
        end

        $display("-------------------------");
        $display("TOTAL PASSED = %0d", passed);
        $display("TOTAL FAILED = %0d", failed);
        // T02: Unknown input test
reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;
#10;

$display("T02: A=X, OUT=%b", out);
        $finish;
    end

endmodule