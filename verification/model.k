import std;
import observe_profile from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for used in 0..3 {
        for fid in 0..4 {
            for w in 0..3 {
                var p = observe_profile::Profiler { cap: 2, slots_used: used, total_samples: used * 2, dropped_samples: 0, .. };
                if used >= 1 { p.frame_ids[0] = 1; p.counts[0] = 2; }
                if used >= 2 { p.frame_ids[1] = 2; p.counts[1] = 2; }
                let existing = (used >= 1 && fid == 1) || (used >= 2 && fid == 2);
                let exp = fid > 0 && w > 0 && (existing || used < 2);
                let r = observe_profile::capture_profile(p, fid, w);
                let post = if exp {
                    r.rc == 0 && p.total_samples == used * 2 + w && p.dropped_samples == 0 && r.hottest_count >= w
                } else {
                    r.rc > 0 && p.total_samples == used * 2
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
