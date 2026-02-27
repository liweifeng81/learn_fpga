// `timescale <time_unit> / <time_precision>
`default_nettype none `timescale 100 ns / 10 ns

module logic_and_tb();

    reg  pmod0;
    reg  pmod1;
    reg  clk;
    wire led0;

    always begin
        #0.5 // 0.5 means 0.5 * time_unit
        pmod1 = ~pmod1;
        clk = ~clk;
    end
    always begin
        #1 // 1 means 1 * time_unit
        pmod0 = ~pmod0; 
    end

    logic_and uut(
        .pmod0(pmod0),
        .pmod1(pmod1),
        .clk(clk),
        .led0(led0)
    );

    initial begin
        pmod0 = 1'b0;
        pmod1 = 1'b0;
        clk   = 1'b0;
    end

    initial begin
        //$dumpfile("logic_and_trb.vcd");
        $dumpvars(0, logic_and_tb);
        //100 is the display span. means 100 * time_unit=10 us
      #100 $display("done");
        $finish;
    end


endmodule