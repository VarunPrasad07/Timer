`timescale 1ns/1ps

module timer_tb;

    parameter WIDTH = 32;

    logic              clk   = 0;
    logic              rst_n = 0;
    logic              enable;
    logic              load;
    logic [WIDTH-1:0]  load_value;
    logic              timeout;
    logic [WIDTH-1:0]  count;

    timer #(.WIDTH(WIDTH)) dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .enable     (enable),
        .load       (load),
        .load_value (load_value),
        .timeout    (timeout),
        .count      (count)
    );

    always #5 clk = ~clk;

    task wait_clk;
        @(posedge clk);
    endtask

    initial begin
        $dumpfile("timer_tb.vcd");
        $dumpvars(0, timer_tb);

        enable     = 0;
        load       = 0;
        load_value = 0;

        // Assert reset, then release
        rst_n = 0;
        repeat (2) wait_clk;
        rst_n = 1;
        wait_clk;
        assert (count == 0) else $error("count not 0 after reset");
        assert (timeout == 0) else $error("timeout not 0 after reset");

        // Load 10 and verify
        load       = 1;
        load_value = 10;
        wait_clk;
        load = 0;
        wait_clk;
        assert (count == 10) else $error("count not loaded to 10");
        assert (timeout == 0) else $error("timeout not cleared on load");

        // Count down 10 -> 1
        enable = 1;
        repeat (9) wait_clk;
        assert (count == 1) else $error("count should be 1");
        assert (timeout == 0) else $error("timeout asserted prematurely");

        // Count 1 -> 0, timeout asserted
        wait_clk;
        assert (count == 0) else $error("count should be 0");
        assert (timeout == 1) else $error("timeout should assert");

        // Timeout deasserts while count holds at 0
        wait_clk;
        assert (count == 0) else $error("count should hold at 0");
        assert (timeout == 0) else $error("timeout should deassert");

        // Reload 7 with enable low, count should freeze
        enable = 0;
        load       = 1;
        load_value = 7;
        wait_clk;
        load = 0;
        repeat (5) wait_clk;
        assert (count == 7) else $error("count should freeze when disabled");

        // Re-enable: 7 -> 1
        enable = 1;
        repeat (6) wait_clk;
        assert (count == 1) else $error("countdown from 7 failed");

        // 1 -> 0 timeout
        wait_clk;
        assert (count == 0) else $error("count should reach 0 after re-enable");
        assert (timeout == 1) else $error("timeout should assert after re-enable");

        // Reset clears count and timeout
        rst_n = 0;
        wait_clk;
        assert (count == 0) else $error("reset does not clear count");
        assert (timeout == 0) else $error("reset does not clear timeout");

        $display("PASSED all checks");
        $finish;
    end

endmodule
