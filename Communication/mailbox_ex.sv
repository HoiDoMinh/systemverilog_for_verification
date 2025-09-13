
module mailbox_example;

mailbox m_box;
int data;
initial begin
	m_box = new();
	fork  //producer or sender
		//thread 1
		begin
			for(int i=0;i<10;i++) begin
				$display("producer sending data : %0d",i);
				m_box.put(i);
			end
		end
    		//thread 2
		begin
			for(int i=0;i<10;i++) begin
				$display("receiver receiving data : %0d",i);
				m_box.get(i);
			end
		end
	join 
end
endmodule 
/*
# producer sending data : 0
# producer sending data : 1
# producer sending data : 2
# producer sending data : 3
# producer sending data : 4
# producer sending data : 5
# producer sending data : 6
# producer sending data : 7
# producer sending data : 8
# producer sending data : 9
# receiver receiving data : 0
# receiver receiving data : 1
# receiver receiving data : 2
# receiver receiving data : 3
# receiver receiving data : 4
# receiver receiving data : 5
# receiver receiving data : 6
# receiver receiving data : 7
# receiver receiving data : 8
# receiver receiving data : 9
*/