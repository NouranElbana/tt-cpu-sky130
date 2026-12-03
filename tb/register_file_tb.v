`timescale 1ns/1ps

module register_file_tb;

    reg clk;
    reg reset;
    reg we;
    reg [1:0] write_addr;     //Selects which register address to write
    reg [7:0] write_data;     //Value to store
    reg [1:0] read_addr_a;    //Selects first register to read
    reg [1:0] read_addr_b;    //Selects second register to read
    wire [7:0] read_data_a;   //First register value
    wire [7:0] read_data_b;    //Second register value
    integer j;

register_file uut (
    .clk(clk),
    .reset(reset),
    .we(we),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_addr_a(read_addr_a),
    .read_addr_b(read_addr_b),
    .read_data_a(read_data_a),
    .read_data_b(read_data_b)
);

initial clk = 0;
always #5 clk = ~clk;


initial begin
    $dumpfile("register_file.vcd");
    $dumpvars(0, register_file_tb);

// Test 1: Check Resets work
    reset = 1;
    we = 0;
    write_addr = 2'b00;
    write_data = 8'd20;
    read_addr_a = 2'b00;
    read_addr_b = 2'b01;
    
    @(posedge clk);
    #1;

    if ( (read_data_a === 8'd0) && (read_data_b === 8'd0 )) begin
        $display("PASS: Reset R0 and R1");
    end
    
    else begin
        $display("FAIL: Reset R0 and R1");
    end

    read_addr_a = 2'b10;
    read_addr_b = 2'b11;
    #1;

    if ((read_data_a === 8'd0) && (read_data_b === 8'd0)) begin
        $display("PASS: Reset R2 and R3");
    end
    
    else begin
        $display("FAIL: Reset R2 and R3");
    end

// Test 2: Writing to a register (eg.R2)
    reset = 0;             // Disable reset
    we = 1;                // Enable writing
    write_addr = 2'b10;    // Select R2 to write in
    write_data = 8'd50;    // Value to store
    read_addr_a = 2'b10;   //Select R2 to read through A
   
   @(posedge clk);
    #1;

    if (read_data_a === 8'd50) begin
        $display("PASS: R2 written successfully");
    end

    else begin
        $display("FAIL: R2 not written successfully");
    end

// Test 3: Writing is diabled to check if the register would update
    reset = 0;             // Disable reset
    we = 0;                // Disable writing
    write_addr = 2'b10;    // Select R2 to write in
    write_data = 8'd100;    // Value to store
    read_addr_a = 2'b10;   //Select R2 to read through A
   
   @(posedge clk);
    #1;

    if (read_data_a === 8'd50) begin
        $display("PASS: R2 retained its value when WE = 0");
    end

    else begin
        $display("FAIL: R2 changed despite WE = 0");
    end

// Test 4: Read the same register through both ports (R2)
    we = 0;
    read_addr_a = 2'b10;
    read_addr_b = 2'b10;

    #1;

    if ((read_data_a === 8'd50) && (read_data_b === 8'd50)) begin
        $display("PASS: Both ports read R2 correctly");
    end

    else begin
        $display("FAIL: Both ports did not read R2 correctly");
    end

// Test 5: Read two different registers simultaneously
    we = 0;
    read_addr_a = 2'b10;  // Read R2
    read_addr_b = 2'b01;  // Read R1

    #1;

    if ((read_data_a === 8'd50) && (read_data_b === 8'd0)) begin
        $display("PASS: Both ports read different registers correctly");
    end

    else begin
        $display("FAIL: Different register read test");
    end

// Test 6: Write and read all four registers
    reset = 0;
    we = 1;

    for (j = 0; j < 4; j = j + 1) begin
        write_addr = j;
        write_data = (j+1) * 10;
        read_addr_a = j;
         
         @(posedge clk);

        #1;

        if (read_data_a === write_data) begin
            $display("PASS: R%0d written and read correctly", j);
        end

        else begin
            $display("FAIL:R%0d written and read incorrectly", j);
        end

end
// Test 7: Checks if reset wins over Write
    reset = 1;
    we = 1;
    write_addr = 2'b10;     // Target R2
    write_data = 8'd200;    // Attempt to store 200
    read_addr_a = 2'b10;    // Read R2 at port A
    read_addr_b = 2'b11;    // Read R3 at port B
 
    @(posedge clk);
    #1;

    if ((read_data_a === 8'd0) && (read_data_b === 8'd0))  begin
        $display("PASS: Reset has priority over writing");
    end

    else begin
        $display("FAIL: Reset priority test");
    end

    $finish;


end

endmodule


