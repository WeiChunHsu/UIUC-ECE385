// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 20 02:55:17 2024
// Host        : abaolaptop4 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ FBWGL1_rom_sim_netlist.v
// Design      : FBWGL1_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "FBWGL1_rom,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [11:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [3:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [3:0]douta;

  wire [11:0]addra;
  wire clka;
  wire [3:0]dina;
  wire [3:0]douta;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [3:0]NLW_U0_doutb_UNCONNECTED;
  wire [11:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "12" *) 
  (* C_ADDRB_WIDTH = "12" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     1.287299 mW" *) 
  (* C_FAMILY = "spartan7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "FBWGL1_rom.mem" *) 
  (* C_INIT_FILE_NAME = "FBWGL1_rom.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "3072" *) 
  (* C_READ_DEPTH_B = "3072" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "4" *) 
  (* C_READ_WIDTH_B = "4" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "3072" *) 
  (* C_WRITE_DEPTH_B = "3072" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "4" *) 
  (* C_WRITE_WIDTH_B = "4" *) 
  (* C_XDEVICEFAMILY = "spartan7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_5 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[3:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[11:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[11:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[3:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18112)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
