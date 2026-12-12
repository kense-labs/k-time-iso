import std;
import time_iso from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let starts = [16069, 16433, 16804, 17168, 17532, 17896, 18260, 18631, 18995, 19359, 19723, 20087, 20451];
    let weeks = [52, 53, 52, 52, 52, 52, 53, 52, 52, 52, 52, 52, 53];
    let samples = [0, 1, 52, 53, 54]; var k = 0;
    for i in starts.len { for n in samples { for d in 9 {
        let w = time_iso::Week { year: 2014 + i, week: n, weekday: d }; var out = 123;
        let rc = time_iso::midnight_utc(w, out); let want = d >= 1 && d <= 7 && n >= 1 && n <= weeks[i];
        var ok = out == 123 && rc == 1;
        if want {
            let expected = (starts[i] + (n - 1) * 7 + d - 1) * 86400; var b = time_iso::Week { .. };
            ok = out == expected && time_iso::iso_week(expected + 86399, b) == 0 && b.year == 2014 + i && b.week == n && b.weekday == d;
        }
        law(k, want, rc == 0, ok); k += 1;
    } } }
}
