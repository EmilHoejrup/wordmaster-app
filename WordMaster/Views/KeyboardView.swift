//
//  KeyboardView.swift
//  
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation
import SwiftUI

struct KeyboardView: View {
    let rows: [[String]]
    let onKey: (String) -> Void

    var body: some View {
        VStack(spacing: 8) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 6) {
                    ForEach(row, id: \.self) { key in
                        KeyView(key: key) {
                            onKey(key)
                        }
                    }
                }
            }
        }
    }
}
