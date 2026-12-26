`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 12:40:47 PM
// Design Name: 
// Module Name: tb_sync_fifo
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns/1ps

module tb_sync_fifo;

    reg clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full;
    wire empty;

    integer i;

    sync_fifo DUT (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        // Reset
        #12;
        rst_n = 1;

        // Write four values
        for (i = 1; i <= 4; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            din = i * 10;
        end

        @(negedge clk);
        wr_en = 0;

        // Read and check four values
        for (i = 1; i <= 4; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;

            @(posedge clk);
            #1;

            if (dout !== i * 10)
                $fatal(1, "FAIL: Data mismatch");
        end

        @(negedge clk);
        rd_en = 0;

        if (!empty)
            $fatal(1, "FAIL: FIFO not empty");

        // Fill FIFO
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            din = i;
        end

        @(negedge clk);
        wr_en = 0;

        if (!full)
            $fatal(1, "FAIL: FIFO not full");

        // Read all data
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;

            @(posedge clk);
            #1;

            if (dout !== i)
                $fatal(1, "FAIL: FIFO order error");
        end

        @(negedge clk);
        rd_en = 0;

        if (!empty)
            $fatal(1, "FAIL: FIFO not empty");

        $display("PASS: FIFO verification completed!");
        $finish;
    end

endmodule

