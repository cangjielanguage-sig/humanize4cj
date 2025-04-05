package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.math.*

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

/*
func TestFormatFloat(t *testing.T) {
	tests := []TestStruct{
		{"default", "", 12345.6789, "12,345.68"},
		{"#", "#", 12345.6789, "12345.678900000"},
		{"#.", "#.", 12345.6789, "12346"},
		{"#,#", "#,#", 12345.6789, "12345,7"},
		{"#,##", "#,##", 12345.6789, "12345,68"},
		{"#,###", "#,###", 12345.6789, "12345,679"},
		{"#,###.", "#,###.", 12345.6789, "12,346"},
		{"#,###.##", "#,###.##", 12345.6789, "12,345.68"},
		{"#,###.###", "#,###.###", 12345.6789, "12,345.679"},
		{"#,###.####", "#,###.####", 12345.6789, "12,345.6789"},
		{"#.###,######", "#.###,######", 12345.6789, "12.345,678900"},
		{"bug46", "#,###.##", 52746220055.92342, "52,746,220,055.92"},
		{"#\u202f###,##", "#\u202f###,##", 12345.6789, "12 345,68"},

		// special cases
		{"NaN", "#", math.NaN(), "NaN"},
		{"+Inf", "#", math.Inf(1), "Infinity"},
		{"-Inf", "#", math.Inf(-1), "-Infinity"},
		{"signStr <= -0.000000001", "", -0.000000002, "-0.00"},
		{"signStr = 0", "", 0, "0.00"},
		{"Format directive must start with +", "+000", 12345.6789, "+12345.678900000"},
	}

	for _, test := range tests {
		got := FormatFloat(test.format, test.num)
		if got != test.formatted {
			t.Errorf("On %v (%v, %v), got %v, wanted %v",
				test.name, test.format, test.num, got, test.formatted)
		}
	}
	// Test a single integer
	got := FormatInteger("#", 12345)
	if got != "12345.000000000" {
		t.Errorf("On %v (%v, %v), got %v, wanted %v",
			"integerTest", "#", 12345, got, "12345.000000000")
	}
	// Test the things that could panic
	panictests := []TestStruct{
		{"FormatFloat(): invalid positive sign directive", "-", 12345.6789, "12,345.68"},
		{"FormatFloat(): thousands separator directive must be followed by 3 digit-specifiers", "0.01", 12345.6789, "12,345.68"},
	}
	for _, test := range panictests {
		didPanic := false
		var message interface{}
		func() {

			defer func() {
				if message = recover(); message != nil {
					didPanic = true
				}
			}()

			// call the target function
			_ = FormatFloat(test.format, test.num)

		}()
		if didPanic != true {
			t.Errorf("On %v, should have panic and did not.",
				test.name)
		}
	}

}
*/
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
            //TODO:
            //TestStruct("# ###,##", "# ###,##", 12345.6789, "12 345,68"),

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
        [
            TestStruct("FormatFloat(): invalid positive sign directive", "-", 12345.6789, "12,345.68"),
            TestStruct("FormatFloat(): thousands separator directive must be followed by 3 digit-specifiers", "0.01", 12345.6789, "12,345.68")
        ]
    )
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