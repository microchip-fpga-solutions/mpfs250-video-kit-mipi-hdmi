//=================================================================================================
//-- File Name                           : main.c
//-- Description                         : Application code running on E51 (hart0) for PolarFire
//--                                      SoC camera/GPIO/I2C control and auto-brightness
//--
//-- © [2026] Microchip Technology Inc. and its subsidiaries
//-- Subject to your compliance with the terms and conditions of the license agreement accompanying
//-- this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
//-- You are responsible for complying with third party license terms applicable to your use of
//-- third party software (including open source software) that may accompany this Microchip software.
//-- SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
//-- INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
//-- IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
//-- COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
//-- OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
//-- ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
//-- SOFTWARE.
//=================================================================================================

//#include <stdint.h>
#include "mpfs_hal/mss_hal.h"
#include "drivers/mss_i2c/mss_i2c.h"
#include "drivers/mss_uart/mss_uart.h"
#include "drivers/mss_gpio/mss_gpio.h"
#include "imx334_corei2c/imx334_corei2c.h"
#include "delay/delay.h"

volatile uint32_t count_sw_ints_h0 = 0U;
uint32_t menu_command;
uint64_t uart_lock;

volatile uint32_t timerdone = 0;
volatile uint32_t g_100ms_count1;
volatile uint32_t g_ms_count;
/*------------------------------------------------------------------------------
 * MSS UART instance for UART0
 */
mss_uart_instance_t * const gp_my_uart = &g_mss_uart0_lo;
/*----------------------------------------------------------------------------*/
#define LED3 MSS_GPIO_2
#define LED4 MSS_GPIO_3
#define MIPI_TRNG_RST MSS_GPIO_4
#define CAM1_RST MSS_GPIO_8
#define CAM2_RST MSS_GPIO_7
#define CAM_CLK_EN MSS_GPIO_9

#define ALPHA_ADDR		0x40000000
#define RGB_SUM_ADDR		0x40000038
#define RGB_SUM_ADDR1		0x4000003C
#define R_GAIN_ADDR  		0x40000020
#define G_GAIN_ADDR		0x40000024
#define B_GAIN_ADDR		0x40000028
#define CONTRAST_ADDR		0x40000030
#define BRIGHTNESS_ADDR		0x40000034
#define ALPHA_ADDR		0x40000000
#define R_CONST_ADDR  		0x40000004
#define G_CONST_ADDR		0x40000008
#define B_CONST_ADDR		0x4000000C
#define SECOND_CONST_ADDR 	0x40000010
static uint16_t in_gain = 80;

static void set_bgr_gain( int r_gain ,int g_gain,int b_gain,int brightness,int contrast);
static void auto_brightness( uint32_t div);
static void gain_cal(uint32_t total_average);

uint32_t div = 5184000; // (1920*1080*2.5)

uint16_t contrast;
uint16_t brightness;
uint16_t r_gain, b_gain, g_gain;
uint16_t r_const, b_const, g_const;
uint32_t second_const,contrast_scl;

void set_bgr_gain(int r_gain ,int g_gain,int b_gain,int brightness,int contrast)
{
	int contrast_scl = (325*(contrast+128) / (387 - contrast))>>5u;
	int r_const = (r_gain * contrast_scl)/10;
	int b_const = (b_gain * contrast_scl)/10;
	int g_const = (g_gain * contrast_scl/10);
	int second_const = 128 * (brightness - ((128*contrast_scl)/10));


	*(volatile int*) R_CONST_ADDR = r_const;
	*(volatile int*) G_CONST_ADDR = g_const;
	*(volatile int*) B_CONST_ADDR = b_const;
	*(volatile int*) SECOND_CONST_ADDR = second_const;
}


void auto_brightness(uint32_t div){
	r_gain = (uint16_t)(*(volatile int*) R_GAIN_ADDR);
	g_gain = (uint16_t)(*(volatile int*) G_GAIN_ADDR);
	b_gain = (uint16_t)(*(volatile int*) B_GAIN_ADDR);
	contrast = *(volatile int*) CONTRAST_ADDR;//8;//Range 3 - 30 (divided by 10 in later steps)
	brightness = *(volatile int*) BRIGHTNESS_ADDR;
	set_bgr_gain(r_gain,g_gain,b_gain,brightness,contrast);

	uint32_t total_sum =  (uint32_t)(*(volatile int*) RGB_SUM_ADDR);
    uint32_t total_average = total_sum/div;

    gain_cal(total_average);
}

