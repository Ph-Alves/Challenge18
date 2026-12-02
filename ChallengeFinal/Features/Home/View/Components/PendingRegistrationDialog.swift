//
//  PendingRegistrationDialog.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 01/12/26.
//

import SwiftUI

/// Pop-up da Home para retomar o registro (humor e foto) de um desafio já concluído,
/// quando o app foi fechado antes de terminar esse registro.
/// Só mostra o que recebe: quem decide o que acontece nos botões é o Interactor.
///
/// Aparece no meio da tela, com blur atrás. Tocar fora do card fecha ("agora não").
/// O visual muda por tema via `designSystem.style.dialog`.
struct PendingRegistrationDialog: View {
    @Environment(DesignSystem.self) private var designSystem

    let pending: PendingRegistrationViewModel
    let onReflect: () -> Void
    let onDismiss: () -> Void

    private var style: ThemeStyleProtocol { designSystem.style }
    private var dialog: DialogStyle { style.dialog }

    var body: some View {
        ZStack {
            // Blur atrás: o pop-up é a única coisa tocável enquanto está aberto.
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)
                .accessibilityLabel("fechar")
                .accessibilityAddTraits(.isButton)

            VStack(spacing: 20) {
                Text(cased("que tal refletir?"))
                    .font(style.typography[keyPath: dialog.titleFont])

                Text("você fechou o app sem refletir sobre o desafio realizado, gostaria de registrar seus sentimentos?")
                    .font(style.typography.text2)
                    .multilineTextAlignment(.center)

                challengeCard
                    .padding(.top, 8)

                CustomButtonComponent(title: "reflita!", icon: nil, type: .primary, action: onReflect)
                    .padding(.horizontal, 36)
                    .padding(.top, 28)
            }
            .foregroundStyle(style.colors.textPrimary)
            .padding(.vertical, 28)
            .padding(.horizontal, 22)
            .background(style.colors.backgroundPrimary)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(dialog.border, lineWidth: 1)
            )
            .padding(.horizontal, 32)
        }
        .accessibilityAddTraits(.isModal)
    }

    // Card do desafio: ícone da categoria, título e data em que foi finalizado.
    private var challengeCard: some View {
        let fill = dialog.cardFill?[pending.category]

        return HStack(spacing: 14) {
            categoryIcon

            VStack(alignment: .leading, spacing: 4) {
                Text(cased(pending.title))
                    .font(style.typography.subtitle3)
                    .lineLimit(2)
                Text(pending.completedAt)
                    .font(style.typography.text3)
            }
            Spacer(minLength: 0)
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(fill ?? .clear)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                // Card com cor de categoria (pop) não leva borda.
                .stroke(fill == nil ? style.colors.strokeDefault : .clear, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var categoryIcon: some View {
        let asset = style.icons.activityIcons[pending.category]?.defaultClosed ?? ""
        let icon = Image(asset)
            .resizable()
            .scaledToFit()

        if let background = dialog.iconBackground {
            icon
                .padding(6)
                .frame(width: 44, height: 44)
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: 8))
        } else {
            icon.frame(width: 44, height: 44)
        }
    }

    private func cased(_ text: String) -> String {
        dialog.uppercasedTitles ? text.uppercased() : text
    }
}

#Preview("sober") {
    PendingRegistrationDialog(
        pending: PendingRegistrationViewModel(title: "título do desafio",
                                              completedAt: "finalizado em: 25/03/2026",
                                              category: .sensorial),
        onReflect: {},
        onDismiss: {}
    )
    .environment(DesignSystem.shared)
}

#Preview("pop") {
    let designSystem = DesignSystem.shared
    designSystem.currentTheme = .pop
    return PendingRegistrationDialog(
        pending: PendingRegistrationViewModel(title: "título desafio",
                                              completedAt: "finalizado em: 25/03/2026",
                                              category: .physical),
        onReflect: {},
        onDismiss: {}
    )
    .environment(designSystem)
}
