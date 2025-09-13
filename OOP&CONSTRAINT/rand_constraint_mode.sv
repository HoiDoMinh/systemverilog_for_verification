
//----------------------------rand_mode and constraint_mode----------------------------

class seq_item;
  rand bit [7:0] a;
  rand bit [7:0] b;
 // static rand bit [7:0] b;


  constraint a_c {a inside {[10:30]};}
  static constraint b_c {b inside {40,70, 80};}

endclass

module enable_disable;
  seq_item item1,item2;
  
  initial begin
    item1 = new();
    item2 = new();

    
    item1.randomize();
    $display("Before disabling constraint:\n a = %0d, b = %0d", item1.a, item1.b);
    
    //item1.rand_mode(0);  // To disable randomization for all class variables
    item1.constraint_mode(0);  // To disable constraint for all class variables

    item1.randomize();
    $display("After disabling constraint for all variables in a class (Retain old values):\n a = %0d, b = %0d", item1.a, item1.b);
    
   // item1.rand_mode(1);  // To enable randomization
    item1.constraint_mode(1);  // To enable constraint

    item1.randomize();
    $display("After enabling constraint:\n a = %0d, b = %0d", item1.a, item1.b);
    
    //item1.b.rand_mode(0);  // To disable randomization for b variable alone
    item1.b_c.constraint_mode(0);  // To disable constraint for b variable alone

    item1.randomize();
    item2.randomize();

    $display("ITEM1:  After disabling constraint for b variables in a class:\n a = %0d, b = %0d", item1.a, item1.b);
    $display("ITEM2:  After disabling constraint for b variables in a class:\n a = %0d, b = %0d", item2.a, item2.b);


    
    $display("rand_mode function returns for a = %0d, b = %0d", item1.a.rand_mode(), item1.b.rand_mode());
  end
endmodule