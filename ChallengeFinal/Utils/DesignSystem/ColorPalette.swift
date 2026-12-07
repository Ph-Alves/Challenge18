//
//  ThemeStyle.swift
//  ChallengeFinal
//
//  Created by Rebeca Maria de Morais Guimães on 03/11/26.
//

import Foundation
import SwiftUI


struct ColorPalette {
    
     //específico da home:
     let todayWeekStroke: Color
     let tomorrowWeekStroke: Color
     
     //comuns para todos:
     let textPrimary: Color
     let textInverse: Color
     let background: Color
     let textConstantLight: Color
     
     
     //botoes -- comuns para todos
     let buttonPrimaryBackground: Color
     let buttonPrimaryText: Color
     let buttonSecondaryBackground: Color
     let buttonSecondaryText: Color
     let buttonSecondaryStroke: Color
     let buttonTertiaryText: Color      // o .tertiary não tem fundo (clear)
     
     
     //específico para a tela de sortear desafio:
     let confirmChallengeStroke: CategoryColorRule
     
     //específico para a tela de desafio aceito
     let acceptedCardBackground: CategoryColorRule
     let AcceptedCardText: Color
     
     //cores da categoria
    let themeVeryPleasant: Color
    let themePleasant: Color
    let themeNeutral: Color
    let themeVeryUnpleasant: Color
    let themeUnpleasant: Color
     
     //tela de desafios
     let iconCircleBackground: Color
     let challengeCardStroke: Color
     let registeredCardStroke: CategoryColorRule // borda do RegisteredActivityCard (cor da categoria do desafio)
     let emotionComponentBackground: CategoryColorRule
     let archivedCardBackground: CategoryColorRule
     
     //tela de sentimentos
     let feelingsBoardBackground: Color
     let feelingsBoardStroke: Color
     let feelingsBarStroke: Color
     let feelingsChallengeCardStroke: CategoryColorRule
     let emotionCardBackground: EmotionColorRule
     let emotionCardText: Color
     let emotionCardSelectedBackground: EmotionColorRule
     let emotionCardSelectedText: Color
     let emotionCardStroke: EmotionColorRule
     
     //cores das categorias:
     let themeCognitiveColor: Color
     let themeSensorialColor: Color
     let themePhysicalColor: Color
     let themeSocialColor: Color
     
     //tela de perfil
     let profileInfoBackground: Color
     let profileInfoText: Color
     let profileInfoStroke: Color
     let themeProfileButtonBackground: Color
     let themeProfileText: Color
     let themeProfileBackgroundNotSelected: Color
     let backGroundCard: Color
}

// MARK: - Cores que dependem da categoria ou da emoção
// (as regras CategoryColorRule e EmotionColorRule ficam em ColorRules.swift)

extension ColorPalette {

    /// Cor de cada categoria no tema atual.
    func categoryColor(_ category: ActivityCategory) -> Color {
        switch category {
        case .cognitive: return themeCognitiveColor
        case .sensorial: return themeSensorialColor
        case .physical:  return themePhysicalColor
        case .social:    return themeSocialColor
        }
    }

    /// Cor de cada emoção no tema atual.
    func emotionColor(_ humor: Humor) -> Color {
        switch humor {
        case .veryPleasant:   return themeVeryPleasant
        case .pleasant:       return themePleasant
        case .neutral:        return themeNeutral
        case .unpleasant:     return themeUnpleasant
        case .veryUnpleasant: return themeVeryUnpleasant
        }
    }
    
    /// Essa função transforma uma regra em uma cor de verdade
    /// Os tokens que dependem da categoria (como o acceptedCardBackground) não guardam uma cor. Eles guardam uma instrução de qual cor usar, logo essa função é responsável por receber a regra e devolver uma color pra View.
    /// Esse é um exemplo de uso:
    /// Ex.: colors.resolve(colors.acceptedCardBackground, for: challenge.category)
    func resolve(_ rule: CategoryColorRule, for category: ActivityCategory) -> Color {
        switch rule {
        case .fixed(let color): return color
        case .categoryColor:    return categoryColor(category)
        }
    }

    /// Ex.: colors.resolve(colors.emotionCardBackground, for: humor)
    func resolve(_ rule: EmotionColorRule, for humor: Humor) -> Color {
        switch rule {
        case .fixed(let color): return color
        case .emotionColor:     return emotionColor(humor)
        }
    }
}

/*
struct ColorPalette {
    let backgroundPrimary: Color
    let backgroundInverse: Color
    let fillPrimary: Color
    let fillPlaceholder: Color
    let fillConstantDark: Color
    let fillConstantLight: Color
    let textPrimary: Color
    let textSecondary: Color
    let textInverse: Color
    let strokeDefault: Color
    let strokeSecondary: Color
    let strokeMuted: Color
    let emotionOtimo: Color
    let emotionAgradavel: Color
    let emotionNeutro: Color
    let emotionDesagradavel: Color
    let emotionPessimo: Color
    let emotionBGFill: Color
    let strokeConstantDark: Color
    let strokeConstantLight: Color
    let profileHeaderText: Color
}
 */

/*
 //específico da home:
 let todayWeekStroke: Color
 let tomorrowWeekStroke: Color
 
 //comuns para todos:
 let textPrimary: Color
 let textInverse: Color
 let background: Color
 let textConstantLight: Color
 
 
 //botoes -- comuns para todos
 let buttonPrimaryBackground: Color
 let buttonPrimaryText: Color
 let buttonSecondaryBackground: Color
 let buttonSecondaryText: Color
 let buttonTertiaryText: Color
 
 
 //específico para a tela de sortear desafio:
 confirmChallengeStroke: Color
 
 //específico para a tela de desafio aceito
 let acceptedCardBackground: Color
 
 //cores da categoria
 let themeVeryPleasant
 let themePleasant
 let themeNeutral
 let themeVeryUnpleasant
 let themeUnpleasant
 
 //tela de desafios
 let iconCircleBackground: Color
 let challengeCardStroke: Color
 let emotionComponentBackground: Color
 let archivedCardBackground: Color
 
 //tela de sentimentos
 let feelingsBoardBackground: Color
 let feelingsBoardStroke: Color
 let feelingsBarStroke: Color
 let feelingsChallengeCardStroke: Color
 let emotionCardBackground: Color
 let emotionCardText: Color
 let emotionCardSelectedBackground: Color
 let emotionCardSelectedText: Color
 let emotionCardStroke: Color
 
 //cores das categorias:
 let themeCognitiveColor: Color
 let themeSensorialColor: Color
 let themePhysicalColor: Color
 let themeSocialColor: Color
 
 //tela de perfil
 let profileInfoBackground: Color
 let profileInfoText: Color
 let profileInfoStroke: Color
 let themeProfileButtonBackground: Color
 let themeProfileText: Color
 let themeProfileBackgroundNotSelected: Color //nao precisa criar asset
 
 
 */
