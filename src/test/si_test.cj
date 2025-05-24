package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.math.*

class test0 {
    let name: String
    let num: Float64
    let formatted: String

    init(name: String, num: Float64, formatted: String) {
        this.name = name
        this.num = num
        this.formatted = formatted
    }
}

class test1 {
    let name: String
    let num: Float64
    let digits: Int
    let formatted: String

    init(name: String, num: Float64, digits: Int, formatted: String) {
        this.name = name
        this.num = num
        this.digits = digits
        this.formatted = formatted
    }
}

class test2 {
    let input: Float64
    let want: String

    init(input: Float64, want: String) {
        this.input = input
        this.want = want
    }
}

@Test
public func siTest() {
    let tests = [
        test0("e-30", 1e-30, "1 qF"),
        test0("e-27", 1e-27, "1 rF"),
        test0("e-24", 1e-24, "1 yF"),
        test0("e-21", 1e-21, "1 zF"),
        test0("e-18", 1e-18, "1 aF"),
        test0("e-15", 1e-15, "1 fF"),
        test0("e-12", 1e-12, "1 pF"),
        test0("e-12", 2.2345e-12, "2.2345 pF"),
        test0("e-12", 2.23e-12, "2.23 pF"),
        test0("e-11", 2.23e-11, "22.3 pF"),
        test0("e-10", 2.2e-10, "220 pF"),
        test0("e-9", 2.2e-9, "2.2 nF"),
        test0("e-8", 2.2e-8, "22 nF"),
        test0("e-7", 2.2e-7, "220 nF"),
        test0("e-6", 1e-6, "1 μF"),
        test0("e-5", 2.2e-5, "22 μF"),
        test0("e-4", 2.2e-4, "220 μF"),
        test0("e-3", 2.2e-3, "2.2 mF"),
        test0("e-2", 2.2e-2, "22 mF"),
        test0("e-1", 2.2e-1, "220 mF"),
        test0("e+0", 2.2e-0, "2.2 F"),
        test0("e+0", 2.2, "2.2 F"),
        test0("0", 0.0, "0 F"),
        test0("e+1", 22.0, "22 F"),
        test0("e+2", 2.2e2, "220 F"),
        test0("e+2", 220.0, "220 F"),
        test0("e+3", 2.2e3, "2.2 kF"),
        test0("e+3", 2200.0, "2.2 kF"),
        test0("e+4", 2.2e4, "22 kF"),
        test0("e+4", 22000.0, "22 kF"),
        test0("e+5", 2.2e5, "220 kF"),
        test0("e+6", 2.2e6, "2.2 MF"),
        test0("e+6", 1e6, "1 MF"),
        test0("e+7", 2.2e7, "22 MF"),
        test0("e+8", 2.2e8, "220 MF"),
        test0("e+9", 2.2e9, "2.2 GF"),
        test0("e+10", 2.2e10, "22 GF"),
        test0("e+11", 2.2e11, "220 GF"),
        test0("e+12", 2.2e12, "2.2 TF"),
        test0("e+15", 2.2e15, "2.2 PF"),
        test0("e+18", 2.2e18, "2.2 EF"),
        test0("e+21", 2.2e21, "2.2 ZF"),
        test0("e+24", 2.2e24, "2.2 YF"),
        test0("e+27", 2.2e27, "2.2 RF"),
        test0("e+30", 2.2e30, "2.2 QF"),

        // special case
        test0("1F", 1000.0 * 1000.0, "1 MF"),
        test0("1F", 1e6, "1 MF"),

        // negative number
        test0("-100 F", -100.0, "-100 F")
    ]

    for (t in tests) {
        let got = si(t.num, "F")
        @Expect(got, t.formatted)

        var gotf: Float64
        var gotu: String
        try {
            (gotf, gotu) = parseSI(t.formatted)
        } catch (e: Exception) {
            throw e
        }

        if (abs(1.0 - (gotf / t.num)) > 0.01) {
            throw Exception(
                "On ${t.name} (${t.formatted}), got ${gotf}, wanted ${t.num} (±${abs(1.0 - (gotf / t.num))})")
        }
        if (gotu != "F") {
            throw Exception("On ${t.name} (${t.formatted}), expected unit F, got ${gotu}")
        }
    }

    // Parse error
    var gotf: Float64
    var gotu: String
    @ExpectThrows(try {
		(gotf, gotu) = parseSI("x1.21JW") // 1.21 jigga whats
    } catch (e: Exception) {
        throw e
	})
}

@Test
public func siWithDigitsTest() {
    let tests = [
        test1("e-12", 2.234e-12, 0, "2 pF"),
        test1("e-12", 2.234e-12, 1, "2.2 pF"),
        test1("e-12", 2.234e-12, 2, "2.23 pF"),
        test1("e-12", 2.234e-12, 3, "2.234 pF"),
        test1("e-12", 2.234e-12, 4, "2.234 pF")
    ]

    for (t in tests) {
        let got = siWithDigits(t.num, t.digits, "F")
        @Expect(got, t.formatted)
    }
}

@Test
public func bug106Test() {
    let tests = [test2(20.0, "20 U"), test2(200.0, "200 U")]

    for (t in tests) {
        let got = siWithDigits(t.input, 0, "U")
        @Expect(got, t.want)
    }
}
