--=================================================================================================
-- File Name                           : selector.vhd
-- Description                         : PIP source selector. Passes the two DDR frame start addresses
--                                       through unchanged or swaps them, based on source_select_i, which
--                                       exchanges the main and PIP camera sources.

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
-- selector entity declaration
--=================================================================================================
entity selector is
  port(
-- Port list
    -- System reset
    source_select_i : in std_logic;

    --First input
    frame_start_address1_i : in std_logic_vector(7 downto 0);

    --First input
    frame_start_address2_i : in std_logic_vector(7 downto 0);

    --First input
    frame_start_address1_o : out std_logic_vector(7 downto 0);

    --First input
    frame_start_address2_o : out std_logic_vector(7 downto 0)

    );
end selector;


--=================================================================================================
-- selector architecture body
--=================================================================================================

architecture selector of selector is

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
  frame_start_address2_o <= frame_start_address2_i when (source_select_i = '1') else frame_start_address1_i;
  frame_start_address1_o <= frame_start_address1_i when (source_select_i = '1') else frame_start_address2_i;
--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
end selector;
