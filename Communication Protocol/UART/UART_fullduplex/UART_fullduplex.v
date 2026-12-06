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



module UART_rx(input clk,reset,rx,
               output reg busy,
               output reg [7:0]data);
  
  reg [4:0] count;
  
  always @(posedge clk or posedge reset) begin
    
    if(reset) begin
      data <= 8'b0;
      count <= 8'd0;
      busy <= 1'b0;
    end
    
    else if(!busy && rx == 1'b0) begin
      busy <= 1'b1;
      count <= 8'd0;
    end
    
    else if(busy) begin
      
      if(count < 4'd8) begin
        data[count] <= rx;
        count <= count + 1'd1;
      end
      
      else begin
        busy <= 1'b0;
        count <= 4'd0;
      end
    end
  end
endmodule




module UART_full_duplex(input clk,reset,
                        input start_a,start_b,
                        input [7:0]data_a,data_b,
                        output tx_a,tx_b,
                        output busy_a,busy_b,
                        output rx_busy_a,rx_busy_b,
                        output [7:0]received_a,received_b);
  
  
  UART_tx A_TX(.clk(clk),.reset(reset),.start(start_a),.data(data_a),.busy(busy_a),.tx(tx_a));
  
  UART_rx A_RX(.clk(clk),.reset(reset),.rx(tx_b),.busy(rx_busy_a),.data(received_a));
  
  UART_tx B_TX(.clk(clk),.reset(reset),.start(start_b),.data(data_b),.busy(busy_b),.tx(tx_b));
  
  UART_rx B_RX(.clk(clk),.reset(reset),.rx(tx_a),.busy(rx_busy_b),.data(received_b));
  
endmodule
