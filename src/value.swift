protocol PValue {
    var val: Int { get }
    init(val: Int)
    func value() -> Int
    func isGreaterThan(val2: PValue) -> Bool
}

struct Value: PValue {
    let val: Int

    init(val: Int) {
        if val < 1 {
            self.val = 1
        } else if val > 9 {
            self.val = 9
        } else {
            self.val = val
        }
    }

    func value() -> Int {
        return self.val
    }

    func isGreaterThan(val2: PValue) -> Bool {
        return self.val > val2.val
    }
}
