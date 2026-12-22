--=================================================================================================
-- File Name                           : alpha_enable.vhd
-- Description :Alpha-blend enable gate. Registers the 8-bit alpha value and passes
--               it to the output when en_i = '1'. Forces the output to 0x00
--               (blending off) when en_i = '0'.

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

library IEEE;

use IEEE.std_logic_1164.all;

entity alpha_enable is
  port (
    reset_i   : in  std_logic;
    sys_clk_i : in  std_logic;
    en_i      : in  std_logic;
    alpha_i   : in  std_logic_vector(7 downto 0);
    alpha_o   : out std_logic_vector(7 downto 0)
    );
end alpha_enable;

architecture architecture_alpha_enable of alpha_enable is

begin

--------------------------------------------------------------------------
-- Name       : LATCH
-- Description: Latches alpha input based enable signal
--------------------------------------------------------------------------
  LATCH :
  process(SYS_CLK_I, RESET_I)
  begin
    if RESET_I = '0' then
      alpha_o <= (others => '0');
    elsif(rising_edge(SYS_CLK_I))then
      if(en_i = '1') then
        alpha_o <= alpha_i;
      else
        alpha_o <= x"00";
      end if;
    end if;
  end process;

end architecture_alpha_enable;
