# Creating SmartDesign "IMX334_IF_TOP"
set sd_name {IMX334_IF_TOP}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {ACLK_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ARESETN_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ARST_N} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RX_CLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RX_CLK_P} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RX_CLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RX_CLK_P} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {FPGA_POR_N} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {INIT_DONE} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {TRNG_RST_N} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_CLK_RESETN} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_CLK_RESETN} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAMERA_CLK} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PARALLEL_CLOCK} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c1_frame_start_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c1_frame_valid_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c1_line_valid_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c2_frame_start_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c2_frame_valid_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {c2_line_valid_o} -port_direction {OUT}


# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM1_RXD_N} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM1_RXD} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM2_RXD_N} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}
sd_create_bus_port -sd_name ${sd_name} -port_name {CAM2_RXD} -port_direction {IN} -port_range {[3:0]} -port_is_pad {1}

sd_create_bus_port -sd_name ${sd_name} -port_name {c1_data_out_o} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {c2_data_out_o} -port_direction {OUT} -port_range {[31:0]}


sd_create_pin_slices -sd_name ${sd_name} -pin_name {c1_data_out_o} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c1_data_out_o} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c1_data_out_o} -pin_slices {[31:24]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c1_data_out_o} -pin_slices {[7:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c2_data_out_o} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c2_data_out_o} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c2_data_out_o} -pin_slices {[31:24]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {c2_data_out_o} -pin_slices {[7:0]}
# Add AND2_0 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {AND2} -instance_name {AND2_0}



# Add CAM_IOD_TIP_TOP_CAM1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CAM_IOD_TIP_TOP_MIPI_LITE} -instance_name {CAM_IOD_TIP_TOP_CAM1}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM1:HS_IO_CLK_PAUSE} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM1:HS_SEL} -value {VCC}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM1:CLK_TRAIN_DONE}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM1:CLK_TRAIN_ERROR}



# Add CAM_IOD_TIP_TOP_CAM2 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CAM_IOD_TIP_TOP_MIPI_LITE} -instance_name {CAM_IOD_TIP_TOP_CAM2}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM2:HS_IO_CLK_PAUSE} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM2:HS_SEL} -value {VCC}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM2:CLK_TRAIN_DONE}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CAM_IOD_TIP_TOP_CAM2:CLK_TRAIN_ERROR}



# Add CORERESET_PF_CAM1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CORERESET_PF_C3} -instance_name {CORERESET_PF_CAM1}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM1:BANK_x_VDDI_STATUS} -value {VCC}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM1:BANK_y_VDDI_STATUS} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM1:SS_BUSY} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM1:FF_US_RESTORE} -value {GND}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM1:PLL_POWERDOWN_B}



# Add CORERESET_PF_CAM2 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CORERESET_PF_C1} -instance_name {CORERESET_PF_CAM2}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM2:BANK_x_VDDI_STATUS} -value {VCC}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM2:BANK_y_VDDI_STATUS} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM2:SS_BUSY} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM2:FF_US_RESTORE} -value {GND}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {CORERESET_PF_CAM2:PLL_POWERDOWN_B}



# Add mipicsi2rxdecoderPF_CAM1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {mipicsi2rxdecoderPF_C1} -instance_name {mipicsi2rxdecoderPF_CAM1}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I} -pin_slices {[0:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I} -pin_slices {[1:1]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I} -pin_slices {[2:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I} -pin_slices {[3:3]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:DATA_PXL0_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:DATA_PXL1_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:DATA_PXL2_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM1:DATA_PXL3_O} -pin_slices {[9:2]}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:FRAME_VALID_VC1_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:FRAME_VALID_VC2_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:FRAME_VALID_VC3_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:FRAME_END_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:LINE_START_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:LINE_END_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:VIRTUAL_CHANNEL_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:DATA_TYPE_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:WORD_COUNT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:EBD_VALID_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:ECC_ERROR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:CRC_ERROR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:MIPI_INTERRUPT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM1:AXI4Lite_Target_IF}



# Add mipicsi2rxdecoderPF_CAM2 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {mipicsi2rxdecoderPF_C0} -instance_name {mipicsi2rxdecoderPF_CAM2}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I} -pin_slices {[0:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I} -pin_slices {[1:1]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I} -pin_slices {[2:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I} -pin_slices {[3:3]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:DATA_PXL0_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:DATA_PXL1_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:DATA_PXL2_O} -pin_slices {[9:2]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {mipicsi2rxdecoderPF_CAM2:DATA_PXL3_O} -pin_slices {[9:2]}
sd_create_pin_group -sd_name ${sd_name} -group_name {Group} -instance_name {mipicsi2rxdecoderPF_CAM2} -pin_names {"WORD_COUNT_O" "LINE_END_O" "EBD_VALID_O" "CRC_ERROR_O" "VIRTUAL_CHANNEL_O" "DATA_TYPE_O" "FRAME_END_O" "LINE_START_O" "ECC_ERROR_O" }
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:FRAME_END_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:LINE_START_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:LINE_END_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:VIRTUAL_CHANNEL_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:DATA_TYPE_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:WORD_COUNT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:EBD_VALID_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:ECC_ERROR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:CRC_ERROR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:MIPI_INTERRUPT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {mipicsi2rxdecoderPF_CAM2:AXI4Lite_Target_IF}



# Add PF_CCC_C2_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {PF_CCC_C2} -instance_name {PF_CCC_C2_0}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"ACLK_I" "mipicsi2rxdecoderPF_CAM1:ACLK_I" "mipicsi2rxdecoderPF_CAM2:ACLK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:A" "TRNG_RST_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:B" "CORERESET_PF_CAM1:PLL_LOCK" "CORERESET_PF_CAM2:PLL_LOCK" "PF_CCC_C2_0:PLL_LOCK_0" "mipicsi2rxdecoderPF_CAM1:CAM_PLL_LOCK_I" "mipicsi2rxdecoderPF_CAM2:CAM_PLL_LOCK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:Y" "CAM_IOD_TIP_TOP_CAM1:TRAINING_RESETN" "CAM_IOD_TIP_TOP_CAM2:TRAINING_RESETN" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ARESETN_I" "mipicsi2rxdecoderPF_CAM1:ARESETN_I" "mipicsi2rxdecoderPF_CAM2:ARESETN_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ARST_N" "CAM_IOD_TIP_TOP_CAM1:ARST_N" "CAM_IOD_TIP_TOP_CAM2:ARST_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_CLK_RESETN" "CORERESET_PF_CAM1:FABRIC_RESET_N" "mipicsi2rxdecoderPF_CAM1:RESET_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RX_CLK_N" "CAM_IOD_TIP_TOP_CAM2:RX_CLK_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RX_CLK_P" "CAM_IOD_TIP_TOP_CAM2:RX_CLK_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_CLK_RESETN" "CORERESET_PF_CAM2:FABRIC_RESET_N" "mipicsi2rxdecoderPF_CAM2:RESET_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RX_CLK_N" "CAM_IOD_TIP_TOP_CAM1:RX_CLK_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RX_CLK_P" "CAM_IOD_TIP_TOP_CAM1:RX_CLK_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAMERA_CLK" "CAM_IOD_TIP_TOP_CAM1:RX_CLK_G" "PF_CCC_C2_0:REF_CLK_0" "mipicsi2rxdecoderPF_CAM1:CAM_CLOCK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L0_LP_DATA_N" "mipicsi2rxdecoderPF_CAM1:L0_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L1_LP_DATA_N" "mipicsi2rxdecoderPF_CAM1:L1_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L2_LP_DATA_N" "mipicsi2rxdecoderPF_CAM1:L2_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L3_LP_DATA_N" "mipicsi2rxdecoderPF_CAM1:L3_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:TRAINING_DONE_O_0" "mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I[0:0]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:TRAINING_DONE_O_1" "mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I[1:1]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:TRAINING_DONE_O_2" "mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I[2:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:TRAINING_DONE_O_3" "mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_I[3:3]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L0_LP_DATA_N" "mipicsi2rxdecoderPF_CAM2:L0_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L1_LP_DATA_N" "mipicsi2rxdecoderPF_CAM2:L1_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L2_LP_DATA_N" "mipicsi2rxdecoderPF_CAM2:L2_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L3_LP_DATA_N" "mipicsi2rxdecoderPF_CAM2:L3_LP_DATA_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:RX_CLK_G" "mipicsi2rxdecoderPF_CAM2:CAM_CLOCK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:TRAINING_DONE_O_0" "mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I[0:0]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:TRAINING_DONE_O_1" "mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I[1:1]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:TRAINING_DONE_O_2" "mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I[2:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:TRAINING_DONE_O_3" "mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_I[3:3]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CORERESET_PF_CAM1:CLK" "CORERESET_PF_CAM2:CLK" "PARALLEL_CLOCK" "PF_CCC_C2_0:OUT0_FABCLK_0" "mipicsi2rxdecoderPF_CAM1:PIXEL_CLOCK_I" "mipicsi2rxdecoderPF_CAM2:PIXEL_CLOCK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CORERESET_PF_CAM1:EXT_RST_N" "mipicsi2rxdecoderPF_CAM1:TRAINING_DONE_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CORERESET_PF_CAM1:FPGA_POR_N" "CORERESET_PF_CAM2:FPGA_POR_N" "FPGA_POR_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CORERESET_PF_CAM1:INIT_DONE" "CORERESET_PF_CAM2:INIT_DONE" "INIT_DONE" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CORERESET_PF_CAM2:EXT_RST_N" "mipicsi2rxdecoderPF_CAM2:TRAINING_DONE_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_frame_start_o" "mipicsi2rxdecoderPF_CAM1:FRAME_START_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_frame_valid_o" "mipicsi2rxdecoderPF_CAM1:FRAME_VALID_VC0_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_line_valid_o" "mipicsi2rxdecoderPF_CAM1:LINE_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_frame_start_o" "mipicsi2rxdecoderPF_CAM2:FRAME_START_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_frame_valid_o" "mipicsi2rxdecoderPF_CAM2:FRAME_VALID_VC0_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_line_valid_o" "mipicsi2rxdecoderPF_CAM2:LINE_VALID_O" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RXD" "CAM_IOD_TIP_TOP_CAM2:RXD" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RXD_N" "CAM_IOD_TIP_TOP_CAM2:RXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RXD" "CAM_IOD_TIP_TOP_CAM1:RXD" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RXD_N" "CAM_IOD_TIP_TOP_CAM1:RXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L0_RXD_DATA" "mipicsi2rxdecoderPF_CAM1:L0_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L1_RXD_DATA" "mipicsi2rxdecoderPF_CAM1:L1_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L2_RXD_DATA" "mipicsi2rxdecoderPF_CAM1:L2_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM1:L3_RXD_DATA" "mipicsi2rxdecoderPF_CAM1:L3_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L0_RXD_DATA" "mipicsi2rxdecoderPF_CAM2:L0_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L1_RXD_DATA" "mipicsi2rxdecoderPF_CAM2:L1_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L2_RXD_DATA" "mipicsi2rxdecoderPF_CAM2:L2_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_IOD_TIP_TOP_CAM2:L3_RXD_DATA" "mipicsi2rxdecoderPF_CAM2:L3_HS_DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_data_out_o[15:8]" "mipicsi2rxdecoderPF_CAM1:DATA_PXL1_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_data_out_o[23:16]" "mipicsi2rxdecoderPF_CAM1:DATA_PXL2_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_data_out_o[31:24]" "mipicsi2rxdecoderPF_CAM1:DATA_PXL3_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c1_data_out_o[7:0]" "mipicsi2rxdecoderPF_CAM1:DATA_PXL0_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_data_out_o[15:8]" "mipicsi2rxdecoderPF_CAM2:DATA_PXL1_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_data_out_o[23:16]" "mipicsi2rxdecoderPF_CAM2:DATA_PXL2_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_data_out_o[31:24]" "mipicsi2rxdecoderPF_CAM2:DATA_PXL3_O[9:2]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"c2_data_out_o[7:0]" "mipicsi2rxdecoderPF_CAM2:DATA_PXL0_O[9:2]" }


# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "IMX334_IF_TOP"
generate_component -component_name ${sd_name}
