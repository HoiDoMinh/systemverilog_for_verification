//fork ... join_none (không ch? gì)
//??c ?i?m: Ti?n trình cha không ??i các ti?n trình con, c? ch?y ti?p ngay sau khi kh?i t?o chúng.
//?ng d?ng: Dùng khi mu?n t?o các ti?n trình ch?y n?n (background).
module fork_join_none;
  initial begin
    $display("[%0t] Start main process",$time);
    fork
      begin
        #5; $display("[%0t] Task 1 done",$time);
      end
      begin
        #10; $display("[%0t] Task 2 done",$time);
      end
    join_none
    $display("[%0t] Main process continues immediately",$time);
  end
endmodule
/*
# [0] Start main process
# [0] Main process continues immediately
# [5] Task 1 done
# [10] Task 2 done
*/