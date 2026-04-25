//
//  GameViewModel.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class GameViewModel: ObservableObject {
    @Published private(set) var game = Game()

    let keyboardRows = [
        ["Q","W","E","R","T","Y","U","I","O","P"],
        ["A","S","D","F","G","H","J","K","L"],
        ["ENTER","Z","X","C","V","B","N","M","⌫"]
    ]

    var maxRows: Int { game.maxRows }
    var wordLength: Int { game.targetWord.count }

    // MARK: - Input

    func handleKey(_ key: String) {
        guard game.status == .playing else { return }

        switch key {
        case "ENTER":
            game.submitGuess()

        case "⌫":
            if !game.currentGuess.isEmpty {
                game.currentGuess.removeLast()
            }

        default:
            if game.currentGuess.count < wordLength {
                game.currentGuess.append(key.uppercased())
            }
        }
    }

    // MARK: - Game control

    func restart() {
        game = Game(targetWord: randomWord())
    }
}
