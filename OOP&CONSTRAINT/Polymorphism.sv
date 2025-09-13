class Base;
  // n?u không "virtual", g?i qua handle Base s? luôn ch?y phiên b?n Base
  virtual function void run(); 
    $display("Base.run");
  endfunction
endclass

class Der1 extends Base;
  // override (không c?n t? khoá override)
  function void run(); 
    $display("Der1.run");
  endfunction
endclass

class Der2 extends Base;
  function void run();
    $display("Der2.run");
  endfunction
endclass

module demo_runtime_poly;
  initial begin
    Base h;h=new();
    Der1 d1;d1 = new();           // handle ki?u cha
    // tr? t?i ??i t??ng Der1
    h.run();          // -> Der1.run  (do run là virtual)
    Der2 d2;d2=
    h.run();          // -> Der2.run
  end
endmodule
