module tb;
  reg clk,reset,miso,start;
  reg [7:0]data_in;
  wire [7:0]d_out_slave;
  wire mosi,sck,busy,finish;
  
  SPI_Transmitter uut (.clk(clk),.reset(reset),.miso(miso),.start(start),.data_in(data_in),.mosi(mosi),.sck(sck),.busy(busy),.finish(finish),.d_out_slave(d_out_slave));
  
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("spi_mode0.vcd");
    $dumpvars(0,tb);
    $monitor("Time = %0d SCK = %b Reset = %b Start = %b BUSY = %b MISO = %b MOSI = %b D_Out_Slave = %b Finish = %b",$time,sck,reset,start,busy,miso,mosi,d_out_slave,finish);
    clk = 1'b0;
    miso = 1'b0;
    start = 1'b0;
    reset = 1'b1;
    #2;
    reset = 1'b0;
    start = 1'b1;
    
    data_in = 8'b11110000;#10;
    
    start = 1'b0;
    $display("Slave Output : 00001111");
    miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b00001111)
      $display("\nTEST 1 PASSED\n");
	else
      $display("\nTEST 1 FAILED\n");
    
    $display("Reset Operation");
    @(posedge clk);reset = 1'b1;#1;
    reset = 1'b0;
    start = 1'b1;
    
    data_in = 8'b00001111;#10;
    
    start = 1'b0;
    $display("Slave Output : 10101010");
    miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b10101010)
      $display("\nTEST 2 PASSED\n");
	else
      $display("\nTEST 2 FAILED\n");
    
    $display("Reset Operation");
    
    $display("Reset Operation");
    @(posedge clk);reset = 1'b1;#1;
    reset = 1'b0;
    start = 1'b1;
    
    data_in = 8'b00110011;#10;
    
    start = 1'b0;
    $display("Slave Output : 10000001");
    miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b10000001)
      $display("\nTEST 3 PASSED\n");
	else
      $display("\nTEST 3 FAILED\n");
    
    $display("Reset Operation");
    
    $display("Reset Operation");
    @(posedge clk);reset = 1'b1;#1;
    reset = 1'b0;
    start = 1'b1;
    
    data_in = 8'b00101010;#10;
    
    start = 1'b0;
    $display("Slave Output : 01111110");
    miso = 1'b0;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b0;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b01111110)
      $display("\nTEST 4 PASSED\n");
	else
      $display("\nTEST 4 FAILED\n");
    
    $display("Reset Operation");
    
    $display("Reset Operation");
    @(posedge clk);reset = 1'b1;#1;
    reset = 1'b0;
    start = 1'b1;
    
    data_in = 8'b10100000;#10;
    
    start = 1'b0;
    $display("Slave Output : 11111111");
    miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);miso = 1'b1;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b11111111)
      $display("\nTEST 5 PASSED\n");
	else
      $display("\nTEST 5 FAILED");
    
    
    $finish;
  end
endmodule
