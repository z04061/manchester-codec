// Manchester Encoder Module
// IEEE 802.3 compliant (10MHz)
// Input: 8-bit data
// Output: 16-bit Manchester encoded data

module manchester_encoder (
    input clk,
    input reset_n,
    input [7:0] data_in,
    input data_valid,
    output reg [15:0] data_out,
    output reg output_valid
);

    reg [7:0] input_buffer;
    reg [3:0] bit_count;
    reg [15:0] encoded_data;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            data_out <= 16'b0;
            output_valid <= 1'b0;
            input_buffer <= 8'b0;
            bit_count <= 4'b0;
            encoded_data <= 16'b0;
        end
        else begin
            if (data_valid) begin
                input_buffer <= data_in;
                bit_count <= 4'b0;
                encoded_data <= 16'b0;
            end
            else if (bit_count < 8) begin
                // Manchester encoding: 0 -> 10, 1 -> 01
                if (input_buffer[7 - bit_count]) begin
                    encoded_data[15 - (bit_count * 2) -: 2] <= 2'b01;
                end
                else begin
                    encoded_data[15 - (bit_count * 2) -: 2] <= 2'b10;
                end
                bit_count <= bit_count + 1;
            end
            else if (bit_count == 8) begin
                data_out <= encoded_data;
                output_valid <= 1'b1;
                bit_count <= 4'b0;
            end
            else begin
                output_valid <= 1'b0;
            end
        end
    end

endmodule