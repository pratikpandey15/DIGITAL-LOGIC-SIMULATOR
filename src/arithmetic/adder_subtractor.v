module adder_subtractor (
    input wire [3:0] a,
    input wire [3:0] b,
    input wire add_sub,
    output wire [3:0] result,
    output wire cout
);

    wire [3:0] b_mod;

    assign b_mod = b ^ {4{add_sub}};

    ripple_carry_adder rca (
        .a(a),
        .b(b_mod),
        .cin(add_sub),
        .sum(result),
        .cout(cout)
    );

endmodule
