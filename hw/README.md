# Hardware — PolarFire® SoC Video Kit MIPI-HDMI Design

This folder contains the Tcl scripts and source files needed to regenerate the Libero® SoC project for MIPI-HDMI Design on the PolarFire® SoC Video Kit (`MPFS250TS-1FCG1152I`).

## Validation Environment

| Tool | Version |
| --- | --- |
| Libero® SoC Design Suite | **2026.1** |
| IP core versions | As specified in [`common/common.tcl`](common/common.tcl) |

## Directory Structure

```text
mpfs250-video-kit-mipi-hdmi
hw/
├── script.tcl                         Top-level Libero build script
├── Readme.md                          Hardware Tcl flow documentation
├── common/
│   └── common.tcl                     IP-core versions, tool profiles, device info
└── src/
    ├── 1_create_design.tcl            Instantiates and wires IP cores, imports HDL
    ├── 2_constrain_design.tcl         Imports I/O, timing, and floorplan constraints
    ├── 4_implement_design.tcl         Runs synthesis, place-and-route, verifies timing
    ├── 5_program_design.tcl           Generates the FlashPro Express programming job file
    ├── cfg/                           RAM, sNVM, and SPI-flash configuration files
    ├── components/                 Core configuration Tcl scripts required to create design
    ├── constraints/                   I/O, user timing, and floorplanning constraints
    ├── hdl/                            User HDL source files (if applicable)
    └── softconsole/                    Application hex file for SoftConsole
```

## Running the Tcl Flow

To regenerate the Libero project from these scripts:

1. Launch Libero® SoC **2026.1**.
2. Click **Project** > **Execute Script…**.
3. Click **Browse** and select `script.tcl` from the downloaded `mpfs250-video-kit-mipi-hdmi/hw` directory.
4. Click **Run**.

After successful execution, the Libero project is created inside the `mpfs250-video-kit-mipi-hdmi` directory.

## Tcl File Descriptions

| File | Purpose |
| --- | --- |
| `script.tcl` | Top-level script. Creates the `Libero_Project` directory, sets the target device, project name, and tool profiles, then invokes all downstream Tcl scripts required to complete the Libero design flow. |
| `common/common.tcl` | Central table of IP-core versions, tool profiles, and device information required to implement the design. Update this file when moving to a new Libero or IP release. |
| `src/1_create_design.tcl` | Executes all required core configuration Tcl scripts under `src/components/` with the necessary user HDL files from `src/hdl/` to create the design. |
| `src/2_constrain_design.tcl` | Imports all I/O, timing, and floorplan constraints from `src/constraints/` into the Libero project. |
| `src/4_implement_design.tcl` | Runs synthesis, place-and-route, and timing verification. |
| `src/5_program_design.tcl` | Generates the FlashPro Express programming `.job` file. |

## Updating for a New Libero or IP Release

To port this design to a newer Libero SoC or IP release:

1. Update the IP core version numbers in [`common/common.tcl`](common/common.tcl).
2. Re-run the Tcl flow in the target Libero version. By default, the provided Tcl scripts should run for new Libero and IP releases.

If there are any mismatches or errors during execution, check the following:

- **Libero-related errors** — review the Libero release notes for changes related to design components, tools, or Tcl commands.
- **IP-core-related errors** — review the IP handbook and release notes for changes in IP configuration parameters, ports, and functionality. If necessary, update the IP configuration parameters, ports, and connections in the Tcl scripts under `src/components/`.

For more details on Tcl command syntax, refer to the [Libero® SoC Tcl Command Reference Guide](https://coredocs.s3.amazonaws.com/Libero/2025_1/Tool/libero_soc_tcl_cmd_ref_ug.pdf).

## Support

For any Tcl-related queries or assistance with the design source, contact [Microchip Technical Support](https://www.microchip.com/support).