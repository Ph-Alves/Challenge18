//
//  PhotoCard.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 26/10/26.
//

import SwiftUI

/// Card de foto reutilizável.
///
/// - Sem foto: mostra o placeholder.
/// - Com foto: mostra a imagem preenchendo o card, sem borda.

///
/// Uso simples (só exibir uma foto, ex.: no resumo ou no histórico):
/// ```swift
/// PhotoCard(photo: image)
/// ```

struct PhotoCard: View {
    @Environment(DesignSystem.self) private var designSystem

    /// Onde o card aparece. Só o `.summary` pode ganhar a borda na cor do humor (e só nos temas que pedem).
    enum Kind {
        /// Card da lista de desafios (e demais usos pequenos): sem borda de humor.
        case card
        /// Visualização na `SummaryView`: ganha a borda de humor se o tema pedir.
        case summary
    }

    /// Foto a mostrar. `nil` = estado vazio (pontilhado).
    let photo: Image?
    
    /// Humor que define a cor da borda (só no `.summary`, nos temas com borda).
    let humor: Humor?

    /// Onde o card aparece (define se a borda de humor pode aparecer).
    var kind: Kind = .card

    /// Altura do card. A largura ocupa todo o espaço disponível.
    var height: CGFloat = 150

    /// Arredondamento dos cantos.
    var cornerRadius: CGFloat = 26

    /// Tamanho do placeholder (estado sem foto). `nil` = preenche o card. Vem do tema, por quem usa o card.
    var placeholderSize: CGSize? = nil

    var body: some View {
        content
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .clipShape(.rect(cornerRadius: cornerRadius))
    }

    /// Espessura da borda de humor: só no `.summary`, e o tema define quanto (`0` = sem borda).
    private var strokeWidth: CGFloat {
        kind == .summary ? designSystem.style.layout.challenges.summaryPhotoStrokeWidth : 0
    }

    @ViewBuilder
    private var content: some View {
        if let photo {
            photo
                .resizable()
                .scaledToFill()
                .overlay {
                    if let humor, strokeWidth > 0 {
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(designSystem.style.colors.resolve(.emotionColor, for: humor), lineWidth: strokeWidth)
                    }
                }
        } else {
            let placeholder = Image(designSystem.style.icons.photoPlaceholder)
                .resizable()
                .scaledToFit()

            if let placeholderSize {
                placeholder.frame(width: placeholderSize.width, height: placeholderSize.height)
            } else {
                placeholder
            }
        }
    }
}

// MARK: - Previews

#Preview("Vazio") {
    PhotoCard(
        photo: nil,
        humor: .neutral
    )
    .padding(48)
    .environment(DesignSystem.shared)
}

#Preview("Com foto") {
    PhotoCard(
        photo: Image(systemName: "person.crop.square.fill"),
        humor: nil
    )
    .environment(DesignSystem.shared)
    .padding(48)
    .environment(DesignSystem.shared)
}

#Preview("Só exibição, menor") {
    PhotoCard(
        photo: Image(systemName: "person.crop.square.fill"),
        humor: nil,
        height: 160,
        cornerRadius: 20
    )
    .padding(48)
    .environment(DesignSystem.shared)
}
