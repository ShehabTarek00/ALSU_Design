module ALSU_TB();

reg [2:0] A_TB,B_TB,opcode_TB;
reg cin_TB,red_op_A_TB,red_op_B_TB,bypass_A_TB,bypass_B_TB,CLK_TB,RST_TB;
wire Serial_in_DUT;
reg Serial_in_EXP;
reg dir_TB;
	wire [5:0]OUT_DUT;
	reg [5:0]OUT_EXP;
	
	wire [15:0]LEDS_TB=0;
	parameter FULL_ADDER_TB="ON";
	parameter INPUT_PRIORITY_TB="A";
reg temp;
ALSU  #(.FULL_ADDER(FULL_ADDER_TB),.INPUT_PRIORITY(INPUT_PRIORITY_TB))DUT(A_TB,B_TB,
	opcode_TB,cin_TB,Serial_in_DUT,dir_TB,red_op_A_TB,red_op_B_TB,bypass_A_TB,bypass_B_TB,CLK_TB,RST_TB,OUT_DUT,LEDS_TB);


initial begin
	CLK_TB=0;
	forever 
	#1 CLK_TB=~CLK_TB;
end

initial begin
	#0
	RST_TB=1;
	OUT_EXP=0;
	//Serial_in_EXP=0;
#10
	if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end


#10
opcode_TB=3'b000;
A_TB=$random;
	B_TB=$random;
	RST_TB=0;
	red_op_A_TB=0;
	red_op_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=A_TB & B_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	


#10
opcode_TB=3'b000;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=1;
	red_op_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=&A_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	


#10
opcode_TB=3'b000;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=0;
	red_op_B_TB=1;
	//Serial_in_EXP=0;
	OUT_EXP=&B_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
opcode_TB=3'b001;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=0;
	red_op_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=B_TB ^ A_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
opcode_TB=3'b001;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=0;
	red_op_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=A_TB^B_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	


	/*#10
OUT_EXP=OUT_DUT;
opcode_TB=3'b100;
RST_TB=0;
	dir_TB=0;
	Serial_in_EXP=0;
	OUT_EXP=OUT_EXP>>1;
	OUT_EXP[5]=0;
	
#10
if ((OUT_EXP != OUT_DUT) || (Serial_in_EXP != Serial_in_DUT)) begin
		$display("Error");
		$stop;
	end	*/

#10
opcode_TB=3'b001;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=1;
	red_op_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=^A_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end
/*	
#10
OUT_EXP=OUT_DUT;
opcode_TB=3'b101;
RST_TB=0;
dir_TB=0;
temp=OUT_EXP[0];
OUT_EXP=OUT_EXP>>1;
	OUT_EXP[5]=temp;
	
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	*/

#10
opcode_TB=3'b001;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=0;
	red_op_B_TB=1;
	//Serial_in_EXP=0;
	OUT_EXP=^ B_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
opcode_TB=3'b010;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	cin_TB=$random;
	//Serial_in_EXP=0;
	OUT_EXP=A_TB + B_TB +cin_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	
	/*
#10
OUT_EXP=OUT_DUT;
opcode_TB=3'b101;
RST_TB=0;
dir_TB=1;
temp=OUT_EXP[5];
OUT_EXP=OUT_EXP<<1;
	OUT_EXP[0]=temp;
	
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	*/

#10
opcode_TB=3'b011;
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	
	//Serial_in_EXP=0;
	OUT_EXP=B_TB*A_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	
	/*
#10
OUT_EXP=OUT_DUT;
opcode_TB=3'b100;
RST_TB=0;
	dir_TB=1;
	Serial_in_EXP=OUT_DUT[5];
	OUT_EXP=OUT_EXP<<1;
#10
if ((OUT_EXP != OUT_DUT) || (Serial_in_EXP != Serial_in_DUT)) begin
		$display("Error");
		$stop;
	end	
*/



#10
opcode_TB=3'b110;
A_TB=$random;
	B_TB=$random;
RST_TB=0;
	OUT_EXP=0;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
opcode_TB=3'b111;
A_TB=$random;
	B_TB=$random;
RST_TB=0;
	OUT_EXP=0;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
opcode_TB=$urandom_range(2,7);
RST_TB=0;
A_TB=$random;
	B_TB=$random;
	red_op_A_TB=1;
	red_op_B_TB=1;
	OUT_EXP=0;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	

#10
RST_TB=0;
opcode_TB=$random;
A_TB=$random;
	B_TB=$random;
	bypass_A_TB=1;
	bypass_B_TB=0;
	//Serial_in_EXP=0;
	OUT_EXP=A_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	
#10
RST_TB=0;
opcode_TB=$random;
A_TB=$random;
	B_TB=$random;
	bypass_A_TB=0;
	bypass_B_TB=1;
	//Serial_in_EXP=0;
	OUT_EXP=B_TB;
#10
if (OUT_EXP != OUT_DUT) begin
		$display("Error");
		$stop;
	end	



end //of the main initial

initial begin
	$monitor("A=%h,B=%h,OP_Code=%b,dir=%d,red_op_A=%d,red_op_B=%d,bypass_A=%d,bypass_B=%d,OUT=%h",A_TB,B_TB,opcode_TB,dir_TB,red_op_A_TB,red_op_B_TB,bypass_A_TB,bypass_B_TB,OUT_EXP);
end
endmodule





	