# Creating SmartDesign "PROC_SUBSYSTEM"
set sd_name {PROC_SUBSYSTEM}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {FIC_3_PCLK} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {I2C_0_BCLK_F2M} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MSS_RESET_N_F2M} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PREADYS0} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PSLVERRS0} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REFCLK_N} -port_direction {IN} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {REFCLK} -port_direction {IN} -port_is_pad {1}

sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_RST} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_RST} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM_CLK_EN} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LED3} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {LED4} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIPI_TRNG_RSTN} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PENABLES} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PSELS0} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {PWRITES} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam1inck} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam1xmaster} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {cam2xmaster} -port_direction {OUT}

sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_SCL} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM1_SDA} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_SCL} -port_direction {INOUT} -port_is_pad {1}
sd_create_scalar_port -sd_name ${sd_name} -port_name {CAM2_SDA} -port_direction {INOUT} -port_is_pad {1}

# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {PRDATAS0} -port_direction {IN} -port_range {[31:0]}

sd_create_bus_port -sd_name ${sd_name} -port_name {PADDRS} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {PWDATAS} -port_direction {OUT} -port_range {[31:0]}


# Create top level Bus interface Ports
sd_create_bif_port -sd_name ${sd_name} -port_name {APBmslave0} -port_bif_vlnv {AMBA:AMBA2:APB:r0p0} -port_bif_role {mirroredSlave} -port_bif_mapping {\
"PADDR:PADDRS" \
"PSELx:PSELS0" \
"PENABLE:PENABLES" \
"PWRITE:PWRITES" \
"PRDATA:PRDATAS0" \
"PWDATA:PWDATAS" \
"PREADY:PREADYS0" \
"PSLVERR:PSLVERRS0" } 

sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {cam1inck} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {cam1xmaster} -value {GND}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {cam2xmaster} -value {GND}
# Add BIBUF_0 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {BIBUF} -instance_name {BIBUF_0}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {BIBUF_0:D} -value {GND}



# Add BIBUF_1 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {BIBUF} -instance_name {BIBUF_1}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {BIBUF_1:D} -value {GND}



# Add BIBUF_4 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {BIBUF} -instance_name {BIBUF_4}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {BIBUF_4:D} -value {GND}



# Add BIBUF_5 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {BIBUF} -instance_name {BIBUF_5}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {BIBUF_5:D} -value {GND}



# Add CoreAPB3_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {CoreAPB3_C0} -instance_name {CoreAPB3_C0_0}



# Add VK_MSS_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {VK_MSS} -instance_name {VK_MSS_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {VK_MSS_0:FIC_3_DLL_LOCK_M2F}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {VK_MSS_0:PLL_CPU_LOCK_M2F}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {VK_MSS_0:MSS_RESET_N_M2F}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {VK_MSS_0:FIC_3_APB_M_PSTRB}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_0:E" "VK_MSS_0:I2C_1_SDA_OE_M2F" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_0:PAD" "CAM2_SDA" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_0:Y" "VK_MSS_0:I2C_1_SDA_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_1:E" "VK_MSS_0:I2C_1_SCL_OE_M2F" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_1:PAD" "CAM2_SCL" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_1:Y" "VK_MSS_0:I2C_1_SCL_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_4:E" "VK_MSS_0:I2C_0_SCL_OE_M2F" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_4:PAD" "CAM1_SCL" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_4:Y" "VK_MSS_0:I2C_0_SCL_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_5:E" "VK_MSS_0:I2C_0_SDA_OE_M2F" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_5:PAD" "CAM1_SDA" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"BIBUF_5:Y" "VK_MSS_0:I2C_0_SDA_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM1_RST" "VK_MSS_0:GPIO_2_M2F_8" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM2_RST" "VK_MSS_0:GPIO_2_M2F_7" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CAM_CLK_EN" "VK_MSS_0:GPIO_2_M2F_9" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"FIC_3_PCLK" "VK_MSS_0:FIC_3_PCLK" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"I2C_0_BCLK_F2M" "VK_MSS_0:I2C_0_BCLK_F2M" "VK_MSS_0:I2C_1_BCLK_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LED3" "VK_MSS_0:GPIO_2_M2F_2" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"LED4" "VK_MSS_0:GPIO_2_M2F_3" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MIPI_TRNG_RSTN" "VK_MSS_0:GPIO_2_M2F_4" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MSS_RESET_N_F2M" "VK_MSS_0:MSS_RESET_N_F2M" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"REFCLK" "VK_MSS_0:REFCLK" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"REFCLK_N" "VK_MSS_0:REFCLK_N" }


# Add bus interface net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"APBmslave0" "CoreAPB3_C0_0:APBmslave0" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"CoreAPB3_C0_0:APB3mmaster" "VK_MSS_0:FIC_3_APB_INITIATOR" }

# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "PROC_SUBSYSTEM"
generate_component -component_name ${sd_name}
