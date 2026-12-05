//
//  HumorBadgeStyle.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 03/12/26.
//

import Foundation
import SwiftUI

/// Como o selo de humor do resumo (`EmojiLabelComponent` destacado) é montado e posicionado em cada tema.
/// A altura do selo é flexível (o texto é gerado em código e acompanha o Dynamic Type):
/// `minWidth` e `minHeight` são só tamanhos mínimos.
/// Nenhum valor tem padrão: cada tema preenche todos.
struct HumorBadgeStyle {

    /// Onde o selo fica em relação ao `PhotoCard`: o canto onde ele se ancora e o deslocamento a partir dele.
    struct Placement {
        let alignment: Alignment
        let offset: CGSize
    }

    /// `false` = só a imagem do humor, sem o texto.
    let showsLabel: Bool
    /// `false` = sem fundo nem borda.
    let hasBackground: Bool
    /// `true` = o fundo usa a cor do humor (`emotionCardBackground`) e o ícone é a versão branca.
    /// `false` = o fundo usa a cor de fundo da tela e o ícone é o normal.
    let usesHumorBackground: Bool
    let imageWidth: CGFloat
    let minWidth: CGFloat
    let minHeight: CGFloat
    /// Raio dos cantos de cima e de baixo do fundo (raio de cima grande = formato de arco).
    let topCornerRadius: CGFloat
    let bottomCornerRadius: CGFloat
    /// Posição quando o resumo tem foto.
    let withPhoto: Placement
    /// Posição quando o resumo está sem foto (placeholder).
    let withoutPhoto: Placement
}
