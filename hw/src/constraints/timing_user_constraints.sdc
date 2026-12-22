
set_false_path -to [ get_pins { PROC_SUBSYSTEM_0/VK_MSS_0/I_MSS/FIC3_PCLK } ]
set_clock_groups -name {clk_grp_cam1_clk} -asynchronous -group [ get_clocks { CAM1_RX_CLK_P } ]
set_clock_groups -name {hdmi_tx_clk_grp} -asynchronous -group [ get_clocks { Video_Processing_0/HDMI_TX_XCVR_DISPLAY_CONTROLLER_1/PF_XCVR_ERM_C2_0/I_XCVR/LANE0/TX_CLK_R } ]
##IMX
set_clock_groups -name {clk_grp_cam_ccc_o0} -asynchronous -group [ get_clocks { IMX334_IF_TOP_0/PF_CCC_C2_0/PF_CCC_C2_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ccc_ydiv0} -asynchronous -group [ get_clocks { IMX334_IF_TOP_0/CAM_IOD_TIP_TOP_CAM1/PF_IOD_0/PF_CLK_DIV_FIFO/I_CDD/Y_DIV } ]
##DDR
set_clock_groups -name {clk_grp_cam_ddr_o1} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT1 } ]
set_clock_groups -name {clk_grp_cam_ddr_o2} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT2 } ]
set_clock_groups -name {clk_grp_cam_ddr_o0} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ddr_o3} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT3 } ]
set_clock_groups -name {clk_grp_50mhz} -asynchronous -group [ get_clocks { CLOCKS_AND_RESETS_0/PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
