module ALSU(A,B,opcode,cin,Serial_in,dir,red_op_A,red_op_B,bypass_A,bypass_B,CLK,rst,OUT,LEDS);
output reg Serial_in;
input cin,dir,red_op_A,red_op_B,bypass_A,bypass_B,CLK,rst;
input wire[2:0] A,B,opcode;
output reg[5:0] OUT;



output reg[15:0] LEDS;
wire INVALID_CASE;
parameter FULL_ADDER="ON";
parameter INPUT_PRIORITY="A";
reg temp=0;

assign INVALID_CASE = (opcode[2] && opcode[1]) || ((red_op_B && red_op_B) && (opcode[2] || opcode[1])  ) ;

always @(posedge CLK or posedge rst) begin
	if (rst == 1) begin
		LEDS<=0;
	end

	else if(INVALID_CASE ==1) begin
		LEDS<=~LEDS;
		OUT<=0;
	end
end



always @(posedge CLK or posedge rst ) begin
if(rst == 1 )begin
	OUT<=0;
end
else if(rst == 0) begin
	

if ((bypass_A == 1) && (bypass_B==0)) begin
OUT<=A;
end
else if ((bypass_A == 0) && (bypass_B==1))begin
	OUT<=B;
end
else if ((bypass_A == 1) && (bypass_B==1))begin
	if (INPUT_PRIORITY == "A") begin
		OUT<=A;
	end
	else if (INPUT_PRIORITY == "B") begin
		OUT<=B;
	end
end

	
	case (opcode)
3'b000:
begin
	if ((red_op_A==1) && (red_op_B==0)) begin
		OUT<= &A;
	end
	else if((red_op_A==0) && (red_op_B==1))
	begin
		OUT<=&B;
	end
	else if((red_op_A==1) && (red_op_B==1)) begin
		if (INPUT_PRIORITY == "A") begin
			OUT<=&A;
		end

else if (INPUT_PRIORITY == "B") begin
			OUT<=&B;
		end

	end

else if((red_op_A==0) && (red_op_B==0)) begin
	OUT<= A & B;
end
end

3'b001:
begin
	if ((red_op_A==1) && (red_op_B==0)) begin
		OUT<=^A;
	end
	else if((red_op_A==0) && (red_op_B==1))
	begin
		OUT<=^B;
	end
	else if((red_op_A==1) && (red_op_B==1)) begin
		if (INPUT_PRIORITY == "A") begin

			OUT<=^A;
		end

else if (INPUT_PRIORITY == "B") begin
			OUT<=^B;
		end

	end
 else if((red_op_A==0) && (red_op_B==0)) begin
	OUT<= (A^B);
end
end

3'b010:
begin
	if (FULL_ADDER == "ON") begin
		OUT<=(A+B+cin);
	end
	else if (FULL_ADDER == "OFF")begin
		OUT<=(A+B);
	end
end

3'b011:
begin
	OUT<=(A*B );
end
3'b100:
begin
	if (dir == 1) begin
		Serial_in<=OUT[5];
		OUT[5]<=OUT[4];
		OUT[4]<=OUT[3];
		OUT[3]<=OUT[2];
		OUT[2]<=OUT[1];
		OUT[1]<=OUT[0];
		OUT[0]<=0;
		
		
		
	end
	else if (dir == 0) begin
	Serial_in<=0;
		OUT[0]<=OUT[1];
		OUT[1]<=OUT[2];
		OUT[2]<=OUT[3];
		OUT[3]<=OUT[4];
		OUT[4]<=OUT[5];
		OUT[5]<=0;
		
	end
end

3'b101:
begin
	if (dir == 1) begin
		temp<=OUT[5];

		OUT[5]<=OUT[4];
		OUT[4]<=OUT[3];
		OUT[3]<=OUT[2];
		OUT[2]<=OUT[1];
		OUT[1]<=OUT[0];
		OUT[0]<=temp;
	end

	else if(dir == 0) begin
		
temp<=OUT[0];
		OUT[0]<=OUT[1];
		OUT[1]<=OUT[2];
		OUT[2]<=OUT[3];
		OUT[3]<=OUT[4];
		OUT[4]<=OUT[5];
		OUT[5]<=temp;
	end
end

 default:
begin
	OUT<=0;
end


	endcase

end

end //of the always


endmodule


