===============================================================================
# hal folder
===============================================================================

The HAL folder provides support code for use by the bare metal drivers for the
fabric IP cores.
The HAL folder contains files using a combination of C and assembly source code.

The hal folder should be included in a PolarFire SoC Embedded project under the
platform directory. See location in the directory structure below.

The hal folder contains:

* register access functions
* assert macros

### Project directory structure, showing where hal folder sits

```text
src/
├── application/
├── modules/
├── platform/
│   ├── config/
│   ├── delay/
│   ├── drivers/
│   ├── hal/
│   │   ├── cpu_types.h         CPU-specific data type definitions
│   │   ├── hal.h               HAL API definitions and macros
│   │   ├── hal_assert.h        HAL assertion macros
│   │   ├── hal_irq.c           Interrupt handling implementation
│   │   ├── hw_macros.h         Hardware register bit-manipulation macros
│   │   ├── hw_reg_access.h     Hardware register access header
│   │   ├── hw_reg_access.S     Low-level assembly register access routines
│   │   └── readme.md           HAL folder documentation
│   ├── imx334_corei2c/
│   └── mpfs_hal/
└── main.c
```