# Firmware — PolarFire® SoC Video Kit MIPI-HDMI Design

This folder contains the SoftConsole bare-metal firmware project that runs on the PolarFire® SoC Microprocessor Subsystem (MSS) inside the PolarFire SoC FPGA. The firmware performs the control-plane management and DDR initialization for the MIPI-HDMI Design on the PolarFire SoC Video Kit (`MPFS250TS-1FCG1152I`).

The firmware is not required for programming the device — the prebuilt `.hex` image is preloaded into the FPGA eNVM inside the `.job` file distributed on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpfs250-video-kit-mipi-hdmi/releases) page. This folder is provided so the firmware can be rebuilt, modified, and re-debugged from source.

## Firmware Responsibilities

The firmware manages system initialization and the video pipeline control plane:

- **MSS & DDR Initialization**: Initializes the PolarFire SoC MSS clocks, peripherals, and external DDR memory using the MPFS HAL.
- **MIPI Camera & Video Pipeline Configuration**: Configures the dual MIPI camera sensors over I2C and controls the video pipeline / Picture-in-Picture (PIP) parameters.
- **HDMI TX Configuration**: Configures the HDMI transmitter interface for video output.
- **Diagnostics**: Prints initialization status and operational messages over UART (115200 8N1).

## Validation Environment

| Tool | Version |
| --- | --- |
| SoftConsole | **2022.2** |
| Processor | PolarFire SoC MSS (RISC-V® RV64, MPFS HAL) |
| Toolchain | GNU RISC-V Cross (bundled with SoftConsole 2022.2) |

## Directory Structure

```
fw/
 ├── .gitignore                             Excludes build artefacts and workspace metadata
 ├── .metadata/                             SoftConsole workspace metadata
 ├── README.md                              Firmware build and debug instructions     
 └── mpfs250-video-kit-mipi-hdmi/                 Firmware project
     ├── .project / .cproject / .settings/    Eclipse/SoftConsole project files
     └── src/                         Application, board configuration, and MPFS HAL sources
         ├── main.c                          Top-level control loop
         ├── application/                    Application modules
         ├── modules
         └── Platforms/
         
            
```

## Prerequisites

Before building the firmware, ensure the following are in place:

1. **SoftConsole v2022.2** installed on the host PC. Download from the [SoftConsole webpage](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/soc-fpga/softconsole).
2. **Hardware programmed** with the `.job` file (see the Programming section in the top-level [README.md](../README.md)). Debugging the firmware requires the FPGA fabric and MSS configuration to be up.
3. **USB cables** connected to the PolarFire SoC Video Kit for JTAG debugging (FlashPro) and UART serial output.

## Building the Firmware

The `fw/` folder is a pre-configured SoftConsole workspace. To rebuild the firmware:

1. Launch **SoftConsole 2022.2**.
2. When prompted for a workspace, browse to `fw/` and click **Launch**. The `mpfs250-video-kit-mipi-hdmi` project appears in the **Project Explorer** automatically.
3. Select the build configuration:
   - Right-click the project > **Build Configurations** > **Set Active** > **Release**.
4. Build the project:
   - Right-click the project > **Build Project**.

> **Alternative — fresh workspace:** To use an isolated SoftConsole workspace, launch SoftConsole and point at any empty folder. Then in the **Project Explorer**:
>   - **File** > **Import** > **General** > **Existing Projects into Workspace** > **Next**.
>   - Set the **root directory** to `fw/mpfs250-video-kit-mipi-hdmi/`.
>   - Select the `mpfs250-video-kit-mipi-hdmi` project and click **Finish**.

On a successful build, the output artefacts are produced under `Release/`:

| Artefacts | Purpose |
| --- | --- |
| `mpfs250-video-kit-mipi-hdmi.elf` | Executable used by the SoftConsole debugger |
| `mpfs250-video-kit-mipi-hdmi.hex` | Intel-hex image loaded into eNVM by Libero SoC |

## Running / Debugging the Firmware

There are two ways to run the firmware:

### Option 1: Run from eNVM (production)

The prebuilt `.hex` is already embedded in the `.job` file distributed on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpfs250-video-kit-mipi-hdmi/releases) page. After programming the device with FlashPro Express, the firmware runs automatically from eNVM at power-on.

### Option 2: Debug from SoftConsole (development)

To run or debug modified firmware from SoftConsole:

1. Program the FPGA fabric with the `.job` file first (see the top-level README).
2. Connect the JTAG and UART USB cables to the PolarFire SoC Video Kit.
3. In SoftConsole, right-click the `mpfs250-video-kit-mipi-hdmi` project and select **Debug As** > **Debug Configurations…**.
4. Under **GDB OpenOCD Debugging**, select the launch configuration provided in the project (`mpfs-hal-ddr-demo Debug.launch`).
5. Click **Debug**. SoftConsole downloads the ELF over JTAG, halts at `main`, and hands control to the debugger.

### Updating the Firmware in eNVM

To re-embed a rebuilt `.hex` into the `.job` file for FlashPro Express distribution:

1. In Libero SoC, open the design project (see [hw/README.md](../hw/README.md)).
2. Open **Configure Design Initialization Data and Memories** and point the eNVM client at the rebuilt `.hex` file from `hw\src\softconsole\`.
3. Re-run **Generate FPGA Array Data** and **Generate FlashPro Data** to produce a new `.job` file.

## UART Output

The firmware prints operational status over UART. To view the output, open a serial terminal (TeraTerm / MobaXterm / PuTTY) on the corresponding COM port with the following settings:

| Setting | Value |
| --- | --- |
| Baud rate | 115200 |
| Data bits | 8 |
| Parity | None |
| Stop bits | 1 |
| Flow control | None |

## Support

For questions about the firmware or debugging, contact [Microchip Technical Support](https://www.microchip.com/support).