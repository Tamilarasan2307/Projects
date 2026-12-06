module UART_tx(input clk,reset,start,
               input [7:0]data,
               output reg busy,tx);
  
  reg [7:0]copy;
  reg [3:0]count;
  
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      busy <= 1'b0;
      copy <= 8'b0;
      tx <= 1'b1;
      count <= 4'd0;
    end
    
    else if(start && !busy) begin 
      copy <= data;
      count <= 4'd0;
      busy <= 1'b1;
      tx <= 1'b0;
    end
    
    else if(busy) begin
      
      if(count < 4'd8)begin
        tx <= copy[0];
        copy <= {1'b0 , copy[7:1]};
        count <= count + 1'd1;
      end
      
      else begin
        tx <= 1'b1;
        count <= 4'd0;
        busy <= 1'b0;
      end
    end
  end
endmodule
