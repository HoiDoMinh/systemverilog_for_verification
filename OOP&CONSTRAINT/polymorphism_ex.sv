// ??nh ngh?a l?p ph?i n?m ngoài module
class Base;
  // Hàm ?o cho phép ?a hình
  virtual function void run();
    $display("Base.run");
  endfunction
endclass

class Der1 extends Base;
  // Ghi ?è hàm ?o
  function void run();
    $display("Der1.run");
  endfunction
endclass

class Der2 extends Base;
  // Ghi ?è hàm ?o
  function void run();
    $display("Der2.run");
  endfunction
endclass

module demo_runtime_poly;
  initial begin
    Base h; // Khai báo con tr? ki?u Base
    h = new Der1(); // Tr? ??n ??i t??ng Der1
    h.run();        // G?i Der1.run (do hàm ?o)
    h = new Der2(); // Tr? ??n ??i t??ng Der2
    h.run();        // G?i Der2.run
  end
endmodule