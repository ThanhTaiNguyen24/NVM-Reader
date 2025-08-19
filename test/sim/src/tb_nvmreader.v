`timescale 1ns/1ps

module tb_nvm_reader;

    reg clk, rst_n, sys_sig;
    reg [4:0] addr;
    wire nvm_sig;
    wire [4:0] nvm_addr;
    wire [7:0] data_out;
    wire data_in;
    wire data_ready;

    nvm_reader uut (
        .clk(clk),
        .rst_n(rst_n),
        .sys_sig(sys_sig),
        .addr(addr),
        .data_in(data_in),
	.data_ready(data_ready),
        .nvm_sig(nvm_sig),
        .nvm_addr(nvm_addr),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    reg [7:0] nvm_mem [0:31];
    reg [7:0] shift_reg;
    reg [3:0] bit_count;

    assign data_in = shift_reg[7];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift_reg <= 8'd0;
            bit_count   <= 3'd0;
        end else if (nvm_sig) begin
            if (bit_count == 0) begin
                shift_reg <= nvm_mem[nvm_addr];
                bit_count <= 4'd8;
            end else begin
                shift_reg <= {shift_reg[6:0], 1'b0};
                bit_count <= bit_count - 1;
            end
        end
    end
    integer pass_count = 0, fail_count = 0, count = 0;

    initial begin
	rst_n = 0;
	#20 rst_n = 1;
    end
    initial begin
	$readmemb("test/testcase/nvm_mem.bin", nvm_mem);
	clk = 0; sys_sig = 0; addr = 0;
        `include "test/testcase/tc2.vh"
        `include "test/testcase/tc3.vh"	
	`include "test/testcase/tc4.vh"
	`include "test/testcase/tc5.vh"
        #200 
	$display("\n==================== SUMMARY ====================");
	$display("Total PASS = %0d", pass_count);
    	$display("Total FAIL = %0d", fail_count);
    	$display("=================================================");
	$finish;
    end

    initial begin
        $monitor("Time=%0t | rst_n = %b | addr=%0d | sys_sig=%b | nvm_sig=%b | data_out=%b | nvm_mem=%b",
                  $time, rst_n, addr, sys_sig, nvm_sig, data_out, nvm_mem[nvm_addr]);
    end

    initial begin
	$recordfile ("waves");
	$recordvars ("depth = 0", tb_nvm_reader);
    end
endmodule