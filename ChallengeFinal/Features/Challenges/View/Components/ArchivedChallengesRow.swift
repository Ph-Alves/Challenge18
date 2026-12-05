//
//  ArchivedChallengesRow.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

struct ArchivedChallengeRow: View {
    let activity: Activity
    let onRestore: () -> Void
    
    
    @Environment(DesignSystem.self) private var designSystem
    private var colors: ColorPalette { designSystem.style.colors }
    private var challenges: ChallengesStyle { designSystem.style.layout.challenges }
    
    
    @State private var isRestoreAlertPresented = false
    
    var body: some View {
        HStack(spacing: 17) {
            HStack(spacing: 10) {
                Image(activity.category.defaultClosed)
                    .resizable()
                    .scaledToFit()
                    .padding(challenges.archivedIconBackground == nil ? 0 : 4)
                    .frame(width: challenges.archivedIconSize, height: challenges.archivedIconSize)
                    .background {
                        if let background = challenges.archivedIconBackground {
                            RoundedRectangle(cornerRadius: 6).fill(background)
                        }
                    }
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text(activity.result?.achievementTitle ?? activity.name)
                        .foregroundStyle(designSystem.style.colors.textPrimary)
                        .font(designSystem.style.typography.subtitle3)
                        .lineLimit(1)

                    if let date = activity.archivedAt {
                        HStack(spacing: 0) {
                            Text("arquivado em: ")
                                .font(designSystem.style.typography.text3)
                                .foregroundStyle(designSystem.style.colors.textPrimary)

                            Text(date.formatted(date: .numeric, time: .omitted))
                                .font(designSystem.style.typography.text3)
                                .foregroundStyle(designSystem.style.colors.textPrimary)
                        }
                       
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 11)
            .background(
                RoundedRectangle(cornerRadius: 9)
                    .fill(colors.resolve(colors.archivedCardBackground, for: activity.category))
            )
            .overlay {
                if challenges.archivedRowStrokeWidth > 0 {
                    RoundedRectangle(cornerRadius: 9)
                        .stroke(colors.textPrimary, lineWidth: challenges.archivedRowStrokeWidth)
                }
            }
            .accessibilityElement(children: .combine)

            CircleIconButton(
                icon: designSystem.style.icons.retryIcon.card,
                size: 20,
                padding: 10,
                // O fundo do círculo é a cor "de destaque" do tema; o ícone usa a cor de fundo da tela.
                iconColor: colors.background,
                action: {
                    isRestoreAlertPresented = true
                }
            )
        }
        .alert("Restaurar desafio?", isPresented: $isRestoreAlertPresented) {
            
            Button("Cancelar", role: .cancel) {}
            Button("Restaurar") {
                onRestore()
            }
            
        } message: {
            Text("Deseja restaurar este desafio?")
        }
    }
}

#Preview {
    let activity = Activity(
        category: .physical,
        result: nil,
        name: "Caminhada livre",
        description: "Faça uma caminhada de 20 minutos em um parque perto de você.",
        archived: true
    )
    activity.archivedAt = Date()
    DesignSystem.shared.currentTheme = .pop

    return ArchivedChallengeRow(activity: activity, onRestore: {})
        .environment(DesignSystem.shared)
        .padding()
}
