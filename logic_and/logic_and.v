module logic_and (
    input pmod0, pmod1, clk,

    output led0
);

  assign led0 = ~pmod0 & ~pmod1;

endmodule