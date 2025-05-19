package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.time.*
import std.math.*

@Test
public func testTime() {
    let now = DateTime.now(timeZone: TimeZone.Local)
    let testList = ArrayList<(String, String, String)>(
        [
            ("now", time(now), "now"),
            ("1 second ago", time(now - Duration.second), "1 second ago"),
            ("12 seconds ago", time(now - 12 * Duration.second), "12 seconds ago"),
            ("30 seconds ago", time(now - 30 * Duration.second), "30 seconds ago"),
            ("45 seconds ago", time(now - 45 * Duration.second), "45 seconds ago"),
            ("1 minute ago", time(now - 63 * Duration.second), "1 minute ago"),
            ("15 minutes ago", time(now - 15 * Duration.minute), "15 minutes ago"),
            ("1 hour ago", time(now - 63 * Duration.minute), "1 hour ago"),
            ("2 hours ago", time(now - 2 * Duration.hour), "2 hours ago"),
            ("21 hours ago", time(now - 21 * Duration.hour), "21 hours ago"),
            ("1 day ago", time(now - 26 * Duration.hour), "1 day ago"),
            ("2 days ago", time(now - 49 * Duration.hour), "2 days ago"),
            ("3 days ago", time(now - 3 * Day), "3 days ago"),
            ("1 week ago (1)", time(now - 7 * Day), "1 week ago"),
            ("1 week ago (2)", time(now - 12 * Day), "1 week ago"),
            ("2 weeks ago", time(now - 15 * Day), "2 weeks ago"),
            ("1 month ago", time(now - 39 * Day), "1 month ago"),
            ("3 months ago", time(now - 99 * Day), "3 months ago"),
            ("1 year ago (1)", time(now - 365 * Day), "1 year ago"),
            ("1 year ago (2)", time(now - 400 * Day), "1 year ago"),
            ("2 years ago (1)", time(now - 548 * Day), "2 years ago"),
            ("2 years ago (2)", time(now - 725 * Day), "2 years ago"),
            ("2 years ago (3)", time(now - 800 * Day), "2 years ago"),
            ("3 years ago", time(now - 3 * Year), "3 years ago"),
            ("long time", time(now - LongTime), "a long while ago")
        ]
    )
    for ((name, got, exp) in testList) {
        @Expect(got, exp)
    }
}

@Test
public func testReltimeOffbyone() {
    let testList = ArrayList<(String, String, String)>(
        [
            ("1w-1", relTime(DateTime.UnixEpoch,
                    DateTime.ofEpoch(second: 7 * 24 * 60 * 60, nanosecond: 0).addNanoseconds(-1), "ago", ""),
                "6 days ago"),
            ("1w±0", relTime(DateTime.UnixEpoch, DateTime.ofEpoch(second: 7 * 24 * 60 * 60, nanosecond: 0), "ago", ""),
                "1 week ago"),
            ("1w+1", relTime(DateTime.UnixEpoch, DateTime.ofEpoch(second: 7 * 24 * 60 * 60, nanosecond: 1), "ago", ""),
                "1 week ago"),
            ("2w-1", relTime(DateTime.UnixEpoch,
                    DateTime.ofEpoch(second: 14 * 24 * 60 * 60, nanosecond: 0).addNanoseconds(-1), "ago", ""),
                "1 week ago"),
            ("2w±0", relTime(DateTime.UnixEpoch, DateTime.ofEpoch(second: 14 * 24 * 60 * 60, nanosecond: 0), "ago", ""),
                "2 weeks ago"),
            ("2w+1", relTime(DateTime.UnixEpoch, DateTime.ofEpoch(second: 14 * 24 * 60 * 60, nanosecond: 1), "ago", ""),
                "2 weeks ago")
        ]
    )
    for ((name, got, exp) in testList) {
        @Expect(got, exp)
    }
}

