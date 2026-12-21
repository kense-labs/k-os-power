namespace os_power_core;

import std;

// 1=awake, 2=sleep, 3=hibernate
inline fn valid_power_mode(m: i64) -> bool {
    return m >= 1 && m <= 3;
}
