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
/// Nenhum valor tem padrão: cada tema preenche todos.
struct ChallengeDisplayStyle {

    /// Deslocamento do círculo depois que ele sobe para abrir espaço ao diálogo, por categoria.
    let circleOffsets: CategoryValues<CGSize>
    /// Distância do bloco (diálogo + arquivar) até a borda de baixo.
    let actionsBottomPadding: CGFloat

    func circleOffset(for category: ActivityCategory) -> CGSize {
        circleOffsets[category]
    }
}
