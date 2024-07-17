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
        VStack {
            VStack {
                Text(soloSetGame.matchStatus.renderStatusMessage())
                if soloSetGame.dealtCards.count > 20 {
                    ScrollView {
                        cards
                    }
                } else {
                    cards
                }
                HStack {
                    Button(action: soloSetGame.dealThreeCards, label: {
                        Text("Deal 3 Cards")
                    })
                    Button(action: soloSetGame.startNewGame, label: {
                        Text("New Game")
                    })
                    Text("Number of Sets Found: \(soloSetGame.getNumberOfSetsFound())")
                    Text("Number of Cards Left: \(soloSetGame.getNumberOfCardsInDeck())")
                }
            }
        }
        .padding()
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

#Preview {
    SoloSetGameView(soloSetGame: SoloSetGame())
}
