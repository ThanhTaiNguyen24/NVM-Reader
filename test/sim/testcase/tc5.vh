$display("\n--- TESTCASE 4: RESET MID ---");
addr = 5'd2;
sys_sig = 1; 
#10 sys_sig = 0;
repeat(10) @(posedge clk);
rst_n = 0; 
#10 rst_n = 1;
repeat(10) @(posedge clk);

if (data_ready !== 0 && data_out !== 0) begin
    $display("FAIL: Wrong mid reset");
    fail_count = fail_count + 1;
end else begin
    $display("PASS: Correct mid reset");
    pass_count = pass_count + 1;
end
