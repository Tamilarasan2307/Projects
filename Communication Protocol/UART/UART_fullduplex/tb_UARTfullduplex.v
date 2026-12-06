module tb();
  reg clk,reset,start_a,start_b;
  reg [7:0]data_a,data_b;
  wire tx_a,tx_b,busy_a,busy_b,rx_busy_a,rx_busy_b;
  wire [7:0]received_a,received_b;
  
  always #5 clk = ~clk;
  
  UART_full_duplex uut(.clk(clk),.reset(reset),.start_a(start_a),.start_b(start_b),.data_a(data_a),.data_b(data_b),.tx_a(tx_a),.tx_b(tx_b),.busy_a(busy_a),.busy_b(busy_b),.rx_busy_a(rx_busy_a),.rx_busy_b(rx_busy_b),.received_a(received_a),.received_b(received_b));
  
  initial begin
    clk = 1'b0;
    start_a = 1'b0;
	start_b = 1'b0;
	data_a = 8'b0;
	data_b = 8'b0;
    reset = 1'b1;#2;
    reset = 1'b0;
    
    @(posedge clk);
    
    start_a = 1'b1;
    data_a = 8'b10100101;
    @(posedge clk);start_a = 1'b0;
    #100;
    $display("Data Received B = %b",received_b);
    
    @(posedge clk);
    start_b = 1'b1;
    data_b = 8'b11110000;
    @(posedge clk);start_b = 1'b0;
    #100;
    $display("Data Received A = %b",received_a);
    
    
    @(posedge clk);
    start_a = 1'b1;
    start_b = 1'b1;
    data_a = 8'b11111111;
    data_b = 8'b00000000;
    @(posedge clk);
    start_a = 1'b0;
    start_b = 1'b0;
    #100;
    $display("Data Received B = %b",received_b);
    $display("Data Received A = %b",received_a);
    
    $finish;
    
  end
endmodule
    
    
