//
//  DialogStyle.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 01/12/26.
//

import SwiftUI

/// O que muda nos pop-ups (ex.: "que tal refletir?") de um tema para outro.
/// Fontes e cores base continuam vindo de `Typography` e `ColorPalette`; aqui fica só
/// o que é exclusivo do pop-up.
struct DialogStyle {
    /// Fonte do título do pop-up, escolhida dentro da `Typography` do tema.
    let titleFont: KeyPath<Typography, Font>
    /// Pop: títulos em CAIXA ALTA. Sober: tudo minúsculo, como está escrito.
    let uppercasedTitles: Bool
    /// Borda do pop-up. `.clear` = sem borda.
    let border: Color
    /// Fundo do card do desafio por categoria. `nil` = card sem fundo, só com borda.
    let cardFill: [ActivityCategory: Color]?
    /// Fundo atrás do ícone do desafio (quadradinho do pop). `nil` = ícone solto.
    let iconBackground: Color?
}
