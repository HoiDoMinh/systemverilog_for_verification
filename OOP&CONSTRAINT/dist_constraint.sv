
// distribution : kiem soat so lan xuat heinc

class packet1;
rand int value;
constraint dis_constr1 {value dist {2:=5,[10:15]:=8;} // 2,10,11,12,13,14,15 ti le  5:8:8:8:8:8:8
constraint dis_constr2 {value dist {2:/5,[10:15]:/8;} // 2,10,11,12,13,14,15 ti le  5:(8/6):(8/6):(8/6):(8/6):(8/6):(8/6)

endclass 
class seq_item;
  rand bit[7:0] value1;
  rand bit[7:0] value2;
  rand bit[7:0] value3;
  
  constraint value1_c {value1 dist{3:=4 ,[5:8]:=7};}
  constraint value2_c {value1 dist{3:/4 ,[5:8]:/7};}
 
endclass 

module constraint_ex;
  seq_item item;
  initial beign
  item = new();
  repeat(10) begin
    item.randomize();
    $display("value1 with (:=) = %0d and value2 with (:/) =%0d)",item.value1,item.value2);
    
  end
  end
 
endmodule 