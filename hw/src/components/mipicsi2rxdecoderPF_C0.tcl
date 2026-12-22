# Exporting Component Description of mipicsi2rxdecoderPF_C0 to TCL
# Family: PolarFireSoC
# Part Number: MPFS250TS-1FCG1152I
# Create and Configure the core component mipicsi2rxdecoderPF_C0
create_and_configure_core -core_vlnv Microchip:SolutionCore:mipicsi2rxdecoderPF:$mipicsi2rxdecoderPFver -component_name {mipicsi2rxdecoderPF_C0} -params {\
"AXI_TDATA_WIDTH:64"  \
"AXI_TKEEP_WIDTH:8"  \
"AXI_TSTROBE_WIDTH:8"  \
"G_DATAWIDTH_MAX:10"  \
"G_DYNAMIC_LANES_EN:0"  \
"G_FIFO_SIZE:12"  \
"G_FORMAT:0"  \
"G_INPUT_DATA_INVERT:0"  \
"G_MAX_LANES:4"  \
"G_NUM_LANES:4"  \
"G_NUM_OF_PIXELS:4"  \
"G_TD_LANES:8"   }
# Exporting Component Description of mipicsi2rxdecoderPF_C0 to TCL done
