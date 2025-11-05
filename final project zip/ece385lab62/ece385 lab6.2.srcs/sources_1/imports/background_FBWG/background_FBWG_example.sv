module background_FBWG_example (
	input logic vga_clk,
	input logic [9:0] DrawX, DrawY,
	input logic blank,
	input logic [31:0] keycode0, keycode1,
	output logic [3:0] red, green, blue
);

logic [18:0] rom_address;
logic [18:0] rom_address_next; //  rom address of next pixel after keystroke
logic [3:0] rom_q;
//logic [3:0] rom_q_next;

logic [7:0] k0;
logic [7:0] k1;

assign k0 = keycode0[7:0];
assign k1 = keycode1[7:0];


logic [3:0] palette_red, palette_green, palette_blue, pred_next, pblue_next, pgreen_next;

logic negedge_vga_clk;

// read from ROM on negedge, set pixel on posedge
assign negedge_vga_clk = ~vga_clk;

// address into the rom = (x*xDim)/640 + ((y*yDim)/480) * xDim
// this will stretch out the sprite across the entire screen
assign rom_address = ((DrawX * 640) / 640) + (((DrawY * 480) / 480) * 640);

//always_comb begin
//    if (k0 == 8'h1A) begin // next rom_address for next next pixel when keycode == w
//        rom_address_next = ((DrawX * 640) / 640) + ((((DrawY - 1) * 480) / 480) * 640);
//    end else if (k0 == 8'h04) begin
//        rom_address_next = (((DrawX-1) * 640) / 640) + (((DrawY * 480) / 480) * 640);
//    end else if (k0 == 8'h07) begin
//        rom_address_next = (((DrawX+1) * 640) / 640) + (((DrawY * 480) / 480) * 640);
//    end else begin
//        rom_address_next = rom_address;
//     end
//end

always_ff @ (posedge vga_clk) begin
	red <= 4'h0;
	green <= 4'h0;
	blue <= 4'h0;

	if (blank) begin
		red <= palette_red;
		green <= palette_green;
		blue <= palette_blue;
		
		
	end
end

background_FBWG_rom background_FBWG_rom (
	.clka   (negedge_vga_clk),
	.addra (rom_address),
	.douta       (rom_q),
	.wea(0)
);

background_FBWG_palette background_FBWG_palette (
	.index (rom_q),
//	.index_next (rom_q_next),
	.red   (palette_red),
	.green (palette_green),
	.blue  (palette_blue)
);

endmodule
