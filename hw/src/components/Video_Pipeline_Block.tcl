# Creating SmartDesign "Video_Pipeline_Block"
set sd_name {Video_Pipeline_Block}
create_smartdesign -sd_name ${sd_name}

# Disable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 0

# Create top level Scalar Ports
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_disp_clk} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_frame_end_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_read_en_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM1_data_valid_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM1_frame_start_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM1_rstn_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM2_data_valid_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM2_frame_start_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Write_CAM2_rstn_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_reset_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arready} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awready} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_bvalid} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rlast} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rvalid} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_wready} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ddr_clk_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {ddr_ctrl_ready_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {pixel_clk_i} -port_direction {IN}
sd_create_scalar_port -sd_name ${sd_name} -port_name {selector_source_select_i} -port_direction {IN}

sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_bayer_dvalid_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_frame_active_d_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {DDR_Read_data_valid_o} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arvalid} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awvalid} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_bready} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rready} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_wlast} -port_direction {OUT}
sd_create_scalar_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_wvalid} -port_direction {OUT}


# Create top level Bus Ports
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_h_pan_i} -port_direction {IN} -port_range {[11:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_h_shift_i} -port_direction {IN} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_v_pan_i} -port_direction {IN} -port_range {[11:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_v_shift_i} -port_direction {IN} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_h_pan_i} -port_direction {IN} -port_range {[11:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_horz_resl_i} -port_direction {IN} -port_range {[15:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_v_pan_i} -port_direction {IN} -port_range {[11:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Write_CAM1_data_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Write_CAM2_data_i} -port_direction {IN} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_bid} -port_direction {IN} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_bresp} -port_direction {IN} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rdata} -port_direction {IN} -port_range {[511:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rid} -port_direction {IN} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_rresp} -port_direction {IN} -port_range {[1:0]}

sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_Scale_bayer_data_o} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {DDR_Read_data_o} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_araddr} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arburst} -port_direction {OUT} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arcache} -port_direction {OUT} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arid} -port_direction {OUT} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arlen} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arlock} -port_direction {OUT} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arprot} -port_direction {OUT} -port_range {[2:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_arsize} -port_direction {OUT} -port_range {[2:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awaddr} -port_direction {OUT} -port_range {[31:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awburst} -port_direction {OUT} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awcache} -port_direction {OUT} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awid} -port_direction {OUT} -port_range {[3:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awlen} -port_direction {OUT} -port_range {[7:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awlock} -port_direction {OUT} -port_range {[1:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awprot} -port_direction {OUT} -port_range {[2:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_awsize} -port_direction {OUT} -port_range {[2:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_wdata} -port_direction {OUT} -port_range {[511:0]}
sd_create_bus_port -sd_name ${sd_name} -port_name {MIRRORED_SLAVE_AXI4_wstrb} -port_direction {OUT} -port_range {[63:0]}


# Create top level Bus interface Ports
sd_create_bif_port -sd_name ${sd_name} -port_name {ARBITER_MIRRORED_SLAVE_AXI4} -port_bif_vlnv {AMBA:AMBA4:AXI4:r0p0_0} -port_bif_role {mirroredSlave} -port_bif_mapping {\
"AWID:MIRRORED_SLAVE_AXI4_awid" \
"AWADDR:MIRRORED_SLAVE_AXI4_awaddr" \
"AWLEN:MIRRORED_SLAVE_AXI4_awlen" \
"AWSIZE:MIRRORED_SLAVE_AXI4_awsize" \
"AWBURST:MIRRORED_SLAVE_AXI4_awburst" \
"AWLOCK:MIRRORED_SLAVE_AXI4_awlock" \
"AWCACHE:MIRRORED_SLAVE_AXI4_awcache" \
"AWPROT:MIRRORED_SLAVE_AXI4_awprot" \
"AWVALID:MIRRORED_SLAVE_AXI4_awvalid" \
"AWREADY:MIRRORED_SLAVE_AXI4_awready" \
"WDATA:MIRRORED_SLAVE_AXI4_wdata" \
"WSTRB:MIRRORED_SLAVE_AXI4_wstrb" \
"WLAST:MIRRORED_SLAVE_AXI4_wlast" \
"WVALID:MIRRORED_SLAVE_AXI4_wvalid" \
"WREADY:MIRRORED_SLAVE_AXI4_wready" \
"BID:MIRRORED_SLAVE_AXI4_bid" \
"BRESP:MIRRORED_SLAVE_AXI4_bresp" \
"BVALID:MIRRORED_SLAVE_AXI4_bvalid" \
"BREADY:MIRRORED_SLAVE_AXI4_bready" \
"ARID:MIRRORED_SLAVE_AXI4_arid" \
"ARADDR:MIRRORED_SLAVE_AXI4_araddr" \
"ARLEN:MIRRORED_SLAVE_AXI4_arlen" \
"ARSIZE:MIRRORED_SLAVE_AXI4_arsize" \
"ARBURST:MIRRORED_SLAVE_AXI4_arburst" \
"ARLOCK:MIRRORED_SLAVE_AXI4_arlock" \
"ARCACHE:MIRRORED_SLAVE_AXI4_arcache" \
"ARPROT:MIRRORED_SLAVE_AXI4_arprot" \
"ARVALID:MIRRORED_SLAVE_AXI4_arvalid" \
"ARREADY:MIRRORED_SLAVE_AXI4_arready" \
"RID:MIRRORED_SLAVE_AXI4_rid" \
"RDATA:MIRRORED_SLAVE_AXI4_rdata" \
"RRESP:MIRRORED_SLAVE_AXI4_rresp" \
"RLAST:MIRRORED_SLAVE_AXI4_rlast" \
"RVALID:MIRRORED_SLAVE_AXI4_rvalid" \
"RREADY:MIRRORED_SLAVE_AXI4_rready" } 

# Add DDR_AXI4_ARBITER_PF_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {DDR_AXI4_ARBITER_PF_C1} -instance_name {DDR_AXI4_ARBITER_PF_C0_0}



# Add DDR_Read_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {DDR_Read_C0} -instance_name {DDR_Read_C0_0}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {DDR_Read_C0_0:line_gap_i} -value {0001000000000000}



# Add DDR_Read_scale_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {DDR_Read_scale} -instance_name {DDR_Read_scale_0}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {DDR_Read_scale_0:beats_to_read_o} -pin_slices {[15:8]}
sd_mark_pins_unused -sd_name ${sd_name} -pin_names {DDR_Read_scale_0:beats_to_read_o[15:8]}
sd_create_pin_slices -sd_name ${sd_name} -pin_name {DDR_Read_scale_0:beats_to_read_o} -pin_slices {[7:0]}



# Add DDR_Write_C0_0 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {DDR_Write_C0} -instance_name {DDR_Write_C0_0}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {DDR_Write_C0_0:line_gap_i} -value {0001000000000000}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {DDR_Write_C0_0:frame_ddr_addr_i} -value {00000000}



# Add DDR_Write_C0_1 instance
sd_instantiate_component -sd_name ${sd_name} -component_name {DDR_Write_C0} -instance_name {DDR_Write_C0_1}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {DDR_Write_C0_1:line_gap_i} -value {0001000000000000}
sd_connect_pins_to_constant -sd_name ${sd_name} -pin_names {DDR_Write_C0_1:frame_ddr_addr_i} -value {00000100}



# Add selector_0 instance
sd_instantiate_hdl_module -sd_name ${sd_name} -hdl_module_name {selector} -hdl_file {hdl\selector.vhd} -instance_name {selector_0}



# Add scalar net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:ddr_ctrl_ready_i" "ddr_ctrl_ready_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_ack_o" "DDR_Read_C0_0:read_ackn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_data_valid_o" "DDR_Read_C0_0:ddr_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_done_o" "DDR_Read_C0_0:read_done_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_req_i" "DDR_Read_C0_0:read_req_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_ack_o" "DDR_Read_scale_0:read_ackn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_data_valid_o" "DDR_Read_scale_0:ddr_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_done_o" "DDR_Read_scale_0:read_done_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_req_i" "DDR_Read_scale_0:read_req_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:reset_i" "DDR_Read_C0_0:reset_i" "DDR_Read_scale_0:reset_i" "DDR_Write_C0_0:ddr_clk_rstn_i" "DDR_Write_C0_1:ddr_clk_rstn_i" "DDR_reset_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:sys_clk_i" "DDR_Read_C0_0:ddr_clk_i" "DDR_Read_scale_0:sys_clk_i" "DDR_Write_C0_0:ddr_clk_i" "DDR_Write_C0_1:ddr_clk_i" "ddr_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_ack_o" "DDR_Write_C0_0:write_ackn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_data_valid_i" "DDR_Write_C0_0:data_rdy_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_done_o" "DDR_Write_C0_0:write_done_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_req_i" "DDR_Write_C0_0:write_req_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_ack_o" "DDR_Write_C0_1:write_ackn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_data_valid_i" "DDR_Write_C0_1:data_rdy_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_done_o" "DDR_Write_C0_1:write_done_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_req_i" "DDR_Write_C0_1:write_req_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:data_valid_o" "DDR_Read_data_valid_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:frame_start_i" "DDR_Read_frame_end_i" "DDR_Read_scale_0:frame_end_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:pixel_clk_i" "DDR_Read_disp_clk" "DDR_Read_scale_0:disp_clk" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:read_en_i" "DDR_Read_read_en_i" "DDR_Read_scale_0:read_en_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_bayer_dvalid_o" "DDR_Read_scale_0:bayer_dvalid_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_frame_active_d_o" "DDR_Read_scale_0:frame_active_d_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:data_valid_i" "DDR_Write_CAM1_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:frame_start_i" "DDR_Write_CAM1_frame_start_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:pixel_clk_i" "DDR_Write_C0_1:pixel_clk_i" "pixel_clk_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:rstn_i" "DDR_Write_CAM1_rstn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_1:data_valid_i" "DDR_Write_CAM2_data_valid_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_1:frame_start_i" "DDR_Write_CAM2_frame_start_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_1:rstn_i" "DDR_Write_CAM2_rstn_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"selector_0:source_select_i" "selector_source_select_i" }

# Add bus net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_burst_size_i" "DDR_Read_C0_0:burst_size_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r0_rstart_addr_i" "DDR_Read_C0_0:read_start_addr_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_burst_size_i" "DDR_Read_scale_0:beats_to_read_o[7:0]" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:r1_rstart_addr_i" "DDR_Read_scale_0:read_start_addr_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:rdata_o" "DDR_Read_C0_0:wdata_i" "DDR_Read_scale_0:wdata_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_burst_size_i" "DDR_Write_C0_0:burst_size_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_data_i" "DDR_Write_C0_0:data_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w0_wstart_addr_i" "DDR_Write_C0_0:write_start_addr_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_burst_size_i" "DDR_Write_C0_1:burst_size_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_data_i" "DDR_Write_C0_1:data_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_AXI4_ARBITER_PF_C0_0:w1_wstart_addr_i" "DDR_Write_C0_1:write_start_addr_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:data_o" "DDR_Read_data_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:frame_start_addr_i" "selector_0:frame_start_address1_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:h_offset_i" "DDR_Read_h_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:horz_resl_i" "DDR_Read_horz_resl_i" "DDR_Read_scale_0:horz_resl_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_C0_0:v_offset_i" "DDR_Read_v_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_bayer_data_o" "DDR_Read_scale_0:bayer_data_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_h_pan_i" "DDR_Read_scale_0:h_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_h_shift_i" "DDR_Read_scale_0:h_shift_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_v_pan_i" "DDR_Read_scale_0:v_pan_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_Scale_v_shift_i" "DDR_Read_scale_0:v_shift_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Read_scale_0:frame_start_addr_i" "selector_0:frame_start_address2_o" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:data_i" "DDR_Write_CAM1_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_0:display_frame_addr_o" "selector_0:frame_start_address1_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_1:data_i" "DDR_Write_CAM2_data_i" }
sd_connect_pins -sd_name ${sd_name} -pin_names {"DDR_Write_C0_1:display_frame_addr_o" "selector_0:frame_start_address2_i" }

# Add bus interface net connections
sd_connect_pins -sd_name ${sd_name} -pin_names {"ARBITER_MIRRORED_SLAVE_AXI4" "DDR_AXI4_ARBITER_PF_C0_0:MIRRORED_SLAVE_AXI4" }

# Re-enable auto promotion of pins of type 'pad'
auto_promote_pad_pins -promote_all 1
# Save the SmartDesign 
save_smartdesign -sd_name ${sd_name}
# Generate SmartDesign "Video_Pipeline_Block"
generate_component -component_name ${sd_name}
