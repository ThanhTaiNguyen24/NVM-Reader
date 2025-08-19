$display("\n--- TESTCASE 3: OVERLAP ---");
addr = 5'd5;
sys_sig = 1; 
#10 sys_sig = 0;

#10 sys_sig = 1;
addr = 5'd3; 
#10 sys_sig = 0;
repeat(15) @(posedge clk);

if (data_out !== nvm_mem[5]) begin
    $display("FAIL: Wrong overlap control, data_out=%h", data_out);
    fail_count = fail_count + 1;
end else begin
    $display("PASS: Correct overlap control");
    pass_count = pass_count + 1;
end