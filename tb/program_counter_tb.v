//Time scale
`timescale 1ns/1ps

//Declare the module and the signals
module program_counter_tb;
    reg clk;
    reg reset;
    reg enable;
    reg jump;
    reg [7:0] jump_address;
    wire [7:0] pc_output;

// Instantiate the Program Counter
    program_counter uut(
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .jump(jump),
        .jump_address(jump_address),
        .pc_output(pc_output)
    );
    
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        // Generate waveforms
        $dumpfile("program_counter.vcd");
        $dumpvars(0, program_counter_tb);

        //Test 1: Verify that reset sets the PC to zero
        reset = 1;
        enable = 0;
        jump = 0;
        jump_address = 8'd25;

        @(posedge clk);
        #1;
        if (pc_output === 8'd0) begin
            $display("PASS: Reset");
        end

        else begin
            $display("FAIL: Reset");
        end
                
        //Test 2: Verify that jump sets the PC to jump address
        reset = 0;
        enable = 0;
        jump = 1;
        jump_address = 8'd25;

        @(posedge clk);
        #1;
        if (pc_output === 8'd25) begin
            $display("PASS: Jump");
        end

        else begin
            $display("FAIL: Jump");
        end

        //Test 3: Verify that increment sets the PC to next address
        reset = 0;
        enable = 1;
        jump = 0;
        jump_address = 8'd25;

        @(posedge clk);
        #1;
        if (pc_output === 8'd26) begin
            $display("PASS: Increment");
        end

        else begin
            $display("FAIL: Increment");
        end

        //Test 4: Hold the address in the PC
        reset = 0;
        enable = 0;
        jump = 0;

        @(posedge clk);
        #1;
        if (pc_output === 8'd26) begin
            $display("PASS: Hold");
        end

        else begin
            $display("FAIL: Hold");
        end

        //Test 5: Jump priority over enable
        reset = 0;
        enable = 1;
        jump = 1;
        jump_address = 8'd100;

        @(posedge clk);
        #1;
        if (pc_output === 8'd100) begin
            $display("PASS: Priority Over Enable");
        end

        else begin
            $display("FAIL: Priority Over Enable");
        end

        //Test 6: Reset priority over jump
        reset = 1;
        enable = 0;
        jump = 1;
        jump_address = 8'd100;

        @(posedge clk);
        #1;
        if (pc_output === 8'd0) begin
            $display("PASS: Reset Over Priority");
        end

        else begin
            $display("FAIL: Reset Over Priority");
        end

        //Test 7: Edge case when address=255
        reset = 0;
        enable = 0;
        jump = 1;
        jump_address = 8'd255;

        @(posedge clk);
        #1;
        if (pc_output === 8'd255) begin
            $display("PASS: Jump to 255");
        end

        else begin
            $display("FAIL: Jump to 255");
        end

        #1;
        reset = 0;
        enable = 1;
        jump = 0;

        @(posedge clk);
        #1;
        if (pc_output === 8'd0) begin
            $display("PASS: PC wraps from 255 to 0");
        end

        else begin
            $display("FAIL: PC did not wrap from 255 to 0");
        end

        $finish;

    end

endmodule