/*
 *
 */void gain_cal(uint32_t total_average)
    {
        const int16_t good_average=100;
        const int16_t hysteresis=4;
        int16_t step;
            if(total_average < (good_average - hysteresis))
                step = 1;
            else
                if(total_average > (good_average + hysteresis))
                    step = -1;
                else
                    step = 0;

            in_gain = in_gain + step;

            if(in_gain < 5)
                in_gain = 5;
            else
                if(in_gain >= 100)
                    in_gain = 100;

        gain_setting(1u,in_gain);
    }



/* Main function for the hart0(E51 processor).
 * Application code running on hart0 is placed here.*/
void e51(void)
{
	volatile  uint32_t counter;
	//while(1) {};
    uint8_t rx_buff[1];
    uint8_t rx_size = 0, debug_hart0 = 0U;
    mss_i2c_status_t instance;
    uint8_t loop_count;

    /* Bring the I2C out of Reset */
    SYSREG->SOFT_RESET_CR &= ~( (1u << 5u) | (1u << 6u) |
                                (1u << 7u) | (1u << 8u) | (1u << 9u) |
                                (1u << 12u) | (1u << 13u) | (1u << 22u) );

	SYSREG->SOFT_RESET_CR |= 1 << 12 ; // reseting I2C 0
	SYSREG->SOFT_RESET_CR &= ~(1 << 12); // releasing reset.

	SYSREG->SOFT_RESET_CR |= 1 << 13 ; // reseting I2C 1
	SYSREG->SOFT_RESET_CR &= ~(1 << 13); // releasing reset.

	SYSREG->SOFT_RESET_CR |= 1 << 27 ; // reseting FIC3
	SYSREG->SOFT_RESET_CR &= ~(1 << 27); // releasing FIC3.

    /* All clocks on */
    SYSREG->SUBBLK_CLOCK_CR = 0xffffffff;

    PLIC_init();
    PLIC_SetPriority(I2C0_MAIN_PLIC, 2);
    PLIC_EnableIRQ(I2C0_MAIN_PLIC);

    PLIC_SetPriority(I2C1_MAIN_PLIC, 2);
    PLIC_EnableIRQ(I2C1_MAIN_PLIC);

    __enable_irq();

    /*
     * If the systick 10mS calibration factor is set correctly in your design
     * you can use the following:
     * SysTick_Config((SysTick->CALIB));
     */
    SysTick_Config();

    /* All harts use MMUART0 to display messages on Terminal. This mutex helps
     * serializing MMUART0 accesses from multiple harts.
    mss_init_mutex((uint64_t)&uart_lock);
    MSS_UART_init(gp_my_uart,
            MSS_UART_115200_BAUD,
            MSS_UART_DATA_8_BITS | MSS_UART_NO_PARITY | MSS_UART_ONE_STOP_BIT);

    /*------------------------------------------------------------------------*/
    MSS_GPIO_init(GPIO2_LO);
    MSS_GPIO_config_all(GPIO2_LO, MSS_GPIO_OUTPUT_MODE );
    MSS_GPIO_set_output(GPIO2_LO, LED3, 1);

    MSS_GPIO_set_output(GPIO2_LO, MIPI_TRNG_RST, 0);
    MSS_GPIO_set_output(GPIO2_LO, LED4, 1);
    MSS_GPIO_set_output(GPIO2_LO, CAM1_RST, 1);
    MSS_GPIO_set_output(GPIO2_LO, CAM2_RST, 1);
    MSS_GPIO_set_output(GPIO2_LO, CAM_CLK_EN, 0);
    imx334_cam_init();
    imx334_cam_reginit(1u);

     
    MSS_GPIO_set_output(GPIO2_LO, LED3, 1);
    msdelay(100);
    MSS_GPIO_set_output(GPIO2_LO, MIPI_TRNG_RST, 1);
    MSS_GPIO_set_output(GPIO2_LO, LED4, 1);

   	do {
		msdelay(30);
		auto_brightness(1920*1080*2);

		counter = counter +1;
		if (counter <16){
			MSS_GPIO_set_output(GPIO2_LO, LED3, 0);
		}
		else{
			MSS_GPIO_set_output(GPIO2_LO, LED3, 1);
		}
		if (counter ==32){
			counter =0;
		}

	} while (1);

}

void SysTick_Handler_h0_IRQHandler()
{
	if(timerdone == 1)
	{
		g_100ms_count1 += 1;
		if(g_ms_count <= g_100ms_count1)
			timerdone = 0;
	}
}

/*------------------------------------------------------------------------------
 * Software interrupt from hart0
 */
void Software_h0_IRQHandler(void)
{
    uint32_t hart_id = read_csr(mhartid);
    if (hart_id == 0)
    {
        count_sw_ints_h0++;
    }
}
