//
//   ActionDialogComponent.swift
//  ChallengeFinal
//
//  Created by Débora Cristina Silva Ferreira on 22/10/26.
//

import Foundation
import SwiftUI

enum TitleStyle {
    case large
    case timer
    
}

struct ActionDialogComponent: View {
    @Environment(DesignSystem.self) private var designSystem
    let activity: ActivityCategory

    /// `Text` (e não `LocalizedStringKey`) para quem chama decidir se traduz:
    /// `Text("literal")` é traduzido; `Text(variável)`, como o cronômetro, é mostrado como está.
    var title: Text
    var titleStyle: TitleStyle = .large

    var firstOptionText: LocalizedStringKey?
    var secondOptionText: LocalizedStringKey?
    
    var firstAction: () -> Void
    var secondAction: () -> Void
    
    var firstIcon: String? = nil
    var secondIcon: String? = nil
    var firstIconType: IconType = .asset
    
    var body: some View {
        VStack(spacing: 22) {
            title
                .foregroundStyle(designSystem.style.colors.textPrimary)
                .font(titleStyle == .large ? designSystem.style.typography.title3 : designSystem.style.typography.text4.bold())
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            

            HStack(spacing: 20) {
                CustomButtonComponent(
                    title: firstOptionText,
                    icon: firstIcon,
                    iconType: firstIconType,
                    type: .secondary,
                    action: firstAction
                )
                
                CustomButtonComponent(
                    title: secondOptionText ,
                    icon: secondIcon,
                    type: .primary,
                    action: secondAction
                )
                
            }

        }
        .padding(.vertical,24)
        .padding(.horizontal,30)
        .background(designSystem.style.colors.background)

        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(designSystem.style.colors.resolve(designSystem.style.colors.confirmChallengeStroke, for: activity), lineWidth: 1)
        )
        
    }
}

#Preview {
    let designSystem = DesignSystem.shared

    VStack(spacing: 24) {
        // Seletor de tema para testar o componente em todos os estilos direto no canvas
        Picker("Tema", selection: Binding(
            get: { designSystem.currentTheme },
            set: { designSystem.currentTheme = $0 }
        )) {
            ForEach(Theme.allCases, id: \.self) { theme in
                Text(theme.displayName).tag(theme)
            }
        }
        .pickerStyle(.segmented)

        ActionDialogComponent(
            activity: .physical,
            title: Text("gostaria de iniciar esse desafio?"),
            firstOptionText: "outro desafio",
            secondOptionText: "aceitar",
            firstAction: {
            },
            secondAction: {
            }
        )
    }
    .padding()
    .environment(designSystem)
}
