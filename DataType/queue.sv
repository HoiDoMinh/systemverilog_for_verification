
module test1;
  	string   fruits[$] =  { "orange", "apple", "kiwi" };

	initial begin
  		foreach (fruits[i])
    		$display ("fruits[%0d] = %s", i, fruits[i]);

  		// Display elements in a queue
  		$display ("fruits = %p", fruits);

      	// Delete all elements in the queue
      	fruits = {};
      	$display ("After deletion, fruits = %p", fruits);
	end
endmodule

module test2;
	int my_queue[$] = {1,23,4,212,12};
	initial begin
        $display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.insert(2,35); //insert index2 value = 35
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.delete(4); //delete value at index4
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.pop_front();
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.push_front(123);
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.pop_back();
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);
		my_queue.push_back(1235);
		$display ("size my_queue = %0d my_queue=%p",my_queue.size(),my_queue);

    end
endmodule