`timescale 1ns/1ps

module tb_synchronous_ram;
    reg clk;
    reg we;
    reg [3:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    synchronous_ram uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("ram.vcd");
        $dumpvars(0, tb_synchronous_ram);

        we = 1; addr = 4; data_in = 8'hA5; #10;
        we = 1; addr = 2; data_in = 8'h3C; #10;

        we = 0; addr = 4; #10;
        we = 0; addr = 2; #10;
        we = 0; addr = 0; #10;

        $finish;
    end
endmodule
