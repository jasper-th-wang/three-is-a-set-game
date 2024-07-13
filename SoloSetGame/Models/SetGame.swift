//
//  SetGame.swift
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
        dealFromDeck(numberOfCards: SetGame.INITIAL_NUMBER_OF_CARDS)
    }

    static func generateNewDeck() -> [SetCard] {
        return SetCard.generatePermutations().map { permutation in
            SetCard(color: permutation.0, shape: permutation.1, frequency: permutation.2, shade: permutation.3)
        }.shuffled()
    }

    mutating func chooseCard(_ newChosenCard: SetCard) {
        guard let chosenIndex = dealtCards.firstIndex(of: newChosenCard) else { return }
//        print(chosenIndex)
//        print(selectedCards.count)
        if selectedCards.count == 3 {
            processSet(newChosenCard, chosenIndex)
        } else {
            toggleCard(at: chosenIndex)
        }
    }

    mutating func dealFromDeck(numberOfCards numberRequested: Int) {
        guard numberRequested > 0 else { return }
        let numberToDeal = min(numberRequested, deck.count)
        dealtCards.append(contentsOf: deck.suffix(from: deck.count - numberRequested))
        deck.removeLast(numberToDeal)
    }

    func hasMatchingSet() -> Bool {
        // should throw error but i havent learned yet
        guard selectedCards.count == 3 else { return false }

        // make a dictionary with key as attribute, value as sets
        // if given attribute all same for 3 cards -> set value will be 1
        // if it's all different -> set value will be 3
        // if a set value is 2 -> return false, otherwise true
        let attributes = ["color", "shape", "frequency", "shade"]
        var attributesDict = attributes.reduce(into: [String: Set<String>]()) { $0[$1] = Set<String>() }
        for card in selectedCards {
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

    private mutating func processSet(_ newChosenCard: SetCard, _ chosenIndex: Array<SetCard>.Index) {
        if hasMatchingSet() {
            // remove matched cards
            dealtCards.removeAll { $0.isSelected == true }

            // select chosen card
            if let chosenIndex = dealtCards.firstIndex(of: newChosenCard) {
                selectCard(at: chosenIndex)
            }

            // deal 3 cards and
            dealFromDeck(numberOfCards: 3)

            print("Matched")
        } else {
            deselectAllCards()
            selectCard(at: chosenIndex)
            print("Not Matched!")
        }
    }

    private mutating func selectCard(at chosenIndex: Array<SetCard>.Index) {
        dealtCards[chosenIndex].isSelected = true
    }

    private mutating func toggleCard(at chosenIndex: Array<SetCard>.Index) {
        dealtCards[chosenIndex].isSelected.toggle()
    }

    private mutating func deselectAllCards() {
        for idx in dealtCards.indices {
            if dealtCards[idx].isSelected {
                toggleCard(at: idx)
            }
        }
    }
}
