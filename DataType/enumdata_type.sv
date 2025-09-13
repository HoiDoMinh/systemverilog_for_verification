module test1;

//enum {red1, blue1, yellow1} light_1; 
//enum bit {red2, blue2, yellow2} light_2;
//enum {red3 = 3, yellow3, green3} light_3;
//enum {red4 = 4, yellow4 = 9, green4} light_4;

// ? ?  s?a l?i: tr nh tr ng gi  tr?
//enum {RED = 2, YELLOW = 3, GREEN = 4} light_5;

typedef enum {true, false} e_true_false;

initial begin
  e_true_false answer;
  answer = true;
  $display("answer = %s", answer.name());
end

endmodule

