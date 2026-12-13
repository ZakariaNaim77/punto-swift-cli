protocol PRound {
    init(p1: PPlayer, p2: PPlayer)
    func whichTurn() -> Int
    mutating func makeMove(pc: PlacedCard)
    func isRoundFinished() -> Bool
    func winningPlayer() -> Int
}

struct Round: PRound {
    private var player1: PPlayer
    private var player2: PPlayer
    private var turn: Int
    private var moveCount: Int

    var currentPlacedCard: PlacedCard?

    init(p1: PPlayer, p2: PPlayer) {
        self.player1 = p1
        self.player2 = p2
        self.turn = 1
        self.moveCount = 0
        self.currentPlacedCard = nil
    }

    func whichTurn() -> Int {
        return self.turn
    }

    mutating func makeMove(pc: PlacedCard) {
        self.currentPlacedCard = pc
        self.moveCount += 1
        self.turn = (self.turn == 1) ? 2 : 1
    }

    func winningPlayer() -> Int {
        guard let pc = currentPlacedCard else {
            return 0
        }

        if pc.isAligned() {
            let winnerColor = pc.card.color
            if winnerColor.isSame(c2: player1.color) {
                return 1
            } else if winnerColor.isSame(c2: player2.color) {
                return 2
            }
        }
        return 0
    }

    func isRoundFinished() -> Bool {
        if winningPlayer() != 0 {
            return true
        }
        if moveCount >= 36 || (player1.deck.isEmpty() && player2.deck.isEmpty()) {
            return true
        }
        return false
    }
}
