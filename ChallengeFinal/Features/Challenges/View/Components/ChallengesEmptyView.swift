//
//  ChallengesEmptyView.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

// MARK: - Estado vazio
struct ChallengesEmptyView: View {
    
    @Environment(DesignSystem.self) private var designSystem
    
    let state: ChallengesEmptyState

    var body: some View {
        VStack(spacing: 10) {

            Text(state.title)
                .font(.headline)

            Text(state.message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(designSystem.style.colors.textPrimary)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 32)
        .padding(.vertical, 48)
        .accessibilityElement(children: .combine)
    }
}
