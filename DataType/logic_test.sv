
// logic dung trong initial va always
module logic_test;
  logic [3:0]  my_data; 		//4-bit logic type variable(xxxx)
	logic        en; 			    //1-bit logic type variable(x)

	initial begin
    	$display ("my_data=%0h en=%0b", my_data, en);    	// Default value of logic type is X
		  my_data = 4'hb; 									// 1101
      	$display ("my_data=%0h en=%0b", my_data, en);
      	#1;
      	$display ("my_data=%0h en=%0b", my_data, en);
	end

  	assign en = my_data[0]; 
endmodule 