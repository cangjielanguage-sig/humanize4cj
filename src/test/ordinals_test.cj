package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public func ordinalsTest() {
    let t = testList(
        [
            ("0", ordinal(0), "0th"),
            ("1", ordinal(1), "1st"),
            ("2", ordinal(2), "2nd"),
            ("3", ordinal(3), "3rd"),
            ("4", ordinal(4), "4th"),
            ("10", ordinal(10), "10th"),
            ("11", ordinal(11), "11th"),
            ("12", ordinal(12), "12th"),
            ("13", ordinal(13), "13th"),
            ("21", ordinal(21), "21st"),
            ("32", ordinal(32), "32nd"),
            ("43", ordinal(43), "43rd"),
            ("101", ordinal(101), "101st"),
            ("102", ordinal(102), "102nd"),
            ("103", ordinal(103), "103rd"),
            ("211", ordinal(211), "211th"),
            ("212", ordinal(212), "212th"),
            ("213", ordinal(213), "213th")
        ]
    ).validate()
}
