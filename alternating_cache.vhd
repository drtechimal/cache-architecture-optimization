
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.cache_pkg.all;

entity alternating_cache is
    port (
        clk       : in  std_logic;
        rst       : in  std_logic;
        req       : in  std_logic;

        -- 3-bit addresses for an 8x8 cache
        row_addr  : in  unsigned(2 downto 0);
        col_addr  : in  unsigned(2 downto 0);

        data_out  : out word_t;
        valid     : out std_logic
    );
end entity;

architecture rtl of alternating_cache is

    -- Local 8x8 cache initialized using the package function
    signal cache : matrix_t := init_matrix;

    signal access_mode : std_logic := '0';

begin

    process(clk)
        variable selected_row : row_t;
        variable selected_col : row_t;

        variable r, c : integer;
        variable result_data : word_t;

    begin
        if rising_edge(clk) then

            if rst = '1' then

                data_out <= (others => '0');
                valid <= '0';
                access_mode <= '0';

            else

                valid <= '0';

                if req = '1' then

                    r := to_integer(row_addr);
                    c := to_integer(col_addr);

                    if r < ROWS and c < COLS then

                        if access_mode = '0' then

                            -- MODE 0: ROW FIRST
                            selected_row := cache(r);
                            result_data := selected_row(c);

                        else

                            -- MODE 1: COLUMN FIRST
                            for i in 0 to ROWS-1 loop
                                selected_col(i) :=
                                    cache(i)(c);
                            end loop;

                            result_data := selected_col(r);

                        end if;

                        data_out <= result_data;
                        valid <= '1';

                        -- Alternate access mode
                        access_mode <= not access_mode;

                    end if;
                end if;
            end if;
        end if;
    end process;

end architecture;

