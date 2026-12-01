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
struct PendingRegistrationDialog: View {
    @Environment(DesignSystem.self) private var designSystem

    let pending: PendingRegistrationViewModel
    let onReflect: () -> Void
    let onDismiss: () -> Void

    var body: some View {
        ZStack {
            // Fundo escurecido: o pop-up é a única coisa tocável enquanto está aberto.
            Color.black.opacity(0.35)
                .ignoresSafeArea()

            VStack(spacing: 22) {
                VStack(spacing: 8) {
                    Text("faltou refletir!")
                        .font(designSystem.style.typography.title3)

                    Text("você concluiu um desafio, mas não registrou como se sentiu.")
                        .font(designSystem.style.typography.text2)

                    Text(pending.title)
                        .font(designSystem.style.typography.text4.bold())
                        .padding(.top, 8)

                    Text(pending.completedAt)
                        .font(designSystem.style.typography.text2)
                        .foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.center)

                HStack(spacing: 20) {
                    CustomButtonComponent(title: "agora não", icon: nil, type: .secondary, action: onDismiss)
                    CustomButtonComponent(title: "reflita!", icon: nil, type: .primary, action: onReflect)
                }
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 30)
            .background(designSystem.style.colors.backgroundPrimary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(designSystem.style.colors.strokeDefault, lineWidth: 1)
            )
            .padding(.horizontal, 22)
        }
        .accessibilityAddTraits(.isModal)
    }
}

#Preview {
    PendingRegistrationDialog(
        pending: PendingRegistrationViewModel(title: "caminhe 10 minutos sem o celular",
                                              completedAt: "concluído em 01 de dezembro de 2026"),
        onReflect: {},
        onDismiss: {}
    )
    .environment(DesignSystem.shared)
}
