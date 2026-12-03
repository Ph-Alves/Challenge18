//
//  CustomButtonComponent.swift
//  ChallengeFinal
//
//  Created by Débora Cristina Silva Ferreira on 22/10/26.
//

import Foundation
import SwiftUI

enum CustomButtonType {
    case primary
    case secondary
    case tertiary
}

enum IconType {
    case sf
    case asset
}

struct CustomButtonComponent: View {
    @Environment(DesignSystem.self) private var designSystem

    let title: LocalizedStringKey?
    let icon: String?
    var iconType: IconType = .asset
    var type: CustomButtonType = .primary
    var action: () -> Void
    
    private var backgroundColor: Color {
        switch type {
        case .primary:
            return designSystem.style.colors.buttonPrimaryBackground
        case .secondary:
            return designSystem.style.colors.buttonSecondaryBackground
        case .tertiary:
            return Color.clear

        }
    }
    
    private var borderColor: Color {
        switch type {
        case .secondary:
            return designSystem.style.colors.buttonSecondaryStroke
        case .primary:
            return designSystem.style.colors.buttonPrimaryBackground
        case .tertiary:
            return .clear
        }
    }
    
    private var foregroundColor: Color {
        
        switch type {
        case .primary:
            return designSystem.style.colors.buttonPrimaryText
        case .secondary:
            return designSystem.style.colors.buttonSecondaryText
        case .tertiary:
            return designSystem.style.colors.buttonTertiaryText
        }
        
    }
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon {
                    switch iconType {
                    case .sf:
                        Image(systemName: icon)
                    case .asset:
                        Image(icon)
                    }
                }
                
                if let title {
                    Text(title)
                        .font(designSystem.style.typography.text2)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(backgroundColor)
            .foregroundStyle(foregroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 36))
            .overlay(
                RoundedRectangle(cornerRadius: 36 ).stroke(borderColor, lineWidth: 1)
            )
            .lineLimit(1)
        }.buttonStyle(.plain)
        
    }
}

#Preview {
    CustomButtonComponent(title: "arquivar", icon: "calendar", type: .primary, action: {}).environment(DesignSystem.shared)

    CustomButtonComponent(title: "arquivar", icon: "", type: .secondary, action: {})    .environment(DesignSystem.shared)

    CustomButtonComponent(title: "arquivar", icon: "calendar", type: .tertiary, action: {})    .environment(DesignSystem.shared)


}


#Preview {
    CustomButtonComponent(title: "arquivar", icon: "calendar", type: .secondary, action: {})
        .environment(DesignSystem.shared)
}
