//
//  ArchivedChallengesView.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

// Sheet "desafios arquivados"
struct ArchivedChallengesView: View {

    // MARK: - Variables
    let interactor: ChallengesInteractorProtocol
    var store: ChallengesStore
    
    @Environment(DesignSystem.self) private var designSystem
    
    // O alerta de sucesso fica aqui: a linha some da lista ao restaurar e levaria o alerta junto.
    @State private var isRestoreSuccessAlertPresented = false

// MARK: - View
var body: some View {
    NavigationStack {
        ScrollView {
            VStack(spacing: 0) {
                if store.archivedEmptyState == nil {
                    header
                        .padding(.top, 24)
                    
                    content
                        .padding(.top, 62)
                } else  {
                    content
                        .padding(.top, 40)
                }
              
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
        }
        .background(designSystem.style.colors.background)
        .foregroundStyle(designSystem.style.colors.textPrimary)
        .navigationBarTitleDisplayMode(.inline)  
        .toolbar {
            // O título é um Text nosso (e não `navigationTitle`) para usar a cor do tema:
            // o título do sistema segue o modo claro/escuro, que não acompanha o fundo fixo do Pop.
            ToolbarItem(placement: .principal) {
                Text("desafios arquivados")
                    .font(.headline)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .accessibilityAddTraits(.isHeader)
            }
            ToolbarItem(placement: .topBarLeading) {
                Button(role: .close) {
                    interactor.closeArchived()
                }
            }
        }
        .alert("Desafio restaurado!", isPresented: $isRestoreSuccessAlertPresented) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("O desafio retornou para a lista e poderá ser sorteado novamente :)")
        }
    }
}
          

    // MARK: - Cabeçalho
    private var header: some View {
        VStack(spacing: 16) {
            Text("mudou de ideia né?")
                .font(designSystem.style.typography.title2)
                .themeTitleCase()
                .accessibilityAddTraits(.isHeader)
            
            Text("você pode devolver o desafio para a lista do grupo de onde ele veio")
                .font(designSystem.style.typography.text2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .multilineTextAlignment(.center)
        .foregroundStyle(designSystem.style.colors.textPrimary)
    }

    // MARK: - Lista ou vazio
    @ViewBuilder
    private var content: some View {
        if let emptyState = store.archivedEmptyState {
            ChallengesEmptyView(state: emptyState)
            
        } else {
            LazyVStack(spacing: 20) {
                ForEach(store.archivedChallenges, id: \.activityID) { activity in
                    ArchivedChallengeRow(activity: activity) {
                        interactor.restoreChallenge(activity)
                        isRestoreSuccessAlertPresented = true
                    }
                }
            }
        }
    }
}

// MARK: - Preview
import SwiftData

@MainActor
private func makeArchivedPreview(seeded: Bool, theme: Theme = .pop) -> some View {
    // Container em memória: nada vai para o banco de verdade.
    let container = try! ModelContainer(
        for: Activity.self, ActivityResult.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let context = container.mainContext

    let store = ChallengesStore()
    let presenter = ChallengesPresenter(store: store)
    let interactor = ChallengesInteractor(
        repository: GenericRepository<Activity>(context: context),
        presenter: presenter,
        share: ShareWorker(),
        camera: CameraWorker(),
        haptics: HapticsWorker()
    )

    if seeded {
        let samples: [(ActivityCategory, String, String)] = [
            (.social,    "ligar para a família", "um desafio que ficou arquivado."),
            (.physical,  "caminhar 10 minutos",  "dê uma volta no quarteirão sem o celular."),
            (.cognitive, "ler um capítulo",      "escolha um livro e leia um capítulo inteiro."),
            (.sensorial, "ouvir os sons",        "feche os olhos e conte 5 sons ao seu redor.")
        ]
        let activities = samples.map { category, name, description in
            Activity(
                category: category,
                result: nil,
                createdAt: .now,
                name: name,
                description: description,
                archived: true
            )
        }
        store.displayArchivedChallenges(activities, emptyState: nil)
    } else {
        store.displayArchivedChallenges([], emptyState: .noArchived)
    }
    DesignSystem.shared.currentTheme = theme
    return ArchivedChallengesView(interactor: interactor, store: store)
        .environment(DesignSystem.shared)
        .modelContainer(container)
}

#Preview("com arquivados") {
    makeArchivedPreview(seeded: true)
}

#Preview("Tech Nature") {
    makeArchivedPreview(seeded: true, theme: .techNature)
}

#Preview("Sober") {
    makeArchivedPreview(seeded: true, theme: .sober)
}

#Preview("vazio") {
    makeArchivedPreview(seeded: false)
}

