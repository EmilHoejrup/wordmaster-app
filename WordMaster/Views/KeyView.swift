//
//  KeyView.swift
//  WordMaster
//
//  Created by Emil Vinther on 25/04/2026.
//

import Foundation
import SwiftUI

struct KeyView: View {
    let key: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(key)
                .font(.system(size: 14, weight: .bold))
                .frame(minWidth: width, minHeight: 40)
                .background(Color.gray.opacity(0.3))
                .cornerRadius(5)
        }
    }

    private var width: CGFloat {
        if key == "ENTER" || key == "⌫" {
            return 50
        }
        return 30
    }
}
