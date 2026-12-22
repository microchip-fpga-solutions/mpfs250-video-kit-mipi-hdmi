# Microchip PolarFire® SoC Video Kit MIPI-HDMI Design

<a name="introduction" id="introduction"></a>
## Introduction

This repository (`mpfs250-video-kit-mipi-hdmi`) contains the reference design for a high-performance imaging and video solution built on Microchip's PolarFire® SoC Video Kit. The platform demonstrates a dual-camera **MIPI-HDMI** video application using a dual camera sensor module and an HDMI monitor, utilizing the MPFS250TS PolarFire SoC device.

The solution showcases the reception of MIPI CSI-2 RX data from two cameras, each supporting Full HD (1920 × 1080) resolution. Captured frames from the cameras are stored in DDR4 memory and subsequently transferred to the display. The image-processing pipeline applies a series of enhancements to the raw image—including Bayer interpolation, gamma correction, histogram processing, defective-pixel correction, edge detection, and alpha blending—before displaying it via the HDMI 2.0 TX port.

Additionally, the demo features automatic camera exposure control and provides a user-friendly Video Control Graphical User Interface (GUI) to adjust image and video settings dynamically. The solution is implemented using Microchip's Libero® SoC Design Suite, providing a robust environment for hardware design, integration, and customization.

<a name="table-of-contents" id="table-of-contents"></a>
## Table of Contents

