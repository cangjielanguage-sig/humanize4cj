package humanize4cj.english

import std.unittest.*
import std.unittest.testmacro.*

@Test
public func pluarlWordTest() {
    let tests = [
        (2, "hero", "", "heroes"),
        (0, "object", "", "objects"),
        (1, "object", "", "object"),
        (-1, "object", "", "objects"),
        (42, "object", "", "objects"),
        (2, "vax", "vaxen", "vaxen"),

        // special cases
        (2, "index", "", "indices"),

        // ending in a sibilant sound
        (2, "bus", "", "buses"),
        (2, "bush", "", "bushes"),
        (2, "watch", "", "watches"),
        (2, "box", "", "boxes"),

        // ending with 'o' preceded by a consonant
        (2, "hero", "", "heroes"),

        // ending with 'y' preceded by a consonant
        (2, "lady", "", "ladies"),
        (2, "day", "", "days")
    ]
    for (test in tests) {
        let got = pluralWord(test[0], test[1], test[2])
        @Expect(got, test[3])
    }
}

@Test
public func pluralTest() {
    let tests = [
        (1, "object", "", "1 object"),
        (42, "object", "", "42 objects"),
        (1234567, "object", "", "1,234,567 objects")
    ]
    for (test in tests) {
        let got = plural(test[0], test[1], test[2])
        @Expect(got, test[3])
    }
}

@Test
public func wordSeriesTest() {
    let tests = [
        ([""], "and", ""),
        (["foo"], "and", "foo"),
        (["foo", "bar"], "and", "foo and bar"),
        (["foo", "bar", "baz"], "and", "foo, bar and baz"),
        (["foo", "bar", "baz"], "or", "foo, bar or baz")
    ]
    for (test in tests) {
        let got = wordSeries(test[0], test[1])
        @Expect(got, test[2])
    }
}

@Test
public func oxfordWordSeriesTest() {
    let tests = [
        ([""], "and", ""),
        (["foo"], "and", "foo"),
        (["foo", "bar"], "and", "foo and bar"),
        (["foo", "bar", "baz"], "and", "foo, bar, and baz"),
        (["foo", "bar", "baz"], "or", "foo, bar, or baz")
    ]
    for (test in tests) {
        let got = oxfordWordSeriesTest(test[0], test[1])
        @Expect(got, test[2])
    }
}
