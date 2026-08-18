module alu_4bit(
    input [3:0] A,
    input [3:0] B,
    input [2:0] Operation,
    output reg [3:0] Y,
    output reg zero,
    output reg Carry
);

reg [4:0] temp;

always @(*) begin

    Y = 4'b0000;
    Carry = 1'b0;
    temp = 5'b00000;

    case(Operation)

        3'b000:begin
            temp =  A + B;
            Y = temp[3:0];
            Carry = temp[4];
        end
        3'b001: Y =  A - B;
        3'b010: Y =  A & B;
        3'b011: Y =  A | B;
        3'b100: Y =  A ^ B;
        3'b101: Y =  ~A ;
        3'b110: Y =  A + 1;
        3'b111: Y =  A - 1;

    endcase
end

always@ (*) begin
    if(Y == 4'b0000)
        zero = 1'b1;
    else
        zero = 1'b0;
end

endmodule