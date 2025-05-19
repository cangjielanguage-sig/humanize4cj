package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.math.numeric.*
import std.collection.*
import std.format.*

@Test
public func bigByteParsingTest() {
    let testCases = ArrayList<(String, BigInt)>(
        [
            ("42", BigInt(42)),
            ("42MB", BigInt(42000000)),
            ("42MiB", BigInt(44040192)),
            ("42mb", BigInt(42000000)),
            ("42mib", BigInt(44040192)),
            ("42MIB", BigInt(44040192)),
            ("42 MB", BigInt(42000000)),
            ("42 MiB", BigInt(44040192)),
            ("42 mb", BigInt(42000000)),
            ("42 mib", BigInt(44040192)),
            ("42 MIB", BigInt(44040192)),
            ("42.5MiB", BigInt(44564480)),
            ("42.5 MB", BigInt(42500000)),
            ("42.5 MiB", BigInt(44564480)),
            // No need to say B
            ("42M", BigInt(42000000)),
            ("42Mi", BigInt(44040192)),
            ("42m", BigInt(42000000)),
            ("42mi", BigInt(44040192)),
            ("42MI", BigInt(44040192)),
            ("42 M", BigInt(42000000)),
            ("42 Mi", BigInt(44040192)),
            ("42 m", BigInt(42000000)),
            ("42 mi", BigInt(44040192)),
            ("42 MI", BigInt(44040192)),
            ("42.5M", BigInt(42500000)),
            ("42.5Mi", BigInt(44564480)),
            ("42.5 M", BigInt(42500000)),
            ("42.5 Mi", BigInt(44564480))
        ]
    )

    for ((input, exp) in testCases) {
        let got = parseBigBytes(input)
        @Expect(got, exp)
    }
}

@Test
public func bigByteErrorsTest() {
    var got: BigInt
    @ExpectThrows(try {
        got = parseBigBytes("84 JB")
        let _ = parseBigBytes("")
        got = parseBigBytes("16 EiB")
    } catch (err: Exception) {
        throw err
    })
}

public func bbyte(input: UInt64): String {
    return bigBytes(Decimal(input))
}

public func bibyte(input: UInt64): String {
    return bigIBytes(Decimal(input))
}

@Test
public func bigBytesTest() {
    let testList = ArrayList<(String, String, String)>(
        [
            ("bytes(0)", bbyte(0), "0 B"),
            ("bytes(1)", bbyte(1), "1 B"),
            ("bytes(803)", bbyte(803), "803 B"),
            ("bytes(999)", bbyte(999), "999 B"),
            ("bytes(1024)", bbyte(1024), "1.0 kB"),
            ("bytes(1MB - 1)", bbyte(MByte - Byte1), "1000 kB"),
            ("bytes(1MB)", bbyte(1024 * 1024), "1.0 MB"),
            ("bytes(1GB - 1K)", bbyte(GByte - KByte), "1000 MB"),
            ("bytes(1GB)", bbyte(GByte), "1.0 GB"),
            ("bytes(1TB - 1M)", bbyte(TByte - MByte), "1000 GB"),
            ("bytes(1TB)", bbyte(TByte), "1.0 TB"),
            ("bytes(1PB - 1T)", bbyte(PByte - TByte), "999 TB"),
            ("bytes(1PB)", bbyte(PByte), "1.0 PB"),
            ("bytes(1PB - 1T)", bbyte(EByte - PByte), "999 PB"),
            ("bytes(1EB)", bbyte(EByte), "1.0 EB"),
            // Overflows.
            // {"bytes(1EB - 1P)", Bytes((KByte*EByte)-PByte), "1023EB"},

            ("bytes(0)", bibyte(0), "0 B"),
            ("bytes(1)", bibyte(1), "1 B"),
            ("bytes(803)", bibyte(803), "803 B"),
            ("bytes(1023)", bibyte(1023), "1023 B"),
            ("bytes(1024)", bibyte(1024), "1.0 KiB"),
            ("bytes(1MB - 1)", bibyte(MiByte - IByte), "1024 KiB"),
            ("bytes(1MB)", bibyte(1024 * 1024), "1.0 MiB"),
            ("bytes(1GB - 1K)", bibyte(GiByte - KiByte), "1024 MiB"),
            ("bytes(1GB)", bibyte(GiByte), "1.0 GiB"),
            ("bytes(1TB - 1M)", bibyte(TiByte - MiByte), "1024 GiB"),
            ("bytes(1TB)", bibyte(TiByte), "1.0 TiB"),
            ("bytes(1PB - 1T)", bibyte(PiByte - TiByte), "1023 TiB"),
            ("bytes(1PB)", bibyte(PiByte), "1.0 PiB"),
            ("bytes(1PB - 1T)", bibyte(EiByte - PiByte), "1023 PiB"),
            ("bytes(1EiB)", bibyte(EiByte), "1.0 EiB"),
            // Overflows.
            // {"bytes(1EB - 1P)", IBytes((KIByte*EIByte)-PiByte), "1023EB"},

            ("bytes(5.5GiB)", bibyte(UInt64(5.5 * Float64(GiByte))), "5.5 GiB"),
            ("bytes(5.5GB)", bbyte(UInt64(5.5 * Float64(GByte))), "5.5 GB")
        ]
    )
    for ((name, got, exp) in testList) {
        @Expect(got, exp)
    }
}

@Test
public func veryBigBytesTest() {
    let b = Decimal("15347691069326346944512")
    var s = bigBytes(b)
    @Expect(s, "15 ZB")
    s = bigIBytes(b)
    @Expect(s, "13 ZiB")

    let b2 = Decimal("15716035654990179271180288")
    s = bigBytes(b2)
    @Expect(s, "16 YB")
    s = bigIBytes(b2)
    @Expect(s, "13 YiB")
}

@Test
public func veryVeryBigBytesTest() {
    let b = Decimal("16093220510709943573688614912")
    var s = bigBytes(b)
    @Expect(s, "16 RB")
    s = bigIBytes(b)
    @Expect(s, "13 RiB")
}

@Test
public func parseVeryBigTest() {
    let testCases = ArrayList<(String, String)>(
        [
            ("16 ZB", "16000000000000000000000"),
            ("16 ZiB", "18889465931478580854784"),
            ("16.5 ZB", "16500000000000000000000"),
            ("16.5 ZiB", "19479761741837286506496"),
            ("16 Z", "16000000000000000000000"),
            ("16 Zi", "18889465931478580854784"),
            ("16.5 Z", "16500000000000000000000"),
            ("16.5 Zi", "19479761741837286506496"),
            ("16 YB", "16000000000000000000000000"),
            ("16 YiB", "19342813113834066795298816"),
            ("16.5 YB", "16500000000000000000000000"),
            ("16.5 YiB", "19947276023641381382651904"),
            ("16 Y", "16000000000000000000000000"),
            ("16 Yi", "19342813113834066795298816"),
            ("16.5 Y", "16500000000000000000000000"),
            ("16.5 Yi", "19947276023641381382651904")
        ]
    )
    for ((input, exp) in testCases) {
        let got = parseBigBytes(input)
        @Expect(got.toString(), exp)
    }
}
