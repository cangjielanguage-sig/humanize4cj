package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.math.*

class test {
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

@Test
public func siTest() {
	let tests = [
		test("e-30", 1e-30, "1 qF"),
		test("e-27", 1e-27, "1 rF"),
		test("e-24", 1e-24, "1 yF"),
		test("e-21", 1e-21, "1 zF"),
		test("e-18", 1e-18, "1 aF"),
		test("e-15", 1e-15, "1 fF"),
		test("e-12", 1e-12, "1 pF"),
		test("e-12", 2.2345e-12, "2.2345 pF"),
		test("e-12", 2.23e-12, "2.23 pF"),
		test("e-11", 2.23e-11, "22.3 pF"),
		test("e-10", 2.2e-10, "220 pF"),
		test("e-9", 2.2e-9, "2.2 nF"),
		test("e-8", 2.2e-8, "22 nF"),
		test("e-7", 2.2e-7, "220 nF"),
		//TODO
		test("e-6", 1e-6, "1 uF"),
		test("e-5", 2.2e-5, "22 uF"),
		test("e-4", 2.2e-4, "220 uF"),
		test("e-3", 2.2e-3, "2.2 mF"),
		test("e-2", 2.2e-2, "22 mF"),
		test("e-1", 2.2e-1, "220 mF"),
		test("e+0", 2.2e-0, "2.2 F"),
		test("e+0", 2.2, "2.2 F"),
		test("0", 0.0, "0 F"),
		test("e+1", 22.0, "22 F"),
		test("e+2", 2.2e2, "220 F"),
		test("e+2", 220.0, "220 F"),
		test("e+3", 2.2e3, "2.2 kF"),
		test("e+3", 2200.0, "2.2 kF"),
		test("e+4", 2.2e4, "22 kF"),
		test("e+4", 22000.0, "22 kF"),
		test("e+5", 2.2e5, "220 kF"),
		test("e+6", 2.2e6, "2.2 MF"),
		test("e+6", 1e6, "1 MF"),
		test("e+7", 2.2e7, "22 MF"),
		test("e+8", 2.2e8, "220 MF"),
		test("e+9", 2.2e9, "2.2 GF"),
		test("e+10", 2.2e10, "22 GF"),
		test("e+11", 2.2e11, "220 GF"),
		test("e+12", 2.2e12, "2.2 TF"),
		test("e+15", 2.2e15, "2.2 PF"),
		test("e+18", 2.2e18, "2.2 EF"),
		test("e+21", 2.2e21, "2.2 ZF"),
		test("e+24", 2.2e24, "2.2 YF"),
		test("e+27", 2.2e27, "2.2 RF"),
		test("e+30", 2.2e30, "2.2 QF"),

		// special case
		test("1F", 1000.0 * 1000.0, "1 MF"),
		test("1F", 1e6, "1 MF"),

		// negative number
		test("-100 F", -100.0, "-100 F")
	]

	for (t in tests) {
		let got = si(t.num, "F")
		if (got != t.formatted) {
			throw Exception("On ${t.name} (${t.num}), got ${got}, wanted ${t.formatted}")
		}

		var gotf: Float64
		var gotu: String
		try {
			(gotf, gotu) = parseSI(t.formatted)
		} catch (e: Exception) {
			throw e
		}

		if (abs(1.0 - (gotf / t.num)) > 0.01) {
			throw Exception("On ${t.name} (${t.formatted}), got ${gotf}, wanted ${t.num} (±${abs(1.0 - (gotf / t.num))})")
		}

		if (gotu != "F") {
			throw Exception("On ${t.name} (${t.formatted}), expected unit F, got ${gotu}")
		}

		// Parse error
		@ExpectThrows(try {
			(gotf, gotu) = parseSI("x1.21JW") // 1.21 jigga whats
		} catch (e: Exception) {
			throw Exception("Expected error on x1.21JW, got ${gotf} ${gotu}")
		})
	}
}

/*
func TestSIWithDigits(t *testing.T) {
	tests := []struct {
		name      string
		num       float64
		digits    int
		formatted string
	}{
		{"e-12", 2.234e-12, 0, "2 pF"},
		{"e-12", 2.234e-12, 1, "2.2 pF"},
		{"e-12", 2.234e-12, 2, "2.23 pF"},
		{"e-12", 2.234e-12, 3, "2.234 pF"},
		{"e-12", 2.234e-12, 4, "2.234 pF"},
	}

	for _, test := range tests {
		got := SIWithDigits(test.num, test.digits, "F")
		if got != test.formatted {
			t.Errorf("On %v (%v), got %v, wanted %v",
				test.name, test.num, got, test.formatted)
		}
	}
}

// There was a report that zeroes were being truncated incorrectly
func TestBug106(t *testing.T) {
	tests := []struct{
		in float64
		want string
	}{
		{20.0, "20 U"},
		{200.0, "200 U"},
	}

	for _, test := range tests {
		if got :=SIWithDigits(test.in, 0, "U") ;  got != test.want {
			t.Errorf("on %f got %v, want %v", test.in, got, test.want);
		}
	}
}
*/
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
		if (got != t.formatted) {
			throw Exception("On ${t.name} (${t.num}), got ${got}, wanted ${t.formatted}")
		}
	}
}

@Test
public func bug106Test() {
	let tests = [
		test("20.0", 20.0, "20 U"),
		test("200.0", 200.0, "200 U")
	]

	for (t in tests) {
		let got = siWithDigits(t.num, 0, "U")
		if (got != t.formatted) {
			throw Exception("On ${t.name} (${t.num}), got ${got}, wanted ${t.formatted}")
		}
	}
}
