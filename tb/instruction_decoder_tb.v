`timescale 1ns/1ps

module instruction_decoder_tb;

    reg [15:0] instruction;
    wire [2:0] opcode;
    wire [1:0] destination;
    wire [1:0] srca;
    wire [1:0] srcb;
    wire [7:0] immediate;
    wire [7:0] jump_address;

instruction_decoder uut (
    .instruction(instruction),
    .opcode(opcode),
    .destination(destination),
    .srca(srca),
    .srcb(srcb),
    .immediate(immediate),
    .jump_address(jump_address)
);

initial begin
    
    $dumpfile("instruction_decoder.vcd");
    $dumpvars(0, instruction_decoder_tb);

    //Test 1: ADD R0, R1, R2
    instruction = 16'b000_00_01_10_0000000;

    #1;

    if (opcode === 3'b000) begin
        $display("PASS: ADD opcode");
    end
    else begin
        $display("FAIL: ADD opcode");
    end

    if (destination === 2'b00) begin
        $display("PASS: Destination");
    end
    else begin
        $display("FAIL: Destination");
    end

    if (srca === 2'b01) begin
        $display("PASS: srca ");
    end
    else begin
        $display("FAIL: srca");
    end

    if (srcb === 2'b10) begin
        $display("PASS: srcb ");
    end
    else begin
        $display("FAIL: srcb");
    end

//Test 2: SUB R3, R1, R0
    instruction = 16'b001_11_01_00_0000000;

    #1;

    if (opcode === 3'b001) begin
        $display("PASS: SUB opcode");
    end
    else begin
        $display("FAIL: SUB opcode");
    end

    if (destination === 2'b11) begin
        $display("PASS: Destination");
    end
    else begin
        $display("FAIL: Destination");
    end

    if (srca === 2'b01) begin
        $display("PASS: srca ");
    end
    else begin
        $display("FAIL: srca");
    end

    if (srcb === 2'b00) begin
        $display("PASS: srcb ");
    end
    else begin
        $display("FAIL: srcb");
    end

    //Test 3: LOADI R2, 150
    instruction = 16'b110_10_10010110_000;

    #1;

    if (opcode === 3'b110) begin
        $display("PASS: LOADI opcode");
    end
    else begin
        $display("FAIL: LOADI opcode");
    end

    if (destination === 2'b10) begin
        $display("PASS: Destination");
    end
    else begin
        $display("FAIL: Destination");
    end

    if (immediate === 8'd150) begin
        $display("PASS: immediate ");
    end
    else begin
        $display("FAIL: immediate");
    end

    //Test 4: JUMP 50
    instruction = 16'b111_00110010_00000;

    #1;

    if (opcode === 3'b111) begin
        $display("PASS: jump opcode");
    end
    else begin
        $display("FAIL: jump opcode");
    end

    if (jump_address === 8'd50) begin
        $display("PASS: jump address ");
    end
    else begin
        $display("FAIL: jumpa address");
    end

    //Test 5: AND R1, R2, R3
    instruction = 16'b010_01_10_11_0000000;

    #1;

    if (opcode === 3'b010) begin
        $display("PASS: AND opcode");
    end
    else begin
        $display("FAIL: AND opcode");
    end

if (destination === 2'b01) begin
        $display("PASS: Destination");
    end
    else begin
        $display("FAIL: Destination");
    end

    if (srca === 2'b10) begin
        $display("PASS: srca ");
    end
    else begin
        $display("FAIL: srca");
    end

    if (srcb === 2'b11) begin
        $display("PASS: srcb ");
    end
    else begin
        $display("FAIL: srcb");
    end

    $finish;
end

endmodule
