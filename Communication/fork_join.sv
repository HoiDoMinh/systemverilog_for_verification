
//fork ... join (ch? t?t c? xong)
//??c ?i?m: Ti?n trình cha ??i t?t c? ti?n trình con k?t thúc tr??c khi ti?p t?c.
//?ng d?ng: Khi b?n c?n ??m b?o m?i task ??u hoàn thành tr??c khi ?i ti?p.
module fork_join_all;
  initial begin
    $display("[%0t] Start main process",$time);
    fork
      begin
        #5; $display("[%0t] Task 1 done",$time);
      end
      begin
        #10; $display("[%0t] Task 2 done",$time);
      end
    join
    $display("[%0t] All tasks done, continue main",$time);
  end
endmodule
/*
# [0] Start main process
# [5] Task 1 done
# [10] Task 2 done
# [10] All tasks done, continue main
*/