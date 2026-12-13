protocol PCard {
    init(value: Value, color: Color)
    var color: Color { get }
    var value: Value { get }
}

struct Card: PCard {
    let color: Color
    let value: Value

    init(value: Value, color: Color) {
        self.value = value
        self.color = color
    }
}
