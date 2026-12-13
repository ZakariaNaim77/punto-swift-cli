protocol PColor {
    var col: Int { get }
    init(col: Int)
    func isSame(c2: PColor) -> Bool
}

struct Color: PColor {
    let col: Int

    init(col: Int) {
        self.col = col
    }

    func isSame(c2: PColor) -> Bool {
        return self.col == c2.col
    }
}
