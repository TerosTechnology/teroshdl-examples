// Binary counter on the 6 LEDs of the Sipeed Tang Nano 9K.
//
// The LEDs are active low: they are on when the pin is 0.
module blinky (
    input  wire       clk,    // 27 MHz oscillator
    input  wire       rst_n,  // Button S1, 0 when it is pressed
    output wire [5:0] led
);

    // Clock cycles between two counts: 27 MHz / 4 = 0.25 s
    localparam integer TICK_CYCLES = 27_000_000 / 4;

    reg [22:0] tick_count = 0;
    reg [5:0]  value = 0;

    always @(posedge clk) begin
        if (!rst_n) begin
            tick_count <= 0;
            value      <= 0;
        end else if (tick_count == TICK_CYCLES - 1) begin
            tick_count <= 0;
            value      <= value + 1'b1;
        end else begin
            tick_count <= tick_count + 1'b1;
        end
    end

    assign led = ~value;

endmodule
