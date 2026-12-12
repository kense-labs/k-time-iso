import std;
import time_iso from "..";
fn main() {
    var w = time_iso::Week { .. };
    assert(time_iso::iso_week(-1, w) == 0 && w.year == 1970 && w.week == 1 && w.weekday == 3);
    assert(time_iso::iso_week(951782400, w) == 0 && w.year == 2000 && w.week == 9 && w.weekday == 2);
    assert(time_iso::iso_week(1609459200, w) == 0 && w.year == 2020 && w.week == 53 && w.weekday == 5);
    assert(time_iso::iso_diagnostic(time_iso::iso_week(253402300800, w)) == "outside years 1-9999" && w.year == 2020);
    var t = 0; assert(time_iso::midnight_utc(w, t) == 0 && t == 1609459200);
    var b = time_iso::Week { .. }; assert(time_iso::iso_week(-1, b) == 0 && b.year == 1970 && w.year == 2020);
    assert(time_iso::iso_week(-62135596800, b) == 0 && b.year == 1 && b.week == 1 && b.weekday == 1);
    assert(time_iso::iso_week(253402300799, b) == 0 && b.year == 9999 && b.weekday == 5);
    for i in 146097 { let sec = i * 86400; assert(time_iso::iso_week(sec, b) == 0 && time_iso::midnight_utc(b, t) == 0 && t == sec); }
    print("E2E OK");
}
