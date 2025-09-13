class base_class;
int data;
function void display;
	$display("base class data : %0d",data);
endfunction 
endclass 

class derived_class extends base_class;
int extra_data;
function void show;
	$display("devired_class extra data : %0d",extra_data);
endfunction
function void display;   //override  method 
	// su dung super tham chieu den lop cha
	super.display();
	$display("display method by devired_class");
endfunction

endclass 
module inheritance_ex;
initial begin
	derived_class A = new();
	A.data = 1001;
	A.extra_data = 11111;
	
	A.display();
	A.show();
	// super : truy cap thuoc tinh,phuong thuc lop cha ma lop con ghi de


end

endmodule 

