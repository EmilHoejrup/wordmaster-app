//
//  Game.swift
//  WordMaster
//
//  Created by Emil Vinther on 06/04/2026.
//

import SwiftUI

struct Game {
    var targetWord: String = "apple"
    var currentGuess: String = ""
    var guesses: [Guess] = []
    var status: GameStatus = .playing
    var maxRows: Int = 6
    
    mutating func submitGuess() {
        guard currentGuess.count == targetWord.count else { return }
        guard guesses.count < maxRows else { return }
        
        let evaluated = evaluateGuess(currentGuess, target: targetWord)
        guesses.append(evaluated)
        currentGuess = ""
        
        if evaluated.letters.allSatisfy({ $0.state == .correct}) {
            status = .won
        } else if guesses.count == maxRows {
            status = .lost
        }
    }
}

enum GameStatus {
    case playing
    case won
    case lost
}
