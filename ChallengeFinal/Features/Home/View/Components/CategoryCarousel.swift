//
//  CategoryCarousel.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 16/11/26.
//

import SwiftUI

// Mostra o círculo da categoria atual no centro e, nas laterais, o da categoria
// anterior (esquerda) e o da próxima (direita), reduzidos e cortados pela borda da tela.
//
// Como a troca anima: a View que usa o carrossel muda `slide` de 0 para -1 (próxima)
// ou +1 (anterior) com animação. Todos os círculos andam um "slot" para o lado:
// o vizinho cresce e toma o centro, e o atual encolhe e vai para a lateral.
// Quando a animação termina, a categoria atual é trocada e `slide` volta para 0 sem animar:
// como os slots passam a mostrar as categorias novas, o resultado visual é idêntico (sem "pulo").
struct CategoryCarousel: View {
    // MARK: - Variables
    @Environment(DesignSystem.self) private var designSystem

    let current: ActivityCategory
    let slide: CGFloat
    let onTapCenter: () -> Void

    // Tamanho dos vizinhos em relação ao círculo central
    private let sideScale: CGFloat = 0.6
    // Distância entre os centros de dois slots, em pt (vem do tema)
    private var slotDistance: CGFloat { designSystem.style.layout.homeCarousel.slotDistance }
    // Tamanho fixo de cada círculo: o layout não depende mais do tamanho do PNG do tema
    private let circleSize: CGFloat = ChallengeCircle.closedIconSize

    // MARK: - View
    var body: some View {
        // Slots -2...2: os de ±2 ficam fora da tela e só entram durante a animação.
        ZStack {
            ForEach(-2...2, id: \.self) { slot in
                circle(at: slot)
            }
        }
        // Limita o espaço que o carrossel ocupa na tela (sem isso ele assume o tamanho do maior asset)
        .frame(width: circleSize, height: circleSize)
    }

    // MARK: - Private Functions
    @ViewBuilder
    private func circle(at slot: Int) -> some View {
        // Posição do slot já com o deslize atual (ex.: slot 1 com slide -1 vai para 0 = centro)
        let position = CGFloat(slot) + slide
        // Cresce até 1 no centro e fica em `sideScale` a partir de 1 slot de distância
        let scale = 0.8 - (1 - sideScale) * min(abs(position), 1)

        ChallengeCircle(category: current.shifted(by: slot), text: nil, isOpen: false, variant: .homeCarousel)
            // O frame vem ANTES do scaleEffect: scaleEffect só muda o desenho, não o layout
            .frame(width: circleSize, height: circleSize)
            // O nome da categoria entra antes do scaleEffect para encolher junto com o card
            .overlay {
                if let textBottomInset = designSystem.style.layout.homeCarousel.textBottomInset {
                    CategoryText(category: current.shifted(by: slot))
                        .font(designSystem.style.typography.title1)
                        .themeTitleCase()
                        .foregroundStyle(designSystem.style.colors.textPrimary)
                        .lineLimit(1)
                        .offset(y: circleSize / 2 - textBottomInset)
                }
            }
            .scaleEffect(scale)
            .offset(x: position * slotDistance)
            .onTapGesture {
                // Só o círculo central inicia a atividade
                if slot == 0 { onTapCenter() }
            }
    }
}

// MARK: - Preview
#Preview("Sober") {
    DesignSystem.shared.currentTheme = .sober
    return CategoryCarousel(current: .physical, slide: 0, onTapCenter: {})
        .environment(DesignSystem.shared)
}

#Preview("Pop") {
    DesignSystem.shared.currentTheme = .pop
    return CategoryCarousel(current: .cognitive, slide: 0, onTapCenter: {})
        .environment(DesignSystem.shared)
}

#Preview("Tech Nature") {
    DesignSystem.shared.currentTheme = .techNature
    return CategoryCarousel(current: .cognitive, slide: 0, onTapCenter: {})
        .environment(DesignSystem.shared)
}
