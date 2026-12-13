protocol PDeck {
    init(color: PColor)
    func isEmpty() -> Bool
    func topCard() -> PCard
    mutating func draw()
    mutating func shuffle()
}

struct Deck: PDeck {
    private var cards: [PCard?]
    private var nbCartes: Int = 0
    private let deckColor: PColor
    private let sizeMax = 18

    init(color: PColor) {
        self.deckColor = color
        self.cards = Array(repeating: nil, count: sizeMax)
        self.shuffle()
    }

    func isEmpty() -> Bool {
        return nbCartes == 0
    }

    func topCard() -> PCard {
        return cards[nbCartes - 1]!
    }

    mutating func draw() {
        if nbCartes > 0 {
            nbCartes -= 1
        }
    }

    mutating func shuffle() {
        self.nbCartes = sizeMax
        var index = 0

        for val in 1...9 {
            for _ in 0..<2 {
                let v = Value(val: val)
                let cleanColor = Color(col: self.deckColor.col)
                self.cards[index] = Card(value: v, color: cleanColor)
                index += 1
            }
        }

        // Fisher-Yates shuffle
        for i in stride(from: sizeMax - 1, through: 1, by: -1) {
            let j = Int.random(in: 0...i)
            if i != j {
                let tempCard = self.cards[i]
                self.cards[i] = self.cards[j]
                self.cards[j] = tempCard
            }
        }
    }
}
