//
//  CircleIconButton.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

// MARK: - Botão circular cinza
// Usado no botão de arquivados (topo da lista) e no "devolver" de cada arquivado.
struct CircleIconButton: View {
    @Environment(DesignSystem.self) private var designSystem
    let icon: String
    var size: CGFloat = 40
    var padding: CGFloat = 10
    /// Cor do ícone. `nil` = o ícone do asset como ele é (que muda com o modo claro/escuro do sistema).
    /// Com cor, o ícone é pintado com ela: não depende do modo do sistema (nos temas de fundo fixo, como o Pop).
    var iconColor: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            iconImage
                .frame(width: size, height: size)
                .padding(padding)
        }
        .buttonStyle(.plain)
        .background(designSystem.style.colors.iconCircleBackground)
        .clipShape(Circle())

    }

    @ViewBuilder
    private var iconImage: some View {
        if let iconColor {
            Image(icon)
                .renderingMode(.template)
                .resizable()
                .foregroundStyle(iconColor)
        } else {
            Image(icon)
                .resizable()
        }
    }
}
#Preview {
    CircleIconButton(
        icon: DesignSystem.shared.style.icons.archivedChallengeIcon,
        size: 20,
        padding: 10,
        action: {}
    )
    .environment(DesignSystem.shared)
}

