//
//  SetGame.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//
import Algorithms
import Foundation

struct SetGame {
    private static let INITIAL_NUMBER_OF_CARDS: Int = 12

    private(set) var dealtCards: [SetCard]
    private var deck: [SetCard]

    var isGameComplete: Bool {
        if numberOfCardsInDeck == 0 {
            if dealtCards.count == 3 {
                return !validSetExists || dealtCards.allSatisfy { $0.isSelected == true }
            }

            return !validSetExists
//            } else {
//                return !validSetExists
//            }
        } else {
            return false
        }
//        numberOfCardsInDeck == 0 && dealtCards.allSatisfy { $0.isSelected == true }
        // or dealtCards.count <= 12 && !validSetExists
    }

    var validSetExists: Bool {
        for combo in dealtCards.combinations(ofCount: 3) {
            print(combo)
            if getMatchStatus(of: combo) == .match {
                return true
            }
        }
        return false
    }

    var numberOfCardsInDeck: Int {
        deck.count
    }

    var selectedCards: [SetCard] {
        dealtCards.filter { $0.isSelected == true }
    }

    var numberOfSetsMatched: Int

    private func getMatchStatus(of cards: [SetCard]) -> MatchStatus {
        guard cards.count == 3 else { return .nomatch }

        let attributes = ["color", "shape", "frequency", "shade"]
        var attributesDict = attributes.reduce(into: [String: Set<String>]()) { $0[$1] = Set<String>() }
        for card in cards {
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

    var matchStatus: MatchStatus {
        getMatchStatus(of: selectedCards)
    }

    init() {
        deck = SetGame.generateNewShuffledDeck()
        dealtCards = []
        numberOfSetsMatched = 0
        dealFromDeck(numberOfCards: SetGame.INITIAL_NUMBER_OF_CARDS)
    }

    init(test: Bool, testCase: TestDeck) {
        deck = SetGame.generateTestDeck(testCase)
        dealtCards = []
        numberOfSetsMatched = 0
        dealFromDeck(numberOfCards: 3)
    }

    static func generateNewShuffledDeck() -> [SetCard] {
        return SetCard.generatePermutations().map { permutation in
            SetCard(color: permutation.0, shape: permutation.1, frequency: permutation.2, shade: permutation.3)
        }.shuffled()
    }

    enum TestDeck {
        case threeCards, noSetExistsThreeCards, noSetExistsFourCards
    }

    static func generateTestDeck(_ testCase: TestDeck) -> [SetCard] {
        switch testCase {
        case .threeCards:
            return [
                SetCard(color: .green, shape: .diamond, frequency: .one, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .two, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .three, shade: .open),
            ]
        case .noSetExistsThreeCards:
            return [
                SetCard(color: .blue, shape: .diamond, frequency: .one, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .two, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .three, shade: .open),
            ]
        case .noSetExistsFourCards:
            return [
                SetCard(color: .blue, shape: .diamond, frequency: .one, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .two, shade: .open),
                SetCard(color: .green, shape: .diamond, frequency: .three, shade: .open),
                SetCard(color: .red, shape: .diamond, frequency: .three, shade: .open),
            ]
        }
    }

    mutating func chooseCard(_ newChosenCard: SetCard) {
        switch matchStatus {
        case .match:
            dealtCards.removeAll { $0.isSelected == true }
            dealFromDeck(numberOfCards: 3)
            selectCard(newChosenCard)
            numberOfSetsMatched += 1
        case .mismatch:
            deselectAllCards()
            selectCard(newChosenCard)
        case .nomatch:
            toggleCard(newChosenCard)
        }

        // TODO: TEST AND REMOVE
        print(validSetExists)
    }

    mutating func dealThreeCards() {
        if matchStatus == .match {
            dealtCards.removeAll { $0.isSelected == true }
        }
        dealFromDeck(numberOfCards: 3)
    }

    mutating func dealFromDeck(numberOfCards numberRequested: Int) {
        guard numberRequested > 0 else { return }
        let numberToDeal = min(numberRequested, deck.count)
        dealtCards.append(contentsOf: deck.suffix(from: deck.count - numberToDeal))
        deck.removeLast(numberToDeal)
    }

    private mutating func selectCard(_ card: SetCard) {
        guard let chosenIndex = dealtCards.firstIndex(of: card) else {
            print("\(card) cannot be selected because it doesn't exist or hasn't been dealt")
            return
        }
        dealtCards[chosenIndex].isSelected = true
    }

    private mutating func toggleCard(_ card: SetCard) {
        guard let chosenIndex = dealtCards.firstIndex(of: card) else {
            print("\(card) cannot be toggled because it doesn't exist or hasn't been dealt")
            return
        }
        dealtCards[chosenIndex].isSelected.toggle()
    }

    private mutating func deselectAllCards() {
        for idx in dealtCards.indices {
            if dealtCards[idx].isSelected {
                dealtCards[idx].isSelected.toggle()
            }
        }
    }
}
