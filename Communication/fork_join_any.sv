//fork ... join_any (ch? 1 ti?n trình xong)
//??c ?i?m: Ti?n trình cha ch? ??i m?t trong s? các ti?n trình con hoàn thành, sau ?ó ti?p t?c.
//?ng d?ng: Khi b?n ch? c?n k?t qu? ??u tiên (ai làm xong tr??c thì ?i ti?p).


module fork_join_any;
  initial begin
    $display("[%0t] Start main process",$time);
    fork
      begin
        #5; $display("[%0t] Task 1 done",$time);
      end
      begin
        #10; $display("[%0t] Task 2 done",$time);
      end
    join_any
    $display("[%0t] Main process continues after first task",$time);
  end
endmodule
/*
# [0] Start main process
# [5] Task 1 done
# [5] Main process continues after first task
# [10] Task 2 done
*/ //Main ch? ch? Task 1 (5ns) r?i ti?p t?c, m?c dù Task 2 v?n ?ang ch?y.