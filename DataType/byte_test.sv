
module byte_test;
   byte    m_var_s;      // By default signed, and can represent positive and negative numbers

  initial begin

    #10 m_var_s  = 0;           // assign 0
    #20 m_var_s  = 2**7 - 1; 	// assign 127
    #30 m_var_s  = 2**7;        // assign 128
    #40 m_var_s  = 2**8 - 1;    // assign 255
  end

  initial
    $monitor("[%0t] m_var_s = 'd%0d  (0x%0h)", $time, m_var_s, m_var_s);
endmodule


module bit_logic_test;
  bit   [3:0] var_b;      // Declare a 4-bit variable of type "bit"
  logic [3:0] x_val;     // Declare a 4-bit variable of type "logic"

  initial begin
    x_val = 4'b01zx;

    // kieu du lieu bit gan kieu logic thi gia tri x va z chuyen sang logic =0 
    var_b = x_val;
    $display ("x_val=%b var_b = %b", x_val, var_b);
  end
endmodule

module string_test;
  string mess = "Hello!";
  initial begin
    $display("%s",mess);
    foreach(mess[i]) begin
      $display("%s",mess[i]);
    end
  end

endmodule



