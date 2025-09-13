// object assignment and shallow copy : sao chep ma khong dung chung bo nho
class header;
	int id;
	function new(int id);
		this.id = id;
	endfunction
	function header copy();
		copy = new();
		copy.id = this.id;
	endfunction
	function display();
		$display("id = %0d",id);
	endfunction
endclass 
class packet;
	int data,addr;
	header h_hand;
	function new(int addr,int data,int id);
		h_hand=new(id);
		this.data = data;
		this.addr = addr;
	endfunction 
	function packet copy();	
		copy = new();
		copy.addr = this.addr;
		copy.data = this.data;
		copy.h_hand = h_hand.copy;


	endfunction
	function display(string name);
		$display("[%s] addr= %0d data=%0d id=%0d",name,addr,data,id);
	endfunction 


endclass
module tb1;
	// obj1 = new obj2 (cu phap shallow copy)
	initial begin 
	packet p1,p2;
	p1 = new(2,3,1);
	p1.display("p1");
	/*
	p2 = new(1,2,3);
	p2.display("p2");
	*/
	p2 = p1;
	p2.addr = 104;
	p2.data = 105;

	$display("AFTER NORMAL COPY CHANGE ");
	p1.display("p1"); 
	p2.display("p2");
	
	/*# [p1] addr= 2 data=3
        # AFTER CHANGE
        # [p1] addr= 104 data=105
        # [p2] addr= 104 data=105*/
	p2 = new p1;
	p2.h_hand.id=40;
	p2.addr = 1014;
	p2.data = 1051;
	
	$display("AFTER CHANGE BY SHALLOW COPY ");
	p1.display("p1"); 
	p2.display("p2");
	
	/*# AFTER CHANGE BY SHALLOW COPY 
        # [p1] addr= 104 data=105
        # [p2] addr= 1014 data=1051*/

	// DEEP COPY 
	p2=p1.copy();






	end



endmodule 



