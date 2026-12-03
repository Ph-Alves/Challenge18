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
    
    var body: some View {
        VStack(spacing: 6) {
            Image(designSystem.style.icons.feelingIcons[humor]?.base ?? "")
                .resizable()
                .scaledToFit()
                .frame(width: highlighted ? 63: 81)
            
            Text(humor.displayName)
                .foregroundStyle(designSystem.style.colors.textPrimary)
                .font(highlighted ? designSystem.style.typography.text3 : designSystem.style.typography.subtitle2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 8)
        .padding(.bottom, 8)
        .padding(.horizontal, 8)
        .frame(minWidth: 94)
        .background {
            RoundedRectangle(cornerRadius: 12)
                .fill(highlighted ? designSystem.style.colors.background : Color.clear)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(
                    highlighted ? designSystem.style.colors.background : Color.clear,
                    lineWidth: 1.5
                )
        }
    }
}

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
