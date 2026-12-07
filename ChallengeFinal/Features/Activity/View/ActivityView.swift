//
//  ActivityView.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 19/10/26.
//

import SwiftUI
import SwiftData

/// Container do fluxo de Activity: mostra a view do step atual
/// e liga os toques de cada step ao Interactor.
struct ActivityView: View {

    /// Para abrir os Ajustes do iPhone no alerta de permissão.
    @Environment(\.openURL) private var openURL
    @Environment(DesignSystem.self) private var designSystem

    // Por que `@State` nas três?
    //
    // O `ActivityBuilder.build` é chamado dentro do `.fullScreenCover` da HomeView,
    // e o SwiftUI pode chamar aquele trecho de novo sempre que a Home redesenha.
    // Cada nova chamada cria Store, Worker, Presenter e Interactor NOVOS.
    //
    // `@State(initialValue:)` só usa o valor da PRIMEIRA vez e ignora os seguintes.
    // Assim, a View fica sempre com o mesmo conjunto (o primeiro), e os três
    // continuam combinando entre si: a `session` mostrada no preview é a do
    // mesmo worker que o Interactor usa.
    @State var interactor: any ActivityInteractorProtocol
    @State var store: ActivityStore
    @State var cameraPreview: CameraPreview
    
    /// Controla o alerta "deseja sair do desafio?" do X (steps .challenge e .mood).
    @State private var isExitAlertPresented = false
    
    /// Categoria escolhida na Home, usada no sorteio.
    let currentCategory: ActivityCategory

