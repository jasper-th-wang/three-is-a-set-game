//
//  ContentView.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import SwiftUI

struct SoloSetGameView: View {
    @ObservedObject var soloSetGame: SoloSetGame
    var body: some View {
        ZStack {
            VStack {
                Text(soloSetGame.matchStatus.renderStatusMessage())
                cards
                    .animation(.default, value: soloSetGame.dealtCards)
                HStack {
                    Button(action: soloSetGame.dealThreeCards, label: {
                        Text("Deal 3 Cards")
                    }).disabled(soloSetGame.numberOfCardsInDeck == 0)
                    Button(action: soloSetGame.startNewGame, label: {
                        Text("New Game")
                    })
                    Text("Number of Sets Found: \(soloSetGame.numberOfSetsFound)")
                    Text("Number of Cards Left: \(soloSetGame.numberOfCardsInDeck)")
                }
            }
            .padding()
            ZStack {
                Rectangle().fill(.white)
                VStack {
                    Text("You Win!").font(.largeTitle)
                    Button(action: soloSetGame.startNewGame, label: {
                        Text("New Game")
                    })
                }
            }
            .opacity(soloSetGame.isGameComplete ? 1 : 0)
            .animation(.spring, value: soloSetGame.isGameComplete)
        }
    }

    var cards: some View {
        AspectVGrid(soloSetGame.dealtCards, aspectRatio: 2 / 3) { card in
            CardView(card: card, selectedColor: soloSetGame.matchStatus.renderStatusColor())
                .padding(4)
                .onTapGesture {
                    soloSetGame.chooseCard(card)
                }
        }
    }
}

private extension MatchStatus {
    func renderStatusMessage() -> String {
        switch self {
        case .match:
            return "It's a set!"
        case .mismatch:
            return "Not a set!"
        case .nomatch:
            return ""
        }
    }

    func renderStatusColor() -> Color {
        switch self {
        case .match:
            return .green
        case .mismatch:
            return .red
        case .nomatch:
            return .yellow
        }
    }
}

#Preview("Regular Game") {
    SoloSetGameView(soloSetGame: SoloSetGame())
}

#Preview("Test End Game 3 Cards") {
    SoloSetGameView(soloSetGame: SoloSetGame(test: true, testCase: SetGame.TestDeck.threeCards))
}

#Preview("Test End Game No Set Exists 3 Cards") {
    SoloSetGameView(soloSetGame: SoloSetGame(test: true, testCase: SetGame.TestDeck.noSetExistsThreeCards))
}

#Preview("Test End Game No Set Exists 4 Cards") {
    SoloSetGameView(soloSetGame: SoloSetGame(test: true, testCase: SetGame.TestDeck.noSetExistsFourCards))
}
