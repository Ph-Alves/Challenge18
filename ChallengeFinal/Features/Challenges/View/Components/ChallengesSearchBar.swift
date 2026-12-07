//
//  ChallengesSearchBar.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

struct ChallengesSearchBar: View {
    @Environment(DesignSystem.self) private var designSystem
    @Binding var text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(designSystem.style.colors.textPrimary)

            TextField("Pesquise...", text: $text)
                .foregroundStyle(designSystem.style.colors.textPrimary)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.search)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.gray)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("limpar busca")
            }
        }
        .padding(.horizontal, 14)
        .frame(height: 44)
        .background(
            Capsule()
                .fill(designSystem.style.colors.background)
                .shadow(color: designSystem.style.colors.textPrimary.opacity(0.12), radius: 8, y: 2)
        )
    }
}

#if DEBUG
#Preview("Vazio") {
    @Previewable @State var text = ""
    ChallengesSearchBar(text: $text)
        .padding()
        .environment(DesignSystem.shared)
}

#Preview("Com texto") {
    @Previewable @State var text = "caminhada"
    ChallengesSearchBar(text: $text)
        .padding()
        .environment(DesignSystem.shared)
}

#Preview("Sober") {
    @Previewable @State var text = "caminhada"
    ChallengesSearchBar(text: $text)
        .padding()
        .environment(DesignSystem.preview(theme: .sober))
}

#Preview("Pop") {
    @Previewable @State var text = "caminhada"
    ChallengesSearchBar(text: $text)
        .padding()
        .environment(DesignSystem.preview(theme: .pop))
}

#Preview("Tech Nature") {
    @Previewable @State var text = "caminhada"
    ChallengesSearchBar(text: $text)
        .padding()
        .environment(DesignSystem.preview(theme: .techNature))
}
#endif
