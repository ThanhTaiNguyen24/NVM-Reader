module nvm_reader(
    input  wire clk,
    input  wire rst_n,
    input  wire data_in,   
    input  wire sys_sig,  
    input  wire [4:0] addr,      
    output reg data_ready,
    output reg [7:0] data_out, 
    output reg nvm_sig,
    output reg [4:0] nvm_addr
);

    reg [7:0] shift_reg;
    reg [3:0] bit_count;
    reg processing;
    wire [3:0] next_bit_count = (bit_count == 4'd8) ? 4'd0 : bit_count + 1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out   <= 8'd0;
            shift_reg  <= 8'd0;
            bit_count  <= 3'd0;
            nvm_addr   <= 5'd0;
            processing <= 0;
            data_ready <= 0;
        end else begin
	    data_ready <= 0;
            if (sys_sig & !processing) begin
                processing <= 1;
		nvm_sig <= 1;
                nvm_addr <= addr;
                bit_count <= 3'd0;

            end else if (processing) begin
                shift_reg <= {shift_reg[6:0], data_in};
                bit_count <= next_bit_count;
                if (bit_count == 4'd8) begin
                    data_out   <= {shift_reg[6:0], data_in}; 
                    data_ready <= 1;
                    processing <= 0;
		    nvm_sig <= 0;
                end
            end
        end
    end

endmodule