    var body: some View {
        NavigationStack {
            stepView
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                // Fundo único para todos os steps, cobrindo também as safe areas.
                .background(designSystem.style.colors.background.ignoresSafeArea())
                .animation(.easeInOut(duration: 0.4), value: store.currentStep)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar { navigationToolbar }
        }
            .onAppear {
                interactor.prepare(for: currentCategory)
            }
            // Permissão de câmera negada.
            .alert("Câmera bloqueada", isPresented: isPermissionAlertPresented) {
                Button("Abrir Ajustes") {
                    // O iOS pode encerrar o app ao mudar a permissão: guarda o estado antes de sair.
                    interactor.cacheData(
                        title: store.activityTitle ?? "",
                        subtitle: store.activitySubtitle ?? "",
                        description: store.activityDescription ?? ""
                    )
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        openURL(url)
                    }
                    interactor.dismissAlerts()
                }
                Button("Agora não", role: .cancel) {
                    interactor.dismissAlerts()
                }
            } message: {
                Text(store.permissionAlertMessage ?? "")
            }
            // Erros (falha na captura, câmera indisponível, galeria...).
            .alert("Ops!", isPresented: isErrorAlertPresented) {
                Button("OK", role: .cancel) {
                    interactor.dismissAlerts()
                }
            } message: {
                Text(store.errorMessage ?? "")
            }
            // Butão de X dos steps .challenge e .mood: só o "sair" avisa o Interactor.
            .alert("deseja sair do desafio?", isPresented: $isExitAlertPresented) {
                Button("continuar", role: .cancel) { }
                Button("sair", role: .destructive) { interactor.finishActivityFlow() }
            } message: {
                Text(store.currentStep.exitMessage ?? "")
            }
            // Tela da câmera: abre e fecha conforme `store.isCameraPresented`.
            .fullScreenCover(isPresented: isCameraPresented) {
                CameraView(
                    preview: cameraPreview,
                    flashIcon: store.cameraFlashIcon,
                    errorMessage: store.errorMessage,
                    closeCamera: { interactor.closeCamera() },
                    toggleFlash: { interactor.toggleFlash() },
                    takePhoto: { interactor.takePhoto() },
                    switchCamera: { interactor.switchCamera() },
                    didSelectFromGallery: { item in interactor.didSelectFromGallery(item) },
                    dismissAlerts: { interactor.dismissAlerts() }
                )
            }
            .sheet(item: shareItem) { item in
                ShareSheet(items: item.activityItems) { completed in
                    interactor.didFinishSharing(completed: completed)
                }
                .presentationDetents([.medium, .large])
                .ignoresSafeArea()
            }
    }

    // MARK: - Steps

    @ViewBuilder
    private var stepView: some View {
        switch store.currentStep {

        // Sorteio: a tela liga o acelerômetro ao aparecer e desliga ao sair.
        // Quando o desafio fica pronto, a bola cresce e `growFinished` avança para `.challenge`.
        // A seta de voltar encerra o fluxo e devolve o usuário à Home.
        case .draw:
            DrawChallengeView(
                selectedCategory: currentCategory,
                isSearching: store.isSearching,
                isChallengeReady: store.isChallengeReady,
                swipeRaffle: { interactor.raffle(for: currentCategory) },
                startDetection: { interactor.detectMotion(for: currentCategory) },
                finishDetection: { interactor.finishDetection() },
                growFinished: { interactor.goToActivityDetail() }
            )
            .transition(.opacity)

        case .challenge:
            challengeStepView

        // Em andamento: mostra o desafio e o cronômetro (`store.timeText`, atualizado a cada tick).
        // "encerrar" para o cronômetro e segue para o humor; "cancelar" (já confirmado no alerta
        // da própria tela) sai do fluxo, e o `finishActivity` cancela o cronômetro antes.
        case .inProgress:
            if let title = store.activityTitle, let subtitle = store.activitySubtitle, let description = store.activityDescription {
                InProgressView(
                    message: store.activityTitle ?? "",
                    challengeSubTitle: store.activitySubtitle ?? "",
                    challengeDescription: store.activityDescription ?? "",
                    challengeIcon: currentCategory.activityFlowCard,
                    category: currentCategory,
                    isPaused: store.isPaused,
                    pauseAction: interactor.togglePause,
                    timeText: store.timeText,
                    finishAction: {
                        interactor.completeActivity(currentCategory: currentCategory, title: title, subTitle: subtitle, Description: description)
                    },
                    cancelAction: interactor.finishActivityFlow)
            }
        // Humor: a roleta gira com swipe; "continuar" segue para a selfie.
        case .mood:
            MoodStepView(
                style: .activity,
                humor: store.humor,
                onNext: { interactor.nextHumor() },
                onPrevious: { interactor.previousHumor() },
                onContinue: { interactor.selectMood(humor: store.humor) }
            )
            .transition(.opacity)
            
        case .photo:
            PhotoStepView(
                photo: store.photo,
                onTakePhoto: { interactor.openCamera() },
                onGalleryItemSelected: { item in interactor.didSelectFromGallery(item) },
                onContinue: { interactor.continueFromPhoto() }
            )
        
        case .summary:
            summaryStepView
        }
    }

    /// Step `.challenge`: desafio sorteado ou, depois de aceito, a tela de desafio aceito.
    @ViewBuilder
    private var challengeStepView: some View {
        if let title = store.activityTitle,
           let subtitle = store.activitySubtitle,
           let description = store.activityDescription {
            // Antes de aceitar: aceitar, pedir outra opção ou arquivar.
            // "Outra opção" e "arquivar" geram outro desafio por baixo dos panos
            // (o arquivar salva antes) e continuam nesta tela.
            if !store.isChallengeAccepted {
                ChallengeDisplayView(
                    currentCategory: currentCategory,
                    challengeTitle: title,
                    isSearching: store.isSearching,
                    archiveAction: {
                        interactor.archiveActivity(title: title, description: subtitle, in: currentCategory)
                        interactor.reroll(for: currentCategory)
                    },
                    acceptAction: { interactor.acceptActivity() },
                    refuseAction: { interactor.reroll(for: currentCategory) }
                )
                .transition(.opacity)
            // Depois de aceitar: "iniciar" segue para `.inProgress`; "cancelar" gera outro desafio.
            } else {
                ChallengeAcceptedView (
                    challengeTitle: title,
                    challengeSubTitle: subtitle,
                    challengeDescription: description, challengeIcon: currentCategory.activityFlowCard,
                    category: currentCategory,
                    startAction: {
                        interactor.startActivity()
                        // Guarda o cronômetro (com os textos) para voltar a ele se o app for fechado.
                        interactor.cacheRunningTimer(title: title, subtitle: subtitle, description: description)
                    },
                    cancelAction: { interactor.reroll(for: currentCategory)
                    
                    }
                )
            }
        }
    }
    
    /// Step `.summary`: tela "desafio finalizado".
    /// Os dados já estão na Store desde os steps anteriores (foto, humor) e a conquista
    /// (título e descrição) chega na transição para o summary.
    /// Ao aparecer, pede ao Interactor para gerar a imagem do story.
    private var summaryStepView: some View {
        SummaryView(
            style: .activity,
            category: currentCategory,
            title: store.achievementTitle ?? "",
            description: store.achievementDescription ?? "",
            photo: store.photo,
            humor: store.humor,
            onFinish: { interactor.finishActivityFlow() },
            // As imagens do story (uma por estilo) já estão prontas na Store: só repassamos a escolhida.
            onShare: { style in interactor.shareStory(store.storyImages[style]) }
        )
        .transition(.opacity)
        .onAppear {
            interactor.loadSummary(
                title: store.activityTitle,
                subtitle: store.activitySubtitle,
                description: store.activityDescription,
                challengeIcon: currentCategory.defaultClosed
            )
        }
    }
    
    // MARK: - Botão de navegação
    /// Seta ou X, conforme o step. A seta navega direto; o X só abre o alerta.
    @ToolbarContentBuilder
    private var navigationToolbar: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            switch store.currentStep.navigationButton {
            case .close:
                Button(role: .close) { isExitAlertPresented = true }
            case .back:
                Button("voltar", systemImage: "chevron.left") {
                    interactor.didTapBack(on: store.currentStep)
                }
            }
        }
    }

    // MARK: - Câmera

    /// Mesmo padrão dos alertas: lê a Store e, se a tela for fechada,
    /// avisa o Interactor (que para a sessão da câmera).
    private var isCameraPresented: Binding<Bool> {
        Binding(
            get: { store.isCameraPresented },
            set: { isPresented in
                if !isPresented { interactor.closeCamera() }
            }
        )
    }
    
    // MARK: - Share sheet

    /// lê a Store e, se o usuário fechar o sheet arrastando para baixo, avisa o Interactor (que pede para limpar a Store).
    private var shareItem: Binding<ShareItem?> {
        Binding(
            get: { store.shareItem },
            set: { item in
                if item == nil { interactor.didFinishSharing(completed: false) }
            }
        )
    }

    // MARK: - Alertas
    //
    // O `.alert` precisa de um Binding<Bool>, mas a View só LÊ a Store.
    // Então o "get" lê a Store, e o "set" (quando o usuário fecha o alerta)
    // avisa o Interactor, que pede ao Presenter para limpar a mensagem.

    private var isPermissionAlertPresented: Binding<Bool> {
        Binding(
            get: { store.permissionAlertMessage != nil },
            set: { isPresented in
                if !isPresented { interactor.dismissAlerts() }
            }
        )
    }

    private var isErrorAlertPresented: Binding<Bool> {
        Binding(
            get: { store.errorMessage != nil },
            set: { isPresented in
                if !isPresented { interactor.dismissAlerts() }
            }
        )
    }
}

// MARK: - Preview
#Preview {
    // Usa o Builder com um container em memória, pra montar o mesmo conjunto do app.
    let container = try! ModelContainer(
        for: Activity.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let coordinator = ActivityCoordinator(selectedCategory: .cognitive, onFinish: {})

    return ActivityBuilder.build(
        coordinator: coordinator,
        context: container.mainContext,
        currentCategory: .cognitive
    )
    .environment(DesignSystem.shared)
}
