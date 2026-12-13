protocol positionprotocol {
    init(i: Int)
    var position: Int { get }
}

struct Position: positionprotocol {
    let position: Int

    init(i: Int) {
        assert(i >= 1 && i <= 9, "Position non reconnue, i doit être compris entre 1 et 9")
        self.position = i
    }
}
