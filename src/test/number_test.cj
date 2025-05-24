package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.math.*
import encoding.json.*
import std.convert.*

class TestStruct {
    let name: String
    let format: String
    let num: Float64
    let formatted: String

    init(name: String, format: String, num: Float64, formatted: String) {
        this.name = name
        this.format = format
        this.num = num
        this.formatted = formatted
    }
}

@Test
public func floatFormatTest() {
    let testList = ArrayList<TestStruct>(
        [
            TestStruct("default", "", 12345.6789, "12,345.68"),
            TestStruct("#", "#", 12345.6789, "12345.678900000"),
            TestStruct("#.", "#.", 12345.6789, "12346"),
            TestStruct("#,#", "#,#", 12345.6789, "12345,7"),
            TestStruct("#,##", "#,##", 12345.6789, "12345,68"),
            TestStruct("#,###", "#,###", 12345.6789, "12345,679"),
            TestStruct("#,###.", "#,###.", 12345.6789, "12,346"),
            TestStruct("#,###.##", "#,###.##", 12345.6789, "12,345.68"),
            TestStruct("#,###.###", "#,###.###", 12345.6789, "12,345.679"),
            TestStruct("#,###.####", "#,###.####", 12345.6789, "12,345.6789"),
            TestStruct("#.###,######", "#.###,######", 12345.6789, "12.345,678900"),
            TestStruct("bug46", "#,###.##", 52746220055.92342, "52,746,220,055.92"),
            TestStruct("#\u{202f}###,##", "#\u{202f}###,##", 12345.6789, "12 345,68"),

            // special cases
            TestStruct("NaN", "#", Float64.NaN, "NaN"),
            TestStruct("+Inf", "#", Float64.Inf, "Infinity"),
            TestStruct("-Inf", "#", -Float64.Inf, "-Infinity"),
            TestStruct("signStr <= -0.000000001", "", -0.000000002, "-0.00"),
            TestStruct("signStr = 0", "", 0.0, "0.00"),
            TestStruct("Format directive must start with +", "+000", 12345.6789, "+12345.678900000")
        ]
    )
    for (test in testList) {
        let got = formatFloat(test.format, test.num)
        @Expect(got, test.formatted)
    }

    // Test a single integer
    let got = formatFloat("#", 12345.0)
    @Expect(got, "12345.000000000")

    // Test the things that could panic
    let panictests = ArrayList<TestStruct>(
        [TestStruct("FormatFloat(): invalid positive sign directive", "-", 12345.6789, "12,345.68"),
            TestStruct("FormatFloat(): thousands separator directive must be followed by 3 digit-specifiers", "0.01",
            12345.6789, "12,345.68")])
    for (test in panictests) {
        var didPanic = false
        var message: Any
        try {
            // call the target function
            _ = formatFloat(test.format, test.num)
        } catch (err: Exception) {
            message = err
            didPanic = true
        }
        @Expect(didPanic, true)
    }
}
