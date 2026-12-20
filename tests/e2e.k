import std;
import os_power from "..";

fn main() {
    var p = os_power::PowerManager { supported: true, mode: 1, inhibitors: 1, .. };
    let blk = os_power::power_event(p, 2, false);
    assert(!blk.ok && blk.rc == 2 && p.mode == 1);
    assert(os_power::power_diagnostic(blk.rc) == "sleep blocked by active power inhibitor");

    let forced = os_power::power_event(p, 2, true);
    assert(forced.ok && forced.mode_after == 2 && p.transitions == 1);
    let wake = os_power::power_event(p, 1, false);
    assert(wake.ok && wake.mode_after == 1);
    let e1 = os_power::power_event(p, 99, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
