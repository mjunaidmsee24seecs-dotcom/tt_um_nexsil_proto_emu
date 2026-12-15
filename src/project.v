/*
 * Copyright (c) 2026 NEXSIL Semiconductors
 * SPDX-License-Identifier: Apache-2.0
 *
 * Week 1 Sanity Design: Simple 8-bit Counter inside tt_um_nexsil_proto_emu
 * Purpose: Verify Tiny Tapeout automatic GDSII build and precheck flow.
 */

`default_nettype none

module tt_um_nexsil_proto_emu (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    reg [7:0] counter;

    always @(posedge clk) begin
        if (!rst_n) begin
            counter <= 8'd0;
        end else if (ena) begin
            if (ui_in[0]) begin
                // Hold/load-mode indicator during Week 1 sanity check
                counter <= counter;
            end else begin
                counter <= counter + 8'd1;
            end
        end
    end

    assign uo_out  = counter;
    assign uio_out = 8'd0;
    assign uio_oe  = 8'd0;

    // Prevent unused-input lint warnings
    wire _unused = &{ui_in[7:1], uio_in, 1'b0};

endmodule
