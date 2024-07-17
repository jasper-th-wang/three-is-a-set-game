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
            Text(soloSetGame.matchStatus.renderStatusMessage())
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))]) {
                    ForEach(soloSetGame.dealtCards) { card in
                        CardView(card: card, selectedColor: soloSetGame.matchStatus.renderStatusColor())
                            .onTapGesture {
                                soloSetGame.chooseCard(card)
                            }
                    }
                }
                .padding()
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
        .padding()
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
