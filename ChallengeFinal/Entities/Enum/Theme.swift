//
//  Theme.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 16/10/26.
//

import Foundation

// MARK: - Enum de temas
enum Theme: String, Codable, CaseIterable {
    case sober
    case pop
    case techNature
    
    var displayName: String {
        switch self {
        case .sober: return String(localized: "sober.")
        case .pop: return String(localized: "pop!")
        case .techNature: return String(localized: "tech nature")
        }
    }
    
    /// Nome do ícone alternativo do app (arquivo `.icon` em Utils).
    /// `nil` = ícone principal (`icon.icon`, que é o do sober).
    var appIconName: String? {
        switch self {
        case .sober: return nil
        case .pop: return "popIcon"
        case .techNature: return "techNatureIcon"
        }
    }

    ///Icone que aparece na tela de perfil na seção STREAK CARD
    var streakIcon: String {
        switch self {
        case .sober: return SoberStyle().icons.activityIcons[.physical]?.defaultClosed ?? "eightBall"
        case .pop: return PopStyle().icons.activityIcons[.social]?.defaultClosed ?? "tomato"
        case .techNature: return TechNatureStyle().icons.activityIcons[.cognitive]?.defaultClosed ?? "techCognitive"
        }
    }
    
    ///Icone que aparece na tela de perfil na seção de TEMAS
    var previewIcon: String {
        switch self {
        case .sober: return SoberStyle().icons.activityIcons[.physical]?.defaultClosed ?? "eightBall"
        case .pop: return PopStyle().icons.activityIcons[.cognitive]?.defaultClosed ?? "popDice"
        case .techNature: return TechNatureStyle().icons.activityIcons[.cognitive]?.defaultClosed ?? "techCognitive"
        }
    }
}
