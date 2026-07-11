//
//  ContentView.swift
//  LoanStatsApp
//
//  Created by Dorut Iuga on 10/07/2026.
//

import SwiftUI
import Authenticator

struct ContentView: View {
    var body: some View {
        Authenticator { state in
            VStack(spacing: 0) {
                HStack {
                    Text("LoanStatsApp")
                        .font(.headline)
                        .foregroundColor(.primary)
                    Spacer()
                    Button("Sign out") {
                        Task {
                            await state.signOut()
                        }
                    }
                    .buttonStyle(.bordered)
                }
                .padding([.horizontal, .top])

                LoanCalculatorView()
            }
        }
    }
}

#Preview {
    ContentView()
}
