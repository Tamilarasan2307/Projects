module tb();
  reg clk,reset,start;
  reg [7:0]data;
  wire busy, tx;
  
  always #5 clk = ~clk;
  
  UART_tx uut(.clk(clk),.reset(reset),.start(start),.data(data),.busy(busy),.tx(tx));
  
  initial begin
    
    clk = 0;
    reset = 1'b1;#2;
    reset = 1'b0;
    start = 1'b1;
    
    data = 8'b10100101;
    $display("Data = %b",data);
    
    @(posedge clk);#1;display;
    start = 1'b0;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;    
    @(posedge clk);#1;display;    
    @(posedge clk);#1;display;    
    @(posedge clk);#1;display;    
    @(posedge clk);#1;display;    
    @(posedge clk);#1;display;    
    
    
    start = 1'b1;
    
    data = 8'b11110000;
    $display("Data = %b",data);
    
    @(posedge clk);#1;display;
    start = 1'b0;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    
    reset = 1'b0;
    $display("Reset Operation");
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    @(posedge clk);#1;display;
    
  end
  
  task display;
    $display("Time = %0t Busy = %b TX = %b",$time,busy,tx);
  endtask
  
endmodule