* [Introduction](#introduction)
* [Table of Contents](#table-of-contents)
* [Features](#features)
* [Design Architecture](#design-architecture)
* [Demo Requirements](#demo-requirements)
* [Demo Prerequisites](#demo-prerequisites)
* [Installing the Demo GUI](#installing-the-demo-gui)
* [Setting Up the Demo](#setting-up-the-demo)
  * [Setting Up the Hardware](#setting-up-the-hardware)
  * [Setting Up the Serial Terminal](#setting-up-the-serial-terminal)
* [Running the Demo](#running-the-demo)
  * [Using the Video Control GUI](#using-the-video-control-gui)
* [Functional Description](#functional-description)
  * [Data Path](#data-path)
  * [Hardware Implementation](#hardware-implementation)
  * [IP Configurations](#ip-configurations)
  * [I/O Ports](#io-ports)
  * [MSS Configuration](#mss-configuration)
  * [Clocking Structure](#clocking-structure)
  * [Reset Structure](#reset-structure)
* [Resource Utilization](#resource-utilization)
* [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script)
* [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)
* [Appendix C: Troubleshooting Guide](#appendix-c-troubleshooting-guide)
* [Documentation and Support](#documentation-and-support)
* [Glossary](#glossary)

---

<a name="features" id="features"></a>
## Features

* Live video capture from two Full HD (**1920 × 1080**) camera sensors through MIPI CSI-2 RX
* Color Filter Array (CFA) to Red, Green, Blue (RGB) conversion
* Display Controller for Full HD video output through the HDMI 2.0 TX port
* Dual-camera video overlay with alpha blending
* Automatic camera exposure control
* Defective pixel correction and edge detection
* Image enhancements such as contrast, brightness, color balance, and gamma correction via the Video Control GUI
* Histogram plot of live video with adjustable intensity curve

---

<a name="design-architecture" id="design-architecture"></a>
## Design Architecture

Dual Full HD cameras send video through MIPI CSI-2 RX decoders into DDR4 memory and the image-processing pipeline. The pipeline performs Bayer interpolation, color-space conversion, gamma correction, edge detection, histogram processing, and image enhancement. Processed frames from both cameras are blended using an Alpha Blending IP and output via the Display Controller and HDMI 2.0 TX interface.

<p align="center">
<img src="Images/top_level_block_diagram.png" alt="Top-Level Block Diagram" width="750">
</p>
<p align="center"><b>Figure 1: Top-Level Block Diagram</b></p>

<a name="demo-requirements" id="demo-requirements"></a>
## Demo Requirements

The following table lists the hardware and software requirements for running the demo:

<div align="center">
<p><b>Table 1: Demo Requirements</b></p>

| Category | Requirement | Description |
| :--- | :--- | :--- |
| Hardware | PolarFire® SoC Video Kit | [MPFS250-VIDEO-KIT](https://www.microchip.com/en-us/development-tool/mpfs250-video-kit) featuring the MPFS250TS-1FCG1152I device |
| Hardware | Dual Camera Sensor Module | [VIDEO-DC-DUALCAM](https://www.microchip.com/en-us/development-tool/VIDEO-DC-DUALCAM) featuring LI-IMX334-MIPI-MICRO v1.0 |
| Hardware | Power Supply | 12 V AC adapter/power cord, included in the kit |
| Hardware | HDMI Cable | Connects the HDMI 2.0 TX output to the monitor |
| Hardware | USB Cables | Two Micro-B USB cables and one USB A to Micro-USB B cable (for FPGA programming and UART interface) |
| Hardware | Ethernet Cable | RJ45 Ethernet cable |
| Hardware | HDMI Monitor | Full HD resolution (1920 × 1080) monitor to display the processed video output |
| Hardware | Host PC | PC with Windows® 11/10 with an available USB port |
| Software | FlashPro Express | [FlashPro Express](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) used to program the FPGA via `.job` file |
| Software | Video Control GUI | Used to dynamically adjust image and video settings during the demo |
| Software | Microchip FPGA_GUI_Pack | [Microchip FPGA_GUI_Pack](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/SOCDesignFiles/FPGA_GUI_Pack_Installer.zip) includes the run-time engine and drivers required to run the Video Control GUI |
| Software | Libero® SoC Design Suite | [Libero® SoC Design Suite](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions) used to open, modify, and rebuild the design (Libero Silver license required) |

</div>

---

<a name="demo-prerequisites" id="demo-prerequisites"></a>
## Demo Prerequisites

Before you start the demo, ensure that the following components are installed:

1. Download the packaged archive `mpfs250-video-kit-mipi-hdmi_vxxxx.x_job.zip` for this release from the release assets of this repo. It contains the `.job` file, which includes the FPGA bitstream used with FlashPro Express. See [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express).
2. To rebuild the design from source, use the Tcl scripts provided in the [hw/](hw/) folder. See [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script).
3. Download and install FlashPro Express to program the device from the [Lab Programming and Debug Tools](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) webpage.
4. Download and install the Libero® SoC Design Suite from [Libero SoC Software Downloads](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions).
5. Download and Install the Video Control GUI. See [Installing the Demo GUI](#installing-the-demo-gui).

> **Important:** The Libero SoC version and complete IP-core version list validated for each release are documented in the release notes on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpfs250-video-kit-mipi-hdmi/releases) page.

---

<a name="installing-the-demo-gui" id="installing-the-demo-gui"></a>
## Installing the Demo GUI

To install the Video Control GUI, perform the following steps:

1. Download the packaged archive `mpfs250-video-kit-mipi-hdmi_vxxxx.x_gui.zip` for this release from the release assets of [this](https://github.com/microchip-fpga-solutions/mpfs250-video-kit-mipi-hdmi/releases) repo.
2. Extract the contents of the `mpfs250-video-kit-mipi-hdmi_vxxxx.x_gui.zip` archive.
3. Run the `setup.exe` file with administrative rights and follow the on-screen instructions.

The Video Control GUI is now ready for use.

> **Important:** At the end of the installation, you may be prompted to download and install the [Microchip FPGA_GUI_Pack](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/SOCDesignFiles/FPGA_GUI_Pack_Installer.zip), if it is not already available on your system.For any queries encountered while running the installer, contact [Microchip Technical Support](https://www.microchip.com/en-us/support).

---

<a name="setting-up-the-demo" id="setting-up-the-demo"></a>
## Setting Up the Demo

Setting up the demo involves the following steps:
* Setting up the Hardware
* Setting up the Serial Terminal
* Programming the FPGA Device — see [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)

<a name="setting-up-the-hardware" id="setting-up-the-hardware"></a>
### Setting Up the Hardware

The following figure shows the jumpers and connectors on the PolarFire SoC Video Kit:

<p align="center">
<img src="Images/board_callout.png" alt="PolarFire SoC Video Kit Board Callout" width="650">
</p>
<p align="center"><b>Figure 2: PolarFire SoC Video Kit Board Callout</b></p>

To set up the hardware, perform the following steps:

1. Gently insert the **dual camera sensor module** into the **J10** connector on the PolarFire SoC Video Kit.
2. Connect the **Full HD HDMI monitor** to the HDMI TX port (**J14**) on the video kit using an HDMI cable.
3. Verify that the jumpers are set as listed in [Table 2](#jumper-settings).
4. Connect the 12 V power adapter to **J39**.
5. Turn on the HDMI monitor and power on the board using the **SW5** switch.
6. Program the FPGA device. See [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express).

<a name="jumper-settings" id="jumper-settings"></a>
#### Jumper Settings

The following table lists the jumper settings for the PolarFire SoC Video Kit:

<div align="center">
<p><b>Table 2: Jumper Settings</b></p>

| Jumper | Default Position | Functionality |
| :--- | :--- | :--- |
| **J46** | 9 and 10 | Bank 1 voltage for UART communication |
| **J40** | 9 and 10 | Bank 9 voltage |
| **J2 and J3** | Open | DDR4 ref voltage |
| **J20** | 1 and 2 | VBUS for FlashPro 6 |
| **J23** | 1 and 2 | Backlight LED driver VANODE |
| **J29** | Open | External on-board SPI Flash |
| **J27** | Open | JTAG TRSTB |
| **J39** | 12V Input | 12V input to Board |
| **J28** | 1 and 2 | Embedded Flash Programmer 6 (eFP6) |
| **J41** | 1 and 2 | MSS reference 125 MHz clock |
| **J9** | Open | MSS DDR Vref |
| **J33** | 1 and 2 | VDDAUX9 3.3V |
| **J30** | 1 and 2 | VDDAUX1 3.3V |
| **J18** | Open | USB ID |
| **J57** | Open | USB VBUS |
| **J44** | 1 and 2 | Core voltage 1.05V |

</div>

<a name="setting-up-the-serial-terminal" id="setting-up-the-serial-terminal"></a>
### Setting Up the Serial Terminal

The video kit uses a CP2108 USB-to-UART bridge. Ensure the CP210x Universal Windows Driver is installed.

1. Connect a USB cable from the host PC to the **J12** port on the PolarFire SoC Video Kit.
2. Connect the 12 V power adapter to **J39**, and switch **ON** the power supply using the **SW5** switch.
3. Open **Device Manager** on your host PC and expand the **Ports (COM & LPT)** section. You should see four *Silicon Labs Quad CP2108 USB to UART Bridge* interfaces.
4. Note the COM port number assigned to **Interface 0**. This specific COM port is used by the Video Control GUI to communicate with the board.

<p align="center">
<img src="Images/device_manager.png" alt="Device Manager COM Ports" width="500">
</p>
<p align="center"><b>Figure 3: Device Manager — Silicon Labs Quad CP2108 USB to UART Bridge</b></p>

---

<a name="running-the-demo" id="running-the-demo"></a>
## Running the Demo

The demo processes Full HD video from two cameras through an image-processing pipeline and outputs the blended video display to the Full HD HDMI monitor. After programming and power cycling the board using **SW5**, the HDMI monitor displays the live feeds from both cameras.

<a name="using-the-video-control-gui" id="using-the-video-control-gui"></a>
### Using the Video Control GUI

To control the imaging settings during the demo, perform the following steps:

1. Launch the **Video Control GUI** from your installation directory.

   <p align="center">
   <img src="Images/video_control_gui.png" alt="Video Control GUI" width="500">
   </p>
   <p align="center"><b>Figure 4: Video Control GUI</b></p>

2. From the dropdown menu in the top-right corner, select the COM port corresponding to **Interface 0** (identified in Device Manager) and click **Connect**.

   <p align="center">
   <img src="Images/COM_PORT_CONNECTION.png" alt="Connecting the GUI and Video Kit" width="300">
   </p>
   <p align="center"><b>Figure 5: Connecting the GUI and Video Kit</b></p>

   The **Connect** button turns green to indicate a successful connection.

   <p align="center">
   <img src="Images/gui_connected.png" alt="Connection Successful" width="500">
   </p>
   <p align="center"><b>Figure 6: Connection Successful</b></p>

3. **Adjust Image Enhancements:** Move the sliders to adjust **Contrast**, **Brightness**, **Alpha**, and **Color Balance** (Red, Green, Blue) in real time, and observe the changes on the HDMI monitor.

   <p align="center">
   <img src="Images/gui_contrast_brightness.png" alt="Adjusting Contrast and Brightness" width="500">
   </p>
   <p align="center"><b>Figure 7: Adjusting Contrast and Brightness</b></p>

   > **Note:** Default image settings can be restored using the **Reset** option.

4. **Video Overlay Control (PIP Menu):** Click the **PIP Menu** button in the GUI to configure overlay settings:
   * Select the primary source (**Camera 1** or **Camera 2**).
   * Drag the pink overlay box to manually reposition the secondary camera window on the screen.
   * Use **Auto Mode Start** and the **Auto Mode Step** slider to move the window automatically and control its speed.

   <p align="center">
   <img src="Images/pip_menu.png" alt="PIP Menu" width="480">
   </p>
   <p align="center"><b>Figure 8: PIP Menu</b></p>

5. **Defective Pixel Correction:** Click the **Defective Pixel** button to enable threshold-based defective pixel removal:
   * **Threshold 1:** Establishes the minimum absolute difference between a pixel and its adjacent pixels of the same color.
   * **Threshold 2:** Determines how the difference in pixels compares to the differences in pixels of other colors.

   <p align="center">
   <img src="Images/defective_pixel_correction.png" alt="Defective Pixel Correction" width="420">
   </p>
   <p align="center"><b>Figure 9: Defective Pixel Correction</b></p>

6. **Histogram:** Click the **Histogram** button to view a live plot of pixel intensities. You can adjust the intensity curve to remap pixel levels independently (for example, adjusting black levels).

   <p align="center">
   <img src="Images/histogram.png" alt="Histogram" width="420">
   </p>
   <p align="center"><b>Figure 10: Histogram and Intensity Curve</b></p>

7. To exit the demo, close the Video Control GUI.

This concludes the demo.

---

<a name="functional-description" id="functional-description"></a>
## Functional Description

This section provides a high-level description of the hardware and logic paths in the PolarFire SoC MIPI-HDMI design (`mpfs250-video-kit-mipi-hdmi`).

<a name="data-path" id="data-path"></a>
### Data Path

1. **Video Acquisition:** Raw data from two camera modules (IMX334) is captured via the MIPI CSI-2 RX interface and written to the on-board DDR4 memory.
2. **Image Processing Pipeline:** Captured video data is retrieved from DDR4 and routed through several processing blocks, including:
   * Bayer Interpolation (converting raw sensor data to RGB)
   * Color-space transformations (RGB to YCbCr and back)
   * Edge detection algorithms
   * Gamma correction and image enhancements (brightness, contrast, color balance)
3. **Blending & Display:** Data from both camera modules is fed into an Alpha Blending IP to create the dual-camera overlay effect. The resultant video data is formatted by the Display Controller and transmitted via the HDMI 2.0 TX port and Transceiver (XCVR) to the connected HDMI monitor.
4. **Control Flow:** The Microprocessor Sub-System (MSS) executes firmware to initialize the cameras over I2C. The APB interface manages dynamic updates from the UART-connected Video Control GUI.

<a name="hardware-implementation" id="hardware-implementation"></a>
### Hardware Implementation

The following figure shows the Libero SoC implementation of the top-level SmartDesign:

<p align="center">
<img src="Images/top_level_smartdesign.png" alt="Top-Level SmartDesign" width="1000">
</p>
<p align="center"><b>Figure 11: Top-Level SmartDesign</b></p>

<a name="ip-configurations" id="ip-configurations"></a>
### IP Configurations

#### Transceiver Configuration

The XCVR operates in full-duplex mode. Lane 3 is used as the clock lane, while lanes 0, 1, and 2 carry the video data channels. The XCVR serializes or deserializes 40-bit data containing four pixels; the most significant 10 bits represent the latest pixel.

<p align="center">
<img src="Images/xcvr_configuration.png" alt="XCVR Configurator" width="700">
</p>
<p align="center"><b>Figure 12: XCVR Configurator</b></p>

#### HDMI TX IP Configuration

The FIFO passes the decoded signals to the HDMI TX IP, which is configured to encode audio along with video.

<p align="center">
<img src="Images/HDMI_TX.png" alt="HDMI TX IP Configurator" width="700">
</p>
<p align="center"><b>Figure 13: HDMI TX IP Configurator</b></p>

#### Alpha Blending IP Configuration

In this design, it is used to blend the secondary camera image over the background video. The Video Control GUI’s Alpha slider adjusts the transparency.

<p align="center">
<img src="Images/Alpha_Blending.png" alt="Alpha Blending IP Configurator" width="700">
</p>
<p align="center"><b>Figure 14: Alpha Blending IP Configurator</b></p>

#### Bayer Interpolation IP Configuration

Bayer interpolation is part of the image-processing pipeline applied to camera frames before display.

<p align="center">
<img src="Images/Bayer_Interpolation.png" alt="Bayer Interpolation IP Configurator" width="700">
</p>
<p align="center"><b>Figure 15: Bayer Interpolation IP Configurator</b></p>

#### Defective Pixel IP Configuration

Defective-pixel correction detects abnormal pixels using two thresholds: one compares same-color neighboring pixels, the other compares differences across colors. When enabled, pixels identified as dead or stuck are corrected to reduce visible image defects.

<p align="center">
<img src="Images/Defective_Pixel.png" alt="Defective Pixel IP Configurator" width="700">
</p>
<p align="center"><b>Figure 16: Defective Pixel IP Configurator</b></p>

#### Display Controller IP Configuration

The Display Controller IP reads video frames from DDR memory and outputs them according to the required display timing.
In this design, two controllers drive Full HD 1080p60 and 4K 2160p30 displays.

<p align="center">
<img src="Images/Display_Controller.png" alt="Display Controller IP Configurator" width="700">
</p>
<p align="center"><b>Figure 17: Display Controller IP Configurator</b></p>

#### Gamma Correction IP Configuration

Gamma Correction IP applies a nonlinear mapping to pixel intensities, adjusting image brightness and tonal levels for improved visual appearance. In this design, it is part of the image-processing pipeline that enhances raw camera video.

<p align="center">
<img src="Images/Gamma_Correction.png" alt="Gamma Correction IP Configurator" width="700">
</p>
<p align="center"><b>Figure 18: Gamma Correction IP Configurator</b></p>

#### Histogram IP Configuration

The Histogram IP plots the live video’s intensity distribution, open Histogram in the Video Control GUI to view it.
The intensity curve can be modified to adjust the intensity of different pixel values; the note does not specify internal IP parameters.

<p align="center">
<img src="Images/Histogram_IP.png" alt="Histogram IP Configurator" width="700">
</p>
<p align="center"><b>Figure 19: Histogram IP Configurator</b></p>

#### MIPI Training IP Configuration

MIPI link training or initialization prepares and checks the camera lanes before video data is received.

<p align="center">
<img src="Images/MIPI_training.png" alt="MIPI Training IP Configurator" width="700">
</p>
<p align="center"><b>Figure 20: MIPI Training IP Configurator</b></p>

#### MIPI CSI-2 RX Decoder IP Configuration

The MIPI CSI-2 RX Decoder IP receives and decodes the two camera streams, converting CSI-2 data into video data for the image-processing pipeline. In this design, the decoder uses a 120 MHz clock and supports camera capture up to 4K at 30 fps.

<p align="center">
<img src="Images/MIPIcsi_rx_decoder.png" alt="MIPI CSI_2 RX Decoder IP Configurator" width="700">
</p>
<p align="center"><b>Figure 21: MIPI CSI_2 RX Decoder IP Configurator</b></p>

#### RGB to YCb colour IP Configuration

The RGB-to-YCbCr IP converts RGB pixel data into Y (luma), Cb (blue-difference chroma), and Cr (red-difference chroma) components.

<p align="center">
<img src="Images/RGBtoYcb.png" alt="RGB to YCB colour IP Configurator" width="700">
</p>
<p align="center"><b>Figure 22: RGB to YCb colour IP Configurator</b></p>

#### YCb to RGB colour IP Configuration

YCbCr-to-RGB conversion transforms luma (Y) and chroma (Cb, Cr) components into red, green, and blue pixel values.
The reference design includes a color-space conversion block, but does not specify its exact configuration.

<p align="center">
<img src="Images/YcbtoRGB.png" alt="Ycb to RGB colour IP Configurator" width="700">
</p>
<p align="center"><b>Figure 23: Ycb to RGB colour IP Configurator</b></p>

<a name="io-ports" id="io-ports"></a>
### I/O Ports

The following table lists the key top-level I/O ports of the PolarFire SoC MIPI-HDMI reference design:

<div align="center">
<p><b>Table 3: Key Top-Level I/O Ports</b></p>

| Signal Name | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `CAM1_RX_CLK_P/N` | Input | 1 | Differential MIPI CSI-2 reference and clock lane for Camera 1 (`IMX334`) |
| `CAM1_RXD[3:0] / CAM1_RXD_N[3:0]` | Input | 4 | 4-lane differential MIPI CSI-2 RX video data from Camera 1 |
| `CAM2_RX_CLK_P/N` | Input | 1 | Differential MIPI CSI-2 reference and clock lane for Camera 2 (`IMX334`) |
| `CAM2_RXD[3:0] / CAM2_RXD_N[3:0]` | Input | 4 | 4-lane differential MIPI CSI-2 RX video data from Camera 2 |
| `CAM1_RST / CAM2_RST` | Output | 1 | Camera sensor module reset signals driven from the MSS |
| `I2C_SDA / I2C_SCL` | Inout / Output | 1 | I2C configuration interface used by the MSS to initialize both camera sensors |
| `REF_CLK_PAD_P/N` | Input | 1 | Differential reference clock input from the on-board 148.5 MHz oscillator for XCVR and CCC |
| `LANE0_TXD_P/N` – `LANE3_TXD_P/N` | Output | 4 | High-speed XCVR differential TX lanes carrying HDMI 2.0 video and clock channels (Lanes 0–2 data, Lane 3 clock) |
| `HDMI_TX_HPD` | Input | 1 | HDMI 2.0 TX Hot-Plug Detect input from the connected monitor |
| `DDR4_DQ[31:0] / DQS_P/N[3:0]` | Inout | 32 / 4 | Fabric DDR4 bidirectional data bus and differential data strobes for frame buffering |
| `DDR4_A[13:0] / BA[1:0] / BG[1:0]` | Output | 14 / 2 / 2 | Fabric DDR4 address, bank address, and bank group control signals |
| `DDR4_CK0_P/N / CKE / CS_N / RESET_N` | Output | 1 | Fabric DDR4 differential clock, clock enable, chip select, and active-low reset signals |
| `MMUART_0_RXD_F2M / TXD_M2F` | Input / Output | 1 | UART serial communication interface connected to the CP2108 bridge for the Video Control GUI |
| `REFCLK / REFCLK_N` | Input | 1 | Differential 125 MHz MSS reference clock input |

</div>

<a name="mss-configuration" id="mss-configuration"></a>
### MSS Configuration

* **MSS Clocks:** The MSS PLL reference clock source is 125 MHz, driving the MSS CPU at 600 MHz.
* **Peripherals:** An I2C peripheral is used to initialize the camera modules.
* **Fabric Interface Controller (FIC):** `FIC3_APB_Master` is used to access camera control registers through the APB interface.
* **Low Power DDR4 (LPDDR4) & Memory Partitioning:** LPDDR4 memory and memory partitioning are unused in this MIPI-HDMI design.

<a name="clocking-structure" id="clocking-structure"></a>
### Clocking Structure

* **148.5 MHz on-board oscillator:** Provides the reference clock for the transceiver (XCVR) and the fabric Clock Conditioning Circuit (CCC) to drive the video processing pipeline.
* **50 MHz Clock:** The CCC generates a 50 MHz clock to drive the UART IP, Processor Sub System, and the reference clock for the DDR4 controller.
* **200 MHz System Clock:** Utilized for high-speed DDR4 data transfers and memory arbitration.
* **Camera Clocks:** Sourced from the 27 MHz oscillator on the camera module.

<p align="center">
<img src="Images/clocking_structure.png" alt="Clocking Structure" width="600">
</p>
<p align="center"><b>Figure 24: Clocking Structure</b></p>

<a name="reset-structure" id="reset-structure"></a>
### Reset Structure

The `INIT_MONITOR` IP orchestrates the reset sequence:
* `FABRIC_POR_N` is asserted after the fabric is initialized and is used to reset the MSS.
* `DEVICE_INIT_DONE` is asserted after device initialization.
* **CoreReset** blocks synchronize resets to their respective clock domains (200 MHz, 148.5 MHz, and 50 MHz) to ensure stable startup of the DDR4 interface, Image Pipeline, and APB peripherals.

<p align="center">
<img src="Images/reset_structure.png" alt="Reset Structure" width="580">
</p>
<p align="center"><b>Figure 25: Reset Structure</b></p>

---

<a name="resource-utilization" id="resource-utilization"></a>
## Resource Utilization

The following table shows the top-level resource utilization of the complete design on the MPFS250TS device:

<div align="center">
<p><b>Table 4: Resource Utilization</b></p>

| Elements | Usage in Numbers |
| :--- | ---: |
| Fabric DFFs | 44,698 |
| Interface 4LUTs | 9,252 |
| Interface DFFs | 9,252 |
| Single-Ended I/Os | 119 |
| Differential I/O Pairs | 20 |
| uSRAM (64×12) | 138 |
| LSRAM (20K) | 184 |
| Math (18×18) | 27 |
| Chip Globals | 16 |
| Row Globals | 4 |
| PLLs | 3 |
| DLLs | 1 |
| Transceiver Lanes | 4 |

</div>

---

<a name="appendix-a-running-the-tcl-script" id="appendix-a-running-the-tcl-script"></a>
## Appendix A: Running the Tcl Script

Tcl scripts are provided to regenerate the Libero project for the PolarFire SoC MIPI-HDMI reference design.

To run the Tcl flow, perform the following steps:

1. Launch the Libero® SoC software.
2. Click **Project > Execute Script**.
3. Browse to the downloaded directory (`mpfs250-video-kit-mipi-hdmi`) and select `hw/script.tcl`.
4. Click **Run**.

After successful execution, the Libero project is created within the top directory. Review the log file for verification. For Tcl command syntax, see the [Libero SoC Tcl Command Reference Guide](https://coredocs.s3.amazonaws.com/Libero/2025_1/Tool/libero_soc_tcl_cmd_ref_ug.pdf). For any queries about running the Tcl script, contact [Microchip Technical Support](https://www.microchip.com/en-us/support).

---

<a name="appendix-b-programming-with-flashpro-express" id="appendix-b-programming-with-flashpro-express"></a>
## Appendix B: Programming with FlashPro Express

This appendix describes how to program the PolarFire SoC device using the provided `.job` file and FlashPro Express.

1. Extract the programming `.job` file, `mpfs250-video-kit-mipi-hdmi_vxxxx.x_job.job`, from the packaged archive `mpfs250-video-kit-mipi-hdmi_vxxxx.x_job.zip` which can be downloaded from the release assets of this repo.
2. Connect a micro USB cable from the host PC to the **J5** port on the PolarFire SoC Video Kit.
3. Connect the 12 V power adapter to **J39** and switch **ON** the board using **SW5**.
4. Launch the **FlashPro Express** software on your host PC.
5. On the **Project** menu, click **New** or **New Job Project**.
6. In the **New Job Project** dialog box, configure the following:
   * **Programming job file:** Click **Browse**, navigate to the extracted job file (`mpfs250-video-kit-mipi-hdmi_vxxxx.x_job.job`), and select it.
   * **FlashPro Express job project location:** Click **Browse** and select your desired save location.
7. Click **OK**.
8. In the FlashPro Express window, confirm that a programmer number (for example, `79DE6C53`) appears in the **Programmer** field. If no programmer is detected, check the board connections (and verify **SW5** is ON) and click **Refresh/Rescan Programmers**.
9. Click **RUN**. When the device is successfully programmed, a **RUN PASSED** status is displayed.
10. Click **Project > Exit** to close FlashPro Express.
11. Power cycle the board using the **SW5** switch.

---

<a name="appendix-c-troubleshooting-guide" id="appendix-c-troubleshooting-guide"></a>
## Appendix C: Troubleshooting Guide

<div align="center">
<p><b>Table 5: Troubleshooting Guide</b></p>

| Symptoms | Likely Cause | Fix |
| :--- | :--- | :--- |
| No video appears on the HDMI display | The FPGA may not be programmed, or the camera, monitor, or board connections may be incorrect. | Confirm FlashPro Express reports **RUN PASSED** and power-cycle the board using **SW5**. Check 12 V power at **J39**, camera connection at **J10**, and HDMI monitor connection at **J14**. |
| Camera video is missing or black | The dual-camera module may be disconnected or improperly seated. | Verify the camera module is firmly connected to **J10**, then power-cycle the board using **SW5**. |
| FlashPro Express does not detect a programmer | The programming USB cable is disconnected, the board is powered off, or jumper **J28** is not set for eFP6. | Connect the USB cable to **J5**, ensure **SW5** is ON, verify **J28** is on pins 1 and 2, and click **Refresh/Rescan Programmers**. |
| Video Control GUI does not connect | The UART USB connection is unavailable, drivers are missing, or the wrong COM port is selected. | Connect USB to **J12** and ensure the CP210x Universal Windows Driver is installed. In Device Manager, identify the COM port for **Interface 0**, select it in the GUI, and click **Connect** (the button turns green upon connection). |
| Overlay shows the wrong camera | The primary camera source selection is set to the other camera. | Open **PIP Menu** in the GUI and select **Camera 1** or **Camera 2** as the primary source. |
| Overlay window does not move as expected | Automatic movement may not have been started, or the movement step may need adjustment. | In **PIP Menu**, select **Auto Mode Start** and adjust the **Auto Mode Step** slider to change the movement speed. |
| Image appears too dark, too bright, or has incorrect colors | Brightness, contrast, or color-balance settings may need adjustment. | Adjust the **Brightness**, **Contrast**, and **Color Balance** sliders in the Video Control GUI. Select **Reset** to restore default settings. |
| Dead or stuck pixels appear in the video | Defective pixel correction is disabled or thresholds need tuning. | Open the **Defective Pixel** menu, enable correction, and adjust **Threshold 1** and **Threshold 2**. |

</div>

---

<a name="documentation-and-support" id="documentation-and-support"></a>
## Documentation and Support

* **Microchip FPGA Support:** Contact the Technical Support Center at [www.microchip.com/support](https://www.microchip.com/support). Mention the FPGA Device Part number (`MPFS250TS-1FCG1152I`), select an appropriate case category, and upload design files while creating a technical support case.
* **Customer Service (non-technical product support):** From North America, call 800.262.1060. From the rest of the world, call 650.318.4460. Fax, from anywhere in the world, 650.318.8044.
* **Referenced Documents:**
  * [PolarFire SoC FPGA Video Kit User Guide (DS00004698)](https://www.microchip.com/en-us/development-tool/mpfs250-video-kit)

  * [Libero SoC Tcl Command Reference Guide](https://coredocs.s3.amazonaws.com/Libero/2025_1/Tool/libero_soc_tcl_cmd_ref_ug.pdf)

---

<a name="glossary" id="glossary"></a>
## Glossary

<div align="center">
<p><b>Table 6: Glossary of Terms</b></p>

| Term | Definition |
| :--- | :--- |
| Alpha blending | Adjusts the transparency of the secondary camera overlay over the main image |
| APB | Advanced Peripheral Bus — low-power bus interface used for peripheral register access |
| Bayer interpolation | Reconstructs a full RGB image from the raw color-filter-array output of the camera sensor |
| CCC | Clock Conditioning Circuit — device clocking block used to generate or condition clocks for the design |
| CFA | Color Filter Array — the color filter pattern on the camera sensor, converted to RGB by the design |
| CSI-2 | Camera Serial Interface 2 — MIPI standard interface between camera sensors and processors |
| DDR4 | Double Data Rate 4 synchronous dynamic random-access memory, used to store captured video frames |
| Defective pixel correction | Image processing that reduces the impact of dead or stuck pixels on the output video |
| Edge detection | Image processing mode that highlights edges in the live feed |
| FIC | Fabric Interface Controller — interface connecting the MSS to the FPGA fabric |
| FPGA | Field Programmable Gate Array |
| Gamma correction | Non-linear adjustment of pixel intensity to match display or perception characteristics |
| HDMI | High-Definition Multimedia Interface |
| Histogram | Plot of the distribution of pixel intensity values in the live video |
| IP core | Reusable pre-verified logic block instantiated in the design |
| MIPI | Mobile Industry Processor Interface |
| MSS | Microprocessor Sub-System — hardened RISC-V processor subsystem in PolarFire SoC devices |
| PLL | Phase-Locked Loop — a clock-generation block; PLL lock status indicates a stable generated clock |
| RGB | A color representation using red, green, and blue channels |
| TX / RX | Transmit / Receive |
| UART | Universal Asynchronous Receiver-Transmitter — serial communication interface used by the Video Control GUI |
| XCVR | Transceiver — high-speed serial I/O block |

</div>

---
