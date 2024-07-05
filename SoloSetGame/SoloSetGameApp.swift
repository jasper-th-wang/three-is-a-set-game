//
//  SoloSetGameApp.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import SwiftUI

@main
struct SoloSetGameApp: App {
   @StateObject var game = SoloSetGame()
    
    var body: some Scene {
        WindowGroup {
            SoloSetGameView(soloSetGame: game)
        }
    }
}
