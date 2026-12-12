namespace time_iso;
import std;
import .internal.time_civil;
struct Week { year: i64 = 1, week: i64 = 1, weekday: i64 = 1 }
fn iso_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid ISO week"; } return "outside years 1-9999"; }
fn monday(year: i64) -> i64 {
    if year < 1 || year > 10000 { return -1; }
    let jan4 = time_civil::before_year(year) + 3; return jan4 - jan4 % 7;
}
fn iso_week(seconds: i64, out: Week&) -> i64 {
    var d = time_civil::Date { .. }; if time_civil::from_unix(seconds, d) != 0 { return 2; }
    let n = time_civil::ordinal(d); var year = d.year;
    if n < monday(year) { year -= 1; } else if n >= monday(year + 1) { year += 1; }
    out.year = year; out.week = (n - monday(year)) / 7 + 1; out.weekday = n % 7 + 1; return 0;
}
fn midnight_utc(w: Week, seconds: i64&) -> i64 {
    if w.year < 1 || w.year > 9999 { return 2; }
    if w.week < 1 || w.week > 53 || w.weekday < 1 || w.weekday > 7 { return 1; }
    let n = monday(w.year) + (w.week - 1) * 7 + w.weekday - 1;
    if n >= monday(w.year + 1) { return 1; } if n >= 3652059 { return 2; }
    seconds = (n - 719162) * 86400; return 0;
}
