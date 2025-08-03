//
//  ClassicSetGame.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-05.
//

import Foundation

class SoloSetGame: ObservableObject {
    @Published private var game: SetGame
    var isGameComplete: Bool {
        game.isGameComplete
    }

    var dealtCards: [SetCard] {
        game.dealtCards
    }

    var numberOfCardsInDeck: Int {
        game.numberOfCardsInDeck
    }

    var numberOfSetsFound: Int {
        game.numberOfSetsMatched
    }

    var matchStatus: MatchStatus {
        game.matchStatus
    }

    private static func createSetGame() -> SetGame {
        return SetGame()
    }

    init() {
        game = SoloSetGame.createSetGame()
    }

    init(test: Bool, testCase: SetGame.TestDeck) {
        game = SetGame(test: true, testCase: testCase)
    }

    // INTENT:
    func getNumberOfCardsInDeck() -> Int {
        return game.numberOfCardsInDeck
    }

    func getNumberOfSetsFound() -> Int {
        return game.numberOfSetsMatched
    }

    func chooseCard(_ card: SetCard) {
        game.chooseCard(card)
    }

    func dealThreeCards() {
        game.dealThreeCards()
    }

    func startNewGame() {
        game = SoloSetGame.createSetGame()
    }
}
