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
            ForEach(soloSetGame.getDealtCards()) { card in
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(lineWidth: 2)
                    .foregroundColor(.blue)
                    HStack {
                        Text(card.color.rawValue)
                        Text(card.shape.rawValue)
                        Text(String(card.frequency.rawValue))
                        Text(card.shade.rawValue)
                    }
                }
            }
            HStack {
                
            }
        }
        .padding()
    }
}

#Preview {
    SoloSetGameView(soloSetGame: SoloSetGame())
}
