`timescale 1ns/1ps

module data_memory_tb;

    reg clk;
    reg reset;
    reg mem_write;   
    reg [7:0] write_data; 
    reg [3:0] address; 
    wire [7:0] read_data;  

data_memory uut (

    .clk(clk),
    .reset(reset),
    .mem_write(mem_write),
    .write_data(write_data),
    .address(address),
    .read_data(read_data)

);

initial clk = 0;

always #5 clk = ~clk;

initial begin

    reset = 1'b1;
    mem_write = 1'b0;
    address = 4'd0;
    write_data = 8'd0;

    #12;
    reset = 1'b0;

    if (read_data === 8'd0) begin
    $display("PASS: Memory reset successful");
    end

    else begin
    $display("FAIL: Memory reset unsuccessful");
    end

    address = 4'd5;
    write_data = 8'd42;
    mem_write = 1'b1;

    #5;
    mem_write = 1'b0;

    if (read_data === 8'd42) begin
    $display("PASS: Memory write successful");
    end
    
    else begin
    $display("FAIL: Expected 42, got %d", read_data);
    end

    write_data = 8'd99;
    mem_write = 1'b0;

    #10;

    if (read_data === 8'd42) begin
    $display("PASS: Memory retained its value");
    end

    else begin
    $display("FAIL: Memory retention test, expected 42, got %d", read_data);
    end

    address = 4'd7;
    write_data = 8'd100;
    mem_write = 1'b1;

    #10;
    mem_write = 1'b0;
    if (read_data === 8'd100) begin
    $display("PASS: Memory address 7 contains 100");
    end
    
    else begin
    $display("FAIL: Address 7 expected 100, got %d", read_data);
    end

    address = 4'd5;
    #1;

    if (read_data === 8'd42) begin
    $display("PASS: Address 5 still contains 42");
    end

    else begin
    $display("FAIL: Address 5 expected 42, got %d", read_data);
    end

    $finish;

end

endmodule
