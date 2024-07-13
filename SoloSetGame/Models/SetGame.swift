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
    var selectedCards: [SetCard] {
        dealtCards.filter { $0.isSelected == true }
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
        guard let chosenIndex = dealtCards.firstIndex(of: card) else { return }
        print(chosenIndex)
        print(selectedCards.count)
        if (selectedCards.count < 3) {
            dealtCards[chosenIndex].isSelected.toggle()
        } else {
            // TODO: need to implement
            if isMatchingSet(cards: selectedCards) {
                print("Matched")
            } else {
                print("Not Matched!")
            }
            // stub to deselect all for now
            selectedCards.forEach {
                if let selectedIndex = dealtCards.firstIndex(of: $0) {
                    dealtCards[selectedIndex].isSelected.toggle()
                }
            }
        }
    }
    
    mutating func dealFromDeck(numberOfCards numberRequested: Int) -> Void {
        guard numberRequested > 0 else { return }
        let numberToDeal = min(numberRequested, deck.count)
        dealtCards.append(contentsOf: deck.suffix(from: deck.count - numberRequested))
        deck.removeLast(numberToDeal)
    }
    
    func isMatchingSet(cards: [SetCard]) -> Bool {
        // should throw error but i havent learned yet
        guard cards.count == 3 else { return false }
        
        // make a dictionary with key as attribute, value as sets
        // if given attribute all same for 3 cards -> set value will be 1
        // if it's all different -> set value will be 3
        // if a set value is 2 -> return false, otherwise true
        let attributes = ["color", "shape", "frequency", "shade"]
        var attributesDict = attributes.reduce(into: [String: Set<String>]()) { $0[$1] = Set<String>()}
        cards.forEach { card in
            attributesDict["color"]?.insert(card.color.rawValue)
            attributesDict["shape"]?.insert(card.shape.rawValue)
            attributesDict["frequency"]?.insert(String(card.frequency.rawValue))
            attributesDict["shade"]?.insert(card.shade.rawValue)
        }

        for attribute in attributesDict {
            if attribute.value.count == 2 {
                return false
            }
        }
        return true
    }
    
}
