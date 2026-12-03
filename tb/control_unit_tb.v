`timescale 1ns/1ps

module control_unit_tb;

    reg [3:0] opcode;
    wire [2:0] alu_operation;
    wire reg_write;
    wire [1:0] writeback_sel; 
    wire pc_enable;
    wire pc_jump;
    wire mem_write;

control_unit uut(
    .opcode(opcode),
    .alu_operation(alu_operation),
    .reg_write(reg_write),
    .writeback_sel(writeback_sel),
    .pc_enable(pc_enable),
    .pc_jump(pc_jump),
    .mem_write(mem_write)
);

initial begin

    // Test 1: ADD
    opcode = 4'b0000;

    #1;

    if ((reg_write === 1'b1) && (pc_enable === 1'b1)) begin
        $display("PASS: ADD");
    end
    else begin
        $display("FAIL: ADD");
    end

    // Test 2: LOADI
    opcode = 4'b1000;
    #1;

    if ((reg_write === 1'b1) && (writeback_sel === 2'b01)) begin
        $display("PASS: LOADI");
    end
    else begin
        $display("FAIL: LOADI");
    end

    // Test 3: JUMP
    opcode = 4'b1001;
    #1;

    if ((reg_write === 1'b0) && (pc_enable === 1'b0) && (pc_jump === 1'b1)) begin
        $display("PASS: JUMP");
    end
    else begin
        $display("FAIL: JUMP");
    end

    // Test 4: LOAD
    opcode = 4'b1010;
    #1;

    if ((reg_write === 1'b1) && (writeback_sel === 2'b10)) begin
        $display("PASS: LOAD");
    end
    else begin
        $display("FAIL: LOAD");
    end

    // Test 5: Store
    opcode = 4'b1011;
    #1;

    if ((reg_write === 1'b0) && (writeback_sel === 2'b00) && (mem_write === 1'b1)) begin
        $display("PASS: STORE");
    end
    else begin
        $display("FAIL: STORE");
    end

    $finish;

end

endmodule
