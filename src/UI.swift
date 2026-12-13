struct UI {
    private let RESET = "\u{001B}[0m"
    private let GRAS = "\u{001B}[1m"
    private let ROUGE = "\u{001B}[31m"
    private let CYAN = "\u{001B}[36m"
    private let JAUNE = "\u{001B}[33m"
    private let GRIS = "\u{001B}[90m"

    func titre() {
        print("\u{001B}[2J")
        print("\u{001B}[H")
        print(CYAN + "╔══════════════════════════════════════════╗" + RESET)
        print(CYAN + "║" + ROUGE + "         P U N T O                        " + CYAN + "║" + RESET)
        print(CYAN + "╚══════════════════════════════════════════╝" + RESET)
        print("\n")
    }

    func Score(p1: PPlayer, p2: PPlayer) {
        let s1 = p1.score
        let s2 = p2.score
        print("┌──────────────────────────────────────────┐")
        print("│ SCORES :                                 │")
        print("│ \(colorP(1)) JOUEUR 1 : \(s1) pts \(RESET)                       │")
        print("│ \(colorP(2)) JOUEUR 2 : \(s2) pts \(RESET)                       │")
        print("└──────────────────────────────────────────┘")
    }

    func infoTour(numJoueur: Int, carte: PCard) {
        let codeCouleur = (carte.color.col == 1) ? ROUGE : CYAN
        let val = carte.value.val

        print("\n>>> C'est au tour du \(colorP(numJoueur))JOUEUR \(numJoueur)\(RESET)")
        print("    Il pioche : ")
        print(codeCouleur + "                ┌───┐" + RESET)
        print(codeCouleur + "                │ \(val) │" + RESET)
        print(codeCouleur + "                └───┘" + RESET)
    }

    func positionactuelle(pc: placedcardprotocol) {
        let c = pc.card
        let val = c.value.val
        let codeCouleur = (c.color.col == 1) ? ROUGE : CYAN

        print("\(JAUNE) Curseur \(RESET): Vous êtes sur la carte ", terminator: "")
        print(codeCouleur + "[ \(val) ]" + RESET)
    }

    func Plateau(plateauVisuel: [String: String], curseur: (Int, Int)) {
        if plateauVisuel.isEmpty { return }

        var minX = curseur.0
        var maxX = curseur.0
        var minY = curseur.1
        var maxY = curseur.1

        for cle in plateauVisuel.keys {
            let coords = cle.split(separator: ",").compactMap { Int($0) }
            guard coords.count == 2 else { continue }
            let x = coords[0]
            let y = coords[1]
            if x < minX { minX = x }
            if x > maxX { maxX = x }
            if y < minY { minY = y }
            if y > maxY { maxY = y }
        }

        minX -= 1; maxX += 1
        minY -= 1; maxY += 1

        print("\n       PLATEAU DE JEU")

        for y in (minY...maxY).reversed() {
            print("   ", terminator: "")

            for x in minX...maxX {
                let estSurCurseur = (x == curseur.0 && y == curseur.1)
                if estSurCurseur {
                    print(JAUNE + "╔═══╗ " + RESET, terminator: "")
                } else {
                    let cle = "\(x),\(y)"
                    if let valStr = plateauVisuel[cle] {
                        let parties = valStr.split(separator: " ")
                        let numCoul = extraireChiffres(String(parties[0]))
                        let cCode = (numCoul == "1") ? ROUGE : CYAN
                        print(cCode + "┌───┐ " + RESET, terminator: "")
                    } else {
                        print(GRIS + "┌───┐ " + RESET, terminator: "")
                    }
                }
            }
            print("")

            print("   ", terminator: "")
            for x in minX...maxX {
                let cle = "\(x),\(y)"
                let estSurCurseur = (x == curseur.0 && y == curseur.1)

                var contenu = "."
                var couleur = GRIS

                if let valStr = plateauVisuel[cle] {
                    let parties = valStr.split(separator: " ")
                    if parties.count >= 2 {
                        let cCode = extraireChiffres(String(parties[0]))
                        let vCode = extraireChiffres(String(parties[1]))
                        contenu = vCode
                        couleur = (cCode == "1") ? ROUGE : CYAN
                    }
                }

                if estSurCurseur {
                    let contenuAffiche = (contenu == ".") ? "+" : contenu
                    print(JAUNE + "║" + RESET + GRAS + couleur + " \(contenuAffiche) " + RESET + JAUNE + "║ " + RESET, terminator: "")
                } else {
                    print(couleur + "│ \(contenu) │ " + RESET, terminator: "")
                }
            }
            print("")

            print("   ", terminator: "")
            for x in minX...maxX {
                let estSurCurseur = (x == curseur.0 && y == curseur.1)
                if estSurCurseur {
                    print(JAUNE + "╚═══╝ " + RESET, terminator: "")
                } else {
                    let cle = "\(x),\(y)"
                    if let valStr = plateauVisuel[cle] {
                        let parties = valStr.split(separator: " ")
                        let numCoul = extraireChiffres(String(parties[0]))
                        let cCode = (numCoul == "1") ? ROUGE : CYAN
                        print(cCode + "└───┘ " + RESET, terminator: "")
                    } else {
                        print(GRIS + "└───┘ " + RESET, terminator: "")
                    }
                }
            }
            print("")
        }
        print("\n")
    }

    func quefaire() -> String {
        while true {
            print("ACTION ?  [\(GRAS)B\(RESET)]ouger le curseur  /  [\(GRAS)P\(RESET)]oser la carte")
            print("> ", terminator: "")
            guard let entree = readLine() else {
                fatalError("Entrée interrompue.")
            }
            let maj = entree.uppercased()
            if maj == "B" || maj == "P" {
                return maj
            }
        }
    }

    func Direction() -> Int {
        while true {
            afficherPave(exclureCentre: true)
            print("DIRECTION (1-9) : ", terminator: "")
            guard let entree = readLine() else {
                fatalError("Entrée interrompue.")
            }
            if let val = Int(entree), val >= 1 && val <= 9 && val != 5 {
                return convertirInput(val)
            }
            print(ROUGE + "Direction invalide (5 interdit pour le déplacement)." + RESET)
        }
    }

    func ou_poser() -> Int {
        while true {
            afficherPave(exclureCentre: false)
            print("POSITION DE POSE (1-9, 5 = Par dessus) : ", terminator: "")
            guard let entree = readLine() else {
                fatalError("Entrée interrompue.")
            }
            if let val = Int(entree), val >= 1 && val <= 9 {
                return convertirInput(val)
            }
            print(ROUGE + "Position invalide." + RESET)
        }
    }

    private func extraireChiffres(_ texte: String) -> String {
        var resultat = ""
        for caractere in texte {
            if caractere >= "0" && caractere <= "9" {
                resultat += String(caractere)
            }
        }
        return resultat
    }

    // Flip vertical axis so keypad 1-2-3 maps to top row on screen
    private func convertirInput(_ val: Int) -> Int {
        if val == 1 { return 7 }
        if val == 2 { return 8 }
        if val == 3 { return 9 }
        if val == 7 { return 1 }
        if val == 8 { return 2 }
        if val == 9 { return 3 }
        return val
    }

    func afficherPave(exclureCentre: Bool) {
        let c = exclureCentre ? "X" : "5"
        print(GRIS)
        print("  GUIDE:   1 2 3")
        print("           4 \(c) 6")
        print("           7 8 9")
        print(RESET)
    }

    private func colorP(_ id: Int) -> String {
        return (id == 1) ? ROUGE : CYAN
    }

    func vainqueurManche(id: Int) {
        print("\n" + JAUNE + "***********************************")
        if id == 0 {
            print("* MANCHE TERMINÉE : ÉGALITÉ       *")
        } else {
            let couleur = (id == 1) ? ROUGE : CYAN
            print("* VICTOIRE MANCHE : \(couleur)JOUEUR \(id)\(JAUNE)      *")
        }
        print("***********************************" + RESET + "\n")
        print("Appuyez sur ENTRÉE pour continuer...")
        _ = readLine()
    }

    func vainqueurPartie(id: Int) {
        let couleur = (id == 1) ? ROUGE : CYAN
        print("\n" + couleur + "###################################")
        print("#                                 #")
        print("#    VICTOIRE FINALE JOUEUR \(id)     #")
        print("#                                 #")
        print("###################################" + RESET)
    }
}
