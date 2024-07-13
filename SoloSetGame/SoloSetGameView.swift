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
            Text(soloSetGame.matchStatus.renderStatus())
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))]) {
                    ForEach(soloSetGame.dealtCards) { card in
                        CardView(card: card)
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
            }
        }
        .padding()
    }
}

private extension MatchStatus {
    func renderStatus() -> String {
        switch self {
        case .match:
            return "It's a set!"
        case .mismatch:
            return "Not a set!"
        case .nomatch:
            return ""
        }
    }
}


#Preview {
    SoloSetGameView(soloSetGame: SoloSetGame())
}
