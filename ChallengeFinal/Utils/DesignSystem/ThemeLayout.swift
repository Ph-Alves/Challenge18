//
//  ThemeLayout.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 03/12/26.
//

import Foundation
import SwiftUI

/// Ajustes de tamanho e posição que variam de tema para tema, agrupados por tela ou componente.
/// Todo valor está em pt e nenhum tem padrão: cada tema preenche todos, e o compilador cobra o que faltar.
struct ThemeLayout {
    let circle: ChallengeCircleStyle
    let homeCarousel: HomeCarouselStyle
    let challengeDisplay: ChallengeDisplayStyle
    let challenges: ChallengesStyle
    let humorBadge: HumorBadgeStyle
    let text: TextStyle
}

/// Caixa de texto dos títulos do tema.
struct TextStyle {
    /// `.uppercase` = títulos em maiúsculas (Pop). `nil` = o texto como foi escrito.
    let titleCase: Text.Case?
    /// `true` = o título do card de desafio (aceito e em andamento) em negrito.
    let cardTitleIsBold: Bool
}

/// Um valor para cada categoria. Sem dicionário: esquecer uma categoria vira erro de compilação.
struct CategoryValues<Value> {
    let physical: Value
    let cognitive: Value
    let sensorial: Value
    let social: Value

    subscript(category: ActivityCategory) -> Value {
        switch category {
        case .physical:  physical
        case .cognitive: cognitive
        case .sensorial: sensorial
        case .social:    social
        }
    }
}

/// Carrossel de categorias da Home.
struct HomeCarouselStyle {
    /// Distância entre os centros de dois slots vizinhos.
    let slotDistance: CGFloat
    /// Onde o nome da categoria fica dentro de cada card, medido do centro do texto até a base do card.
    /// `nil` = o texto fica abaixo do carrossel, fora do card.
    let textBottomInset: CGFloat?
}

/// Tela de Challenges e o resumo aberto a partir dela.
struct ChallengesStyle {
    /// Lado do ícone de categoria nos filtros.
    let filterIconSize: CGFloat
    /// Tamanho do placeholder do `PhotoCard` sem foto, no card da lista. `nil` = preenche o card.
    let cardPlaceholderSize: CGSize?
    /// Tamanho do placeholder do `PhotoCard` sem foto, no resumo. `nil` = preenche o card.
    let summaryPlaceholderSize: CGSize?
    /// Espessura da borda na cor do humor em volta da foto do resumo. `0` = sem borda.
    let summaryPhotoStrokeWidth: CGFloat
    /// Espessura da borda das linhas de desafios arquivados. `0` = sem borda.
    let archivedRowStrokeWidth: CGFloat
    /// Lado do ícone da categoria nas linhas de desafios arquivados.
    let archivedIconSize: CGFloat
    /// Fundo atrás do ícone da categoria nas linhas de arquivados. `nil` = sem fundo.
    let archivedIconBackground: Color?
}
