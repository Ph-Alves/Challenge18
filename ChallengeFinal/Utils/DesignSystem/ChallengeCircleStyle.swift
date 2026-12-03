//
//  ChallengeCircleStyle.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 02/12/26.
//

import Foundation
import SwiftUI

/// Como o `ChallengeCircle` é montado em cada tema.
/// Os assets continuam no `IconsSet`; aqui ficam só os ajustes visuais.
/// Nenhum valor tem padrão: cada tema preenche todos.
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
        let rotation: Angle
        let textOffset: CGSize
        let textWidth: CGFloat
        let usesInverseText: Bool           // true = `textInverse`, false = `textPrimary`
        let openArtWidth: CGFloat?          // largura da arte aberta (`.distinct`); nil = tamanho natural do PNG
    }

    let openArt: OpenArt
    let textPlacement: TextPlacement
    let categories: CategoryValues<CategoryLayout>
    /// Lado do círculo fechado, em pt.
    let closedIconSize: CGFloat

    func layout(for category: ActivityCategory) -> CategoryLayout {
        categories[category]
    }
}
