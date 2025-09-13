// truyen gia tri bien ben ngoai khong thay doi
module pass_by_value;
	task increment(input int a);
	begin
		a = a+1;
		$display("inside task a = %0d",a);

	end

	endtask
	initial begin
	int x = 5;
	increment(x);
	$display("outside task x = %0d",x);
	end
endmodule 


// truyen tham chieu ben ngoai ben trong deu thay doi

module pass_by_ref;
	task automatic increment(ref int a);
	begin
		a = a+1;
		$display("inside task a = %0d",a);

	end

	endtask
	initial begin
	int x = 5;
	increment(x);
	$display("outside task x = %0d",x);
	end
endmodule 
module pass_by_function;

  function int add_by_value(input int a, input int b);
    a = a + 1; // ch? thay ??i b?n sao
    return a + b;
  endfunction

  function automatic int add_by_ref(ref int a, input int b);
    a = a + 1; // thay ??i tr?c ti?p bi?n g?c
    return a + b;
  endfunction

  initial begin
    int x = 5, y = 10,result1,result2;

    $display("--- Pass by value ---");
    result1 = add_by_value(x, y);
    $display("result1 = %0d, x = %0d", result1, x); // x v?n là 5

    $display("--- Pass by reference ---");
    result2 = add_by_ref(x, y);
    $display("result2 = %0d, x = %0d", result2, x); // x thay ??i thành 6
  end
endmodule

