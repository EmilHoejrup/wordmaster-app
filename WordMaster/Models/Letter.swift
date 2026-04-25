//
//  Letter.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation

struct Letter {
    let char: Character
    let state: LetterState
    
    enum LetterState {
        case correct
        case misplaced
        case incorrect
    }
}
