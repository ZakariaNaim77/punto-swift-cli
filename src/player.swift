protocol PPlayer {
    init(c: Color)
    mutating func win()
    var score: Int { get }
    var color: Color { get }
    var deck: Deck { get }
    mutating func draw()
    mutating func shuffle()
}

struct Player: PPlayer {
    let color: Color
    private(set) var score: Int
    private(set) var deck: Deck

    init(c: Color) {
        self.color = c
        self.score = 0
        self.deck = Deck(color: c)
    }

    mutating func win() {
        assert(score < 2, "Le score est déjà à 2.")
        score += 1
    }

    mutating func draw() {
        assert(!deck.isEmpty(), "La pioche est vide.")
        deck.draw()
    }

    mutating func shuffle() {
        deck.shuffle()
    }
}
