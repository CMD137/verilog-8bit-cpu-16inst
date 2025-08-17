// Copyright (C) 1991-2014 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, the Altera Quartus II License Agreement,
// the Altera MegaCore Function License Agreement, or other 
// applicable license agreement, including, without limitation, 
// that your use is for the sole purpose of programming logic 
// devices manufactured by Altera and sold by Altera or its 
// authorized distributors.  Please refer to the applicable 
// agreement for further details.

// *****************************************************************************
// This file contains a Verilog test bench template that is freely editable to  
// suit user's needs .Comments are provided in each section to help the user    
// fill out necessary details.                                                  
// *****************************************************************************
// Generated on "11/25/2020 01:28:30"
                                                                                
// Verilog Test Bench template for design : top
// 
// Simulation tool : ModelSim-Altera (Verilog)
// 

`timescale 100 us/ 1 ps
module TEST1();
// constants                                           
// general purpose registers
//reg eachvec;
// test vector input registers
reg A1;
reg [7:0] D;
reg SW1;
reg SW2;
reg SW_choose;
reg clk;
reg rst;
// wires                                               
wire [6:0]  HEX0;
wire [6:0]  HEX1;
wire [6:0]  HEX2;
wire [6:0]  HEX3;
wire [6:0]  HEX4;
wire [6:0]  HEX5;
wire [6:0]  HEX6;
wire [6:0]  HEX7;
wire r0bus_led;

wire r0load_led;
wire [7:0]  addr;
wire r2load_led;
wire arload_led;
wire busmem_led;
wire [7:0]  check_out;
wire clr_led;
wire [1:0]  cpustate_led;
wire [7:0]  data;
wire drbus_led;
wire r2bus_led;
wire drload_led;
wire irload_led;
wire membus_led;
wire pcbus_led;
wire pcinc_led;
wire pcload_led;
wire quick_low_led;
wire [7:0]  rambus;
wire r1bus_led;
wire [7:0]  r0dbus;
wire [7:0]  r1dbus;
wire [7:0]  r2dbus;
wire [7:0]  r3dbus;
wire read_led;
wire rload_led;
wire r3bus_led;
wire r3load_led;
wire write_led;
wire zload_led;

// assign statements (if any)                          
top i1 (
// port map - connection between master ports and signals/registers   
	.A1(A1),
	.D(D),
	.HEX0(HEX0),
	.HEX1(HEX1),
	.HEX2(HEX2),
	.HEX3(HEX3),
	.HEX4(HEX4),
	.HEX5(HEX5),
	.HEX6(HEX6),
	.HEX7(HEX7),
	.SW1(SW1),
	.SW2(SW2),
	.SW_choose(SW_choose),
	.r0bus_led(r0bus_led),
	.r1bus_led(r1bus_led),
	.r0dbus(r0dbus),
	.r1dbus(r1dbus),
	.r2dbus(r2dbus),
	.r3dbus(r3dbus),
	.r0load_led(r0load_led),
	.addr(addr),
	.r2load_led(r2load_led),
	.arload_led(arload_led),
	.busmem_led(busmem_led),
	.check_out(check_out),
	.clk(clk),
	.clr_led(clr_led),
	.cpustate_led(cpustate_led),
	.data(data),
	.drbus_led(drbus_led),
	.r2bus_led(r2bus_led),
	.drload_led(drload_led),
	.irload_led(irload_led),
	.membus_led(membus_led),
	.pcbus_led(pcbus_led),
	.pcinc_led(pcinc_led),
	.pcload_led(pcload_led),
	.quick_low_led(quick_low_led),
	.rambus(rambus),
	.read_led(read_led),
	.r1load_led(r1load_led),
	.rst(rst),
	.r3bus_led(r3bus_led),
	.r3load_led(r3load_led),
	.write_led(write_led),
	.zload_led(zload_led)
);
initial
begin
	A1 = 1;
	SW1 = 0;
	SW2 = 0;
	SW_choose = 1;//选择快时钟
	clk = 0;
	rst = 1;
end

always #2 clk = ~clk;

initial
begin
	#50 rst = 0;
	SW1 = 1;
	#50 rst = 1;
//IN
	#50 D = 8'b00000000;//0：nop
	#100 A1 = 0;
	#300 A1 = 1;
	//以下补充自行设计的指令，单字指令的格式为三条语句：“D=8‘bxx...；A1=0；A1=1；”，双字指令格式为六条语句。
	//D是指令的二进制机器码，A1=0表示按下key1，A1=1表示key1弹起
	//这里的D最多有32个，因为memory只有32个存储单元


	#50 D = 8'b00110000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b11010000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b0000000;
	#100 A1 = 0;
	#300 A1 = 1;
	
	#50 D = 8'b00010100;
	#100 A1 = 0;
	#300 A1 = 1;
	
	#50 D = 8'b10000100;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00100001;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b01000000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b01110000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b01010100;
	#100 A1 = 0;
	#300 A1 = 1;
	
	#50 D = 8'b11100000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00000000;
	#100 A1 = 0;
	#300 A1 = 1;


	#50 D = 8'b11010000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00010001;    	
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b01100100; 
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b11100000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00011010;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b11001000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00001000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b11001100;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00101000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b11111110;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b10100100;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00101000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b10110000;
	#100 A1 = 0;
	#300 A1 = 1;

	#50 D = 8'b00001110;
	#100 A1 = 0;
	#300 A1 = 1; 


	#50 D = 8'b10011101;
	#100 A1 = 0;
	#300 A1 = 1; 



	
	
	
//CHECK
	#50 SW1 = 0;
		SW2 = 1;
		rst = 0;
	#50 rst = 1;
	
	#200 A1 = 0;//0
	#300 A1 = 1;
	//以下补充A1的按下和弹起，每按下一次（A1=0;A1=1；）检查一条指令，
	//假设IN状态写了n条指令，而前面写了1对（A1=0；A1=1；），就再补充n-1对（A1=0;A1=1）
	#200 A1 = 0;//1
	#300 A1 = 1;
	
	#200 A1 = 0;//2
	#300 A1 = 1;

	#200 A1 = 0;//3
	#300 A1 = 1;

	#200 A1 = 0;//4
	#300 A1 = 1;

	#200 A1 = 0;//5
	#300 A1 = 1;

	#200 A1 = 0;//6
	#300 A1 = 1;

	#200 A1 = 0;//7
	#300 A1 = 1;

	#200 A1 = 0;//8
	#300 A1 = 1;

	#200 A1 = 0;//9
	#300 A1 = 1;

	#200 A1 = 0;//10
	#300 A1 = 1;

	#200 A1 = 0;//11
	#300 A1 = 1;

	#200 A1 = 0;//12
	#300 A1 = 1;

	#200 A1 = 0;//13
	#300 A1 = 1;

	#200 A1 = 0;//14
	#300 A1 = 1;

	#200 A1 = 0;//15
	#300 A1 = 1;

	#200 A1 = 0;//16
	#300 A1 = 1;

	#200 A1 = 0;//17
	#300 A1 = 1;

	#200 A1 = 0;//18
	#300 A1 = 1;

	#200 A1 = 0;//19
	#300 A1 = 1;

	#200 A1 = 0;//20
	#300 A1 = 1;

	#200 A1 = 0;//21
	#300 A1 = 1;

	#200 A1 = 0;//22
	#300 A1 = 1;

	#200 A1 = 0;//23
	#300 A1 = 1;

	#200 A1 = 0;//24
	#300 A1 = 1;

	#200 A1 = 0;//25
	#300 A1 = 1;

	#200 A1 = 0;//26
	#300 A1 = 1;


	
//RUN
	#20 rst = 0;
	#10 rst = 1;
	#20 SW1 = 1;
	
	#100 A1 = 0;//0  0：nop										Rd:00	Rs:00  AR:1      Z:0(一直到7and)	
	#400 A1 = 1;
	
	//以下补充A1的按下和弹起，每按下一次（A1=0;A1=1；）运行指令
	//假设IN状态写了n条指令，就再补充n-1对（A1=0;A1=1）
	
	#100 A1 = 0;//1  inc r0++        r0:1  						Rd:01	Rs:00  AR:2
	#400 A1 = 1;

	#100 A1 = 0;//2   jpmz:A->0(失败)  							Rd:00	Rs:00  AR:4			
	#400 A1 = 1;
	
	#100 A1 = 0;//3  add r1<-r1+r0   r0:1  r1:1  				Rd:01	Rs:01  AR:5
	#400 A1 = 1;

	#100 A1 = 0;//4  shl r1<-r1<<r0  r0:1  r1:2 (10)  			Rd:02	Rs:01  AR:6
	#400 A1 = 1;

	#100 A1 = 0;//5  sub r0<-r0-r1   r0:11111111  r1:2  		Rd:FF	Rs:02  AR:7	
	#400 A1 = 1;

	#100 A1 = 0;//6  dec r0--        r0:11111110  r1:2   		Rd:FE	Rs:00  AR:8
	#400 A1 = 1;

	#100 A1 = 0;//7  not !r0         r0:00000001  r1:00000010  	Rd:01	Rs:00  AR:9
	#400 A1 = 1;

	#100 A1 = 0;//8  and r1<-r1&r0   r0:1  r1:0   				Rd:00	Rs:01  AR:a(10)      Z：1(一直到10:or)
	#400 A1 = 1;

	#100 A1 = 0;//9  jpnz:A->0（失败）   r0:1  r1:0  			Rd:00	Rs:00  AR:c(12)
	#400 A1 = 1;

	#100 A1 = 0;//10  jmpz:A->17(成功)   r0:1  r1:0   			Rd:00	Rs:00  AR:11(17)
	#400 A1 = 1;

	#100 A1 = 0;//11  mvrd r2<-8      r0:1  r1:0   r2:8         Rd:08	Rs:00  AR:13(19)
	#400 A1 = 1;

	#100 A1 = 0;//12   mvrd r3<-40(28H)   r0:1  r1:0   r2:8  r3:40 			Rd:28	Rs:00  AR:15(21)
	#400 A1 = 1;

	#100 A1 = 0;//13  sto M[r3]<-r2   r0:1  r1:0   r2:8  r3:40  M[40]:8  	Rd:28	Rs:08  AR:16(22)
	#400 A1 = 1;

	#100 A1 = 0;//14  lad r1<-M[40(28H)] r0:1  r1:8   r2:8  r3:40  M[40]:8  Rd:08	Rs:00  AR:18(24)
	#400 A1 = 1;

	#100 A1 = 0;//15  jmp 到第14条   r0:1  r1:8   r2:8  r3:40  M[40]:8 		Rd:00	Rs:00  AR:e(14)
	#400 A1 = 1;

	#100 A1 = 0;//16  or: r1<-r1|r0   r0:1  r1:9   r2:8  r3:400		Rd:09	Rs:01  AR:f(15)
	#400 A1 = 1;

	#100 A1 = 0;//17  jpnz->22 r0:1  r1:9   r2:8  r3:40 			Rd:00	Rs:00  AR:1a(26)
	#400 A1 = 1;

	#100 A1 = 0;//18  mvr r3<-r1   r0:1  r1:9   r2:8  r3:9  		Rd:09	Rs:09  AR:1b(27)
	#400 A1 = 1;
	
	#300 $finish;
end
                                              
endmodule


//最终版测试文件，直接写入存储然后烧录：
/*initial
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
		memory[9]=8'b01010100;//9：and r1<-r1&r0   		r0:1  r1:0   						Rd:00	Rs:01  AR:a(10)      Z：1(一直到10:or)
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
		memory[26]=8'b10011101;//26：mvr r3<-r1         r0:1  r1:9   r2:8  r3:9 				Rd:09	Rs:09  AR:1b(27)
	
	end*/	

