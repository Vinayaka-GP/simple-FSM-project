// Code your design here
module sequence_1001(clk,rst,x,y);
  input clk,rst;
  input x;
  output reg y;
  
  parameter s0=2'b00,
  			s1=2'b01,
  			s2=2'b10,
  			s3=2'b11;
  
  reg[1:0] state;
  
  always@(posedge clk or posedge rst)
    begin
      if(rst) begin
        state<=s0;
        y<=0; end
      else
        begin
      		case(state)
        		s0:begin
          		if(x==1)
            		state<=s1;
          		else begin
            		state<=s0;
                  	y<=0; end
                  end
                 s1:begin
                   if(x==0)
                     state<=s2;
                   else begin
                     state<=s1;
                     y<=0; end
                 end
                  s2:begin
                    if(x==0)
                      state<=s3;
                    else begin
                      state<=s1;
                      y<=0; end
                  end
                   s3:begin
                     if(x==1) begin
                       state<=s1;
                       y<=1; end
           
                     else begin
                       state<=s0;
                       y<=0; end
                   end
              default begin
                state<=s0;
                y<=0;
              end
            endcase
        end
    end
endmodule
                     
                     