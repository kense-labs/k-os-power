namespace os_power;

import std;
import .internal.os_power_core;

struct PowerManager {
    supported:   bool = true,
    mode:        i64  = 1,
    inhibitors:  i64  = 0,
    transitions: i64  = 0,
}

struct PowerReply {
    ok:         bool = false,
    rc:         i64  = 0,
    mode_after: i64  = 1,
}

inline fn power_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "power management service unavailable or invalid mode"; }
    return "sleep blocked by active power inhibitor";
}

inline fn power_event(p: PowerManager&, target_event: i64, force: bool) -> PowerReply {
    if !p.supported || !os_power_core::valid_power_mode(target_event) {
        return PowerReply { ok: false, rc: 1, mode_after: p.mode };
    }
    if target_event != 1 && p.inhibitors > 0 && !force {
        return PowerReply { ok: false, rc: 2, mode_after: p.mode };
    }
    p.mode = target_event;
    p.transitions += 1;
    return PowerReply { ok: true, rc: 0, mode_after: p.mode };
}
