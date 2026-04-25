//
//  ContentView.swift
//  WordMaster
//
//  Created by Emil Vinther on 06/04/2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = GameViewModel()

    var body: some View {
        VStack(spacing: 20) {

            Text("Gæt ordet")
                .font(.title)

            // Game status
            if vm.game.status == .won {
                Text("Du vandt!")
                    .foregroundColor(.green)
            } else if vm.game.status == .lost {
                Text("Du har tabt :'(")
                    .foregroundColor(.red)
            }

            // Grid
            GridView(game: vm.game)

            // Restart
            Button("Prøv igen") {
                vm.restart()
            }
            .disabled(vm.game.status == .playing)

            // Keyboard
            KeyboardView(rows: vm.keyboardRows) { key in
                vm.handleKey(key)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
