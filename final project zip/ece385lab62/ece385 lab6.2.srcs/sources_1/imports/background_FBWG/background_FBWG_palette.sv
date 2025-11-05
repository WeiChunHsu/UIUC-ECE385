module background_FBWG_palette (
	input logic [3:0] index, //index_next,
	output logic [3:0] red, green, blue
);

localparam [0:15][11:0] palette = {
	{4'h2, 4'h2, 4'h1}, //black
	{4'h7, 4'h6, 4'h3}, //brick1
	{4'hF, 4'hF, 4'hF}, //white
	{4'h2, 4'h2, 4'h0}, //dark green
	{4'h0, 4'h0, 4'h0}, //black
	{4'h5, 4'h5, 4'h2}, 
	{4'h2, 4'h5, 4'h1},
	{4'hD, 4'hD, 4'hC},
	{4'h6, 4'hC, 4'h4},
	{4'hD, 4'h4, 4'h2},
	{4'h3, 4'h3, 4'h2},
	{4'h1, 4'h1, 4'h0},
	{4'h5, 4'h8, 4'h8},
	{4'h6, 4'h5, 4'h3}, //brick2
	{4'h2, 4'h2, 4'h0},
	{4'h3, 4'h8, 4'h2}
};

assign {red, green, blue} = palette[index];

endmodule
