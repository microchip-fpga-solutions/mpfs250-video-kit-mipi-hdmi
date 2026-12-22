# Creating SmartDesign "ISP_BLOCK_CAM1"
set sd_name {ISP_BLOCK_CAM1}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ENABLE_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {EOF_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {RESETN_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {SYS_CLK_I} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {selection_line_i} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {DATA_VALID_O} -port_direction {OUT}


# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {BAYER_FORMAT} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DATA_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DET_THR1_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DET_THR2_I} -port_direction {IN} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DPC_BAYER_FORMAT_I} -port_direction {IN} -port_range {[1:0]}

sd_create_bus_port -sd_name ${sd_name} -port_name {output_o} -port_direction {OUT} -port_range {[23:0]}


# Add AND2_0 instance
sd_instantiate_macro -sd_name ${sd_name} -macro_name {AND2} -instance_name {AND2_0}
sd_invert_pins -sd_name ${sd_name} -pin_names {AND2_0:B}



# Add Bayer_Interpolation_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Bayer_Interpolation_C0} -instance_name {Bayer_Interpolation_C0_0}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {Bayer_Interpolation_C0_0:FRAME_START_O}



# Add Defective_Pixel_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Defective_Pixel_C0} -instance_name {Defective_Pixel_C0_0}



# Add Edge_Detection_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {Edge_Detection_C0} -instance_name {Edge_Detection_C0_0}



# Add MUX_2_to_1_0 instance
sd_instantiate_hdl_module -sd_name ${sd_name} -hdl_module_name {MUX_2_to_1} -hdl_file {hdl\MUX_2_to_1.vhd} -instance_name {MUX_2_to_1_0}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input1_i} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input1_i} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input1_i} -pin_slices {[7:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input2_i} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input2_i} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {MUX_2_to_1_0:input2_i} -pin_slices {[7:0]}



# Add RGB2YCbCr_C0_1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {RGBtoYCbCr_C0} -instance_name {RGB2YCbCr_C0_1}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {RGB2YCbCr_C0_1:Cb_OUT_O}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {RGB2YCbCr_C0_1:Cr_OUT_O}



# Add video_fifo_Alignmnet instance
sd_instantiate_hdl_core -sd_name ${sd_name} -hdl_core_name {video_fifo} -instance_name {video_fifo_Alignmnet}
# Exporting Parameters of instance video_fifo_Alignmnet
sd_configure_core_instance -sd_name ${sd_name} -instance_name {video_fifo_Alignmnet} -params {\
"g_HALF_EMPTY_THRESHOLD:1280" \
"g_INPUT_VIDEO_DATA_BIT_WIDTH:24" \
"g_VIDEO_FIFO_AWIDTH:12" }\
-validate_rules 0
sd_save_core_instance_config -sd_name ${sd_name} -instance_name {video_fifo_Alignmnet}
sd_update_instance -sd_name ${sd_name} -instance_name {video_fifo_Alignmnet}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:wdata_i} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:wdata_i} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:wdata_i} -pin_slices {[7:0]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:rdata_o} -pin_slices {[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:rdata_o} -pin_slices {[23:16]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {video_fifo_Alignmnet:rdata_o} -pin_slices {[7:0]}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:wfull_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:wafull_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:wdata_count_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:rempty_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:raempty_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:rhempty_o}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {video_fifo_Alignmnet:rdata_count_o}



# Add YCbCrtoRGB_C0_1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {YCbCrtoRGB_C0} -instance_name {YCbCrtoRGB_C0_1}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {YCbCrtoRGB_C0_1:Cb_IN} -value {10000000}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {YCbCrtoRGB_C0_1:Cr_IN} -value {10000000}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:A" "Bayer_Interpolation_C0_0:RESETN_I" "Defective_Pixel_C0_0:RESETN_I" "Edge_Detection_C0_0:RESETN_I" "RESETN_I" "RGB2YCbCr_C0_1:RESET_N_I" "YCbCrtoRGB_C0_1:RESET_N_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:B" "Defective_Pixel_C0_0:EOF_I" "EOF_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"AND2_0:Y" "video_fifo_Alignmnet:rresetn_i" "video_fifo_Alignmnet:wresetn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:DATA_VALID_I" "Defective_Pixel_C0_0:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:FRAME_START_I" "Defective_Pixel_C0_0:EOF_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:RGB_VALID_O" "RGB2YCbCr_C0_1:DATA_VALID_I" "video_fifo_Alignmnet:wen_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:SYS_CLK_I" "Defective_Pixel_C0_0:SYS_CLK_I" "Edge_Detection_C0_0:SYS_CLK_I" "RGB2YCbCr_C0_1:CLOCK_I" "SYS_CLK_I" "YCbCrtoRGB_C0_1:CLOCK_I" "video_fifo_Alignmnet:rclock_i" "video_fifo_Alignmnet:wclock_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_I" "Defective_Pixel_C0_0:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_VALID_O" "video_fifo_Alignmnet:rdata_rdy_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Defective_Pixel_C0_0:ENABLE_I" "ENABLE_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Edge_Detection_C0_0:DATA_VALID_I" "RGB2YCbCr_C0_1:DATA_VALID_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Edge_Detection_C0_0:DATA_VALID_O" "YCbCrtoRGB_C0_1:DATA_VALID_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:selection_line_i" "selection_line_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"YCbCrtoRGB_C0_1:DATA_VALID_O" "video_fifo_Alignmnet:ren_i" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"BAYER_FORMAT" "Bayer_Interpolation_C0_0:BAYER_FORMAT_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:B_O" "RGB2YCbCr_C0_1:BLUE_I" "video_fifo_Alignmnet:wdata_i[7:0]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:DATA_I" "Defective_Pixel_C0_0:DATA_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:G_O" "RGB2YCbCr_C0_1:GREEN_I" "video_fifo_Alignmnet:wdata_i[15:8]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Bayer_Interpolation_C0_0:R_O" "RGB2YCbCr_C0_1:RED_I" "video_fifo_Alignmnet:wdata_i[23:16]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DATA_I" "Defective_Pixel_C0_0:DATA_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DET_THR1_I" "Defective_Pixel_C0_0:DET_THR1_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DET_THR2_I" "Defective_Pixel_C0_0:DET_THR2_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DPC_BAYER_FORMAT_I" "Defective_Pixel_C0_0:BAYER_FORMAT_I" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Edge_Detection_C0_0:DATA_I" "RGB2YCbCr_C0_1:Y_OUT_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"Edge_Detection_C0_0:DATA_O" "YCbCrtoRGB_C0_1:Y_IN" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input1_i[15:8]" "video_fifo_Alignmnet:rdata_o[15:8]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input1_i[23:16]" "video_fifo_Alignmnet:rdata_o[23:16]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input1_i[7:0]" "video_fifo_Alignmnet:rdata_o[7:0]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input2_i[15:8]" "YCbCrtoRGB_C0_1:GREEN_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input2_i[23:16]" "YCbCrtoRGB_C0_1:RED_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:input2_i[7:0]" "YCbCrtoRGB_C0_1:BLUE_O" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"MUX_2_to_1_0:output_o" "output_o" }


# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "ISP_BLOCK_CAM1"
generate_component -component_name ${sd_name}
