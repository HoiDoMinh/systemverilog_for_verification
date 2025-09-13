
module bit_test;
  bit       var_a;       // Declare a 1 bit variable of type "bit"
  bit [3:0] var_b;       // Declare a 4 bit variable of type "bit"

  logic [3:0] x_val;     // Declare a 4 bit variable of type "logic"

  initial begin

    // Initial value of "bit" data type is 0
    $display ("Initial value var_a=%0b var_b=0x%0h", var_a, var_b);

    // Assign new values and display the variable to see that it gets the new values
    var_a = 1;
    var_b = 4'hF;
    $display ("New values    var_a=%0b var_b=0x%0h", var_a, var_b);

    //var_b ch? l?u ???c 4 bit nên l?y bit tr?ng s? th?p nh?t là a
    var_b = 16'h481a;
    $display ("Truncated value: var_b=0x%0h", var_b);
  end
endmodule
