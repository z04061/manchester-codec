// Manchester Encoder/Decoder Testbench
// IEEE 802.3 compliant (10MHz)

module manchester_tb;

    // Clock and Reset
    reg clk;
    reg reset_n;

    // Encoder Signals
    reg [7:0] encoder_data_in;
    reg encoder_data_valid;
    wire [15:0] encoder_data_out;
    wire encoder_output_valid;

    // Decoder Signals
    reg [15:0] decoder_data_in;
    reg decoder_data_valid;
    wire [7:0] decoder_data_out;
    wire decoder_output_valid;
    wire decoder_error;

    // Instantiate modules
    manchester_encoder encoder (
        .clk(clk),
        .reset_n(reset_n),
        .data_in(encoder_data_in),
        .data_valid(encoder_data_valid),
        .data_out(encoder_data_out),
        .output_valid(encoder_output_valid)
    );

    manchester_decoder decoder (
        .clk(clk),
        .reset_n(reset_n),
        .data_in(decoder_data_in),
        .data_valid(decoder_data_valid),
        .data_out(decoder_data_out),
        .output_valid(decoder_output_valid),
        .error(decoder_error)
    );

    // Clock generation (10MHz = 100ns period)
    always begin
        #50 clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Initialize
        clk = 1'b0;
        reset_n = 1'b0;
        encoder_data_in = 8'b0;
        encoder_data_valid = 1'b0;
        decoder_data_in = 16'b0;
        decoder_data_valid = 1'b0;

        #100 reset_n = 1'b1;

        // Test Case 1: All zeros (0x00)
        $display("Test Case 1: All zeros (0x00)");
        #100 encoder_data_in = 8'h00;
        encoder_data_valid = 1'b1;
        #100 encoder_data_valid = 1'b0;
        #1600 decoder_data_in = encoder_data_out;
        decoder_data_valid = 1'b1;
        #100 decoder_data_valid = 1'b0;
        #1600 $display("Input: 0x%02X, Encoded: 0x%04X, Decoded: 0x%02X, Error: %b", 
                       8'h00, encoder_data_out, decoder_data_out, decoder_error);

        // Test Case 2: All ones (0xFF)
        $display("Test Case 2: All ones (0xFF)");
        #100 encoder_data_in = 8'hFF;
        encoder_data_valid = 1'b1;
        #100 encoder_data_valid = 1'b0;
        #1600 decoder_data_in = encoder_data_out;
        decoder_data_valid = 1'b1;
        #100 decoder_data_valid = 1'b0;
        #1600 $display("Input: 0x%02X, Encoded: 0x%04X, Decoded: 0x%02X, Error: %b", 
                       8'hFF, encoder_data_out, decoder_data_out, decoder_error);

        // Test Case 3: Alternating pattern (0xAA = 10101010)
        $display("Test Case 3: Alternating pattern (0xAA)");
        #100 encoder_data_in = 8'hAA;
        encoder_data_valid = 1'b1;
        #100 encoder_data_valid = 1'b0;
        #1600 decoder_data_in = encoder_data_out;
        decoder_data_valid = 1'b1;
        #100 decoder_data_valid = 1'b0;
        #1600 $display("Input: 0x%02X, Encoded: 0x%04X, Decoded: 0x%02X, Error: %b", 
                       8'hAA, encoder_data_out, decoder_data_out, decoder_error);

        // Test Case 4: Alternating pattern (0x55 = 01010101)
        $display("Test Case 4: Alternating pattern (0x55)");
        #100 encoder_data_in = 8'h55;
        encoder_data_valid = 1'b1;
        #100 encoder_data_valid = 1'b0;
        #1600 decoder_data_in = encoder_data_out;
        decoder_data_valid = 1'b1;
        #100 decoder_data_valid = 1'b0;
        #1600 $display("Input: 0x%02X, Encoded: 0x%04X, Decoded: 0x%02X, Error: %b", 
                       8'h55, encoder_data_out, decoder_data_out, decoder_error);

        // Test Case 5: Random pattern (0xA5)
        $display("Test Case 5: Random pattern (0xA5)");
        #100 encoder_data_in = 8'hA5;
        encoder_data_valid = 1'b1;
        #100 encoder_data_valid = 1'b0;
        #1600 decoder_data_in = encoder_data_out;
        decoder_data_valid = 1'b1;
        #100 decoder_data_valid = 1'b0;
        #1600 $display("Input: 0x%02X, Encoded: 0x%04X, Decoded: 0x%02X, Error: %b", 
                       8'hA5, encoder_data_out, decoder_data_out, decoder_error);

        $finish;
    end

endmodule
