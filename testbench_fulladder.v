module and_tb;

reg a, b, c;
wire sum, carry;

full_adder dut (
    .a(a),
    .b(b),
    .c(c),
    .sum(sum),
    .carry(carry)
);

initial begin
    a = 0; b = 0; c = 0;
    #2 a = 0; b = 0; c = 1;
    #2 a = 0; b = 1; c = 0;
    #2 a = 0; b = 1; c = 1;
    #2 a = 1; b = 0; c = 0;
    #2 a = 1; b = 0; c = 1;
    #2 a = 1; b = 1; c = 0;
    #2 a = 1; b = 1; c = 1;
    #2 $finish;
end

always @(a,b,c,sum,carry)
begin
    $display("time=%0t a=%0b b=%0b c=%0b sum=%0b carry=%0b",
             $time,a,b,c,sum,carry);
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, and_tb);
end

endmodule
