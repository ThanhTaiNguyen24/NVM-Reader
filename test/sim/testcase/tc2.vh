$display("\n--- TESTCASE 1: SINGLE READ ---");
#20
addr = 5'd0;
sys_sig = 1;
#30 sys_sig = 0;
repeat(10) @(posedge clk);

if (data_out !== nvm_mem[0]) begin
    $display("FAIL: data_out=%h, expected=%h", data_out, nvm_mem[0]);
    fail_count = fail_count + 1;
end
else begin
    $display("PASS: Single read OK");
    pass_count = pass_count + 1;
end