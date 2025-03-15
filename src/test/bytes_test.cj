package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.time.*

@Test
public func parseBytesTest() {
    let testCases = ArrayList<(String, UInt64)>(
        [
            ("42", 42),
            ("42MB", 42000000),
            ("42MiB", 44040192),
            ("42mb", 42000000),
            ("42mib", 44040192),
            ("42MIB", 44040192),
            ("42 MB", 42000000),
            ("42 MiB", 44040192),
            ("42 mb", 42000000),
            ("42 mib", 44040192),
            ("42 MIB", 44040192),
            ("42.5MB", 42500000),
            ("42.5MiB", 44564480),
            ("42.5 MB", 42500000),
            ("42.5 MiB", 44564480),
            ("42M", 42000000),
            ("42Mi", 44040192),
            ("42m", 42000000),
            ("42mi", 44040192),
            ("42MI", 44040192),
            ("42 M", 42000000),
            ("42 Mi", 44040192),
            ("42 m", 42000000),
            ("42 mi", 44040192),
            ("42 MI", 44040192),
            ("42.5M", 42500000),
            ("42.5Mi", 44564480),
            ("42.5 M", 42500000),
            ("42.5 Mi", 44564480),
            ("1,005.03 MB", 1005030000),
            ("12.5 EB", UInt64(12.5 * Float64(EByte))),
            ("12.5 E", UInt64(12.5 * Float64(EByte))),
            ("12.5 EiB", UInt64(12.5 * Float64(EiByte)))
        ]
    )

    for ((input, exp) in testCases) {
        let got = parseBytes(input)
        @Expect(got,exp)
    }
}

@Test
public func byteErrorsTest() {
    var got: UInt64
    @ExpectThrows(try {
        got = parseBytes("84 JB")
        let _ = parseBytes("")
        got = parseBytes("16 EiB")
    } catch (err: Exception) {
        throw err
    })
}

@Test
public func bytesTest() {
    let testList = ArrayList<(String, String, String)>(
        [
            ("bytes(0)", bytes(0), "0 B"),
            ("bytes(1)", bytes(1), "1 B"),
            ("bytes(803)", bytes(803), "803 B"),
            ("bytes(999)", bytes(999), "999 B"),
            ("bytes(1024)", bytes(1024), "1.0 kB"),
            ("bytes(9999)", bytes(9999), "10 kB"),
            ("bytes(1MB - 1)", bytes(MByte - Byte1), "1000 kB"),
            ("bytes(1MB)", bytes(1024 * 1024), "1.0 MB"),
            ("bytes(1GB - 1K)", bytes(GByte - KByte), "1000 MB"),
            ("bytes(1GB)", bytes(GByte), "1.0 GB"),
            ("bytes(1TB - 1M)", bytes(TByte - MByte), "1000 GB"),
            ("bytes(10MB)", bytes(9999 * 1000), "10 MB"),
            ("bytes(1TB)", bytes(TByte), "1.0 TB"),
            ("bytes(1PB - 1T)", bytes(PByte - TByte), "999 TB"),
            ("bytes(1PB)", bytes(PByte), "1.0 PB"),
            ("bytes(1PB - 1T)", bytes(EByte - PByte), "999 PB"),
            ("bytes(1EB)", bytes(EByte), "1.0 EB"),
            // Overflows.
            // {"bytes(1EB - 1P)", Bytes((KByte*EByte)-PByte), "1023EB"},

            ("bytes(0)", iBytes(0), "0 B"),
            ("bytes(1)", iBytes(1), "1 B"),
            ("bytes(803)", iBytes(803), "803 B"),
            ("bytes(1023)", iBytes(1023), "1023 B"),
            ("bytes(1024)", iBytes(1024), "1.0 KiB"),
            ("bytes(1MB - 1)", iBytes(MiByte - IByte), "1024 KiB"),
            ("bytes(1MB)", iBytes(1024 * 1024), "1.0 MiB"),
            ("bytes(1GB - 1K)", iBytes(GiByte - KiByte), "1024 MiB"),
            ("bytes(1GB)", iBytes(GiByte), "1.0 GiB"),
            ("bytes(1TB - 1M)", iBytes(TiByte - MiByte), "1024 GiB"),
            ("bytes(1TB)", iBytes(TiByte), "1.0 TiB"),
            ("bytes(1PB - 1T)", iBytes(PiByte - TiByte), "1023 TiB"),
            ("bytes(1PB)", iBytes(PiByte), "1.0 PiB"),
            ("bytes(1PB - 1T)", iBytes(EiByte - PiByte), "1023 PiB"),
            ("bytes(1EiB)", iBytes(EiByte), "1.0 EiB"),
            // Overflows.
            // {"bytes(1EB - 1P)", IBytes((KIByte*EIByte)-PiByte), "1023EB"},

            ("bytes(5.5GiB)", iBytes(UInt64(5.5 * Float64(GiByte))), "5.5 GiB"),
            ("bytes(5.5GB)", bytes(UInt64(5.5 * Float64(GByte))), "5.5 GB")
        ]
    )

    for ((name, input, exp) in testList) {
        @Expect(input, exp)
    }
}
