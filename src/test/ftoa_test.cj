package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public func ftoaTest() {
    var testList = [
        ("200", ftoa(200.0), "200"),
        ("20", ftoa(20.0), "20"),
        ("2", ftoa(2.0), "2"),
        ("2.2", ftoa(2.2), "2.2"),
        ("2.02", ftoa(2.02), "2.02"),
        ("200.02", ftoa(200.02), "200.02")
    ]

    for ((name, result, expected) in testList) {
        @Expect(result, expected)
    }
}

@Test
public func ftoaWithDigitsTest() {
    var testList = [
        ("1.23, 0", ftoaWithDigits(1.23, 0), "1"),
        ("20, 0", ftoaWithDigits(20.0, 0), "20"),
        ("1.23, 1", ftoaWithDigits(1.23, 1), "1.2"),
        ("1.23, 2", ftoaWithDigits(1.23, 2), "1.23"),
        ("1.23, 3", ftoaWithDigits(1.23, 3), "1.23")
    ]

    for ((name, result, expected) in testList) {
        @Expect(result, expected)
    }
}

/*
func TestStripTrailingDigits(t *testing.T) {
	err := quick.Check(func(s string, digits int) bool {
		stripped := stripTrailingDigits(s, digits)

		// A stripped string will always be a prefix of its original string
		if !strings.HasPrefix(s, stripped) {
			return false
		}

		if strings.ContainsRune(s, '.') {
			// If there is a dot, the part on the left of the dot will never change
			a := strings.Split(s, ".")
			b := strings.Split(stripped, ".")
			if a[0] != b[0] {
				return false
			}
		} else {
			// If there's no dot in the input, the output will always be the same as the input.
			if stripped != s {
				return false
			}
		}

		return true
	}, &quick.Config{
		MaxCount: 10000,
		Values: func(v []reflect.Value, r *rand.Rand) {
			rdigs := func(n int) string {
				digs := []rune{'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'}
				var rv []rune
				for i := 0; i < n; i++ {
					rv = append(rv, digs[r.Intn(len(digs))])
				}
				return string(rv)
			}

			ls := r.Intn(20)
			rs := r.Intn(20)
			jc := "."
			if rs == 0 {
				jc = ""
			}
			s := rdigs(ls) + jc + rdigs(rs)
			digits := r.Intn(len(s) + 1)

			v[0] = reflect.ValueOf(s)
			v[1] = reflect.ValueOf(digits)
		},
	})

	if err != nil {
		t.Error(err)
	}
}
*/
//TODO
@Test[s in random(), digits in random()]
public func stripTrailingDigitsTest(s: String, digits: Int) {
	func tmp(s: String, digits: Int) {
		var stripped = stripTrailingDigits(s, digits)

		// A stripped string will always be a prefix of its original string
		if (!s.startsWith(stripped)) {
			return false
		}

		if (s.contains(".")) {
			// If there is a dot, the part on the left of the dot will never change
			var a = s.split(".")
			var b = stripped.split(".")
			if (a[0] != b[0]) {
				return false
			}
		} else {
			// If there's no dot in the input, the output will always be the same as the input.
			if (stripped != s) {
				return false
			}
		}
		return true
	}
	/*
		for (i in 0..10000) {
		@Expect(tmp(s, digits), true)
	}
	*/
}
