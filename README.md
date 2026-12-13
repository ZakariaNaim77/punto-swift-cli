# Punto (Swift CLI)

Command-line implementation of the two-player board game Punto written in Swift.

This was built as part of the 3rd-year software engineering project at Polytech Montpellier, where each team first specifies an abstract data type model for a board game and then implements another team's specification in Swift.

## Rules implemented

- Two players each start a round with a shuffled deck of 18 cards (values 1 to 9, twice each) in their own color.
- On each turn, the active player draws the top card and moves the board cursor to place it either next to an existing card or on top of a strictly lower card.
- The board grows dynamically up to a 6x6 bounding box.
- A round ends when a player aligns 5 cards of their color horizontally, vertically, or diagonally, or when both decks are empty.
- The first player to win 2 rounds wins the game.

## Structure

    .
    ├── src/
    │   ├── card.swift
    │   ├── color.swift
    │   ├── deck.swift
    │   ├── game.swift
    │   ├── main.swift
    │   ├── placedcard.swift
    │   ├── player.swift
    │   ├── position.swift
    │   ├── round.swift
    │   ├── UI.swift
    │   └── value.swift
    └── docs/
        └── Specification_Punto.txt

The code follows the protocol-based design from `docs/Specification_Punto.txt`, with two additions negotiated with the specification team on `PlacedCard` (`card` accessor and `isAligned()`).

## Build and run

Requires the Swift compiler (`swiftc`) on Linux or macOS.

    swiftc src/*.swift -o punto
    ./punto

During a turn, enter `B` to move the cursor across placed cards or `P` to place the drawn card using the 1-9 direction grid (`5` places on top of the current card).
