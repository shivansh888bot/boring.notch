//
//  EmptyState.swift
//
// Created by Harsh Vardhan  Goswami  on  04/08/24.
//

import SwiftUI

struct EmptyStateView: View {
    var message: String
    @State private var isVisible = true
    
    var body: some View {
        HStack {
            MinimalFaceFeatures(
                height: 70, width: 80)
            Text(message)
                .font(.system(size:14))
                .foregroundColor(.gray)
        }.transition(.scale(scale: 0.95).combined(with: .opacity).animation(.spring(response: 0.3, dampingFraction: 0.7))) // Monterey equivalent of the macOS 14 blur-replace + bouncy preset
    }
}

struct EmptyState_Previews: PreviewProvider {
    static var previews: some View {
    EmptyStateView(message: "Play some music babies")
}
}
