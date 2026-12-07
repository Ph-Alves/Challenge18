//
//  InProgressView.swift
//  ChallengeFinal
//
//  Created by Débora Cristina Silva Ferreira on 26/10/26.
//

import Foundation
import SwiftUI
import SwiftData

/// Tela do step `.inProgress`: mostra o desafio aceito e o cronômetro correndo.
///
/// Não conhece Store nem Interactor: recebe só textos e closures, e quem liga as
/// pontas é a `ActivityView` (lê da Store, avisa o Interactor). Por isso o
/// `#Preview` desta tela não precisa montar a arquitetura inteira.
struct InProgressView: View {

    /// Dados do desafio sorteado (vêm da Store pela `ActivityView`).
    let message: String
    let challengeSubTitle: String
    let challengeDescription: String
    let challengeIcon: String
    let category: ActivityCategory
    let isPaused: Bool
    /// Tocou no botão de pausa: avisa o Interactor, que pausa ou retoma (alterna).
    let pauseAction: () -> Void
    /// Tempo já formatado ("hh:mm:ss"). A View só exibe; quem calcula é o Interactor.
    let timeText: String

    /// Tocou em "encerrar": avisa o Interactor, que para o cronômetro e segue para o humor.
    let finishAction: () -> Void

    /// Confirmou o cancelamento no alerta: avisa o Interactor, que descarta o tempo e sai do fluxo.
    let cancelAction: () -> Void
    @Environment(DesignSystem.self) private var designSystem


    /// Controla o alerta de confirmação do cancelamento.
    /// É estado só de apresentação (nasce de um toque, sem regra de negócio),
    /// por isso fica na View e não passa por Presenter nem Store.
    @State private var isCancelAlertPresented = false

    var body: some View {
        VStack(alignment: .center) {
            ChallengeDescription(challengeIcon: challengeIcon, challengeTitle: message, challengeSubTitle: challengeSubTitle, challengeDescription: challengeDescription, spacingBetween: 36, category: category)

            // "cancelar" só abre o alerta de confirmação; "encerrar" termina a atividade.
            ActionDialogComponent(
                activity: category,
                title: Text(timeText),
                titleStyle: .timer,
                secondOptionText: "encerrar",
                firstAction: pauseAction,   // antes: { isCancelAlertPresented = true }
                secondAction: finishAction,
                firstIcon: isPaused ? designSystem.style.icons.playIcon : designSystem.style.icons.pauseIcon,
                firstIconType: .sf
            )
                .padding(. top, 86)
                .padding(.horizontal, 22)
            
            
        }
        // Confirmação antes de cancelar: só o botão destrutivo avisa o Interactor.
        // O cronômetro continua contando enquanto o alerta está aberto.
        .alert("cancelar a atividade?", isPresented: $isCancelAlertPresented) {
            Button("continuar", role: .cancel) { }
            Button("cancelar atividade", role: .destructive) { cancelAction() }
        } message: {
            Text("o tempo e o progresso desta atividade serão perdidos.")
        }
    }
}

#Preview {
    InProgressView(message: "...", challengeSubTitle: "...", challengeDescription: "...", challengeIcon: ActivityCategory.physical.activityFlowCard, category: .physical, isPaused: false, pauseAction: { }, timeText: "00:00:00", finishAction: { }, cancelAction: { }).environment(DesignSystem.shared)
}
