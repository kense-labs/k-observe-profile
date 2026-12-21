namespace observe_profile;

import std;
import .internal.observe_profile_core;

struct Profiler {
    cap:             i64     = 8,
    slots_used:      i64     = 0,
    total_samples:   i64     = 0,
    dropped_samples: i64     = 0,
    frame_ids:       i64[16] = [0; 16],
    counts:          i64[16] = [0; 16],
}

struct SampleOut {
    ok:            bool = false,
    rc:            i64  = 0,
    hottest_frame: i64  = 0,
    hottest_count: i64  = 0,
}

inline fn profile_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_frame_or_weight"; }
    if rc == 2 { return "profile_table_full"; }
    return "unknown_error";
}

inline fn capture_profile(prof: Profiler&, frame_id: i64, weight: i64) -> SampleOut {
    if prof.cap <= 0 || prof.cap > 16 || frame_id <= 0 || weight <= 0 {
        return SampleOut { ok: false, rc: 1, .. };
    }
    let pos = observe_profile_core::find_frame(prof.frame_ids[..], prof.slots_used, frame_id);
    if pos >= 0 {
        prof.counts[(pos) & 15] += weight;
        prof.total_samples += weight;
    } else {
        if prof.slots_used >= prof.cap {
            prof.dropped_samples += weight;
            return SampleOut { ok: false, rc: 2, .. };
        }
        let idx = prof.slots_used;
        prof.frame_ids[(idx) & 15] = frame_id;
        prof.counts[(idx) & 15] = weight;
        prof.slots_used = idx + 1;
        prof.total_samples += weight;
    }
    var best_f = prof.frame_ids[0];
    var best_c = prof.counts[0];
    for i in 1..prof.slots_used {
        if prof.counts[(i) & 15] > best_c {
            best_c = prof.counts[(i) & 15];
            best_f = prof.frame_ids[(i) & 15];
        }
    }
    return SampleOut { ok: true, rc: 0, hottest_frame: best_f, hottest_count: best_c };
}
