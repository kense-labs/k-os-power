import std;
import os_power from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sup in 0..2 {
        for inh in 0..2 {
            for frc in 0..2 {
                for ev in 0..5 {
                    var p = os_power::PowerManager { supported: sup == 1, mode: 1, inhibitors: inh, .. };
                    let blocked = ev != 1 && inh > 0 && frc == 0;
                    let exp = sup == 1 && ev >= 1 && ev <= 3 && !blocked;
                    let r = os_power::power_event(p, ev, frc == 1);
                    let post = if exp { r.rc == 0 && p.mode == ev && p.transitions == 1 } else { r.rc > 0 && p.mode == 1 && p.transitions == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
