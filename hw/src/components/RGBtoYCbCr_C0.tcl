# Exporting Component Description of RGBtoYCbCr_C0 to TCL
# Family: PolarFireSoC
# Part Number: MPFS250TS-1FCG1152I
# Create and Configure the core component RGBtoYCbCr_C0
create_and_configure_core -core_vlnv Microchip:SolutionCore:RGBtoYCbCr:$RGBtoYCbCrver -component_name {RGBtoYCbCr_C0} -params {\
"G_DATA_BIT_WIDTH:8"  \
"G_FORMAT:0"  \
"G_PIXELS:1"  \
"G_YCbCr_FORMAT:3"   }
# Exporting Component Description of RGBtoYCbCr_C0 to TCL done
