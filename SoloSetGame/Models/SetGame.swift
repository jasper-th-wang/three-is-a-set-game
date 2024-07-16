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

    var numberOfSetsMatched: Int

    var matchStatus: MatchStatus {
        guard selectedCards.count == 3 else { return .nomatch }

        let attributes = ["color", "shape", "frequency", "shade"]
        var attributesDict = attributes.reduce(into: [String: Set<String>]()) { $0[$1] = Set<String>() }
        for card in selectedCards {
            attributesDict["color"]?.insert(card.color.rawValue)
            attributesDict["shape"]?.insert(card.shape.rawValue)
            attributesDict["frequency"]?.insert(String(card.frequency.rawValue))
            attributesDict["shade"]?.insert(card.shade.rawValue)
        }

        if attributesDict.contains(where: { $0.value.count == 2 }) {
            // If an attribute (e.g., color) are NEITHER all the same (e.g., all red), or all different, the value for this attribute will be 2
            return .mismatch
        } else {
            // If an attribute are all the same for the 3 cards -> the value for the attribute will be 1
            // If the attributes are all different -> the value will be 3
            return .match
        }
    }

    init() {
        deck = SetGame.generateNewShuffledDeck()
        dealtCards = []
        numberOfSetsMatched = 0
        dealFromDeck(numberOfCards: SetGame.INITIAL_NUMBER_OF_CARDS)
    }

    static func generateNewShuffledDeck() -> [SetCard] {
        return SetCard.generatePermutations().map { permutation in
            SetCard(color: permutation.0, shape: permutation.1, frequency: permutation.2, shade: permutation.3)
        }.shuffled()
    }

    mutating func chooseCard(_ newChosenCard: SetCard) {
        guard let chosenIndex = dealtCards.firstIndex(of: newChosenCard) else { return }

        switch matchStatus {
        case .match:
            dealtCards.removeAll { $0.isSelected == true }
            dealFromDeck(numberOfCards: 3)
            // Chosen card may be removed, hence existence needs to be checked again.
            if let chosenIndex = dealtCards.firstIndex(of: newChosenCard) {
                selectCard(at: chosenIndex)
            }
            numberOfSetsMatched += 1
        case .mismatch:
            deselectAllCards()
            selectCard(at: chosenIndex)
        case .nomatch:
            toggleCard(at: chosenIndex)
        }
    }

    mutating func dealFromDeck(numberOfCards numberRequested: Int) {
        guard numberRequested > 0 else { return }
        let numberToDeal = min(numberRequested, deck.count)
        dealtCards.append(contentsOf: deck.suffix(from: deck.count - numberRequested))
        deck.removeLast(numberToDeal)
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
