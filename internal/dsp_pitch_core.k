namespace dsp_pitch_core;

import std;

inline fn zcr_freq_hz(crossings: i64, sr: i64, n: i64) -> i64 {
    return (crossings * sr) / (2 * n);
}
