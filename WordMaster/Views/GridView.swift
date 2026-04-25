//
//  GridView.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation
import SwiftUI

struct GridView: View {
    let game: Game

    var body: some View {
        VStack(spacing: 8) {
            ForEach(0..<game.maxRows, id: \.self) { row in
                HStack(spacing: 8) {
                    ForEach(0..<game.targetWord.count, id: \.self) { col in
                        cell(row: row, col: col)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func cell(row: Int, col: Int) -> some View {
        if row < game.guesses.count {
            let guess = game.guesses[row]
            let letter = guess.letters[col]

            CellView(letter: letter.char, state: letter.state)

        } else if row == game.guesses.count {
            let chars = Array(game.currentGuess)

            if col < chars.count {
                CellView(letter: chars[col], state: nil)
            } else {
                CellView(letter: nil, state: nil)
            }

        } else {
            CellView(letter: nil, state: nil)
        }
    }
}
