module jk_ff(clk, j, k, q, nq);
    input clk, j, k;
    output q, nq;

    wire nk, w1, w2, d;

    not #5 (nk, k);

    and #10 (w1, j, nq);
    and #10 (w2, nk, q);
    or #10 (d, w1, w2);

    d_ff d_flipflop (
        .clk(clk),
        .d(d),
        .q(q),
        .nq(nq)
    );
endmodule