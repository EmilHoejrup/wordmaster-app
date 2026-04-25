//
//  Guess.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation

struct Guess: Identifiable {
    let id = UUID()
    let letters: [Letter]
}
