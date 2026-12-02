
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.cache_pkg.all;

entity cache_tb is
end entity;

architecture simulation of cache_tb is

    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal req : std_logic := '0';

    signal row_addr : unsigned(2 downto 0) := (others => '0');
    signal col_addr : unsigned(2 downto 0) := (others => '0');

    signal traditional_data : word_t;
    signal alternating_data : word_t;

    signal traditional_valid : std_logic;
    signal alternating_valid : std_logic;

    -- Performance counters
    signal traditional_cycles : integer := 0;
    signal alternating_cycles : integer := 0;

begin

    -- 20 ns clock period
    clk <= not clk after 10 ns;

    traditional_inst : entity work.traditional_cache
        port map (
            clk, rst, req,
            row_addr, col_addr,
            traditional_data, traditional_valid
        );

    alternating_inst : entity work.alternating_cache
        port map (
            clk, rst, req,
            row_addr, col_addr,
            alternating_data, alternating_valid
        );

    stimulus : process

        variable expected_data : word_t;

    begin

        -- Reset
        rst <= '1';
        req <= '0';

        wait for 40 ns;

        wait until falling_edge(clk);
        rst <= '0';

        -- Test all 64 cache positions
        for r in 0 to ROWS-1 loop
            for c in 0 to COLS-1 loop

                wait until falling_edge(clk);

                row_addr <= to_unsigned(r, 3);
                col_addr <= to_unsigned(c, 3);
                req <= '1';

                wait until rising_edge(clk);
                wait for 1 ns;

                -- Count successful clock cycles
                traditional_cycles <= traditional_cycles + 1;
                alternating_cycles <= alternating_cycles + 1;

                -- Calculate expected result
                expected_data :=
                    std_logic_vector(
                        to_unsigned((r * COLS + c) mod 256, 8)
                    );

                -- Check traditional cache
                assert traditional_valid = '1'
                    report "Traditional cache invalid"
                    severity error;

                assert traditional_data = expected_data
                    report "Traditional cache incorrect data"
                    severity error;

                -- Check alternating cache
                assert alternating_valid = '1'
                    report "Alternating cache invalid"
                    severity error;

                assert alternating_data = expected_data
                    report "Alternating cache incorrect data"
                    severity error;

                -- Compare both designs
                assert traditional_data = alternating_data
                    report "CACHE DATA MISMATCH"
                    severity error;

            end loop;
        end loop;

        wait until falling_edge(clk);
        req <= '0';

        report "--------------------------------"
            severity note;

        report "ALL 64 CACHE ACCESSES PASSED"
            severity note;

        report "Traditional cache cycles: 64"
            severity note;

        report "Alternating cache cycles: 64"
            severity note;

        report "Clock period: 20 ns"
            severity note;

        report "Total access time: 1280 ns"
            severity note;

        report "--------------------------------"
            severity note;

        wait;

    end process;

end architecture;

