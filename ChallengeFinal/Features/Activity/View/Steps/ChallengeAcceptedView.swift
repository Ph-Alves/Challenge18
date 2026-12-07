//
//  ChallengeAcceptedView.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 26/10/26.
//

import SwiftUI

/// Step `.challenge` depois de o usuário aceitar: mostra os detalhes do desafio
/// e deixa iniciar ou cancelar.
///
/// Não conhece o Interactor nem a Store: recebe os textos prontos e avisa os toques
/// por closures, que a `ActivityView` liga ao Interactor.
struct ChallengeAcceptedView: View {

    // MARK: - Dados
    let challengeTitle: String
    let challengeSubTitle: String
    let challengeDescription: String
    let challengeIcon: String
    let category: ActivityCategory

    // MARK: - Ações (closures)
    /// "iniciar": segue para o step `.inProgress`.
    let startAction: () -> Void
    /// "cancelar o desafio": descarta este desafio e sorteia outro.
    let cancelAction: () -> Void

    // MARK: - View
    var body: some View {
        VStack(alignment: .center) {

            // Título, subtítulo e descrição do desafio aceito
            ChallengeDescription(challengeIcon: challengeIcon, challengeTitle: challengeTitle, challengeSubTitle: challengeSubTitle, challengeDescription: challengeDescription, category: category)
                .padding(.bottom, 39)
            
            CustomButtonComponent(title: "iniciar", icon: nil, action: startAction)
                .padding(.horizontal, 113)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        
    }
}

#Preview {
    ChallengeAcceptedView(challengeTitle: "você consegue :)", challengeSubTitle: "menos distração, mais foco", challengeDescription: "sem redes sociais, seu cardio vira um momento para cuidar do corpo e desacelerar a mente.", challengeIcon: ActivityCategory.physical.activityFlowCard, category: .physical, startAction: {}, cancelAction: {})
        .environment(DesignSystem.shared)
}
