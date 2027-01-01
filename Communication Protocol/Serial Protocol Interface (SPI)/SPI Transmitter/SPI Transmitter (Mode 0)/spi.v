module SPI_Transmitter(input clk,reset,miso,start,
                       input [7:0]data_in,
                       output reg mosi,sck,busy,finish,
                       output reg [7:0]d_out_slave);
  
  reg [7:0]copy;
  reg [3:0]count;
  reg [3:0]times;
  
  always @(posedge clk or posedge reset)begin
    if(reset) begin
      copy <= 8'b0;
      mosi <= 1'b0;
      sck <= 1'b0;
      busy <= 1'b0;
      count <= 4'd0;
      finish <= 1'b0;
      d_out_slave <= 8'b0;
      times <= 4'd0;
    end
    
    else 
      begin
        if(start && !busy)
          begin
            
            finish <= 1'b0;
            copy <= data_in;
            busy <= 1'b1;
            sck <= 1'b0;
            count <= 4'd0;
            times <= 4'd0;
            mosi <= data_in[7];
            d_out_slave <= 8'b0;
          end
        
        else if(busy)
          begin
            if(count == 4'd10)
              begin
                count <= 4'd0;
                sck <= ~sck;
                
                if(sck == 1'b0)   // 0 to 1 transaction bcz of non assignment operator
                    d_out_slave <= {d_out_slave[6:0],miso};
                
                else if(sck == 1'b1)
                  begin
                    if(times < 4'd7)begin
             	       mosi <= copy[6];
                 	   copy <= {copy[6:0],1'b0};
                       times <= times + 4'd1;
                    end
                    else 
                      begin
                        times <= 4'd0;
                        finish <= 1'b1;
                        busy <= 1'd0;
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
The Master prepares its first bit at start, but the Slave receives that bit at the first rising edge.

Likewise, the Slave prepares its first bit before the rising edge, but the Master receives it at that same rising edge.
*/
        
        
/*
Why did I put mosi <= copy[6] on the falling edge?
Because the Slave needs the next bit to be ready before the next rising edge.
*/
