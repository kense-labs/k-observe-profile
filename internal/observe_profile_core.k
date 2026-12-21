namespace observe_profile_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn find_frame(frames: const i64[:], n: i64, fid: i64) -> i64 {
    for i in 0..n {
        if _k_at_i64(frames[..], i) == fid { return i; }
    }
    return -1;
}
