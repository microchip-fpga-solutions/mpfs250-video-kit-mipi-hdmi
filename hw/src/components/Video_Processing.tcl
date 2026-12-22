# Creating SmartDesign "Video_Processing"
set sd_name {Video_Processing}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {CLK_50MHz} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CLK_XCVR} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CURVE_WE_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_Bayer0} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_Bayer1} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RESETN_50MHz} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {VP_RESETN_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {dpc_enable_sel_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {edge_detection_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {mode_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {penable_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {psel_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {pwrite_i} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_TRIGGER_O} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {FRAME_END_O} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {HIST_RDY_O} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TX_CLK_R} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE0_TX_CLK_STABLE} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE1_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE1_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE2_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE2_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE3_TXD_N} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LANE3_TXD_P} -port_direction {OUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {pready_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {pslverr_o} -port_direction {OUT}


# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {ALPHA_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {BAYER_FORMAT0} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {BAYER_FORMAT1} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {CURVE_WADDR_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {CURVE_WDATA_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DATA_Bayer0} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DATA_Bayer1} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {HIST_ADDR_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {b_gain_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {brightness_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {contrast_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_bayer_sel_i} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_thr1_data_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_thr2_data_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {g_gain_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {h_shift_i} -port_direction {IN} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {paddr_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {pwdata_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {r_gain_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {step_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {v_shift_i} -port_direction {IN} -port_range {[15:0]}

sd_create_bus_port -sd_name ${sd_name} -port_name {HIST_DATA_O} -port_direction {OUT} -port_range {[23:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {H_RES_O} -port_direction {OUT} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {h_shift_o} -port_direction {OUT} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {prdata_o} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {v_shift_o} -port_direction {OUT} -port_range {[15:0]}


# Create top level Bus interface Ports
sd_create_bif_port -sd_name ${sd_name} -port_name {APB_IF} -port_bif_vlnv {AMBA:AMBA2:APB:r0p0} -port_bif_role {slave} -port_bif_mapping {\
"PADDR:paddr_i" \
"PSELx:psel_i" \
"PENABLE:penable_i" \
"PWRITE:pwrite_i" \
"PRDATA:prdata_o" \
"PWDATA:pwdata_i" \
"PREADY:pready_o" \
"PSLVERR:pslverr_o" } 

# Add Alpha_Blending_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Alpha_Blending_C0} -instance_name {Alpha_Blending_C0_0}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:CH2_DATA_I} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:CH2_DATA_I} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:CH2_DATA_I} -pin_slices {[7:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:DATA_O} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:DATA_O} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {Alpha_Blending_C0_0:DATA_O} -pin_slices {[7:0]}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {Alpha_Blending_C0_0:EN_I} -value {VCC}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {Alpha_Blending_C0_0:ALPHA_I} -value {10000000}



# Add Bayer_Interpolation_C1_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Bayer_Interpolation_C1} -instance_name {Bayer_Interpolation_C1_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {Bayer_Interpolation_C1_0:FRAME_START_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {Bayer_Interpolation_C1_0:RGB_VALID_O}



# Add Defective_Pixel_C1_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Defective_Pixel_C1} -instance_name {Defective_Pixel_C1_0}



# Add delay_buffer_0 instance
sd_instantiate_hdl_module -sd_name ${sd_name} -hdl_module_name {delay_buffer} -hdl_file {hdl/delay_buffer.vhd} -instance_name {delay_buffer_0}



# Add HDMI_TX_XCVR_DISPLAY_CONTROLLER_1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {HDMI_TX_XCVR_DISPLAY_CONTROLLER} -instance_name {HDMI_TX_XCVR_DISPLAY_CONTROLLER_1}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I} -pin_slices {[7:0]}



# Add ISP_BLOCK_CAM1_1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {ISP_BLOCK_CAM1} -instance_name {ISP_BLOCK_CAM1_1}



# Add ISP_BLOCK_CAM2_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {ISP_BLOCK_CAM2} -instance_name {ISP_BLOCK_CAM2_0}



# Add pip_mode_0 instance
sd_instantiate_hdl_module -sd_name ${sd_name} -hdl_module_name {pip_mode} -hdl_file {hdl/PIP_mode.vhd} -instance_name {pip_mode_0}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:DATA_VALID_I" "ISP_BLOCK_CAM1_1:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:DATA_VALID_O" "ISP_BLOCK_CAM2_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:RESETN_I" "Bayer_Interpolation_C1_0:RESETN_I" "Defective_Pixel_C1_0:RESETN_I" "HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:RESETN_I" "ISP_BLOCK_CAM1_1:RESETN_I" "ISP_BLOCK_CAM2_0:RESETN_I" "VP_RESETN_I" "delay_buffer_0:reset_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:SYS_CLK_I" "Bayer_Interpolation_C1_0:SYS_CLK_I" "Defective_Pixel_C1_0:SYS_CLK_I" "HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE0_TX_CLK_R" "ISP_BLOCK_CAM1_1:SYS_CLK_I" "ISP_BLOCK_CAM2_0:SYS_CLK_I" "LANE0_TX_CLK_R" "delay_buffer_0:sys_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C1_0:DATA_VALID_I" "Defective_Pixel_C1_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C1_0:FRAME_START_I" "Defective_Pixel_C1_0:EOF_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLK_50MHz" "ISP_BLOCK_CAM2_0:pclk_i" "pip_mode_0:sys_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CLK_XCVR" "HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:REF_CLK" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WE_I" "ISP_BLOCK_CAM2_0:CURVE_WE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_TRIGGER_O" "HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_TRIGGER_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_Bayer0" "ISP_BLOCK_CAM1_1:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_Bayer1" "Defective_Pixel_C1_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C1_0:ENABLE_I" "ISP_BLOCK_CAM1_1:ENABLE_I" "ISP_BLOCK_CAM2_0:dpc_enable_sel_i" "dpc_enable_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C1_0:EOF_I" "FRAME_END_O" "HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:FRAME_END_O" "ISP_BLOCK_CAM1_1:EOF_I" "delay_buffer_0:eof_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:EXT_SYNC_SIGNAL_I" "ISP_BLOCK_CAM2_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE0_TXD_N" "LANE0_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE0_TXD_P" "LANE0_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE0_TX_CLK_STABLE" "LANE0_TX_CLK_STABLE" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE1_TXD_N" "LANE1_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE1_TXD_P" "LANE1_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE2_TXD_N" "LANE2_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE2_TXD_P" "LANE2_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE3_TXD_N" "LANE3_TXD_N" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:LANE3_TXD_P" "LANE3_TXD_P" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:V_SYNC_O" "ISP_BLOCK_CAM2_0:FRAME_START_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_RDY_O" "ISP_BLOCK_CAM2_0:HIST_RDY_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM1_1:selection_line_i" "edge_detection_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:preset_i" "RESETN_50MHz" "pip_mode_0:reset_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"mode_i" "pip_mode_0:mode_i" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"ALPHA_I" "ISP_BLOCK_CAM2_0:Alpha_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:CH1_DATA_I" "ISP_BLOCK_CAM1_1:output_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:CH2_DATA_I[15:8]" "Bayer_Interpolation_C1_0:G_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:CH2_DATA_I[23:16]" "Bayer_Interpolation_C1_0:R_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:CH2_DATA_I[7:0]" "Bayer_Interpolation_C1_0:B_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:DATA_O[15:8]" "ISP_BLOCK_CAM2_0:GREEN_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:DATA_O[23:16]" "ISP_BLOCK_CAM2_0:RED_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_Blending_C0_0:DATA_O[7:0]" "ISP_BLOCK_CAM2_0:BLUE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BAYER_FORMAT0" "ISP_BLOCK_CAM1_1:BAYER_FORMAT" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BAYER_FORMAT1" "Bayer_Interpolation_C1_0:BAYER_FORMAT_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C1_0:DATA_I" "Defective_Pixel_C1_0:DATA_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WADDR_I" "ISP_BLOCK_CAM2_0:CURVE_WADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WDATA_I" "ISP_BLOCK_CAM2_0:CURVE_WDATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_Bayer0" "ISP_BLOCK_CAM1_1:DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_Bayer1" "Defective_Pixel_C1_0:DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C1_0:BAYER_FORMAT_I" "ISP_BLOCK_CAM1_1:DPC_BAYER_FORMAT_I" "ISP_BLOCK_CAM2_0:dpc_bayer_sel_i" "dpc_bayer_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C1_0:DET_THR1_I" "ISP_BLOCK_CAM1_1:DET_THR1_I" "ISP_BLOCK_CAM2_0:dpc_thr1_data_i" "dpc_thr1_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C1_0:DET_THR2_I" "ISP_BLOCK_CAM1_1:DET_THR2_I" "ISP_BLOCK_CAM2_0:dpc_thr2_data_i" "dpc_thr2_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I[15:8]" "ISP_BLOCK_CAM2_0:G_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I[23:16]" "ISP_BLOCK_CAM2_0:R_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:DATA_I[7:0]" "ISP_BLOCK_CAM2_0:B_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HDMI_TX_XCVR_DISPLAY_CONTROLLER_1:H_RES_O" "H_RES_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_ADDR_I" "ISP_BLOCK_CAM2_0:HIST_ADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_DATA_O" "ISP_BLOCK_CAM2_0:HIST_DATA_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:b_gain_i" "b_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:brightness_i" "brightness_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:contrast_i" "contrast_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:g_gain_i" "g_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"ISP_BLOCK_CAM2_0:r_gain_i" "r_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"delay_buffer_0:h_shift_i" "pip_mode_0:h_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"delay_buffer_0:h_shift_o" "h_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"delay_buffer_0:v_shift_i" "pip_mode_0:v_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"delay_buffer_0:v_shift_o" "v_shift_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"h_shift_i" "pip_mode_0:h_shift_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"pip_mode_0:step_i" "step_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"pip_mode_0:v_shift_i" "v_shift_i" }

# Add bus interface net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"APB_IF" "ISP_BLOCK_CAM2_0:APB_IF" }

# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "Video_Processing"
generate_component -component_name ${sd_name}
