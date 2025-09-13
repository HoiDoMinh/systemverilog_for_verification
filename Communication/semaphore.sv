/*1. Semaphore là gì?

Semaphore là m?t c? ch? ??ng b? hóa (synchronization mechanism) ???c SystemVerilog cung c?p.

Nó ???c dùng khi nhi?u process (threads) cùng truy c?p vào tài nguyên dùng chung (shared resource), ví d?: bus, b? nh?, c?ng I/O.

Semaphore ho?t ??ng gi?ng nh? ?th?? (token):

M?t semaphore ???c t?o v?i m?t s? l??ng token nh?t ??nh.

Process mu?n s? d?ng tài nguyên ? ph?i l?y token (get).

Sau khi dùng xong ? tr? l?i token (put).

N?u không còn token, process s? ph?i ch? cho ??n khi có token  */
module semaphore_ex;
semaphore sem;

initial begin
	sem = new(1);
	fork begin
		task1();
		task2();
	end
	join 
end
task task1();
	$display("task1 : waiting to acquire the semaphore token");
	sem.get(1);
	$display("successfully acquired token and working on it");
	#10;
	sem.put(1);
endtask 
task task2();
	$display("task2 : waiting to acquire the semaphore token");
	sem.get(1);
	$display("successfully acquired token and working on it");
	#10;
	sem.put(1);
endtask 


endmodule 


/*
# task1 : waiting to acquire the semaphore token
# successfully acquired token and working on it
# task2 : waiting to acquire the semaphore token
# successfully acquired token and working on it
*/
