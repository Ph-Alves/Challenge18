//
//  EmojiLabelComponent.swift
//  ChallengeFinal
//
//  Created by Débora Cristina Silva Ferreira on 23/10/26.
//

import Foundation
import SwiftUI

struct EmojiLabelComponent: View {
    @Environment(DesignSystem.self) private var designSystem

    var humor: Humor
    var highlighted: Bool = false

    /// Tamanho e forma do selo destacado vêm do tema; o modo normal segue fixo.
    private var badge: HumorBadgeStyle { designSystem.style.layout.humorBadge }

    private var showsLabel: Bool { !highlighted || badge.showsLabel }
    private var showsBackground: Bool { highlighted && badge.hasBackground }
    private var usesHumorBackground: Bool { highlighted && badge.usesHumorBackground }

    private var backgroundColor: Color {
        usesHumorBackground
            ? designSystem.style.colors.resolve(designSystem.style.colors.emotionCardBackground, for: humor)
            : designSystem.style.colors.background
    }

    /// Sobre o fundo na cor do humor o ícone é a versão branca.
    private var iconName: String {
        let icons = designSystem.style.icons.feelingIcons[humor]
        return (usesHumorBackground ? icons?.white : icons?.base) ?? ""
    }

    /// A altura é flexível (o texto acompanha o Dynamic Type), então só há tamanhos mínimos.
    private var backgroundShape: UnevenRoundedRectangle {
        let top = highlighted ? badge.topCornerRadius : 12
        let bottom = highlighted ? badge.bottomCornerRadius : 12
        return UnevenRoundedRectangle(topLeadingRadius: top, bottomLeadingRadius: bottom, bottomTrailingRadius: bottom, topTrailingRadius: top)
    }

    var body: some View {
        VStack(spacing: 6) {
            Image(iconName)
                .resizable()
                .scaledToFit()
                .frame(width: highlighted ? badge.imageWidth : 81)

            if showsLabel {
                Text(humor.displayName)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .font(highlighted ? designSystem.style.typography.text3 : designSystem.style.typography.subtitle2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.top, 8)
        .padding(.bottom, 8)
        .padding(.horizontal, 8)
        .frame(minWidth: highlighted ? badge.minWidth : 94, minHeight: highlighted ? badge.minHeight : nil)
        .background {
            backgroundShape
                .fill(showsBackground ? backgroundColor : Color.clear)
        }
        .overlay {
            backgroundShape
                .stroke(
                    showsBackground ? backgroundColor : Color.clear,
                    lineWidth: 1.5
                )
        }
    }
}

#if DEBUG
#Preview("Sober") {
    EmojiLabelPreview(theme: .sober)
}

#Preview("Pop") {
    EmojiLabelPreview(theme: .pop)
}

#Preview("Tech Nature") {
    EmojiLabelPreview(theme: .techNature)
}

/// Mostra o componente nos estados normal e destacado para o tema informado.
private struct EmojiLabelPreview: View {
    let theme: Theme

    var body: some View {
        // Cada preview usa sua própria instância, sem mutar estado observado durante o body.
        HStack {
            EmojiLabelComponent(humor: .pleasant, highlighted: false)
            EmojiLabelComponent(humor: .pleasant, highlighted: true)
            EmojiLabelComponent(humor: .veryUnpleasant, highlighted: false)
        }
        .padding()
        .environment(DesignSystem.preview(theme: theme))
    }
}
#endif
