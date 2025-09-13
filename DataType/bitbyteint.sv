
module bitbyteint;
  bit   [3:0] var_b;      // Declare a 4-bit variable of type "bit"
  logic [3:0] x_val;     // Declare a 4-bit variable of type "logic"
Declare a 4-bit variable of type "logic"


  initial begin
    x_val = 4'b01zx;

    // kieu du lieu bit gan kieu logic thi gia tri x va z chuyen sang logic =0 
    var_b = x_val;
    $display ("x_val=%b var_b = %b", x_val, var_b);r
  end
endmoduler