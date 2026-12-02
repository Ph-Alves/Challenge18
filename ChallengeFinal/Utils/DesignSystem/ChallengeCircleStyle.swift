//
//  ChallengeCircleStyle.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 02/12/26.
//

import Foundation
import SwiftUI

/// Como o `ChallengeCircle` aberto é montado em cada tema.
/// Os assets continuam no `IconsSet`; aqui ficam só os ajustes visuais.
struct ChallengeCircleStyle {

    /// De onde vem a arte do círculo aberto.
    enum OpenArt {
        case distinct                       // usa o asset `defaultOpen` (arte própria, maior que a tela)
        case sameAsClosed(scale: CGFloat)   // reaproveita o `defaultClosed`, reduzido pela escala
    }

    /// Onde o texto do desafio fica em relação à arte.
    enum TextPlacement {
        case overlay                        // sobre a arte, deslocado pelo `textOffset` da categoria
        case below(spacing: CGFloat)        // abaixo da arte
    }

    /// Ajuste de uma categoria dentro do tema.
    struct CategoryLayout {
        var rotation: Angle = Angle()
        var textOffset: CGSize = .zero
        var textWidth: CGFloat = 224
        var usesInverseText: Bool = false   // true = `textInverse`, false = `textPrimary`
        var openArtWidth: CGFloat? = nil    // largura da arte aberta (`.distinct`); nil = tamanho natural do PNG
    }

    let openArt: OpenArt
    let textPlacement: TextPlacement
    let categories: [ActivityCategory: CategoryLayout]
    var closedIconSize: CGFloat? = nil      // nil = `ChallengeCircle.closedIconSize`

    func layout(for category: ActivityCategory) -> CategoryLayout {
        categories[category] ?? CategoryLayout()
    }

    /// Valores calibrados para o Sober (arte aberta própria, texto sobre a arte).
    static let standard = ChallengeCircleStyle(
        openArt: .distinct,
        textPlacement: .overlay,
        categories: [
            .cognitive: CategoryLayout(rotation: Angle(degrees: -8), textOffset: CGSize(width: -50, height: 20), usesInverseText: true),
            .physical: CategoryLayout(textWidth: 216),
            .sensorial: CategoryLayout(textOffset: CGSize(width: 30, height: -35)),
            .social: CategoryLayout(textOffset: CGSize(width: 60, height: -70))
        ])

    /// Valores tirados das telas do Pop no Figma (arte aberta redimensionada, texto sobre a arte).
    /// Offsets medidos a partir do centro da arte; a largura da lâmpada é estimada (o Figma não mostra a medida).
    static let pop = ChallengeCircleStyle(
        openArt: .distinct,
        textPlacement: .overlay,
        categories: [
            .cognitive: CategoryLayout(textOffset: CGSize(width: -3, height: 0), openArtWidth: 371),
            .physical: CategoryLayout(textOffset: CGSize(width: 0, height: 149), openArtWidth: 331),
            .sensorial: CategoryLayout(textOffset: CGSize(width: 0, height: -29), openArtWidth: 355),
            .social: CategoryLayout(textOffset: CGSize(width: 0, height: 33), openArtWidth: 331)
        ],
        closedIconSize: 311)
}
