//
//  RegisteredActivityCard.swift
//  ChallengeFinal
//
//  Created by Débora Cristina Silva Ferreira on 23/10/26.
//

import Foundation
import SwiftUI

struct RegisteredActivityCard: View {
    @Environment(DesignSystem.self) private var designSystem
    var title: String
    var category: ActivityCategory
    var humor: Humor?
    let photo: Image?

    /// Borda na cor da categoria do desafio (ou cor fixa, conforme o tema).
    private var strokeColor: Color {
        let colors = designSystem.style.colors
        return colors.resolve(colors.registeredCardStroke, for: category)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(alignment: .leading, spacing: 12) {
                PhotoCard(photo: photo, humor: humor, height: 120, cornerRadius: 16, placeholderSize: designSystem.style.layout.challenges.cardPlaceholderSize)

                Text(title)
                    .truncationMode(.tail)
                    .lineLimit(1)
                    .font(designSystem.style.typography.text3)
                    .themeTitleCase()
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .padding(.leading, 2)
                    .padding(.trailing, humor == nil ? 0 : 30)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(designSystem.style.colors.background)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(strokeColor, lineWidth: 1)
            )

            if let humor {
                HumorIconBadge( humor: humor, size: 52).offset(x: 22, y: 28)
            }
        }
    }
}

#if DEBUG
//MARK: - Previews
#Preview("Sober") {
    RegisteredActivityCardPreview()
        .environment(DesignSystem.preview(theme: .sober))
}

#Preview("Pop") {
    RegisteredActivityCardPreview()
        .environment(DesignSystem.preview(theme: .pop))
}

#Preview("Tech Nature") {
    RegisteredActivityCardPreview()
        .environment(DesignSystem.preview(theme: .techNature))
}

private struct RegisteredActivityCardPreview: View {
    var body: some View {
        HStack(spacing: 24) {
            RegisteredActivityCard(title: "Com foto e texto grande", category: .physical, humor: .veryPleasant, photo: Image(systemName: "person.crop.square.fill"))
            RegisteredActivityCard(title: "Sem foto e sem humor", category: .social, humor: nil, photo: nil)
        }
        .padding(32)
    }
}
#endif

