// ep kieu
module demo_static_casting;
  // 1: ep kieu tinh Vector/số/enum/packed → dùng static cast type'(expr)
  logic [9:0] v = 10'b1_1111_1111; // 0x1FF
  initial begin
    byte  b  = byte'(v);           // 8 bit -> 0xFF (cắt 2 bit MSB)
    int   si = int'(signed'(8'h80)); // 0x80 (signed) -> -128 -> extend thành -128
    int   ui = int'(unsigned'(8'h80)); // 0x80 (unsigned) -> 128
    $display("b=0x%0h si=%0d ui=%0d", b, si, ui);
  end
endmodule
// 2: ep kieu dong Class downcast (Base → Derived) → luôn dùng $cast và kiểm tra kết quả. trả 1/0 (thành công/thất bại)
// vi du upcast/downcast
class A; virtual function void f(); $display("A.f"); endfunction endclass
class B extends A; function void g(); $display("B.g"); endfunction endclass

module demo_dyn_cast;
  initial begin
    automatic A h = new B();     // upcast (Derived -> Base) luôn ok
    B hb;
    if ($cast(hb, h))  // downcast (Base handle -> Derived)
      hb.g();          // an toàn, in "B.g"
    else
      $error("cast failed");
  end
endmodule

// vi du enum voi $cast(kiem tra hop le)
typedef enum int {RED=0, GREEN=1, BLUE=2} color_e;
module demo_enum_dyn_cast;
  int v = 3;
  color_e c;
  if (!$cast(c, v))     
    $error("v=%0d is not a named color", v);
  
endmodule



