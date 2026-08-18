module tb_alu_4bit;

reg [3:0] A;
reg [3:0] B;
reg [2:0] Operation;

wire [3:0] Y;
wire zero;
wire Carry;


alu_4bit dut(
    .A(A),
    .B(B),
    .Operation(Operation),
    .Y(Y),
    .zero(zero),
    .Carry(Carry)
);


initial begin

    $dumpfile("alu_4bit.vcd");
    $dumpvars(0, tb_alu_4bit);

    //Display the Output
    $monitor("Time = %0t | A = %b | B = %b | Operation = %b | Y = %b | Carry = %b | Zero = %b", $time, A, B, Operation, Y, Carry, zero);

    //A + B
    A = 4'b1001;
    B = 4'b0011;
    Operation = 3'b000;
    #10;

    //A + B
    A = 4'b1111;
    B = 4'b0011;
    Operation = 3'b000;
    #10;

    //A - B
    A = 4'b1111;
    B = 4'b0101;
    Operation = 3'b001;
    #10;

    //A - B
    A = 4'b1111;
    B = 4'b1111;
    Operation = 3'b001;
    #10;

    //A & B
    A = 4'b1100;
    B = 4'b1011;
    Operation = 3'b010;
    #10;

    //A | B
    A = 4'b0100;
    B = 4'b1001;
    Operation = 3'b011;
    #10;

    ///A ^ B
    A = 4'b0011;
    B = 4'b1011;
    Operation = 3'b100;
    #10;

    //~A
    A = 4'b1010;
    Operation = 3'b101;
    #10;

    //A + 1
    A = 4'b1000;
    Operation = 3'b110;
    #10;

    //A - 1
    A = 4'b1010;
    Operation = 3'b111;
    #10;

    $finish;

end

endmodule