//
//  ChallengeDisplayStyle.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 02/12/26.
//

import Foundation
import SwiftUI

/// Como a `ChallengeDisplayView` posiciona o círculo e o bloco de ações em cada tema.
/// Fica separado do `ChallengeCircleStyle` porque é decisão de layout da tela, não do componente.
struct ChallengeDisplayStyle {

    /// Deslocamento do círculo depois que ele sobe para abrir espaço ao diálogo, por categoria.
    let circleOffsets: [ActivityCategory: CGSize]
    /// Distância do bloco (diálogo + arquivar) até a borda de baixo.
    var actionsBottomPadding: CGFloat = 184

    func circleOffset(for category: ActivityCategory) -> CGSize {
        circleOffsets[category] ?? .zero
    }

    /// Valores calibrados para o Sober.
    static let standard = ChallengeDisplayStyle(
        circleOffsets: [
            .physical: CGSize(width: 0, height: -135),
            .cognitive: CGSize(width: 0, height: -120),
            .sensorial: CGSize(width: -30, height: -105),
            .social: CGSize(width: 0, height: -120)
        ])

    /// TODO: valores estimados a olho pelas telas do Figma (miniaturas); conferir no app.
    static let pop = ChallengeDisplayStyle(
        circleOffsets: [
            .physical: CGSize(width: 0, height: -200),
            .cognitive: CGSize(width: 0, height: -157),
            .sensorial: CGSize(width: 0, height: -120),
            .social: CGSize(width: 0, height: -170)
        ])

    /// TODO: valor único estimado a olho pelas telas do Figma (miniaturas); conferir no app.
    /// Só o Tech Nature usa 225 de padding inferior.
    static let techNature = ChallengeDisplayStyle(
        circleOffsets: [
            .physical: CGSize(width: 0, height: -210),
            .cognitive: CGSize(width: 0, height: -210),
            .sensorial: CGSize(width: 0, height: -210),
            .social: CGSize(width: 0, height: -210)
        ],
        actionsBottomPadding: 225)
}
