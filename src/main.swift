func directionOffset(_ dir: Int) -> (dx: Int, dy: Int) {
    switch dir {
    case 1: return (-1, -1)
    case 2: return (0, -1)
    case 3: return (1, -1)
    case 4: return (-1, 0)
    case 6: return (1, 0)
    case 7: return (-1, 1)
    case 8: return (0, 1)
    case 9: return (1, 1)
    default: return (0, 0)
    }
}

let color1 = Color(col: 1)
let color2 = Color(col: 2)

var player1 = Player(c: color1)
var player2 = Player(c: color2)
var game = Game(p1: player1, p2: player2)

var interface = UI()
interface.titre()

while !game.isGameFinished() {
    interface.Score(p1: player1, p2: player2)
    print(">>> DÉBUT D'UNE NOUVELLE MANCHE <<<")

    player1.shuffle()
    player2.shuffle()

    var round = Round(p1: player1, p2: player2)

    let firstCardProto = player1.deck.topCard()
    player1.draw()

    let fCard = Card(value: firstCardProto.value, color: firstCardProto.color)
    var placedCard = PlacedCard(c: fCard)

    var visualBoard: [String: String] = [:]
    visualBoard["0,0"] = "C\(fCard.color.col) V\(fCard.value.val)"

    var cursorX = 0
    var cursorY = 0

    round.makeMove(pc: placedCard)
    print("Départ : Joueur 1 pose la première carte au centre.")

    var roundIsOver = false

    while !roundIsOver {
        interface.Plateau(plateauVisuel: visualBoard, curseur: (cursorX, cursorY))

        let turn = round.whichTurn()
        let activePlayer = (turn == 1) ? player1 : player2

        print("\n--- Tour du JOUEUR \(turn) ---")

        if activePlayer.deck.isEmpty() {
            print("Pioche vide ! Fin de la manche.")
            roundIsOver = true
            interface.vainqueurManche(id: 0)
            continue
        }

        let drawnProto = activePlayer.deck.topCard()
        let drawnCard = Card(value: drawnProto.value, color: drawnProto.color)

        if turn == 1 { player1.draw() } else { player2.draw() }

        interface.infoTour(numJoueur: turn, carte: drawnCard)
        interface.positionactuelle(pc: placedCard)

        var turnDone = false

        while !turnDone {
            let action = interface.quefaire()

            if action == "B" {
                let dir = interface.Direction()
                let posObj = Position(i: dir)

                if !placedCard.isFree(p: posObj) {
                    placedCard.getNeighboor(p: posObj)
                    let offset = directionOffset(dir)
                    cursorX += offset.dx
                    cursorY += offset.dy

                    print("-> Déplacement effectué.")
                    interface.positionactuelle(pc: placedCard)
                    interface.Plateau(plateauVisuel: visualBoard, curseur: (cursorX, cursorY))
                } else {
                    print("IMPOSSIBLE : Vous ne pouvez vous déplacer que sur une carte existante.")
                }
            } else {
                let dir = interface.ou_poser()
                let posObj = Position(i: dir)

                if placedCard.canPlaceCard(c: drawnCard, p: posObj) {
                    placedCard.cardPlacement(c: drawnCard, p: posObj)

                    let offset = directionOffset(dir)
                    cursorX += offset.dx
                    cursorY += offset.dy

                    let key = "\(cursorX),\(cursorY)"
                    visualBoard[key] = "C\(drawnCard.color.col) V\(drawnCard.value.val)"

                    round.makeMove(pc: placedCard)
                    turnDone = true
                    print("-> Carte posée !")
                } else {
                    print("COUP INVALIDE : Impossible de poser ici.")
                }
            }
        }

        if round.isRoundFinished() {
            roundIsOver = true
            let winner = round.winningPlayer()

            interface.vainqueurManche(id: winner)
            game.handleEndOfRound(round: round)

            if winner == 1 { player1.win() }
            if winner == 2 { player2.win() }
        }
    }
}

if player1.score >= 2 {
    interface.vainqueurPartie(id: 1)
} else {
    interface.vainqueurPartie(id: 2)
}
