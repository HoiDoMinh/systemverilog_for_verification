module mb_basic;
  mailbox#(int) mb;

  task producer();
    foreach (int'(i) [i:0:4]) begin   // g?i 5 s?
      int v = $urandom_range(10, 99);
      $display("[%0t] PROD put %0d (num=%0d)", $time, v, mb.num());
      mb.put(v); // luôn thành công, unbounded
      #3;
    end
  endtask

  task consumer();
    repeat (5) begin
      int r;
      mb.get(r); // s? block ??n khi có d? li?u
      $display("[%0t] CONS got %0d (num=%0d)", $time, r, mb.num());
      #5;
    end
  endtask

  initial begin
    mb = new(); // unbounded
    fork
      producer();
      consumer();
    join
    $display("[%0t] DONE", $time);
  end
endmodule
