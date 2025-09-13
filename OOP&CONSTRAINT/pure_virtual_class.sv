//dung pure method trong virtual class va dinh nghia dua vao ham con
virtual class Base;
  pure virtual function void   f(int a); // hàm
  pure virtual task            run();    // task
endclass
// L?p tr?u t??ng: ??nh ngh?a h?p ??ng area()
virtual class Shape;
  // b?t bu?c l?p con cài ??t:
  pure virtual function real area();

  // có th? kèm method th??ng (không pure) dùng chung:
  virtual function string name(); return "Shape"; endfunction

  function void print_area();
    $display("%s area = %0f", name(), area()); // g?i ?a hình
  endfunction
endclass

class Rect extends Shape;
  real w, h;
  function new(real w, real h); this.w=w; this.h=h; endfunction
  // cài ??t b?t bu?c
  function real area(); return w*h; endfunction
  function string name(); return "Rect"; endfunction
endclass

class Circle extends Shape;
  real r;
  function new(real r); this.r=r; endfunction
  function real area(); return 3.1415926535*r*r; endfunction
  function string name(); return "Circle"; endfunction
endclass

module tb_shape;
  initial begin
    // Shape s = new(); // ? l?i: virtual class không ???c new
    Shape s[$];
    s.push_back(new Rect(3,4));
    s.push_back(new Circle(2));
    foreach (s[i]) s[i].print_area(); // g?i ?úng phiên b?n con
    $finish;
  end
endmodule

