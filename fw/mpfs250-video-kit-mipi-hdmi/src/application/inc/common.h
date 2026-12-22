//=================================================================================================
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

#ifndef COMMON_H_
#define COMMON_H_

#include <stdint.h>

typedef enum COMMAND_TYPE_
{
    CLEAR_COMMANDS                  = 0x00,       /*!< 0 default behavior */
    START_HART1_U_MODE              = 0x01,       /*!< 1 u mode */
    START_HART2_S_MODE              = 0x02,       /*!< 2 s mode */
}   COMMAND_TYPE;


typedef enum MEM_TYPE_
{
    E51_DDR_START_NON_CACHE         = 0x00,       /*!< 0 non cached */
    E51_DDR_START_CACHE             = 0x01,       /*!< cached */
    U54_1_DDR_START_NON_CACHE       = 0x02,       /*!< 0 non cached */
    U54_1_DDR_START_CACHE           = 0x03        /*!< cached */
}   MEM_TYPE;


/**
 * extern variables
 */

/**
 * functions
 */
void e51(void);
void u54_1(void);
void u54_2(void);
void u54_3(void);
void u54_4(void);
void jump_to_application( MEM_TYPE mem_area);

#endif /* COMMON_H_ */
