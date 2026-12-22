--=================================================================================================
-- File Name                           : MUX_2_to_1.vhd
-- Description                         : 24-bit 2-to-1 combinational multiplexer. Selects between two RGB
--                                       video streams (e.g. Bayer or edge-detection output).

--
-- © [2026] Microchip Technology Inc. and its subsidiaries
-- Subject to your compliance with the terms and conditions of the license agreement accompanying
-- this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
-- You are responsible for complying with third party license terms applicable to your use of
-- third party software (including open source software) that may accompany this Microchip software.
-- SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
-- INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
-- IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
-- COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
-- OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
-- ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
-- SOFTWARE.
--=================================================================================================
--=================================================================================================
-- Libraries
--=================================================================================================
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;
use IEEE.STD_LOGIC_SIGNED.all;
use IEEE.STD_LOGIC_ARITH.all;

--=================================================================================================
-- MUX_2_to_1 entity declaration
--=================================================================================================
entity MUX_2_to_1 is
  port(
-- Port list
    -- System reset
    selection_line_i : in std_logic;

    --First input
    input1_i : in std_logic_vector(23 downto 0);

    --Second input      
    input2_i : in std_logic_vector(23 downto 0);

    --First input
    output_o : out std_logic_vector(23 downto 0)

    );
end MUX_2_to_1;


--=================================================================================================
-- MUX_2_to_1 architecture body
--=================================================================================================

architecture MUX_2_to_1 of MUX_2_to_1 is

--=================================================================================================
-- Component declarations
--=================================================================================================
--NA--
--=================================================================================================
-- Synthesis Attributes
--=================================================================================================
--NA--
--=================================================================================================
-- Signal declarations
--=================================================================================================

begin
  output_o <= input1_i when (selection_line_i = '0') else input2_i;

--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
end MUX_2_to_1;
