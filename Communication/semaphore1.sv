
module semaphore_ex1;

  semaphore sema; // khai báo semaphore
  
  initial begin
    sema = new(1); // ch? có 1 token => ch? 1 process dùng tài nguyên 1 lúc
    
    fork
      task1();
      task2();
      task3();
    join_none
  end

  task task1();
    $display("[%0t] Task1: Waiting for resource...", $time);
    sema.get(1); // l?y token, n?u không có s? ch?
    $display("[%0t] Task1: Got resource!", $time);
    #10; // dùng tài nguyên trong 10 ??n v? th?i gian
    sema.put(1); // tr? token
    $display("[%0t] Task1: Released resource!", $time);
  endtask

  task task2();
    $display("[%0t] Task2: Waiting for resource...", $time);
    sema.get(1);
    $display("[%0t] Task2: Got resource!", $time);
    #5;
    sema.put(1);
    $display("[%0t] Task2: Released resource!", $time);
  endtask

  task task3();
    $display("[%0t] Task3: Waiting for resource...", $time);
    sema.get(1);
    $display("[%0t] Task3: Got resource!", $time);
    #8;
    sema.put(1);
    $display("[%0t] Task3: Released resource!", $time);
  endtask

endmodule
/*
# [0] Task1: Waiting for resource...
# [0] Task1: Got resource!
# [0] Task2: Waiting for resource...
# [0] Task3: Waiting for resource...
# [10] Task1: Released resource!
# [10] Task2: Got resource!
# [15] Task2: Released resource!
# [15] Task3: Got resource!
# [23] Task3: Released resource!
*/