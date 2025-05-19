package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.math.numeric.*
import std.math.*

@Test
public func bigCommafsTest() {
    var testList = [
        ("0", bigCommaf(Decimal(0)), "0"),
        ("10.11", bigCommaf(Decimal(10.11)), "10.11"),
        ("100", bigCommaf(Decimal(100)), "100"),
        ("1,000", bigCommaf(Decimal(1000)), "1,000"),
        ("10,000", bigCommaf(Decimal(10000)), "10,000"),
        ("100,000", bigCommaf(Decimal(100000)), "100,000"),
        ("834,142.32", bigCommaf(Decimal(834142.32)), "834,142.32"),
        ("10,000,000", bigCommaf(Decimal(10000000)), "10,000,000"),
        ("10,100,000", bigCommaf(Decimal(10100000)), "10,100,000"),
        ("10,010,000", bigCommaf(Decimal(10010000)), "10,010,000"),
        ("10,001,000", bigCommaf(Decimal(10001000)), "10,001,000"),
        ("123,456,789", bigCommaf(Decimal(123456789)), "123,456,789"),
        ("maxf64", bigCommaf(Decimal(Float64.Max)),
            "179,769,313,486,231,570,814,527,423,731,704,356,798,070,567,525,844,996,598,917,476,803,157,260,780,028,538,760,589,558,632,766,878,171,540,458,953,514,382,464,234,321,326,889,464,182,768,467,546,703,537,516,986,049,910,576,551,282,076,245,490,090,389,328,944,075,868,508,455,133,942,304,583,236,903,222,948,165,808,559,332,123,348,274,797,826,204,144,723,168,738,177,180,919,299,881,250,404,026,184,124,858,368"),
        //TODO
        //("minf64", bigCommaf(Decimal(Float64.MinNormal)), "0"),
        ("-123,456,789", bigCommaf(Decimal(-123456789)), "-123,456,789"),
        ("-10,100,000", bigCommaf(Decimal(-10100000)), "-10,100,000"),
        ("-10,010,000", bigCommaf(Decimal(-10010000)), "-10,010,000"),
        ("-10,001,000", bigCommaf(Decimal(-10001000)), "-10,001,000"),
        ("-10,000,000", bigCommaf(Decimal(-10000000)), "-10,000,000"),
        ("-100,000", bigCommaf(Decimal(-100000)), "-100,000"),
        ("-10,000", bigCommaf(Decimal(-10000)), "-10,000"),
        ("-1,000", bigCommaf(Decimal(-1000)), "-1,000"),
        ("-100.11", bigCommaf(Decimal(-100.11)), "-100.11"),
        ("-10", bigCommaf(Decimal(-10)), "-10")
    ]
    for ((name, result, expected) in testList) {
        @Expect(result, expected)
    }
}
