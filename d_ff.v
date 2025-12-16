module d_ff(clk, d, q, nq);
    input clk, d;
    output q, nq;

    wire w1, w2, w3, w4;
    
    nand #12 (w1, w2, w4);
    nand #12 (w2, w1, clk);
    nand #12 (w3, w2, clk, w4); 
    nand #12 (w4, w3, d);
    
    nand #12 (q, w2, nq);
    nand #12 (nq, w3, q);
endmodule