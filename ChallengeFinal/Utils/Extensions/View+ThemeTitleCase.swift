//
//  View+ThemeTitleCase.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 05/12/26.
//

import SwiftUI

/// Aplica a caixa de texto que o tema define para os títulos (ex.: maiúsculas no Pop).
/// Usa `textCase` e não `uppercased()`: o texto continua o mesmo para o VoiceOver e para a tradução,
/// e quem usa não precisa de um `if` por tema.
private struct ThemeTitleCase: ViewModifier {
    @Environment(DesignSystem.self) private var designSystem

    func body(content: Content) -> some View {
        content.textCase(designSystem.style.layout.text.titleCase)
    }
}

extension View {
    /// Deixa o texto na caixa que o tema pede para os títulos (`ThemeLayout.text.titleCase`).
    func themeTitleCase() -> some View {
        modifier(ThemeTitleCase())
    }
}
