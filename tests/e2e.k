import std;
import observe_profile from "..";

fn main() {
    var p = observe_profile::Profiler { cap: 2, .. };
    assert(observe_profile::capture_profile(p, 10, 3).ok);
    let r = observe_profile::capture_profile(p, 20, 5);
    assert(r.ok && r.hottest_frame == 20 && r.hottest_count == 5 && p.total_samples == 8);

    let full = observe_profile::capture_profile(p, 30, 2);
    assert(!full.ok && full.rc == 2 && p.dropped_samples == 2);
    assert(observe_profile::profile_diagnostic(full.rc) == "profile_table_full");
    assert(observe_profile::profile_diagnostic(99) == "unknown_error");
    let e1 = observe_profile::capture_profile(p, 10, 0);
    assert(!e1.ok && e1.rc == 1);
    let r2 = observe_profile::capture_profile(p, 10, 4);
    assert(r2.ok && r2.hottest_frame == 10 && r2.hottest_count == 7);
    print("E2E OK");
}
