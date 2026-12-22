# Creating SmartDesign "ISP_BLOCK_CAM2"
set sd_name {ISP_BLOCK_CAM2}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {APB_IF_penable_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {APB_IF_psel_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {APB_IF_pwrite_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CURVE_WE_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {FRAME_START_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RESETN_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SYS_CLK_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {dpc_enable_sel_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {pclk_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {preset_i} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {APB_IF_pready_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {APB_IF_pslverr_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_O} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {HIST_RDY_O} -port_direction {OUT}


# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {APB_IF_paddr_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {APB_IF_pwdata_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {Alpha_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {BLUE_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {CURVE_WADDR_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {CURVE_WDATA_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {GREEN_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {HIST_ADDR_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {RED_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {b_gain_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {brightness_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {contrast_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_bayer_sel_i} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_thr1_data_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {dpc_thr2_data_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {g_gain_i} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {r_gain_i} -port_direction {IN} -port_range {[7:0]}

sd_create_bus_port -sd_name ${sd_name} -port_name {APB_IF_prdata_o} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {B_O} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {G_O} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {HIST_DATA_O} -port_direction {OUT} -port_range {[23:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {R_O} -port_direction {OUT} -port_range {[7:0]}


# Create top level Bus interface Ports
sd_create_bif_port -sd_name ${sd_name} -port_name {APB_IF} -port_bif_vlnv {AMBA:AMBA2:APB:r0p0} -port_bif_role {slave} -port_bif_mapping {\
"PADDR:APB_IF_paddr_i" \
"PSELx:APB_IF_psel_i" \
"PENABLE:APB_IF_penable_i" \
"PWRITE:APB_IF_pwrite_i" \
"PRDATA:APB_IF_prdata_o" \
"PWDATA:APB_IF_pwdata_i" \
"PREADY:APB_IF_pready_o" \
"PSLVERR:APB_IF_pslverr_o" } 

# Add apb3_if_0 instance
sd_instantiate_hdl_core -sd_name ${sd_name} -hdl_core_name {apb3_if} -instance_name {apb3_if_0}
# Exporting Parameters of instance apb3_if_0
sd_configure_core_instance -sd_name ${sd_name} -instance_name {apb3_if_0} -params {\
"g_APB3_IF_DATA_WIDTH:32" \
"g_CONST_WIDTH:12" }\
-validate_rules 0
sd_save_core_instance_config -sd_name ${sd_name} -instance_name {apb3_if_0}
sd_update_instance -sd_name ${sd_name} -instance_name {apb3_if_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:mode_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:SCALAR_RESET_O}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {apb3_if_0:RGB_SUM_B2} -value {GND}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:alpha_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:step_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:frame_tcount_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:HORZ_RES_IN_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:VERT_RES_IN_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:HORZ_RES_OUT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:VERT_RES_OUT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:SCALE_FACTOR_HORZ_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:SCALE_FACTOR_VERT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:RED_FRAME_DDR_ADDR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:GREEN_FRAME_DDR_ADDR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:BLUE_FRAME_DDR_ADDR_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:HORZ_RES_DDR_RD_OUT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {apb3_if_0:DDR_READ_FRAME_START_ADDR_O}



# Add Gamma_Correction_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Gamma_Correction_C0} -instance_name {Gamma_Correction_C0_0}



# Add hist_ip_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Histogram_C0} -instance_name {hist_ip_0}



# Add Image_Enhancement_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Image_Enhancement_C0} -instance_name {Image_Enhancement_C0_0}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {Image_Enhancement_C0_0:ENABLE_I} -value {VCC}



# Add RGB2YCbCr_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {RGBtoYCbCr_C0} -instance_name {RGB2YCbCr_C0_0}



# Add YCbCr2RGB_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {YCbCrtoRGB_C0} -instance_name {YCbCr2RGB_C0_0}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WE_I" "hist_ip_0:CURVE_WE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_I" "Gamma_Correction_C0_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_O" "Image_Enhancement_C0_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"FRAME_START_I" "Image_Enhancement_C0_0:FRAME_START_I" "apb3_if_0:frame_end_i" "hist_ip_0:EOF_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:DATA_VALID_O" "RGB2YCbCr_C0_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:RESETN_I" "Image_Enhancement_C0_0:RESETN_I" "RESETN_I" "RGB2YCbCr_C0_0:RESET_N_I" "YCbCr2RGB_C0_0:RESET_N_I" "hist_ip_0:RESET_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:SYS_CLK_I" "Image_Enhancement_C0_0:SYS_CLK_I" "RGB2YCbCr_C0_0:CLOCK_I" "SYS_CLK_I" "YCbCr2RGB_C0_0:CLOCK_I" "hist_ip_0:PIXEL_CLK_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_RDY_O" "hist_ip_0:HIST_RDY_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:DATA_VALID_I" "YCbCr2RGB_C0_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"RGB2YCbCr_C0_0:DATA_VALID_O" "hist_ip_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"YCbCr2RGB_C0_0:DATA_VALID_I" "hist_ip_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:dpc_enable_sel_i" "dpc_enable_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:pclk_i" "pclk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:preset_i" "preset_i" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"Alpha_i" "apb3_if_0:Alpha_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BLUE_I" "Gamma_Correction_C0_0:BLUE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"B_O" "Image_Enhancement_C0_0:B_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WADDR_I" "hist_ip_0:CURVE_WADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CURVE_WDATA_I" "hist_ip_0:CURVE_WDATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"GREEN_I" "Gamma_Correction_C0_0:GREEN_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"G_O" "Image_Enhancement_C0_0:G_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:BLUE_O" "RGB2YCbCr_C0_0:BLUE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:GREEN_O" "RGB2YCbCr_C0_0:GREEN_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:RED_I" "RED_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Gamma_Correction_C0_0:RED_O" "RGB2YCbCr_C0_0:RED_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_ADDR_I" "hist_ip_0:HIST_ADDR_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"HIST_DATA_O" "hist_ip_0:HIST_DATA_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:B_CONST_I" "apb3_if_0:bconst_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:B_I" "YCbCr2RGB_C0_0:BLUE_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:COMMON_CONST_I" "apb3_if_0:second_const_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:G_CONST_I" "apb3_if_0:gconst_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:G_I" "YCbCr2RGB_C0_0:GREEN_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:R_CONST_I" "apb3_if_0:rconst_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:R_I" "YCbCr2RGB_C0_0:RED_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:R_O" "R_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Image_Enhancement_C0_0:Y_AVG_O" "apb3_if_0:RGB_SUM_B1" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"RGB2YCbCr_C0_0:Cb_OUT_O" "hist_ip_0:Cb_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"RGB2YCbCr_C0_0:Cr_OUT_O" "hist_ip_0:Cr_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"RGB2YCbCr_C0_0:Y_OUT_O" "hist_ip_0:DATA_Y_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"YCbCr2RGB_C0_0:Cb_IN" "hist_ip_0:Cb_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"YCbCr2RGB_C0_0:Cr_IN" "hist_ip_0:Cr_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"YCbCr2RGB_C0_0:Y_IN" "hist_ip_0:Y_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:b_gain_i" "b_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:brightness_i" "brightness_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:contrast_i" "contrast_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:dpc_bayer_sel_i" "dpc_bayer_sel_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:dpc_thr1_data_i" "dpc_thr1_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:dpc_thr2_data_i" "dpc_thr2_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:g_gain_i" "g_gain_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"apb3_if_0:r_gain_i" "r_gain_i" }

# Add bus interface net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"APB_IF" "apb3_if_0:APB_IF" }

# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "ISP_BLOCK_CAM2"
generate_component -component_name ${sd_name}
