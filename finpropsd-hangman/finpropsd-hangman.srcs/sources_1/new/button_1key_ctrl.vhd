library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity button_1key_ctrl is
    generic (
        CLK_FREQ_HZ : positive := 25_000_000;
        DEBOUNCE_MS : positive := 20;
        ACTIVE_LOW  : boolean  := true
    );
    port (
        clk           : in  std_logic;
        rst           : in  std_logic;
        btn_next      : in  std_logic;
        btn_prev      : in  std_logic;
        btn_confirm   : in  std_logic;
        next_pulse    : out std_logic;
        prev_pulse    : out std_logic;
        confirm_pulse : out std_logic;
        btn_held      : out std_logic
    );
end entity button_1key_ctrl;

architecture rtl of button_1key_ctrl is
    constant DEBOUNCE_MAX : natural := (CLK_FREQ_HZ / 1000) * DEBOUNCE_MS;

    type cnt_arr_t is array (0 to 2) of natural range 0 to DEBOUNCE_MAX;

    signal raw_vec   : std_logic_vector(2 downto 0);
    signal sync_ff0  : std_logic_vector(2 downto 0) := (others => '0');
    signal sync_ff1  : std_logic_vector(2 downto 0) := (others => '0');
    signal norm_vec  : std_logic_vector(2 downto 0);
    signal db_vec    : std_logic_vector(2 downto 0) := (others => '0');
    signal prev_vec  : std_logic_vector(2 downto 0) := (others => '0');
    signal db_cnt    : cnt_arr_t := (others => 0);
begin

    raw_vec  <= btn_confirm & btn_prev & btn_next;
    norm_vec <= (not sync_ff1) when ACTIVE_LOW else sync_ff1;
    btn_held <= db_vec(0) or db_vec(1) or db_vec(2);

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                if ACTIVE_LOW then
                    sync_ff0 <= (others => '1');
                    sync_ff1 <= (others => '1');
                else
                    sync_ff0 <= (others => '0');
                    sync_ff1 <= (others => '0');
                end if;
                db_vec        <= (others => '0');
                prev_vec      <= (others => '0');
                db_cnt        <= (others => 0);
                next_pulse    <= '0';
                prev_pulse    <= '0';
                confirm_pulse <= '0';
            else
                sync_ff0 <= raw_vec;
                sync_ff1 <= sync_ff0;

                prev_vec <= db_vec;

                for i in 0 to 2 loop
                    if norm_vec(i) /= db_vec(i) then
                        if db_cnt(i) = DEBOUNCE_MAX then
                            db_vec(i) <= norm_vec(i);
                            db_cnt(i) <= 0;
                        else
                            db_cnt(i) <= db_cnt(i) + 1;
                        end if;
                    else
                        db_cnt(i) <= 0;
                    end if;
                end loop;

                next_pulse    <= db_vec(0) and (not prev_vec(0));
                prev_pulse    <= db_vec(1) and (not prev_vec(1));
                confirm_pulse <= db_vec(2) and (not prev_vec(2));
            end if;
        end if;
    end process;

end architecture rtl;
