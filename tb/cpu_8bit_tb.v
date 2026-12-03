`timescale 1ns/1ps

module cpu_8bit_tb;
    reg clk;
    reg reset;
    
cpu_8bit uut (
    .clk(clk),
    .reset(reset)
);

initial begin
    $dumpfile("cpu_8bit.vcd");
    $dumpvars(0, cpu_8bit_tb);
    clk = 0;
end

always #5 clk = ~clk;

initial begin
    reset = 1;
    #12;
    reset = 0;

    #1;

    if (uut.pc_address === 8'd0) begin
        $display("PASS: PC starts at 0");
    end
    else begin
        $display("FAIL: PC did not start at 0");
end

    #3;

    if (uut.pc_address === 8'd1) begin
        $display("PASS: PC advanced to 1");
    end
    else begin
        $display("FAIL: PC did not advance");    
end

    if (uut.rf_inst.R[1] === 8'd10) begin
        $display("PASS: R1 = 10");
    end
    else begin
        $display("FAIL: R1 is not 10");    
end
    @(posedge clk);
    #1;

    if (uut.pc_address === 8'd2) begin
        $display("PASS: PC advanced to 2");
    end
    else begin
        $display("FAIL: PC did not advance");    
end

    if (uut.rf_inst.R[2] === 8'd20) begin
        $display("PASS: R2 = 20");
    end
    else begin
        $display("FAIL: R2 is not 20");    
end

    @(posedge clk);
    #1;

// ADD executes at address 4
    repeat (3) @(posedge clk);
    #1;

    if (uut.rf_inst.R[0] === 8'd30)
        $display("PASS: R0 = 30");
    else
        $display("FAIL: R0 is not 30");

    // JUMP executes at address 12
    repeat (7) @(posedge clk);
    #1;

    if (uut.pc_address === 8'd4)
        $display("PASS: JUMP to address 4");
    else
        $display("FAIL: JUMP to address 4");

    // CPU executes address 4 again
    @(posedge clk);
    #1;

    if (uut.pc_address === 8'd5)
        $display("PASS: CPU continued after JUMP");
    else
        $display("FAIL: CPU did not continue after JUMP");

    $finish;
end

endmodule
