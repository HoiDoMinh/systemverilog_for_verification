
module func_ex1;
	function int add(input int x,input int y);
		return x+y;//add=x+y

	endfunction
	initial begin
		int x=10,y=100,z;
		z=add(x,y);
		$display("%0d + %0d = %0d",x,y,z);
	end

endmodule 

