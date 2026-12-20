namespace observe_profile_core;

import std;

fn find_frame(frames: const i64[:], n: i64, fid: i64) -> i64 {
    for i in 0..n {
        if frames[i] == fid { return i; }
    }
    return -1;
}
