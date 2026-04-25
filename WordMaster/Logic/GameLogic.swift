//
//  GameLogic.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation

func evaluateGuess(_ guess: String, target: String) -> Guess {
    var letters: [Letter] = []
    
    for (guessChar, targetChar) in zip(guess, target) {
        if guessChar == targetChar {
            letters.append(Letter(char: guessChar, state: .correct))
        } else if target.contains(guessChar) {
            letters.append(Letter(char: guessChar, state: .misplaced))
        } else {
            letters.append(Letter(char: guessChar, state: .incorrect))
        }
    }
    return Guess(letters: letters)
}

func randomWord() -> String {
    let words = ["RIKKE", "RANDI", "ROSEN"]
    return words.randomElement() ?? "APPLE"
}
