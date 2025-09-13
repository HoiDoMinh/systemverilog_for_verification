module static_array;
  bit [7:0] m_data;
//bit [15:0] m_data [10:0];
  initial begin 
    m_data = 8'hAB;
    
    for(int i=0;i<$size(m_data);i++) begin
       $display("m_data[%0d] = %b", i,m_data[i]);

    end
   end

endmodule


module dynamic_array;
 initial begin
   bit data_mem[];
   data_mem = new[10];
 end
endmodule 



module associative_array;
   int 		m_data [int]; 			// Key is int, and data is int
   int 		m_name [string]; 		// Key is string, and data is int
 initial begin
   m_name ["Rachel"] = 30;
   m_name ["Orange"] = 2;

   m_data [32'h123] = 3333;
 end

endmodule 

module queues;
  int m_queue[$];
  initial begin
    m_queue.push_back(23);
    int data  = m_queue.pop_front();
  end 
endmodule 
