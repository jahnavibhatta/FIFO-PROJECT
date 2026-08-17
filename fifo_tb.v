module fifo_tb;

reg clk;
reg rst;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

// DUT
fifo dut(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Clock generation: 10 ns period
always #5 clk = ~clk;

initial begin

    // Initial values
    clk     = 0;
    rst     = 1;
    wr_en   = 0;
    rd_en   = 0;
    data_in = 0;

    // -------------------------
    // RESET
    // -------------------------
    #10;
    rst = 0;

    // -------------------------
    // WRITE 10
    // -------------------------
    #5;
    wr_en = 1;
    data_in = 8'd10;

    // -------------------------
    // WRITE 20
    // -------------------------
    #10;
    data_in = 8'd20;

    // -------------------------
    // WRITE 30
    // -------------------------
    #10;
    data_in = 8'd30;

    // Stop writing
    #10;
    wr_en = 0;
    data_in = 0;

    // -------------------------
    // START READING
    // -------------------------
    #5;
    rd_en = 1;

    // READ 10
    #10;
    if (data_out == 8'd10)
        $display("READ 1 PASS");
    else
        $display("READ 1 FAIL: data_out = %d", data_out);

    // READ 20
    #10;
    if (data_out == 8'd20)
        $display("READ 2 PASS");
    else
        $display("READ 2 FAIL: data_out = %d", data_out);

    // READ 30
    #10;
    if (data_out == 8'd30)
        $display("READ 3 PASS");
    else
        $display("READ 3 FAIL: data_out = %d", data_out);

    // Stop reading
    #5;
    rd_en = 0;

    // -------------------------
    // CHECK EMPTY
    // -------------------------
    #5;
    if (empty)
        $display("FIFO EMPTY PASS");
    else
        $display("FIFO EMPTY FAIL");

    // Keep simulation running
    #100;

    $finish;

end

endmodule