
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.cache_pkg.all;

entity traditional_cache is
    port (
        clk      : in  std_logic;
        rst      : in  std_logic;
        req      : in  std_logic;
        row_addr : in  unsigned(2 downto 0);
        col_addr : in  unsigned(2 downto 0);
        data_out : out word_t;
        valid    : out std_logic
    );
end entity;

architecture rtl of traditional_cache is

   signal cache : matrix_t := init_matrix;
begin

    process(clk)
        variable r, c : integer;
    begin
        if rising_edge(clk) then

            if rst = '1' then
                data_out <= (others => '0');
                valid <= '0';

                -- Initialize cache
                cache <= init_matrix;
            else
                valid <= '0';

                if req = '1' then
                    r := to_integer(row_addr);
                    c := to_integer(col_addr);

                    if r < ROWS and c < COLS then
                        data_out <= cache(r)(c);
                        valid <= '1';
                    end if;
                end if;

            end if;
        end if;
    end process;

end architecture;
