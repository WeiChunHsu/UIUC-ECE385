//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Oct 17 00:36:27 2024
//Host        : abaolaptop4 running 64-bit major release  (build 9200)
//Command     : generate_target mb_block_wrapper.bd
//Design      : mb_block_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module mb_block_wrapper
   (ac_in,
    clk_100MHz,
    led_out,
    reset_rtl_0,
    switch_in,
    uart_rtl_0_rxd,
    uart_rtl_0_txd);
  input ac_in;
  input clk_100MHz;
  output [15:0]led_out;
  input reset_rtl_0;
  input [15:0]switch_in;
  input uart_rtl_0_rxd;
  output uart_rtl_0_txd;

  wire ac_in;
  wire clk_100MHz;
  wire [15:0]led_out;
  wire reset_rtl_0;
  wire [15:0]switch_in;
  wire uart_rtl_0_rxd;
  wire uart_rtl_0_txd;

  mb_block mb_block_i
       (.ac_in(ac_in),
        .clk_100MHz(clk_100MHz),
        .led_out(led_out),
        .reset_rtl_0(reset_rtl_0),
        .switch_in(switch_in),
        .uart_rtl_0_rxd(uart_rtl_0_rxd),
        .uart_rtl_0_txd(uart_rtl_0_txd));
endmodule
