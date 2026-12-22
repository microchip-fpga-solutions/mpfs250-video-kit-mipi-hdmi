# Creating SmartDesign "top"
set sd_name {top}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RX_CLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RX_CLK_P} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RX_CLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RX_CLK_P} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REFCLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REFCLK} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REF_CLK_PAD_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REF_CLK_PAD_P} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RX} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {ACT_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {BG} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RST} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RST} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM_CLK_EN} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAS_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CK0_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CK0} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CKE} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CS_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE1_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE1_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE2_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE2_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE3_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE3_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LED3} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LED4} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ODT} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RAS_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RESET_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD0} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD1} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD2} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD3} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD4} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD5} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD6} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SHIELD7} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {TX} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {WE_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam1inck} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam1xmaster} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam2xmaster} -port_direction {OUT}

sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_SCL} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_SDA} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_SCL} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_SDA} -port_direction {INOUT} -port_is_pad {1}

# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM1_RXD_N} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM1_RXD} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM2_RXD_N} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM2_RXD} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}

sd_create_bus_port -sd_name ${sd_name} -port_name {A} -port_direction {OUT} -port_range {[13:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {BA} -port_direction {OUT} -port_range {[1:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {DM_N} -port_direction {OUT} -port_range {[7:0]} -port_is_pad {1}

sd_create_bus_port -sd_name ${sd_name} -port_name {DQS_N} -port_direction {INOUT} -port_range {[7:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {DQS} -port_direction {INOUT} -port_range {[7:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {DQ} -port_direction {INOUT} -port_range {[63:0]} -port_is_pad {1}

# Add CLOCKS_AND_RESETS_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CLOCKS_AND_RESETS} -instance_name {CLOCKS_AND_RESETS_0}



# Add IMX334_IF_TOP_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {IMX334_IF_TOP} -instance_name {IMX334_IF_TOP_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {IMX334_IF_TOP_0:CAMERA_CLK}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {IMX334_IF_TOP_0:c1_frame_start_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {IMX334_IF_TOP_0:c2_frame_start_o}



# Add PF_DDR4_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {PF_DDR4_C0} -instance_name {PF_DDR4_C0_0}



# Add PROC_SUBSYSTEM_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {PROC_SUBSYSTEM} -instance_name {PROC_SUBSYSTEM_0}



# Add UART_interface_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {UART_interface} -instance_name {UART_interface_0}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {UART_interface_0:ram_data_i} -pin_slices {[23:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {UART_interface_0:ram_data_i} -pin_slices {[31:24]}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {UART_interface_0:ram_data_i[31:24]} -value {GND}
sd_create_pin_group -sd_name ${sd_name} -group_name {Group} -instance_name {UART_interface_0} -pin_names {"bayer_format2_o" }
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {UART_interface_0:bayer_format2_o}



# Add Video_Pipeline_Block_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Video_Pipeline_Block} -instance_name {Video_Pipeline_Block_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {Video_Pipeline_Block_0:DDR_Read_Scale_frame_active_d_o}



# Add Video_Processing_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Video_Processing} -instance_name {Video_Processing_0}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"ACT_N" "PF_DDR4_C0_0:ACT_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BG" "PF_DDR4_C0_0:BG" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RST" "PROC_SUBSYSTEM_0:CAM1_RST" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RX_CLK_N" "IMX334_IF_TOP_0:CAM1_RX_CLK_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RX_CLK_P" "IMX334_IF_TOP_0:CAM1_RX_CLK_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_SCL" "PROC_SUBSYSTEM_0:CAM1_SCL" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_SDA" "PROC_SUBSYSTEM_0:CAM1_SDA" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RST" "PROC_SUBSYSTEM_0:CAM2_RST" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RX_CLK_N" "IMX334_IF_TOP_0:CAM2_RX_CLK_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RX_CLK_P" "IMX334_IF_TOP_0:CAM2_RX_CLK_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_SCL" "PROC_SUBSYSTEM_0:CAM2_SCL" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_SDA" "PROC_SUBSYSTEM_0:CAM2_SDA" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_CLK_EN" "PROC_SUBSYSTEM_0:CAM_CLK_EN" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAS_N" "PF_DDR4_C0_0:CAS_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CK0" "PF_DDR4_C0_0:CK0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CK0_N" "PF_DDR4_C0_0:CK0_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CKE" "PF_DDR4_C0_0:CKE" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:AUTOCALIB_DONE" "IMX334_IF_TOP_0:ARST_N" "IMX334_IF_TOP_0:INIT_DONE" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:CLK_1MHz" "PROC_SUBSYSTEM_0:I2C_0_BCLK_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:CLK_50MHz" "IMX334_IF_TOP_0:ACLK_I" "PF_DDR4_C0_0:PLL_REF_CLK" "PROC_SUBSYSTEM_0:FIC_3_PCLK" "UART_interface_0:sys_clk_i" "Video_Processing_0:CLK_50MHz" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:CLK_XCVR" "Video_Processing_0:CLK_XCVR" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:DDR_CLK_OUT_200MHz" "PF_DDR4_C0_0:SYS_CLK" "Video_Pipeline_Block_0:ddr_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:DDR_CLK_RESETN" "Video_Pipeline_Block_0:DDR_reset_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:DDR_PLL_LOCK" "PF_DDR4_C0_0:PLL_LOCK" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:FABRIC_POR_N" "IMX334_IF_TOP_0:FPGA_POR_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:REF_CLK_PAD_N" "REF_CLK_PAD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:REF_CLK_PAD_P" "REF_CLK_PAD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:RESETN_50MHz" "IMX334_IF_TOP_0:ARESETN_I" "PF_DDR4_C0_0:SYS_RESET_N" "PROC_SUBSYSTEM_0:MSS_RESET_N_F2M" "UART_interface_0:reset_i" "Video_Processing_0:RESETN_50MHz" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:TX_LANE0_CLK" "Video_Pipeline_Block_0:DDR_Read_disp_clk" "Video_Processing_0:LANE0_TX_CLK_R" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:TX_LANE0_STABLE" "Video_Processing_0:LANE0_TX_CLK_STABLE" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLOCKS_AND_RESETS_0:VP_RESETN_I" "Video_Processing_0:VP_RESETN_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CS_N" "PF_DDR4_C0_0:CS_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:CAM1_CLK_RESETN" "Video_Pipeline_Block_0:DDR_Write_CAM1_rstn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:CAM2_CLK_RESETN" "Video_Pipeline_Block_0:DDR_Write_CAM2_rstn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:PARALLEL_CLOCK" "Video_Pipeline_Block_0:pixel_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:TRNG_RST_N" "PROC_SUBSYSTEM_0:MIPI_TRNG_RSTN" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c1_frame_valid_o" "Video_Pipeline_Block_0:DDR_Write_CAM1_frame_start_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c1_line_valid_o" "Video_Pipeline_Block_0:DDR_Write_CAM1_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c2_frame_valid_o" "Video_Pipeline_Block_0:DDR_Write_CAM2_frame_start_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c2_line_valid_o" "Video_Pipeline_Block_0:DDR_Write_CAM2_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE0_TXD_N" "Video_Processing_0:LANE0_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE0_TXD_P" "Video_Processing_0:LANE0_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE1_TXD_N" "Video_Processing_0:LANE1_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE1_TXD_P" "Video_Processing_0:LANE1_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE2_TXD_N" "Video_Processing_0:LANE2_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE2_TXD_P" "Video_Processing_0:LANE2_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE3_TXD_N" "Video_Processing_0:LANE3_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LANE3_TXD_P" "Video_Processing_0:LANE3_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LED3" "PROC_SUBSYSTEM_0:LED3" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LED4" "PROC_SUBSYSTEM_0:LED4" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ODT" "PF_DDR4_C0_0:ODT" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:CTRLR_READY" "Video_Pipeline_Block_0:ddr_ctrl_ready_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:RAS_N" "RAS_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:RESET_N" "RESET_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD0" "SHIELD0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD1" "SHIELD1" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD2" "SHIELD2" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD3" "SHIELD3" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD4" "SHIELD4" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD5" "SHIELD5" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD6" "SHIELD6" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:SHIELD7" "SHIELD7" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:WE_N" "WE_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:REFCLK" "REFCLK" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:REFCLK_N" "REFCLK_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:cam1inck" "cam1inck" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:cam1xmaster" "cam1xmaster" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:cam2xmaster" "cam2xmaster" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"RX" "UART_interface_0:RX" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"TX" "UART_interface_0:TX" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:bayer_edge_sel_o" "Video_Processing_0:edge_detection_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:curve_valid_o" "Video_Processing_0:CURVE_WE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:dpc_enable_sel" "Video_Processing_0:dpc_enable_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:mem_rdy_i" "Video_Processing_0:HIST_RDY_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:pip_mode_sel_o" "Video_Processing_0:mode_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:pip_select_o" "Video_Pipeline_Block_0:selector_source_select_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_Scale_bayer_dvalid_o" "Video_Processing_0:DATA_VALID_Bayer1" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_data_valid_o" "Video_Processing_0:DATA_VALID_Bayer0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_frame_end_i" "Video_Processing_0:FRAME_END_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_read_en_i" "Video_Processing_0:DATA_TRIGGER_O" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"A" "PF_DDR4_C0_0:A" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BA" "PF_DDR4_C0_0:BA" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RXD" "IMX334_IF_TOP_0:CAM1_RXD" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RXD_N" "IMX334_IF_TOP_0:CAM1_RXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RXD" "IMX334_IF_TOP_0:CAM2_RXD" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RXD_N" "IMX334_IF_TOP_0:CAM2_RXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DM_N" "PF_DDR4_C0_0:DM_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DQ" "PF_DDR4_C0_0:DQ" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DQS" "PF_DDR4_C0_0:DQS" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DQS_N" "PF_DDR4_C0_0:DQS_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c1_data_out_o" "Video_Pipeline_Block_0:DDR_Write_CAM1_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"IMX334_IF_TOP_0:c2_data_out_o" "Video_Pipeline_Block_0:DDR_Write_CAM2_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:alpha_o" "Video_Processing_0:ALPHA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:bayer_format0_o" "Video_Processing_0:BAYER_FORMAT0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:bayer_format1_o" "Video_Processing_0:BAYER_FORMAT1" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:bgain_o" "Video_Processing_0:b_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:brightness_o" "Video_Processing_0:brightness_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:contrast_o" "Video_Processing_0:contrast_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:curve_addr_o" "Video_Processing_0:CURVE_WADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:curve_data_o" "Video_Processing_0:CURVE_WDATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:dpc_bayer_sel" "Video_Processing_0:dpc_bayer_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:dpc_thr1_data" "Video_Processing_0:dpc_thr1_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:dpc_thr2_data" "Video_Processing_0:dpc_thr2_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:ggain_o" "Video_Processing_0:g_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:h_pan_c1_o" "Video_Pipeline_Block_0:DDR_Read_h_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:h_pan_c2_o" "Video_Pipeline_Block_0:DDR_Read_Scale_h_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:h_shift_o" "Video_Processing_0:h_shift_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:ram_addr_o" "Video_Processing_0:HIST_ADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:ram_data_i[23:0]" "Video_Processing_0:HIST_DATA_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:rgain_o" "Video_Processing_0:r_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:step_o" "Video_Processing_0:step_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:v_pan_c1_o" "Video_Pipeline_Block_0:DDR_Read_v_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:v_pan_c2_o" "Video_Pipeline_Block_0:DDR_Read_Scale_v_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"UART_interface_0:v_shift_o" "Video_Processing_0:v_shift_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_Scale_bayer_data_o" "Video_Processing_0:DATA_Bayer1" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_Scale_h_shift_i" "Video_Processing_0:h_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_Scale_v_shift_i" "Video_Processing_0:v_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_data_o" "Video_Processing_0:DATA_Bayer0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Video_Pipeline_Block_0:DDR_Read_horz_resl_i" "Video_Processing_0:H_RES_O" }

# Add bus interface net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"PF_DDR4_C0_0:AXI4slave0" "Video_Pipeline_Block_0:ARBITER_MIRRORED_SLAVE_AXI4" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"PROC_SUBSYSTEM_0:APBmslave0" "Video_Processing_0:APB_IF" }

# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "top"
generate_component -component_name ${sd_name}
