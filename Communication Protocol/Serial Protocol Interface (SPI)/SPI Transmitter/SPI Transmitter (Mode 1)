//CPOL = 0
//CPHA = 1

module spi_transmitter(input clk,reset,miso,start,
                       input [7:0]data_in,
                       output reg busy,mosi,finish,sck,
                       output reg [7:0]d_out_slave);
  
  reg [3:0]count,times;
  reg [7:0]copy;
  
  always @(posedge clk or posedge reset)
    begin
      if(reset)
        begin
          copy <= 8'b0;
          d_out_slave <= 8'b0;
          finish <= 1'b0;
          mosi <= 1'b0;
          sck <= 1'b0;
          busy <= 1'b0;
          times <= 4'd0;
          count <= 4'd0;
        end
      
      else
        begin
          if(start && !busy)
            begin
              busy <= 1'b1;
              finish <= 1'b0;
              copy <= data_in;
              sck <= 1'b0;
              times <= 4'd0;
              count <= 4'd0;
              d_out_slave <= 8'b0;
            end
          
          else if(busy)
            begin
              
              if(count == 4'd10)
                begin
                  count <= 4'd0;
                  sck <= ~sck;
                  
                  if(sck == 1'b1)
                    begin
                      d_out_slave <= {d_out_slave[6:0],miso};
                    end
                  
                  else if(sck == 1'b0)
                    begin
                      if(times < 4'd8)
                        begin
                          times <= times + 4'd1;
                          mosi <= copy[7];
                          copy <= {copy[6:0],1'b0};
                        end
                      if(times == 4'd8)
                        begin
                          finish <= 1'b1;
                          sck <= 1'b0;
                          busy <= 1'b0;
                          count <= 4'd0;
                          times <= 4'd0;
                        end
                    end
                  
                end
              else
                count <= count + 4'd1;
                
            end
        end
      
      
    end
endmodule


/*
The important difference
Mode 0
times < 7

First bit is prepared at start. Seven more bits are prepared on falling edges.

Mode 1
times < 8

First bit is prepared on the first rising edge. Eight bits are prepared on rising edges.
*/
