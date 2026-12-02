`timescale 1ns/1ps
module tb_full_adder;
    reg a, b, cin;
    wire sum, cout;
    reg [1:0] expected;
    integer i;
    full_adder_structural dut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            expected = {1'b0,a} + {1'b0,b} + {1'b0,cin};
            #1;
            if ({cout,sum} !== expected)
                $fatal(1, "FAIL: a=%b b=%b cin=%b expected=%b got=%b%b", a,b,cin,expected,cout,sum);
        end
        $display("PASS: all 8 full-adder vectors");
        $finish;
    end
endmodule
