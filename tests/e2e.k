import std;
import dsp_pitch from "..";

fn main() {
    let tone: i64[8] = [10, 10, -10, -10, 10, 10, -10, -10];
    let r = dsp_pitch::estimate_pitch(tone[..], 8000);
    assert(r.ok && r.crossings == 3 && r.freq_hz == 1500);

    let e = dsp_pitch::estimate_pitch(tone[..], 1000);
    assert(!e.ok && e.rc == 1);
    assert(dsp_pitch::pitch_diagnostic(e.rc) == "invalid_sample_rate");
    assert(dsp_pitch::pitch_diagnostic(0) == "ok");
    assert(dsp_pitch::pitch_diagnostic(1) == "invalid_sample_rate");
    assert(dsp_pitch::pitch_diagnostic(2) == "window_too_short");
    assert(dsp_pitch::pitch_diagnostic(99) == "unknown_error");
    let cov_sh: i64[2] = [10, -10];
    let cov_e2 = dsp_pitch::estimate_pitch(cov_sh[..], 8000);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
