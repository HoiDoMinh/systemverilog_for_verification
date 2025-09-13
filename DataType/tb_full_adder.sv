`timescale 1ns / 1ps


module tb_full_adder;
    // Được khai báo lại các tín hiệu
    logic a, b, cin;
    logic sum, cout;

    // Cài đặt full adder
    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // Test stimulus
    initial begin
        $dumpfile("full_adder.vcd");  // Dump data ra waveform file
        $dumpvars(0, tb_full_adder);  // Dump tất cả các biến
        $display("Full Adder Truth Table:");
        $display("A B Cin | Sum Cout");
        $display("--------|----------");

        // Test all combinations
        for (int i = 0; i < 8; i++) begin
            {a, b, cin} = i;
            #1;  // Chờ 1 đơn vị thời gian
            $display("%b %b  %b  |  %b   %b", a, b, cin, sum, cout);
        end

        $display("\nSimulation completed successfully!");
        $finish;
    end
endmodule

