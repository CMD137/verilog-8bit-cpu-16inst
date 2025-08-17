/*算术逻辑单元，x来自于Rs，bus来自于Rd*/
module alu(alus,x, bus, dout);
input [7:0]x,bus;
input[2:0]alus;
output reg[7:0] dout;
always@(x or bus or alus)
        case(alus)
            3'b000:    dout = x + bus;  //ADD
            3'b001:    dout = bus - x;  //SUB
            3'b010:    dout = bus + 8'b00000001;  //INC
            3'b011:    dout = bus - 8'b00000001;  //DEC
            3'b100:    dout = x & bus;  //AND
            3'b101:    dout = x | bus;  //OR
            3'b110:    dout = ~bus;    //NOT
            3'b111:    dout = bus << x;   //SHL
				default:   dout = 8'b11111111;     // 标志错误，用于测试
        endcase
endmodule
