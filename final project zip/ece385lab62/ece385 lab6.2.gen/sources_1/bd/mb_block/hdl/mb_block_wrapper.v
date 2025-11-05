//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Mon Oct 21 00:32:29 2024
//Host        : abaolaptop4 running 64-bit major release  (build 9200)
//Command     : generate_target mb_block_wrapper.bd
//Design      : mb_block_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module mb_block_wrapper
   (ac_in,
    clk_100MHz,
    gpio_usb_int_tri_i,
    gpio_usb_keycode_0_tri_o,
    gpio_usb_keycode_1_tri_o,
    gpio_usb_rst_tri_o,
    reset_rtl_0,
    spi_rtl_1_io0_i,
    spi_rtl_1_io0_t,
    spi_rtl_1_io1_o,
    spi_rtl_1_io1_t,
    spi_rtl_1_sck_i,
    spi_rtl_1_sck_t,
    spi_rtl_1_ss_i,
    spi_rtl_1_ss_t,
    switch_in,
    uart_rtl_0_rxd,
    uart_rtl_0_txd,
    usb_spi_miso,
    usb_spi_mosi,
    usb_spi_sclk,
    usb_spi_ss);
  input ac_in;
  input clk_100MHz;
  input [0:0]gpio_usb_int_tri_i;
  output [31:0]gpio_usb_keycode_0_tri_o;
  output [31:0]gpio_usb_keycode_1_tri_o;
  output [0:0]gpio_usb_rst_tri_o;
  input reset_rtl_0;
  input spi_rtl_1_io0_i;
  output spi_rtl_1_io0_t;
  output spi_rtl_1_io1_o;
  output spi_rtl_1_io1_t;
  input spi_rtl_1_sck_i;
  output spi_rtl_1_sck_t;
  input [0:0]spi_rtl_1_ss_i;
  output spi_rtl_1_ss_t;
  input [15:0]switch_in;
  input uart_rtl_0_rxd;
  output uart_rtl_0_txd;
  input usb_spi_miso;
  output usb_spi_mosi;
  output usb_spi_sclk;
  output [0:0]usb_spi_ss;

  wire ac_in;
  wire clk_100MHz;
  wire [0:0]gpio_usb_int_tri_i;
  wire [31:0]gpio_usb_keycode_0_tri_o;
  wire [31:0]gpio_usb_keycode_1_tri_o;
  wire [0:0]gpio_usb_rst_tri_o;
  wire reset_rtl_0;
  wire spi_rtl_1_io0_i;
  wire spi_rtl_1_io0_t;
  wire spi_rtl_1_io1_o;
  wire spi_rtl_1_io1_t;
  wire spi_rtl_1_sck_i;
  wire spi_rtl_1_sck_t;
  wire [0:0]spi_rtl_1_ss_i;
  wire spi_rtl_1_ss_t;
  wire [15:0]switch_in;
  wire uart_rtl_0_rxd;
  wire uart_rtl_0_txd;
  wire usb_spi_miso;
  wire usb_spi_mosi;
  wire usb_spi_sclk;
  wire [0:0]usb_spi_ss;

  mb_block mb_block_i
       (.ac_in(ac_in),
        .clk_100MHz(clk_100MHz),
        .gpio_usb_int_tri_i(gpio_usb_int_tri_i),
        .gpio_usb_keycode_0_tri_o(gpio_usb_keycode_0_tri_o),
        .gpio_usb_keycode_1_tri_o(gpio_usb_keycode_1_tri_o),
        .gpio_usb_rst_tri_o(gpio_usb_rst_tri_o),
        .reset_rtl_0(reset_rtl_0),
        .spi_rtl_1_io0_i(spi_rtl_1_io0_i),
        .spi_rtl_1_io0_t(spi_rtl_1_io0_t),
        .spi_rtl_1_io1_o(spi_rtl_1_io1_o),
        .spi_rtl_1_io1_t(spi_rtl_1_io1_t),
        .spi_rtl_1_sck_i(spi_rtl_1_sck_i),
        .spi_rtl_1_sck_t(spi_rtl_1_sck_t),
        .spi_rtl_1_ss_i(spi_rtl_1_ss_i),
        .spi_rtl_1_ss_t(spi_rtl_1_ss_t),
        .switch_in(switch_in),
        .uart_rtl_0_rxd(uart_rtl_0_rxd),
        .uart_rtl_0_txd(uart_rtl_0_txd),
        .usb_spi_miso(usb_spi_miso),
        .usb_spi_mosi(usb_spi_mosi),
        .usb_spi_sclk(usb_spi_sclk),
        .usb_spi_ss(usb_spi_ss));
endmodule
