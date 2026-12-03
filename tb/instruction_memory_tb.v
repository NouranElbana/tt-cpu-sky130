`timescale 1ns/1ps

module instruction_memory_tb;
    reg [7:0] address;
    wire [15:0] instruction;

instruction_memory uut (
    .address(address),
    .instruction(instruction)
);

initial begin
    //Test 1: LOADI R1, 10
    address = 8'd0;
    #1;
    if (instruction === 16'b1000_001_00001010_0) begin
        $display("PASS: Address 0");
    end
    else begin
        $display("Fail: Address 0");
    end

    //Test 2: LOADI R2, 20
    address = 8'd1;
    #1;
    if (instruction === 16'b1000_010_00010100_0) begin
        $display("PASS: Address 1");
    end
    else begin
        $display("Fail: Address 1");
    end

    //Test 3: STORE R1, [3]
    address = 8'd2;
    #1;
    if (instruction === 16'b1011_001_0011_00000) begin
        $display("PASS: Address 2");
    end
    else begin
        $display("Fail: Address 2");
    end

    //TEST 4: LOAD R4, [3]
    address = 8'd3;
    #1;
    if (instruction === 16'b1010_100_0011_00000) begin
        $display("PASS: Address 3");
    end
    else begin
        $display("Fail: Address 3");
    end

    $finish;
end

endmodule
