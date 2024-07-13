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




#Preview {
    SoloSetGameView(soloSetGame: SoloSetGame())
}
