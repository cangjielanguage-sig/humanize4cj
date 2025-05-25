package humanize4cj

import std.time.*
import std.math.*
import std.collection.*
import std.sort.*
import std.format.*

// Seconds-based time units
let Day = 24 * Duration.hour
let Week = 7 * Day
let Month1 = 30 * Day
let Year = 12 * Month1
let LongTime = 37 * Year

// Time formats a time into a relative string.
//
// Time(someT) -> "3 weeks ago"
public func time(then: DateTime): String {
    return relTime(then, DateTime.now(), "ago", "from now")
}

// A RelTimeMagnitude struct contains a relative time point at which
// the relative format of time will switch to a new format string.  A
// slice of these in ascending order by their "D" field is passed to
// CustomRelTime to format durations.
//
// The Format field is a string that may contain a "%s" which will be
// replaced with the appropriate signed label (e.g. "ago" or "from
// now") and a "%d" that will be replaced by the quantity.
//
// The DivBy field is the amount of time the time difference must be
// divided by in order to display correctly.
//
// e.g. if D is 2*time.Minute and you want to display "%d minutes %s"
// DivBy should be time.Minute so whatever the duration is will be
// expressed in minutes.
public class RelTimeMagnitude {
    let D: Duration
    let Format: String
    let DivBy: Duration

    init(D: Duration, Format: String, DivBy: Duration) {
        this.D = D
        this.Format = Format
        this.DivBy = DivBy
    }
}

let defaultMagnitudes = ArrayList<RelTimeMagnitude>(
    [
        RelTimeMagnitude(Duration.second, "now", Duration.second),
        RelTimeMagnitude(2 * Duration.second, "1 second %s", Duration.second),
        RelTimeMagnitude(Duration.minute, "%d seconds %s", Duration.second),
        RelTimeMagnitude(2 * Duration.minute, "1 minute %s", Duration.second),
        RelTimeMagnitude(Duration.hour, "%d minutes %s", Duration.minute),
        RelTimeMagnitude(2 * Duration.hour, "1 hour %s", Duration.minute),
        RelTimeMagnitude(Day, "%d hours %s", Duration.hour),
        RelTimeMagnitude(2 * Day, "1 day %s", Duration.day),
        RelTimeMagnitude(Week, "%d days %s", Day),
        RelTimeMagnitude(2 * Week, "1 week %s", 7 * Duration.day),
        RelTimeMagnitude(Month1, "%d weeks %s", Week),
        RelTimeMagnitude(2 * Month1, "1 month %s", 30 * Duration.day),
        RelTimeMagnitude(Year, "%d months %s", Month1),
        RelTimeMagnitude(18 * Month1, "1 year %s", Duration.day),
        RelTimeMagnitude(2 * Year, "2 years %s", Duration.day),
        RelTimeMagnitude(LongTime, "%d years %s", Year),
        RelTimeMagnitude(Duration.Max, "a long while %s", Duration.day)
    ]
)

// RelTime formats a time into a relative string.
//
// It takes two times and two labels.  In addition to the generic time
// delta string (e.g. 5 minutes), the labels are used applied so that
// the label corresponding to the smaller time is applied.
//
// RelTime(timeInPast, timeInFuture, "earlier", "later") -> "3 weeks earlier"
public func relTime(a: DateTime, b: DateTime, albl: String, blbl: String): String {
    return customRelTime(a, b, albl, blbl, defaultMagnitudes)
}

private func findFirstMagnitude(magnitudes: ArrayList<RelTimeMagnitude>, diff: Duration): Int {
    var l = 0
    var r = magnitudes.size - 1
    while (l <= r) {
        let mid = (l + r) / 2
        if (magnitudes[mid].D > diff) {
            r = mid - 1
        } else {
            l = mid + 1
        }
    }
    return l
}

// CustomRelTime formats a time into a relative string.
//
// It takes two times two labels and a table of relative time formats.
// In addition to the generic time delta string (e.g. 5 minutes), the
// labels are used applied so that the label corresponding to the
// smaller time is applied.
public func customRelTime(a: DateTime, b: DateTime, albl: String, blbl: String, magnitudes: ArrayList<RelTimeMagnitude>): String {
    var lbl = albl
    var diff = b - a

    if (a >= b) {
        lbl = blbl
        diff = a - b
    }

    var n = findFirstMagnitude(magnitudes, diff)

    if (n >= magnitudes.size) {
        n = magnitudes.size - 1
    }
    let mag = magnitudes[n]
    var args = mag.Format
    var escaped = false
    for (c in mag.Format) {
        let ch = Rune(c)
        if (escaped) {
            args = match (ch) {
                case r's' => args.replace('%s', lbl)
                case r'd' => args.replace('%d', (floor(diff / mag.DivBy)).format(".0").toString())
                case _ => continue
            }
            escaped = false
        } else {
            escaped = (ch == r'%')
        }
    }
    return args
}
