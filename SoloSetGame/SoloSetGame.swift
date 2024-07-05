//
//  ClassicSetGame.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-05.
//

import Foundation

class SoloSetGame: ObservableObject {
    @Published private var game: SetGame
    
    private static func createSetGame() -> SetGame {
        return SetGame()
    }
    
    init() {
        game = SoloSetGame.createSetGame()
    }

}
