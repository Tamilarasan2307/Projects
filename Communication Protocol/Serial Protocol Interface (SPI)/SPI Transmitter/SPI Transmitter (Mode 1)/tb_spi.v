module tb;
  reg clk,reset,miso,start;
  reg [7:0]data_in;
  wire busy,mosi,finish,sck;
  wire [7:0]d_out_slave;
  
  spi_transmitter uut(clk,reset,miso,start,data_in,busy,mosi,finish,sck,d_out_slave);
  
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("spi_mode1.vcd");
    $dumpvars(0,tb);
    
    $monitor("Time = %0d SCK = %b Reset = %b Start = %b BUSY = %b MISO = %b MOSI = %b D_Out_Slave = %b Finish = %b",$time,sck,reset,start,busy,miso,mosi,d_out_slave,finish);
    clk = 1'b0;
    reset = 1'b1;#2;
    reset = 1'b0;
    data_in = 8'b11110000;
    start = 1'b1;#15;
    
    start = 1'b0;
    $display("D_Out_Slave = 11001100\n");
    
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b0;
    @(negedge sck);#1;
    
    if(d_out_slave == 8'b11001100)
      $display("Test 1 Passed\n");
    else
      $display("Test 1 Failed\n");
    
    @(posedge clk);reset = 1'b1;#1;
    reset = 1'b0;
    
    data_in = 8'b10000001;
    
    start = 1'b1;#15;
    
    start = 1'b0;
    $display("D_Out_Slave = 10101010\n");
    
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(posedge sck);miso = 1'b1;
    @(posedge sck);miso = 1'b0;
    @(negedge sck);#1;
    @(posedge sck);#1;
    if(d_out_slave == 8'b10101010)
      $display("Test 2 Passed\n");
    else
      $display("Test 2 Failed\n");
    $finish;
  end
endmodule
