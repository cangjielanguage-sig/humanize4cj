package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

public class testStruct {
    let name: String
    let got: String
    let exp: String

    init(name: String, got: String, exp: String) {
        this.name = name
        this.got = got
        this.exp = exp
    }
}

public class testList {
    let tests: ArrayList<testStruct>
    init() {
        this.tests = ArrayList<testStruct>()
    }
}

public func validate(t: testList) {
    for (test in t.tests) {
        if (test.got != test.exp) {
            @Expect(test.got, test.exp)
        }
    }
}
