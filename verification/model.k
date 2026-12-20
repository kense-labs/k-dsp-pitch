import std;
import dsp_pitch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tone:    i64[8] = [10, 10, -10, -10, 10, 10, -10, -10];
    let short_s: i64[2] = [10, -10];
    let srs:     i64[2] = [1000, 8000];
    for si in 0..2 {
        for ri in 0..2 {
            let sr = srs[ri];
            let res = if si == 0 {
                dsp_pitch::estimate_pitch(short_s[..], sr)
            } else {
                dsp_pitch::estimate_pitch(tone[..], sr)
            };
            let exp = (si == 1) && (sr == 8000);
            let post = if exp {
                res.rc == 0 && res.crossings == 3 && res.freq_hz == 1500
            } else {
                res.rc > 0 && res.freq_hz == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
