protocol placedcardprotocol {
    init(c: Card)
    var card: Card { get }
    func isFree(p: Position) -> Bool
    mutating func getNeighboor(p: Position)
    mutating func cardPlacement(c: Card, p: Position)
    func canPlaceCard(c: Card, p: Position) -> Bool
    func isAligned() -> Bool
}

struct PlacedCard: placedcardprotocol {
    private var plateau: [(x: Int, y: Int, c: Card)?]
    private var nbCartes: Int

    private var currentX: Int
    private var currentY: Int
    private var minX: Int
    private var maxX: Int
    private var minY: Int
    private var maxY: Int

    init(c: Card) {
        self.plateau = Array(repeating: nil, count: 72)
        self.plateau[0] = (0, 0, c)
        self.nbCartes = 1

        self.currentX = 0
        self.currentY = 0
        self.minX = 0
        self.maxX = 0
        self.minY = 0
        self.maxY = 0
    }

    private func targetCoordinates(for p: Position) -> (x: Int, y: Int) {
        var cibleX = currentX
        var cibleY = currentY

        switch p.position {
        case 1: cibleX -= 1; cibleY -= 1
        case 2: cibleY -= 1
        case 3: cibleX += 1; cibleY -= 1
        case 4: cibleX -= 1
        case 5: break
        case 6: cibleX += 1
        case 7: cibleX -= 1; cibleY += 1
        case 8: cibleY += 1
        case 9: cibleX += 1; cibleY += 1
        default: break
        }

        return (cibleX, cibleY)
    }

    // Search backwards so we always read the topmost card when cards are stacked
    private func topCardAt(x: Int, y: Int) -> Card? {
        var i = nbCartes - 1
        while i >= 0 {
            if let caseJeu = plateau[i], caseJeu.x == x && caseJeu.y == y {
                return caseJeu.c
            }
            i -= 1
        }
        return nil
    }

    var card: Card {
        guard let resultat = topCardAt(x: currentX, y: currentY) else {
            fatalError("Aucune carte trouvée à la position actuelle.")
        }
        return resultat
    }

    func isFree(p: Position) -> Bool {
        let target = targetCoordinates(for: p)
        return topCardAt(x: target.x, y: target.y) == nil
    }

    mutating func getNeighboor(p: Position) {
        let target = targetCoordinates(for: p)
        assert(topCardAt(x: target.x, y: target.y) != nil, "Aucun voisin à la position donnée.")
        self.currentX = target.x
        self.currentY = target.y
    }

    func canPlaceCard(c: Card, p: Position) -> Bool {
        let target = targetCoordinates(for: p)

        // Position 5 stacks on top of the current card if the new value is strictly higher
        if p.position == 5 {
            return c.value.isGreaterThan(val2: self.card.value)
        }

        if topCardAt(x: target.x, y: target.y) != nil {
            return false
        }

        let testMinX = min(minX, target.x)
        let testMaxX = max(maxX, target.x)
        let testMinY = min(minY, target.y)
        let testMaxY = max(maxY, target.y)

        let largeur = testMaxX - testMinX + 1
        let hauteur = testMaxY - testMinY + 1

        return largeur <= 6 && hauteur <= 6
    }

    mutating func cardPlacement(c: Card, p: Position) {
        assert(canPlaceCard(c: c, p: p), "Placement invalide.")

        let target = targetCoordinates(for: p)
        self.plateau[nbCartes] = (target.x, target.y, c)
        self.nbCartes += 1

        self.currentX = target.x
        self.currentY = target.y

        minX = min(minX, target.x)
        maxX = max(maxX, target.x)
        minY = min(minY, target.y)
        maxY = max(maxY, target.y)
    }

    func isAligned() -> Bool {
        let maCouleur = self.card.color
        let x = currentX
        let y = currentY

        if checkLine(x: x, y: y, dx: 1, dy: 0, col: maCouleur) { return true }
        if checkLine(x: x, y: y, dx: 0, dy: 1, col: maCouleur) { return true }
        if checkLine(x: x, y: y, dx: 1, dy: 1, col: maCouleur) { return true }
        if checkLine(x: x, y: y, dx: -1, dy: 1, col: maCouleur) { return true }
        return false
    }

    private func checkLine(x: Int, y: Int, dx: Int, dy: Int, col: PColor) -> Bool {
        let length = 5
        var count = 0

        for k in -(length - 1)...(length - 1) {
            let tx = x + (dx * k)
            let ty = y + (dy * k)
            if let topCard = topCardAt(x: tx, y: ty), topCard.color.isSame(c2: col) {
                count += 1
                if count >= length {
                    return true
                }
            } else {
                count = 0
            }
        }
        return false
    }
}
