//
//  SoloSetGame.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import Foundation

struct SetGame {
    private static let INITIAL_NUMBER_OF_CARDS: Int = 12

    private(set) var dealtCards: [SetCard]
    private var deck: [SetCard]
    var numberOfCardsInDeck: Int {
        deck.count
    }
    
    init() {
        deck = SetGame.generateNewDeck()
        dealtCards = []
//        print("Dealt Cards: \(dealtCards)")
        dealFromDeck(numberOfCards: SetGame.INITIAL_NUMBER_OF_CARDS)
//        print("Deck: \(deck)")
//        print(deck.count)
//        print("Dealt Cards: \(dealtCards)")
//        print(dealtCards.count)
    }
    
    static func generateNewDeck() -> [SetCard] {
        return SetCard.generatePermutations().map { permutation in
            SetCard(color: permutation.0, shape: permutation.1, frequency: permutation.2, shade: permutation.3)
        }.shuffled()
    }
    
    mutating func chooseCard(_ card: SetCard) -> Void {
        
    }
    
    mutating func dealFromDeck(numberOfCards numberRequested: Int) -> Void {
        guard numberRequested > 0 else { return }
        let numberToDeal = min(numberRequested, deck.count)
        dealtCards.append(contentsOf: deck.suffix(from: deck.count - numberRequested))
        deck.removeLast(numberToDeal)
    }
    
}
