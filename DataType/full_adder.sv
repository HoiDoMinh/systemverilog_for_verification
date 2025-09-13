// Full Adder Module in SystemVerilog
module full_adder(
    input logic a,      // First input bit
    input logic b,      // Second input bit
    input logic cin,    // Carry input
    output logic sum,   // Sum output
    output logic cout   // Carry output
);

    // Full adder logic
    assign sum = a ^ b ^ cin;           // XOR for sum
    assign cout = (a & b) | (cin & (a ^ b));  // Carry logic

endmodule


