`timescale 1ns/1ps

module twos_complementer(clk, x, r, y);
    input clk, x, r;
    output y;

    wire q, nq, j, nr, nx;
    wire w1, w2, w3;

    not #5 (nr, r);

    // j = xr', k = r
    and #10 (j, nr, x);

    jk_ff jk_flipflop (
        .clk(clk),
        .j(j),
        .k(r),
        .q(q),
        .nq(nq)
    );

    // y = Qx'r' + Q'x + xr
    not #5 (nx, x);

    and #10 (w1, q, nx, nr);
    and #10 (w2, nq, x);
    and #10 (w3, x, r);
    or #10 (y, w1, w2, w3);


endmodule
