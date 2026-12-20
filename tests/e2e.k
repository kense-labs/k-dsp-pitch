import std;
import dsp_pitch from "..";

fn main() {
    let tone: i64[8] = [10, 10, -10, -10, 10, 10, -10, -10];
    let r = dsp_pitch::estimate_pitch(tone[..], 8000);
    assert(r.ok && r.crossings == 3 && r.freq_hz == 1500);

    let e = dsp_pitch::estimate_pitch(tone[..], 1000);
    assert(!e.ok && e.rc == 1);
    assert(dsp_pitch::pitch_diagnostic(e.rc) == "invalid_sample_rate");
    print("E2E OK");
}
