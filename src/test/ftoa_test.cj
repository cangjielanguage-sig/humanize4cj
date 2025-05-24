package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public func ftoaTest() {
    let t = testList(
        [
            ("200", ftoa(200.0), "200"),
            ("20", ftoa(20.0), "20"),
            ("2", ftoa(2.0), "2"),
            ("2.2", ftoa(2.2), "2.2"),
            ("2.02", ftoa(2.02), "2.02"),
            ("200.02", ftoa(200.02), "200.02")
        ]
    ).validate()
}

@Test
public func ftoaWithDigitsTest() {
    let te = testList(
        [
            ("1.23, 0", ftoaWithDigits(1.23, 0), "1"),
            ("20, 0", ftoaWithDigits(20.0, 0), "20"),
            ("1.23, 1", ftoaWithDigits(1.23, 1), "1.2"),
            ("1.23, 2", ftoaWithDigits(1.23, 2), "1.23"),
            ("1.23, 3", ftoaWithDigits(1.23, 3), "1.23")
        ]
    ).validate()
}

@Test
public func stripTrailingDigitsTest() {
    let tests = [
        ("no decimal point", "12345", 2, "12345"),
        ("decimal point no removal", "123.456", 0, "123.456"),
        ("decimal point partial removal", "123.456", 2, "123.45"),
        ("decimal point full removal", "123.456", 3, "123.456"),
        ("decimal point extra digits", "123.456", 10, "123.456"),
        // 边界测试用例
        ("empty string", "", 3, ""),
        ("only decimal point", ".", 1, "."),
        ("no fractional part", "123.", 2, "123."),
        ("no integer part", ".456", 1, ".4"),
        ("zero digits", "123.456", 0, "123.456"),
        ("negative digits", "123.456", -1, "123.456")
    ]
    for ((name, s, digits, expected) in tests) {
        let stripped = stripTrailingDigits(s, digits)

        // 保持完全相同的验证逻辑
        if (!s.startsWith(stripped)) {
            throw Exception("stripped result ${stripped} is not a prefix of original ${s}")
        }
        if (s.indexOf('.') != None) {
            let a = s.split('.')
            let b = stripped.split('.')
            if (a[0] != b[0]) {
                throw Exception("integer part changed from ${a[0]} to ${b[0]}")
            }
        } else {
            if (stripped != s) {
                throw Exception("string without decimal changed from ${s} to ${stripped}")
            }
        }
    }
}
