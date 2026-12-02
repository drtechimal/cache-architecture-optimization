
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package cache_pkg is

    constant ROWS : integer := 8;
    constant COLS : integer := 8;

    subtype word_t is std_logic_vector(7 downto 0);

    type row_t is array (0 to COLS-1) of word_t;
    type matrix_t is array (0 to ROWS-1) of row_t;

    function init_matrix return matrix_t;

end package cache_pkg;


package body cache_pkg is

    function init_matrix return matrix_t is
        variable temp : matrix_t;
    begin

        for r in 0 to ROWS-1 loop
            for c in 0 to COLS-1 loop

                temp(r)(c) :=
                    std_logic_vector(
                        to_unsigned((r * COLS + c) mod 256, 8)
                    );

            end loop;
        end loop;

        return temp;

    end function;

end package body cache_pkg;

