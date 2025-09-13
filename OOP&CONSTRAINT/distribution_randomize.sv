// rang buoc phan tan
class packet;
//0 : xuat hien it nhat 7 lan    1:xuat hien it nhat 3 lan
	constraint priority_dist {0 :=7,1:=3;}

endclass
class packet1;
	rand int size;
	rand bit is_high_priority;
	constraint size_constraint{
		if(is_high_priority) size == 1500;
		else size >=64 && size <=1200;
	}
endclass
module 

endmodule 