@Test
public func testFuture() {
    // Add a little time so that these things properly line up in
    // the future.
    let now = DateTime.now(timeZone: TimeZone.Local).addNanoseconds(250_000_000)
    let testList = ArrayList<(String, String, String)>(
        [
            ("now", time(now), "now"),
            ("1 second from now", time(now + Duration.second), "1 second from now"),
            ("12 seconds from now", time(now + 12 * Duration.second), "12 seconds from now"),
            ("30 seconds from now", time(now + 30 * Duration.second), "30 seconds from now"),
            ("45 seconds from now", time(now + 45 * Duration.second), "45 seconds from now"),
            ("15 minutes from now", time(now + 15 * Duration.minute), "15 minutes from now"),
            ("2 hours from now", time(now + 2 * Duration.hour), "2 hours from now"),
            ("21 hours from now", time(now + 21 * Duration.hour), "21 hours from now"),
            ("1 day from now", time(now + 26 * Duration.hour), "1 day from now"),
            ("2 days from now", time(now + 49 * Duration.hour), "2 days from now"),
            ("3 days from now", time(now + 3 * Day), "3 days from now"),
            ("1 week from now (1)", time(now + 7 * Day), "1 week from now"),
            ("1 week from now (2)", time(now + 12 * Day), "1 week from now"),
            ("2 weeks from now", time(now + 15 * Day), "2 weeks from now"),
            ("1 month from now", time(now + 30 * Day), "1 month from now"),
            ("1 year from now", time(now + 365 * Day), "1 year from now"),
            ("2 years from now", time(now + 2 * Year), "2 years from now"),
            ("a while from now", time(now + LongTime), "a long while from now")
        ]
    )
    for ((name, got, exp) in testList) {
        @Expect(got, exp)
    }
}

@Test
public func testCustomRelTime() {
    let now = DateTime.now(timeZone: TimeZone.Local).addNanoseconds(250_000_000)
    let magnitudes = ArrayList<RelTimeMagnitude>(
        [
            RelTimeMagnitude(Duration.second, "now", Duration.second),
            RelTimeMagnitude(2 * Duration.second, "1 second %s", Duration.second),
            RelTimeMagnitude(Duration.minute, "%d seconds %s", Duration.second),
            RelTimeMagnitude(Day - Duration.second, "%d minutes %s", Duration.minute),
            RelTimeMagnitude(Day, "%d hours %s", Duration.hour),
            RelTimeMagnitude(2 * Day, "1 day %s", Duration.day),
            RelTimeMagnitude(Week, "%d days %s", Duration.day),
            RelTimeMagnitude(2 * Week, "1 week %s", Duration.day),
            RelTimeMagnitude(6 * Month1, "%d weeks %s", Week),
            RelTimeMagnitude(Year, "%d months %s", Month1)
        ]
    )
    let customRelTime = {then: DateTime => customRelTime(then, DateTime.now(), "ago", "from now", magnitudes)}
    let testList = ArrayList<(String, String, String)>(
        [
            ("now", customRelTime(now), "now"),
            ("1 second from now", customRelTime(now + Duration.second), "1 second from now"),
            ("12 seconds from now", customRelTime(now + 12 * Duration.second), "12 seconds from now"),
            ("30 seconds from now", customRelTime(now + 30 * Duration.second), "30 seconds from now"),
            ("45 seconds from now", customRelTime(now + 45 * Duration.second), "45 seconds from now"),
            ("15 minutes from now", customRelTime(now + 15 * Duration.minute), "15 minutes from now"),
            ("2 hours from now", customRelTime(now + 2 * Duration.hour), "120 minutes from now"),
            ("21 hours from now", customRelTime(now + 21 * Duration.hour), "1260 minutes from now"),
            ("1 day from now", customRelTime(now + 26 * Duration.hour), "1 day from now"),
            ("2 days from now", customRelTime(now + 49 * Duration.hour), "2 days from now"),
            ("3 days from now", customRelTime(now + 3 * Day), "3 days from now"),
            ("1 week from now (1)", customRelTime(now + 7 * Day), "1 week from now"),
            ("1 week from now (2)", customRelTime(now + 12 * Day), "1 week from now"),
            ("2 weeks from now", customRelTime(now + 15 * Day), "2 weeks from now"),
            ("1 month from now", customRelTime(now + 30 * Day), "4 weeks from now"),
            ("6 months from now", customRelTime(now + 6 * Month1 - Duration.second), "25 weeks from now"),
            ("1 year from now", customRelTime(now + 365 * Day), "12 months from now"),
            ("2 years from now", customRelTime(now + 2 * Year), "24 months from now"),
            ("a while from now", customRelTime(now + LongTime), "444 months from now")
        ]
    )
    for ((name, got, exp) in testList) {
        @Expect(got, exp)
    }
}
