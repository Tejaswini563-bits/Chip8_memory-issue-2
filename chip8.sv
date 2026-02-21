`timescale 1ns / 1ps

module chip8_memory_protected(

    input clk,
    input we,
    input load_sprites,

    input [11:0] addr,
    input [7:0] data_in,

    input [11:0] sprite_base0,
    input [11:0] sprite_base1,
    input [11:0] sprite_base2,
    input [11:0] sprite_base3,
    input [11:0] sprite_base4,
    input [11:0] sprite_base5,
    input [11:0] sprite_base6,
    input [11:0] sprite_base7,

    output reg [7:0] data_out,
    output reg error
);

reg [7:0] mem [0:4095];
reg lut [0:4095];

integer i,j;
reg [11:0] base [0:7];


// -----------------------------
// MEMORY INITIALIZATION
// -----------------------------
initial begin
    for(i=0;i<4096;i=i+1) begin
        mem[i] = 8'h00;
        lut[i] = 0;
    end
end


// -----------------------------
// STORE BASE ADDRESSES
// -----------------------------
always @(*) begin
    base[0]=sprite_base0;
    base[1]=sprite_base1;
    base[2]=sprite_base2;
    base[3]=sprite_base3;
    base[4]=sprite_base4;
    base[5]=sprite_base5;
    base[6]=sprite_base6;
    base[7]=sprite_base7;
end


// -----------------------------
// PROTECT SPRITE MEMORY
// -----------------------------
always @(posedge clk) begin
    if(load_sprites) begin
        for(i=0;i<8;i=i+1)
            for(j=0;j<10;j=j+1)
                lut[ base[i] + j ] <= 1;
    end
end


// -----------------------------
// MEMORY ACCESS
// -----------------------------
always @(posedge clk) begin

    error <= 0;

    if(we && !lut[addr]) begin
        mem[addr] <= data_in;      // normal write
    end

    else if(we && lut[addr]) begin
        error <= 1;                // blocked write
    end

    data_out <= mem[addr];         // synchronous read

end

endmodule