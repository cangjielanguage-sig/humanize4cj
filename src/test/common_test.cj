package humanize4cj.test

import humanize4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

/*
type testList []struct {
name, got, exp string
}*/
public struct testList {
    let list: Array<(String, String, String)>

    public init(list: Array<(String, String, String)>) {
        this.list = list
    }

    public func validate() {
        for (test in list) {
            @Expect(test[1], test[2])
        }
    }
}
