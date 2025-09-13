interface my_if(input logic clk);
    logic sready, reset_n;
    logic [1:0] addr;
    logic [7:0] data;

    // direction of the signal
    modport slave  (input clk, addr, data, reset_n, output sready);
    modport master (input sready, clk, reset_n, output addr, data);
endinterface


module master(my_if.master b);
    always @(posedge b.clk) begin
        if(!b.reset_n) begin
            b.addr <= 0;
            b.data <= 0;
        end else begin
            if(b.sready) begin
                b.data <= b.data + 1;
                b.addr <= b.addr + 1;
            end
        end
    end
endmodule


module slave(my_if.slave b);
    always @(posedge b.clk) begin
        if(!b.reset_n) begin
            b.sready <= 0;
        end else begin
            b.sready <= ~b.sready;  // Toggle sready every clock
        end
    end
endmodule


module tb;
    logic clk;
    logic reset_n;
    my_if intf(clk);   // t?o instance interface

    // K?t n?i tín hi?u reset vào interface
    assign intf.reset_n = reset_n;

    // T?o xung clock
    initial clk = 0;
    always #5 clk = ~clk;

    // T?o reset
    initial begin
        reset_n = 0;
        #20;
        reset_n = 1;
    end

    // G?n DUT
    master u_master(intf);
    slave  u_slave (intf);

    // Quan sát tín hi?u
    initial begin
        $monitor("T=%0t | reset_n=%b | sready=%b | addr=%0d | data=%0d",
                 $time, reset_n, intf.sready, intf.addr, intf.data);
        #200 $finish;
    end
endmodule

