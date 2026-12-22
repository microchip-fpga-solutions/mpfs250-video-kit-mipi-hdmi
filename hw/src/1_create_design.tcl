
file copy -force "./src/softconsole/mpfs250-video-kit-mipi-hdmi.hex" "./$Prjname/mpfs250-video-kit-mipi-hdmi.hex"


#Importing and Linking all the HDL source files used in the design
import_files -hdl_source {./src/hdl/addr_decoder.vhd}
import_files -hdl_source {./src/hdl/ram_read_uart.vhd}
import_files -hdl_source {./src/hdl/receive_data.vhd}
import_files -hdl_source {./src/hdl/send_data.vhd}
import_files -hdl_source {./src/hdl/timer.vhd}
import_files -hdl_source {./src/hdl/DDR_read_controller_scale.vhd}
import_files -hdl_source {./src/hdl/data_unpacker_scale.vhd}
import_files -hdl_source {./src/hdl/ram2port.vhd}
import_files -hdl_source {./src/hdl/video_fifo.vhd}
import_files -hdl_source {./src/hdl/synchronizer_circuit_ddr_read_scale.v}
import_files -hdl_source {./src/hdl/selector.vhd}
import_files -hdl_source {./src/hdl/MUX_2_to_1.vhd}
import_files -hdl_source {./src/hdl/apb_wrapper.vhd}
import_files -hdl_source {./src/hdl/delay_buffer.vhd}
import_files -hdl_source {./src/hdl/PIP_mode.vhd}

exec $mss_config_loc -GENERATE -CONFIGURATION_FILE:./src/cfg/VK_MSS.cfg -OUTPUT_DIR:./src/cfg/

#importing mss component
import_mss_component -file ./src/cfg/VK_MSS.cxz

#Sourcing the Tcl files in which HDL+ core definitions are created for HDL modules
#source components/Data_Gen.tcl 
build_design_hierarchy


# Create, configure and generate core components
#Sourcing the Tcl files for creating individual components under the top level
source ./src/components/video_fifo.tcl
source ./src/components/apb3_if.tcl 

build_design_hierarchy


source ./src/components/CORERESET_PF_C0.tcl 
source ./src/components/CORERESET_PF_C2.tcl 
source ./src/components/PFSOC_INIT_MONITOR_C0.tcl 
source ./src/components/PF_CCC_C0.tcl 
source ./src/components/PF_CLK_DIV_C0.tcl 
source ./src/components/PF_OSC_C0.tcl 
source ./src/components/PF_XCVR_REF_CLK_C0.tcl 
source ./src/components/CLOCKS_AND_RESETS.tcl 
source ./src/components/CORERESET_PF_C1.tcl 
source ./src/components/MIPI_TRAINING_LITE_C0.tcl 
source ./src/components/PF_IOD_GENERIC_RX_C0.tcl 
source ./src/components/CAM_IOD_TIP_TOP_MIPI_LITE.tcl 
source ./src/components/CORERESET_PF_C3.tcl 
source ./src/components/PF_CCC_C2.tcl 
source ./src/components/mipicsi2rxdecoderPF_C0.tcl 
source ./src/components/mipicsi2rxdecoderPF_C1.tcl 
source ./src/components/IMX334_IF_TOP.tcl 
source ./src/components/PF_DDR4_C0.tcl 
source ./src/components/CoreAPB3_C0.tcl 
source ./src/components/PROC_SUBSYSTEM.tcl 
source ./src/components/COREUART_C0.tcl 
source ./src/components/UART_interface.tcl 
source ./src/components/DDR_AXI4_ARBITER_PF_C1.tcl 
source ./src/components/DDR_Read_C0.tcl 
source ./src/components/DDR_Read_scale.tcl 
source ./src/components/DDR_Write_C0.tcl 
source ./src/components/Video_Pipeline_Block.tcl 
source ./src/components/Alpha_Blending_C0.tcl 
source ./src/components/Bayer_Interpolation_C1.tcl 
source ./src/components/Defective_Pixel_C1.tcl 
source ./src/components/Display_Controller_C1.tcl 
source ./src/components/HDMI_TX_C0.tcl 
source ./src/components/PF_TX_PLL_C0.tcl 
source ./src/components/PF_XCVR_ERM_C2.tcl 
source ./src/components/HDMI_TX_XCVR_DISPLAY_CONTROLLER.tcl 
source ./src/components/Bayer_Interpolation_C0.tcl 
source ./src/components/Defective_Pixel_C0.tcl 
source ./src/components/Edge_Detection_C0.tcl 
source ./src/components/RGBtoYCbCr_C0.tcl 
source ./src/components/YCbCrtoRGB_C0.tcl 
source ./src/components/ISP_BLOCK_CAM1.tcl 
source ./src/components/Gamma_Correction_C0.tcl 
source ./src/components/Histogram_C0.tcl 
source ./src/components/Image_Enhancement_C0.tcl 
source ./src/components/ISP_BLOCK_CAM2.tcl 
source ./src/components/Video_Processing.tcl 

build_design_hierarchy 

source ./src/components/top.tcl

build_design_hierarchy 

# Set top level module
set_root -module {top::work} 
build_design_hierarchy 
save_project
puts "Design generated successfully\n"
