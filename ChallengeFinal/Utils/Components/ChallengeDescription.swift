//
//  ChallengeDescription.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 26/10/26.
//

import SwiftUI

struct ChallengeDescription: View {
    
    @Environment(DesignSystem.self) private var designSystem
    let challengeIcon: String
    let challengeTitle: String
    let challengeSubTitle: String
    let challengeDescription: String
    var spacingBetween: CGFloat = 76
    
    //enum das categorias
    let category: ActivityCategory
    
    var body: some View {
        VStack(spacing: spacingBetween) {
            HStack{
                Image(challengeIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 64, height: 64)

                if designSystem.currentTheme == .pop {
                    Text(challengeTitle)
                        .font(designSystem.style.typography.text2)
                        .foregroundStyle(designSystem.style.colors.AcceptedCardText)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .bold()
                } else {
                    Text(challengeTitle)
                        .font(designSystem.style.typography.text2)
                        .foregroundStyle(designSystem.style.colors.AcceptedCardText)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 32)
            .frame(maxWidth: 312)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(designSystem.style.colors.resolve(designSystem.style.colors.acceptedCardBackground, for: category))
            )

            
            VStack(spacing: 12) {
                if designSystem.currentTheme == .pop {
                    Text(challengeSubTitle.uppercased())
                        .font(designSystem.style.typography.title2)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(designSystem.style.colors.textPrimary)
                        
                } else {
                    Text(challengeSubTitle)
                        .font(designSystem.style.typography.title2)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(designSystem.style.colors.textPrimary)
                }
                
                
                Text(challengeDescription)
                    .font(designSystem.style.typography.text2)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
            }
            .padding(.horizontal, 54)
        }
       
    }
}

#Preview {
    @Previewable @Bindable var designSystem = DesignSystem.shared

    VStack(spacing: 32) {
        Picker("Tema", selection: $designSystem.currentTheme) {
            ForEach(Theme.allCases, id: \.self) { theme in
                Text(theme.displayName).tag(theme)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, 24)

        ChallengeDescription(challengeIcon: ActivityCategory.social.activityFlowCard, challengeTitle: "faça o seu cárdio", challengeSubTitle: "Menos distracao, mais foco", challengeDescription: "jeifjciejceijciecowdcinoicnedincicainispaimdcpamoinsmdinaindainidsiw", category: .social)
    }
    .environment(designSystem)
    .background(designSystem.style.colors.background)
}

// O tema precisa ser definido antes de montar a view: o `activityFlowCard` lê o tema na hora.
@MainActor
private func descriptionPreview(theme: Theme, category: ActivityCategory) -> some View {
    DesignSystem.shared.currentTheme = theme
    return ChallengeDescription(
        challengeIcon: category.activityFlowCard,
        challengeTitle: "faça o seu cárdio",
        challengeSubTitle: "Menos distracao, mais foco",
        challengeDescription: "sem redes sociais, seu cardio vira um momento para cuidar do corpo e desacelerar a mente.",
        category: category)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(DesignSystem.shared.style.colors.background)
    .environment(DesignSystem.shared)
}
