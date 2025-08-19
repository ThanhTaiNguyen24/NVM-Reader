$display("\n--- TESTCASE 2: MULTI READ ---");

#20 addr = 3; sys_sig = 1;
#10 sys_sig = 0;
#100;
    if (data_out !== nvm_mem[3]) begin
        $display("FAIL at addr=%0d: got=%h, expected=%h", 3, data_out, nvm_mem[3]);
	count = count + 1;
    end else
        $display("PASS addr=%0d", 3);

#20 addr = 7; sys_sig = 1;
#10 sys_sig = 0;
#100;
    if (data_out !== nvm_mem[7]) begin
        $display("FAIL at addr=%0d: got=%h, expected=%h", 7, data_out, nvm_mem[7]);
	count = count + 1;
    end else
        $display("PASS addr=%0d", 7);

#30 addr = 15; sys_sig = 1;
#10 sys_sig = 0;
#100;
    if (data_out !== nvm_mem[15]) begin
        $display("FAIL at addr=%0d: got=%h, expected=%h", 15, data_out, nvm_mem[15]);
	count = count + 1;
    end else
        $display("PASS addr=%0d", 15);

if (!count) pass_count = pass_count + 1;
else fail_count = fail_count + 1;

