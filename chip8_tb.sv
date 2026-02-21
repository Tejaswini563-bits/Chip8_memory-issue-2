`timescale 1ns / 1ps

module chip8_memory_tb;

reg clk;
reg we;
reg load_sprites;

reg [11:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;
wire error;


// DUT
chip8_memory_protected uut(

    .clk(clk),
    .we(we),
    .load_sprites(load_sprites),

    .addr(addr),
    .data_in(data_in),

    .sprite_base0(12'd100),
    .sprite_base1(12'd200),
    .sprite_base2(12'd300),
    .sprite_base3(12'd400),
    .sprite_base4(12'd500),
    .sprite_base5(12'd600),
    .sprite_base6(12'd700),
    .sprite_base7(12'd800),

    .data_out(data_out),
    .error(error)
);


// CLOCK
always #5 clk = ~clk;


// ERROR MESSAGE
always @(posedge clk)
if(error)
$display("? ERROR: Write attempt to protected memory at address %d time=%t",
          addr,$time);


// TEST SEQUENCE
initial begin

clk = 0;
we = 0;
load_sprites = 0;


// Load sprite protection
#10 load_sprites = 1;
#10 load_sprites = 0;


// ----------------------
// NORMAL WRITE TEST
// ----------------------
#10;
we = 1;
addr = 12'd50;
data_in = 8'hAA;

#10 we = 0;

#10;
if(data_out == 8'hAA)
$display("? PASS: Normal write successful");
else
$display("? FAIL: Normal write failed");


// ----------------------
// ILLEGAL WRITE TEST
// ----------------------
#10;
we = 1;
addr = 12'd100;   // protected region
data_in = 8'hFF;

#10 we = 0;

#10;
if(error == 1)
$display("? PASS: Protected memory write blocked");
else
$display("? FAIL: Protection not working");


#50 $finish;

end

endmodule