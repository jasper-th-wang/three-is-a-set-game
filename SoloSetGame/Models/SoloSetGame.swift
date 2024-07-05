//
//  SoloSetGame.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import Foundation

struct SoloSetGame<Theme: SetTheme> {
    typealias Card = SetCard<Theme>
    
    private var dealtCards: [Card]
    private var deck: [Card]
    
    init(with theme: Theme) {
        deck = SoloSetGame.generateDeck(with: theme)
        dealtCards = []
        print(deck)
        print(deck.count)
        //        self.deck =
    }
    
    static func generateDeck(with theme: Theme) -> [Card] {
        return theme.generatePermutations().map { permutation in
            SetCard(color: permutation.0, shape: permutation.1, number: permutation.2, shade: permutation.3)
        }.shuffled()
    }
    
    mutating func shuffleDeck() -> Void {
        deck.shuffle()
    }
    
    mutating func chooseCard(_ card: Card) -> Void {

    }
    
}
