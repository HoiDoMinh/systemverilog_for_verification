//static task(mac dinh) => khong tao o nho luu tru cac bien cho cac lan goi tiep theo(chi tao lan dau goi)
module static_task_example;
	int  i;
	task increment();
	begin
		i = i+1;
	end	
	endtask
	initial begin
		increment();
		increment();
         	increment();
	$display("i=%0d",i);
	end

endmodule 
//automatic task => moi lan goi se tao 1 o nho rieng biet 
module automatic_task_example;
	int a=0; //static nature
	task automatic increment();
		int i = 4; //dynamic nature 
		i = i+1;	
		a = a+1;
		$display("the value of i is: %0d",i);
		$display("the value of a is: %0d",a);
	endtask
	initial begin 
		increment(); //i=5 a=1  a la bien tinh khai bao ben ngoai nen tham chieu toi 
		increment(); //i=5 a=2
		increment(); //i=5 a=3
	
	end
endmodule 
// automatic task tao de quy 

module task_ex1;
	task send_data(input int data);
		$display("%0t sending data %0d",$time,data);
		#10;
		$display("%0t sent succesfully",$time,data);
	endtask
	initial begin
	send_data(120);
	send_data(500);
	$display("%0t ALL DATA SENT",$time);
	end

endmodule
module task_ex2;
	task square_value(input int x,output int y);
		y =x*x;
	endtask
	initial begin
	int x=10,y;
	square_value(x,y);
	$display("square of %0d is: %0d",x,y);
	end

endmodule
