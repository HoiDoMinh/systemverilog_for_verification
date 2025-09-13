class my_packet;
	bit[2:0] header;
	bit encode;
	bit[2:0] mode;
	bit [7:0] data;
	bit stop;
	function new (bit[2:0] header =3'h1, bit[2:0] mode =5);
		this.header =header;
		this.encode=0;
		this.mode=mode;
		this.stop=1;
	endfunction 
	function display();
		$display("Header = 0x%0h, Encode = %0b, Mode = 0x%0h, Stop = %0b",
		        this.header, this.encode, this.mode, this.stop);
	endfunction 
endclass
// contructor
module tb_top1;
my_packet a,b;
	initial begin 
	a = new (3'h2,2'h3);
	a.display();
	
	b= new();
	b.display();
	end
endmodule 
// create array from class
module tb_top2;
my_packet a[3];
	initial begin 
	foreach(a[i]) begin
	a[i] = new;
	a[i].display();
	end
	end
endmodule 
// inheritance
class networkPkt extends myPacket;
	bit        parity;
	bit [1:0]  crc;

	function new ();
		super.new ();
		this.parity = 1;
		this.crc = 3;
	endfunction

	function display ();
		super.display();
		$display ("Parity = %0b, CRC = 0x%0h", this.parity, this.crc);
	endfunction
endclass

//abstract/virtual class
// Creation of base class object is invalid
virtual class Base;
   bit [7:0]   data;
   bit         enable;

endclass

// Creation of child class object is valid
class Child extends Base;
  // User definition
endclass

