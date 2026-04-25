//
//  CellView.swift
//  WordMaster
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation
import SwiftUI

struct CellView: View {
    let letter: Character?
    let state: Letter.LetterState?

    var body: some View {
        Text(letter.map { String($0) } ?? "")
            .frame(width: 40, height: 40)
            .background(backgroundColor)
            .foregroundColor(.white)
    }

    private var backgroundColor: Color {
        guard let state else {
            return Color.gray.opacity(0.2)
        }

        switch state {
        case .correct: return .green
        case .misplaced: return .yellow
        case .incorrect: return .gray
        }
    }
}
