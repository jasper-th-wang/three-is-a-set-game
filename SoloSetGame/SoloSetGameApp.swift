//
//  SoloSetGameApp.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import SwiftUI

@main
struct SoloSetGameApp: App {
    let testing: SoloSetGame<ClassicTheme>
    
    init() {
        testing = SoloSetGame(with: ClassicTheme())
        print("init!")
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
