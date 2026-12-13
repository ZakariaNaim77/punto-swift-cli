protocol PGame {
    init(p1: PPlayer, p2: PPlayer)
    func player(n: Int) -> PPlayer
    mutating func handleEndOfRound(round: PRound)
    func isGameFinished() -> Bool
}

struct Game: PGame {
    private var p1: PPlayer
    private var p2: PPlayer

    init(p1: PPlayer, p2: PPlayer) {
        self.p1 = p1
        self.p2 = p2
    }

    func player(n: Int) -> PPlayer {
        if n == 1 {
            return p1
        } else if n == 2 {
            return p2
        } else {
            fatalError("Erreur: Le numéro du joueur doit être 1 ou 2.")
        }
    }

    mutating func handleEndOfRound(round: PRound) {
        let winnerId = round.winningPlayer()
        if winnerId == 1 {
            p1.win()
        } else if winnerId == 2 {
            p2.win()
        }
    }

    func isGameFinished() -> Bool {
        return p1.score >= 2 || p2.score >= 2
    }
}
