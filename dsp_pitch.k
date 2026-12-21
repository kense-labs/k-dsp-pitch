namespace dsp_pitch;

import std;
import .internal.dsp_pitch_core;

struct PitchEstimate {
    ok:        bool = false,
    rc:        i64  = 0,
    crossings: i64  = 0,
    freq_hz:   i64  = 0,
}

inline fn pitch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_sample_rate"; }
    if rc == 2 { return "window_too_short"; }
    return "unknown_error";
}

inline fn estimate_pitch(samples: const i64[:], sample_rate: i64) -> PitchEstimate {
    if sample_rate < 8000 || sample_rate > 192000 {
        return PitchEstimate { ok: false, rc: 1, .. };
    }
    if samples.len < 4 {
        return PitchEstimate { ok: false, rc: 2, .. };
    }
    var zc: i64 = 0;
    for i in 1..samples.len {
        if (samples[i - 1] < 0 && samples[i] >= 0) || (samples[i - 1] >= 0 && samples[i] < 0) {
            zc += 1;
        }
    }
    return PitchEstimate { ok: true, rc: 0, crossings: zc, freq_hz: dsp_pitch_core::zcr_freq_hz(zc, sample_rate, samples.len) };
}
