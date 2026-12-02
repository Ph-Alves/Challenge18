//
//  ChallengeCircle.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 22/10/26.
//

import SwiftUI

struct ChallengeCircle: View {
    
    //MARK: - Variações do ChallengeCircle
    //faço essa diferenciação porque o asset do theme Pop! não é o defaultClosed no carrossel da home.
    enum Variant {
        case standard       // defaultClosed
        case homeCarousel   // carrossel da Home
    }
    
    // MARK: - Variables
    @Environment(DesignSystem.self) private var designSystem
    
    let category: ActivityCategory
    let text: String?
    let isOpen: Bool
    var size: CGFloat? = nil
    var variant: Variant = .standard
    
    //aqui é a diferenciação, se a variant = homeCarousel, então minha var categoryIcon recebe category.homeCarousel
    private var categoryIcon: String {
        switch variant {
        case .standard:     category.defaultClosed
        case .homeCarousel: category.homeCarousel
        }
    }
    
    // Tamanho fixo do ícone fechado, independente do tamanho do PNG de cada tema
    // (os assets do Pop são bem maiores que os do Sober e estouravam a tela)
    static let closedIconSize: CGFloat = 346
    
    // Ajustes do círculo aberto vêm do tema (arte, posição do texto) e da categoria (rotação, offset, largura, cor)
    private var circleStyle: ChallengeCircleStyle {
        designSystem.style.challengeCircle
    }

    private var layout: ChallengeCircleStyle.CategoryLayout {
        circleStyle.layout(for: category)
    }

    // O tema só muda o tamanho fechado no fluxo padrão; o carrossel da Home segue o tamanho fixo
    private var closedSide: CGFloat {
        size ?? (variant == .standard ? circleStyle.closedIconSize : nil) ?? Self.closedIconSize
    }

    private var textColor: Color {
        layout.usesInverseText ? designSystem.style.colors.textInverse : designSystem.style.colors.textPrimary
    }

    // MARK: - View
    var body: some View {
        ZStack(alignment: .center) {
            if isOpen {
                openContent
            } else {
                Image(categoryIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: closedSide, height: closedSide)
            }
        }
    }

    // MARK: - Aberto
    @ViewBuilder
    private var openContent: some View {
        switch circleStyle.textPlacement {
        case .overlay:
            ZStack(alignment: .center) {
                openArt

                if let text {
                    challengeText(text)
                        .offset(layout.textOffset)
                }
            }
        case .below(let spacing):
            VStack(spacing: spacing) {
                openArt

                if let text {
                    challengeText(text)
                }
            }
        }
    }

    @ViewBuilder
    private var openArt: some View {
        switch circleStyle.openArt {
        case .distinct:
            if let width = layout.openArtWidth {
                Image(category.defaultOpen)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width)
                    .rotationEffect(layout.rotation)
            } else {
                Image(category.defaultOpen)
                    .rotationEffect(layout.rotation)
            }
        case .sameAsClosed(let scale):
            let side = (size ?? Self.closedIconSize) * scale
            Image(category.defaultClosed)
                .resizable()
                .scaledToFit()
                .frame(width: side, height: side)
                .rotationEffect(layout.rotation)
        }
    }

    private func challengeText(_ text: String) -> some View {
        Text(text)
            .font(designSystem.style.typography.text1)
            .foregroundStyle(textColor)
            .frame(maxWidth: layout.textWidth)
            .multilineTextAlignment(.center)
    }
}

// MARK: - Preview
#Preview("aberto") {
    // A arte do círculo aberto tem tamanho fixo (maior que a tela); no app ela é posicionada pela
    // ChallengeDisplayView. Aqui reduzimos só para a arte inteira caber no preview.
//    DesignSystem.shared.currentTheme = .pop
    ChallengeCircle(category: .cognitive, text: "faça o seu cárdio sem abrir redes sociais", isOpen: true)
        .environment(DesignSystem.shared)
}

#Preview("fechado") {
//    DesignSystem.shared.currentTheme = .pop
    ChallengeCircle(category: .sensorial, text: nil, isOpen: false, size: 240)
        .environment(DesignSystem.shared)
}

#Preview("aberto - tech nature") {
    DesignSystem.shared.currentTheme = .techNature
    return ChallengeCircle(category: .physical, text: "faça o seu cárdio sem abrir redes sociais", isOpen: true)
        .environment(DesignSystem.shared)
}

#Preview("aberto - pop") {
    DesignSystem.shared.currentTheme = .pop
    return ChallengeCircle(category: .social, text: "faça o seu cárdio sem abrir redes sociais", isOpen: true)
        .environment(DesignSystem.shared)
}
