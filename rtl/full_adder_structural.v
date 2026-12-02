// Mô tả module cổng XOR 2 ngõ vào
module xor2(output wire y, input wire a, b);
    assign y = a ^ b;
endmodule

// Mô tả module cổng AND 2 ngõ vào
module and2(output wire y, input wire a, b);
    assign y = a & b;
endmodule

// Mô tả module cổng OR 2 ngõ vào
module or2(output wire y, input wire a, b);
    assign y = a | b;
endmodule

// Bộ cộng 1 bit viết theo kiểu cấu trúc
module full_adder_structural(
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire cout
);
    // Tín hiệu trung gian
    wire xor1_out, and1_out, and2_out;

    // sum = a ^ b ^ cin
    xor2 u1(xor1_out, a, b);       // xor1_out = a ^ b
    xor2 u2(sum, xor1_out, cin);   // sum = (a ^ b) ^ cin

    // cout = (a & b) | (cin & (a ^ b))
    and2 u3(and1_out, a, b);       // and1_out = a & b
    and2 u4(and2_out, xor1_out, cin); // and2_out = (a ^ b) & cin
    or2  u5(cout, and1_out, and2_out); // cout = and1_out | and2_out
endmodule
