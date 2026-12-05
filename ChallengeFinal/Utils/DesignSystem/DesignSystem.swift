//
//  DesignSystem.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 16/10/26.
//

import SwiftUI

@Observable
final class DesignSystem {
    static let shared = DesignSystem()

    /// Trocar o tema troca o estilo (cores, fontes, ícones de dentro do app)
    /// e também o ícone do app na tela inicial.
    var currentTheme: Theme {
        didSet {
            style = currentTheme.style
            appIconWorker.applyIcon(for: currentTheme)
        }
    }
    private(set) var style: ThemeStyleProtocol

    @ObservationIgnored private let appIconWorker: AppIconWorkerProtocol

    private init(currentTheme: Theme = .sober, appIconWorker: AppIconWorkerProtocol = AppIconWorker()) {
        self.currentTheme = currentTheme
        self.style = currentTheme.style
        self.appIconWorker = appIconWorker
    }
}

#if DEBUG
extension DesignSystem {
    /// Instância isolada para Previews: não altera o `shared` nem troca o ícone do app.
    static func preview(theme: Theme) -> DesignSystem {
        DesignSystem(currentTheme: theme, appIconWorker: PreviewAppIconWorker())
    }
}

private struct PreviewAppIconWorker: AppIconWorkerProtocol {
    func applyIcon(for theme: Theme) {}
}
#endif

extension Theme {
    var style: ThemeStyleProtocol {
        switch self {
        case .sober: return SoberStyle()
        case .pop: return PopStyle()
        case .techNature: return TechNatureStyle()
        }
    }
}
