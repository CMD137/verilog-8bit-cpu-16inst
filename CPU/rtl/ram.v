/*存储器，完成IN状态的输入，CHECK状态的检查，RUN状态的写入*/
module ram(clk,data_in,addr,A1,reset,read,write,cpustate,D,data_out,check_out);

input clk;
input [7:0] data_in;
input [7:0] addr;
input A1;
input reset;
input read,write;
input [1:0] cpustate;
input [7:0] D;//用于IN模式的开关输入
output [7:0] data_out;
output [7:0] check_out;//CHECK状态下的输出

/****in和check状态使用*****/
reg [7:0] memory [31:0];
//reg [31:0] cnt;
reg A_d1,A_d2;
reg [127:0] cnt;
wire A_Neg;
/*******run状态使用********/
reg [7:0] data_rom;
wire [4:0] addr1;
wire [2:0] addr2;
wire [7:0] data_ram;
reg [7:0] ram [127:0];
/*********/

assign addr1 = addr[4:0];
assign addr2 = addr[7:5];
assign data_ram=(read)? ram[addr2]:8'bzzzzzzzz;
assign data_out=(cpustate != 2'b11)?8'hzz:((|addr[7:5])?data_ram:data_rom);

always @(posedge clk)
	if(write) ram[addr2]<=data_in;

always @(read or addr1)
begin
	if(read)
		data_rom=memory[addr1];
end

/*-------------IN模式下的指令存储和CHECK模式下的指令检查--------------*/

always @(posedge clk or negedge reset) //将A1按钮延时1个时钟
begin
	if(!reset) A_d1 <= 1;
	else A_d1 <= A1;
end
always @(posedge clk or negedge reset) //将A1按钮延时2个时钟
begin
	if(!reset) A_d2 <= 1;
	else A_d2 <= A_d1;
end
assign A_Neg = (~A_d1)&A_d2; //若A1按钮按下，则将其变为延时1个时钟的脉冲信号
 
assign check_out = (cpustate==2'b10)?memory[cnt]:8'hzz; //check输出

always @(posedge clk or negedge reset)
begin
	if(!reset) cnt=0;
	else 
	begin
		if(cpustate == 2'b01 && A_Neg==1)//IN
		begin
			memory[cnt] = D;
			cnt = cnt+1024'd1;
		end	
		else if(cpustate == 2'b10 && A_Neg==1) cnt = cnt+1024'd1;//CHECK		
		else cnt = cnt;//保持
	end
end
/*--------------------------------指令设定-----------------------------------------*/
//最终版测试文件，直接写入存储然后烧录：

initial
	begin 	
		memory[0]=8'b00000000;//0：nop														Rd:00	Rs:00  AR:1      Z:0(一直到7and)	       
		memory[1]=8'b00110000;//1：inc r0++;				r0=1                                Rd:01	Rs:00  AR:2
		memory[2]=8'b11010000;//2：jpmz:A->0(失败) ;											Rd:00	Rs:00  AR:4
		memory[3]=8'b00000000;//3：jpmz:  0;												
		memory[4]=8'b00010100;//4：add r1<-r1+r0   		r0:1  r1:1 							Rd:01	Rs:01  AR:5
		memory[5]=8'b10000100;//5：shl r1<-r1<<r0  		r0:1  r1:2 (10)						Rd:02	Rs:01  AR:6
		memory[6]=8'b00100001;//6：sub r0<-r0-r1   		r0:11111111  r1:2 		    		Rd:FF	Rs:02  AR:7			
		memory[7]=8'b01000000;//7：dec r0--        		r0:11111110  r1:2 					Rd:FE	Rs:00  AR:8 
		memory[8]=8'b01110000;//8：not !r0  		   		r0:00000001  r1:00000010 			Rd:01	Rs:00  AR:9     
		memory[9]=8'b01010100;//9：and r1<-r1&r0   		r0:1  r1:0   						Rd:00	Rs:01  AR:10      Z：1(一直到10:or)
		memory[10]=8'b11100000;//10：jpnz->0（失败） 	r0:1  r1:9   r2:8  r3:40  			Rd:00	Rs:00  AR:c(12)
		memory[11]=8'b00000000;//11：jpnz 0 
		memory[12]=8'b11010000;//12：jmpz:A->17(成功)   	r0:1  r1:0    						Rd:00	Rs:00  AR:11(17)
		memory[13]=8'b00010001;//13：jmpz:17  													
		memory[14]=8'b01100100;//14：or: r1<-r1|r0   	r0:1  r1:9   r2:8  r3:40   			Rd:09	Rs:01  AR:f(15)  Z：0（一直到结束）
		memory[15]=8'b11100000;//15：jpnz->26（成功）	r0:1  r1:9   r2:8  r3:40  			Rd:00	Rs:00  AR:1a(26)
		memory[16]=8'b00011010;//16：jpnz 26 												
		memory[17]=8'b11001000;//17：mvrd r2<-8      	r0:1  r1:0   r2:8 					Rd:08	Rs:00  AR:13(19)
		memory[18]=8'b00001000;//18：mvrd 8 													
		memory[19]=8'b11001100;//19：mvrd r3<-40(28H)   r0:1  r1:0   r2:8  r3:40 			Rd:28	Rs:00  AR:15(21)
		memory[20]=8'b00101000;//20：mvrd 40 												
		memory[21]=8'b11111110;//21：sto M[r3]<-r2   	r0:1  r1:0   r2:8  r3:40  M[40]:8 	Rd:28	Rs:08  AR:16(22)
		memory[22]=8'b10100100;//22：lad r1<-M[40(28H)] r0:1  r1:8   r2:8  r3:40  M[40]:8 	Rd:08	Rs:00  AR:18(24)
		memory[23]=8'b00101000;//23：lad r1<-40 												
		memory[24]=8'b10110000;//24：jmp 到 14 											    Rd:00	Rs:00  AR:e(14)
		memory[25]=8'b00001110;//25：jmp 14 													
		memory[26]=8'b10011101;//26：mvr r3<-r1         r0:1  r1:9   r2:8  r3:9 				Rd:09	Rs:09  AR:17(23)
	end	


endmodule
