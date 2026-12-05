//
//  InteractorTests.swift
//  ChallengeFinalTests
//
//  Created by Paulo Henrique Costa Alves on 19/10/26.
//

import Testing
import SwiftData
import Foundation
import FoundationModels
import UIKit
@testable import ChallengeFinal

// MARK: - Spies (test doubles for the Presenter protocols the Interactors talk to)

final class HomePresenterSpy: HomePresenterProtocol {
    
    private(set) var presentedCategory: ActivityCategory?
    private(set) var week: [(date: Date, humor: Humor?)]?
    
    func presentCategory(_ category: ChallengeFinal.ActivityCategory) {
        presentedCategory = category
    }
    
    func presentWeek(days: [(date: Date, humor: Humor?)]) {
        week = days
    }
    
    func presentActivityFlow() {
        
    }

    private(set) var pendingRegistrations: [(title: String, completedAt: Date, category: ActivityCategory)] = []
    private(set) var pendingDismissedCount = 0
    private(set) var resumedRegistrations: [(category: ActivityCategory, step: ActivityStep)] = []

    func presentPendingRegistration(title: String, completedAt: Date, category: ActivityCategory) {
        pendingRegistrations.append((title, completedAt, category))
    }

    func presentPendingRegistrationDismissed() {
        pendingDismissedCount += 1
    }

    func presentResumeRegistration(category: ActivityCategory, step: ActivityStep) {
        resumedRegistrations.append((category, step))
    }
}

/// Anota, em ordem, tudo que o Interactor pediu ao Presenter.
final class ActivityPresenterSpy: ActivityPresenterProtocol {
    
    enum Event: Equatable {
        case searching
        case searchFailed
        case challenge(title: String)
    }
    
    private(set) var events: [Event] = []

    // Cronômetro: guardados à parte de `events` para não misturar com os testes de sorteio.
    private(set) var presentedTimes: [TimeInterval] = []
    private(set) var inProgressCount = 0
    private(set) var moodCount = 0
    private(set) var photoCount = 0
    /// Textos do desafio que o Interactor devolveu à Store ao restaurar o fluxo, em ordem.
    private(set) var restoredChallenges: [(title: String, subtitle: String, description: String)] = []
    private(set) var summaryCount = 0
    /// Conquistas que o Interactor mandou para o summary, em ordem.
    private(set) var presentedAchievements: [Achievement] = []
    private(set) var flowFinishedCount = 0

    func presentTime(_ elapsed: TimeInterval) { presentedTimes.append(elapsed) }

    /// Valores de pausa que o Interactor mandou para a Store, em ordem.
    private(set) var pausedValues: [Bool] = []
    func presentPaused(_ isPaused: Bool) { pausedValues.append(isPaused) }

    // Humor e compartilhamento
    private(set) var presentedHumors: [Humor] = []
    private(set) var presentedErrors: [Error] = []
    private(set) var storyCount = 0
    private(set) var shareSheetURL: URL?
    private(set) var shareFinished: Bool?

    // Sorteio
    func presentChallenge(_ challenge: FrictionChallenge) { events.append(.challenge(title: challenge.title)) }
    func presentSearching() { events.append(.searching) }
    func presentSearchFailed() { events.append(.searchFailed) }
    
    // Fora do escopo dos testes de sorteio
    func presentAcceptedActivity() {}
    func presentStartAgain() {}
    func presentMood() { moodCount += 1 }
    func presentPhoto() { photoCount += 1 }
    func presentRestoredChallenge(title: String, subtitle: String, description: String) {
        restoredChallenges.append((title, subtitle, description))
    }
    func presentCamera() {}
    func presentCameraClosed() {}
    func presentPermissionDenied() {}
    func presentCaptured(_ data: Data) {}
    func presentFlash(isOn: Bool) {}
    func presentAlertsDismissed() {}
    func presentSummary(achievement: Achievement) {
        summaryCount += 1
        presentedAchievements.append(achievement)
    }
    func presentFlowFinished() { flowFinishedCount += 1 }
    func presentInProgress() { inProgressCount += 1 }
    func presentChallenge() {}
    func presentDraw() {}
    func presentActivity(_ challenge: ChallengeFinal.FrictionChallenge) { events.append(.challenge(title: challenge.title)) }
    func presentActivityStep() {}
    // Humor
    func presentHumor(_ humor: Humor) { presentedHumors.append(humor) }
    // Erros
    func presentError(_ error: Error) { presentedErrors.append(error) }
    // Resumo e compartilhamento
    func presentStory(_ result: ActivityResult, title: String?, subtitle: String?, description: String?, challengeIcon: String) { storyCount += 1 }
    func presentShareSheet(fileURL: URL) { shareSheetURL = fileURL }
    func presentShareFinished(completed: Bool) { shareFinished = completed }
}

/// Foundation Models falso: devolve o estado que o teste mandar, sem usar o modelo do aparelho.
@MainActor
final class FoundationWorkerMock: FoundationWorkerProtocol {
    var state: FoundationWorkerState = .idle
    var availability: SystemLanguageModel.Availability = .available
    
    /// O que o worker vai terminar com depois de `generate`.
    var stateAfterGenerate: FoundationWorkerState = .finished(
        FrictionChallenge(title: "título", subTitle: "subtítulo", rationale: "descrição")
    )
    
    private(set) var prewarmedCategories: [ActivityCategory] = []
    private(set) var generateCalls: [(category: ActivityCategory, archived: [Activity])] = []
    
    func prewarm(for category: ActivityCategory) {
        prewarmedCategories.append(category)
    }
    
    func generate(for category: ActivityCategory, archived: [Activity]) async {
        generateCalls.append((category, archived))
        state = stateAfterGenerate
    }

    var achievementToReturn = Achievement(title: "título da conquista", description: "descrição da conquista")
    private(set) var achievementCalls: [(activity: Activity, elapsed: TimeInterval)] = []

    func generateAchievement(for activity: Activity, elapsed: TimeInterval) async -> Achievement {
        achievementCalls.append((activity, elapsed))
        return achievementToReturn
    }
}

final class HapticsWorkerMock: HapticsWorkerProtocol {
    var onShakeSessionEnded: (() -> Void)?
    
    private(set) var prepareCount = 0
    private(set) var startLoopCount = 0
    private(set) var intensities: [Double] = []
    private(set) var stopLoopCount = 0
    private(set) var selectionTickCount = 0
    private(set) var categoryChangeCount = 0
    // Timeouts recebidos do timer de inatividade do Interactor (é ele que, no worker real,
    // faz a sessão terminar quando a pessoa para antes do passo final da contagem).
    private(set) var idleTimeouts: [TimeInterval] = []
    
    func prepareHaptics() { prepareCount += 1 }
    func startShakeLoop() { startLoopCount += 1 }
    func updateShakeIntensity(_ magnitude: Double) { intensities.append(magnitude) }
    func stopShakeLoopIfIdle(timeout: TimeInterval) { idleTimeouts.append(timeout) }
    func stopShakeLoop() { stopLoopCount += 1 }
    func playSelectionTick() { selectionTickCount += 1 }
    func playCategoryChange() { categoryChangeCount += 1 }
}

final class CoreMotionWorkerMock: CoreMotionWorkerProtocol {
    var shakeThreshold: Double = 2.5
    var shakeCooldown: TimeInterval = 1.0
    var onMotionUpdate: ((Double) -> Void)?
    
    private(set) var startCount = 0
    private(set) var stopCount = 0
    
    func startMonitoring() { startCount += 1 }
    func stopMonitoring() { stopCount += 1 }
}

/// A câmera não participa do sorteio, mas o Interactor exige uma no init.
final class CameraWorkerMock: CameraWorkerProtocol {
    func permissionStatus() -> CameraPermission { .authorized }
    func requestPermission(completion: @escaping (Bool) -> Void) { completion(true) }
    func startSession(completion: @escaping (Result<Void, Error>) -> Void) { completion(.success(())) }
    func stopSession() {}
    func switchCamera(completion: @escaping (Result<Void, Error>) -> Void) { completion(.success(())) }
    func capturePhoto(flash: Bool, completion: @escaping (Result<Data, Error>) -> Void) { completion(.success(Data())) }
}

/// Worker de share falso: não grava arquivo de verdade.
/// Devolve uma URL fixa ou lança o erro configurado no teste.
final class ShareWorkerMock: ShareWorkerProtocol {
    var errorToThrow: Error?
    private(set) var receivedImage: UIImage?
    let url = URL(fileURLWithPath: "/tmp/Desafio-Concluído.png")

    func makeShareFile(from image: UIImage) throws -> URL {
        receivedImage = image
        if let errorToThrow { throw errorToThrow }
        return url
    }
}

/// Cronômetro falso: não espera 1 segundo de verdade. O teste decide quando o tick acontece
/// (`emitTick()`) e consegue ver quantas vezes o Interactor pediu ticks e quantos fluxos terminaram.
///
/// `@unchecked Sendable` porque o `onTermination` do `AsyncStream` é um closure `@Sendable`
/// que precisa escrever aqui; nos testes tudo roda na main thread.
final class TimerWorkerMock: TimerWorkerProtocol, @unchecked Sendable {
    private var continuation: AsyncStream<Void>.Continuation?

    private(set) var ticksCallCount = 0
    private(set) var terminationCount = 0

    func ticks() -> AsyncStream<Void> {
        ticksCallCount += 1
        return AsyncStream { continuation in
            self.continuation = continuation
            // Roda quando o Interactor cancela o Task que escuta os ticks.
            continuation.onTermination = { [weak self] _ in self?.terminationCount += 1 }
        }
    }

    /// Simula "passou 1 segundo" no fluxo mais recente.
    func emitTick() {
        continuation?.yield()
    }
}

/// Live Activity falsa: não abre a Dynamic Island de verdade. Só anota o que o Interactor pediu.
/// `@MainActor` porque o `WidgetWorkerProtocol` também é.
@MainActor
final class WidgetWorkerMock: WidgetWorkerProtocol {
    private(set) var startCalls: [(name: String, startDate: Date)] = []
    private(set) var stopElapsed: [TimeInterval] = []
    private(set) var cancelCount = 0
    private(set) var pauseElapsed: [TimeInterval] = []
    private(set) var resumeCalls: [Date] = []

    func startLiveActivity(name: String, startDate: Date) async { startCalls.append((name, startDate)) }
    func stopLiveActivity(elapsed: TimeInterval) async { stopElapsed.append(elapsed) }
    func cancelLiveActivity() async { cancelCount += 1 }
    func pauseLiveActivity(elapsed: TimeInterval) async { pauseElapsed.append(elapsed) }
    func resumeLiveActivity(startDate: Date) async { resumeCalls.append(startDate) }

    private(set) var adoptCount = 0
    /// Estado da "ilha existente" devolvido ao restaurar. `nil` = não há ilha ativa.
    var adoptedState: RunningLiveActivityState?
    func adoptRunningActivity() -> RunningLiveActivityState? {
        adoptCount += 1
        return adoptedState
    }
}

/// Anota o que o Interactor de Feelings entregou ao Presenter, uma entrada por chamada.
final class FeelingsPresenterSpy: FeelingsPresenterProtocol {
    private(set) var presentedActivities: [[Activity]] = []
    private(set) var selectedActivities: [Activity] = []
    private(set) var cameraPresentedCount = 0
    private(set) var cameraClosedCount = 0
    private(set) var permissionDeniedCount = 0
    private(set) var photoUpdates: [Data] = []
    private(set) var flashStates: [Bool] = []
    private(set) var presentedErrors: [Error] = []
    private(set) var alertsDismissedCount = 0
    private(set) var storyActivities: [Activity] = []
    private(set) var shareSheetURL: URL?
    private(set) var shareFinished: Bool?
    private(set) var detailVisibilityChanges: [Bool] = []

    func presentFeelingsLoaded(activities: [Activity]) {
        presentedActivities.append(activities)
    }

    func presentSelectedActivity(activity: Activity) { selectedActivities.append(activity) }
    func presentCamera() { cameraPresentedCount += 1 }
    func presentCameraClosed() { cameraClosedCount += 1 }
    func presentPermissionDenied() { permissionDeniedCount += 1 }
    func presentPhotoUpdated(_ data: Data) { photoUpdates.append(data) }
    func presentFlash(isOn: Bool) { flashStates.append(isOn) }
    func presentError(_ error: Error) { presentedErrors.append(error) }
    func presentAlertsDismissed() { alertsDismissedCount += 1 }
    func presentDetailVisibility(isVisible: Bool) { detailVisibilityChanges.append(isVisible) }
    func presentStory(for activity: Activity) { storyActivities.append(activity) }
    func presentShareSheet(fileURL: URL) { shareSheetURL = fileURL }
    func presentShareFinished(completed: Bool) { shareFinished = completed }
}

/// Câmera falsa configurável: o teste escolhe a permissão e o resultado de cada operação.
/// Tudo responde na hora (sem fila), então o teste não precisa esperar.
final class ConfigurableCameraWorkerMock: CameraWorkerProtocol {
    var permission: CameraPermission = .authorized
    var permissionGranted = true
    var startResult: Result<Void, Error> = .success(())
    var switchResult: Result<Void, Error> = .success(())
    var captureResult: Result<Data, Error> = .success(Data([1, 2, 3]))
    private(set) var requestPermissionCount = 0
    private(set) var startCount = 0
    private(set) var stopCount = 0
    private(set) var switchCount = 0
    private(set) var captureFlashValues: [Bool] = []

    func permissionStatus() -> CameraPermission { permission }
    func requestPermission(completion: @escaping (Bool) -> Void) {
        requestPermissionCount += 1
        completion(permissionGranted)
    }
    func startSession(completion: @escaping (Result<Void, Error>) -> Void) {
        startCount += 1
        completion(startResult)
    }
    func stopSession() { stopCount += 1 }
    func switchCamera(completion: @escaping (Result<Void, Error>) -> Void) {
        switchCount += 1
        completion(switchResult)
    }
    func capturePhoto(flash: Bool, completion: @escaping (Result<Data, Error>) -> Void) {
        captureFlashValues.append(flash)
        completion(captureResult)
    }
}

/// Anota o que o Interactor de Desafios entregou ao Presenter, uma entrada por chamada.
/// `@MainActor` porque o `ChallengesPresenterProtocol` também é.
@MainActor
final class ChallengesPresenterSpy: ChallengesPresenterProtocol {

    /// Uma chamada de `presentChallenges`, com tudo que o Interactor mandou.
    struct ChallengesCall {
        let activities: [Activity]
        let selectedCategory: ActivityCategory?
        let hasCompletedChallenges: Bool
    }

    private(set) var challengesCalls: [ChallengesCall] = []
    private(set) var archivedCalls: [[Activity]] = []
    private(set) var archivedSheetStates: [Bool] = []
    private(set) var summaries: [Activity?] = []
    private(set) var shareSheetURL: URL?
    private(set) var shareFinished: Bool?
    private(set) var errors: [String?] = []
    
    // Câmera (tirar outra foto no resumo)
    private(set) var cameraStates: [Bool] = []
    private(set) var cameraClosedCount = 0
    private(set) var permissionDeniedCount = 0
    private(set) var flashStates: [Bool] = []
    private(set) var cameraErrors: [Error] = []
    
    // Reflita (humor no resumo)
    private(set) var presentedHumors: [Humor] = []
    private(set) var moodStates: [Bool] = []
    
    func presentHumor(_ humor: Humor) { presentedHumors.append(humor) }
    func presentMood(isPresented: Bool) { moodStates.append(isPresented) }

    func presentCamera(isPresented: Bool) { cameraStates.append(isPresented) }
    func presentCameraClosed() { cameraClosedCount += 1 }
    func presentPermissionDenied() { permissionDeniedCount += 1 }
    func presentFlash(isOn: Bool) { flashStates.append(isOn) }
    func presentCameraError(_ error: Error) { cameraErrors.append(error) }

    /// Atalho para os nomes da última lista apresentada (ordenados, porque o banco não garante ordem).
    var lastChallengeNames: [String]? { challengesCalls.last?.activities.map(\.name).sorted() }
    var lastArchivedNames: [String]? { archivedCalls.last?.map(\.name).sorted() }

    func presentChallenges(_ activities: [Activity], selectedCategory: ActivityCategory?, hasCompletedChallenges: Bool) {
        challengesCalls.append(ChallengesCall(activities: activities, selectedCategory: selectedCategory,
                                              hasCompletedChallenges: hasCompletedChallenges))
    }
    func presentArchivedChallenges(_ activities: [Activity]) { archivedCalls.append(activities) }
    func presentArchivedSheet(isPresented: Bool) { archivedSheetStates.append(isPresented) }
    func presentSummary(_ activity: Activity?) { summaries.append(activity) }
    func presentShareSheet(fileURL: URL) { shareSheetURL = fileURL }
    func presentShareFinished(completed: Bool) { shareFinished = completed }
    func presentError(_ message: String?) { errors.append(message) }
}

/// Anota o que o Interactor de Perfil entregou ao Presenter, uma entrada por chamada.
final class ProfilePresenterSpy: ProfilePresenterProtocol {
    private(set) var presentedProfiles: [Profile] = []
    private(set) var presentedThemes: [Theme] = []
    private(set) var editingCalls: [(isEditing: Bool, currentName: String)] = []
    private(set) var settingsSheetStates: [Bool] = []
    /// Estado do toggle de notificações a cada `presentSettings`, na ordem das chamadas.
    private(set) var notificationsStates: [Bool] = []
    private(set) var notificationsDeniedCount = 0
    private(set) var presentedErrors: [Error] = []
    private(set) var alertsDismissedCount = 0

    /// Atalho para o último perfil apresentado.
    var lastProfile: Profile? { presentedProfiles.last }

    func presentProfile(_ profile: Profile) { presentedProfiles.append(profile) }
    func presentTheme(_ theme: Theme) { presentedThemes.append(theme) }
    func presentEditing(isEditing: Bool, currentName: String) { editingCalls.append((isEditing, currentName)) }
    func presentSettingsSheet(isPresented: Bool) { settingsSheetStates.append(isPresented) }
    func presentSettings(notifications: Bool) { notificationsStates.append(notifications) }
    func presentNotificationsDenied() { notificationsDeniedCount += 1 }
    func presentError(_ error: Error) { presentedErrors.append(error) }
    func presentAlertsDismissed() { alertsDismissedCount += 1 }
}

/// Worker de lembrete falso: responde na hora com o que o teste mandar e anota as chamadas.
/// `@MainActor` porque o `ReminderSchedulerWorkerProtocol` também é.
@MainActor
final class ReminderSchedulerMock: ReminderSchedulerWorkerProtocol {
    var isEnabled = false
    /// O que `setEnabled(true)` devolve: `false` simula permissão negada.
    var setEnabledResult = true
    /// Se preenchido, `setEnabled` lança este erro.
    var setEnabledError: Error?
    private(set) var setEnabledCalls: [Bool] = []
    private(set) var refreshCount = 0

    func refresh() async {
        refreshCount += 1
    }

    func setEnabled(_ isOn: Bool) async throws -> Bool {
        setEnabledCalls.append(isOn)
        if let setEnabledError { throw setEnabledError }
        isEnabled = isOn && setEnabledResult
        return isEnabled
    }
}

/// Faz o papel do `DesignSystem.shared` sem mexer no tema do app durante os testes.
final class ThemeApplierMock: ThemeApplying {
    var currentTheme: Theme

    init(currentTheme: Theme = .sober) {
        self.currentTheme = currentTheme
    }
}

@Suite("Tests for all interactors in the project")
@MainActor
struct InteractorTests {

    // MARK: - Auxiliadores
    
    let modelContainer: ModelContainer = {
        let schema = Schema([Activity.self, ActivityResult.self, Profile.self])
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try! ModelContainer(for: schema, configurations: config)
    }()

    private func makeActivityRepository() -> GenericRepository<Activity> {
        GenericRepository(context: modelContainer.mainContext)
    }

    private func makeProfileRepository() -> GenericRepository<Profile> {
        GenericRepository(context: modelContainer.mainContext)
    }

    // MARK: - HomeInteractor (RF01 - visualizar grupos de atividade)

    // Cada par é (categoria atual, categoria esperada). O último caso testa a volta ao início.
    @Test(arguments: [
        (ActivityCategory.physical, ActivityCategory.cognitive),
        (.cognitive, .social),
        (.social, .sensorial),
        (.sensorial, .physical)
    ])
    func testingNextCategory(current: ActivityCategory, expected: ActivityCategory) {
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: HapticsWorkerMock())

        interactor.nextCategory(current: current)
        
        #expect(presenterSpy.presentedCategory == expected)
    }
    
    // Mesmo esquema na direção contrária. O primeiro caso testa a volta ao final.
    @Test(arguments: [
        (ActivityCategory.physical, ActivityCategory.sensorial),
        (.cognitive, .physical),
        (.social, .cognitive),
        (.sensorial, .social)
    ])
    func testingPreviousCategory(current: ActivityCategory, expected: ActivityCategory) {
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: HapticsWorkerMock())

        interactor.previousCategory(current: current)
        
        #expect(presenterSpy.presentedCategory == expected)
    }
    
    // MARK: Haptics na troca de grupo
    
    // A engine é preparada assim que a Home é montada, para o primeiro swipe não atrasar.
    @Test func testingHomeInteractorPreparesHapticsOnInit() {
        let haptics = HapticsWorkerMock()
        _ = HomeInteractor(repository: makeActivityRepository(), presenter: HomePresenterSpy(), haptics: haptics)
        
        #expect(haptics.prepareCount == 1)
        #expect(haptics.categoryChangeCount == 0)
    }
    
    // Cada troca de grupo (nas duas direções, inclusive dando a volta) dá exatamente um toque.
    @Test(arguments: ActivityCategory.allCases)
    func testingCategoryChangePlaysHapticInBothDirections(current: ActivityCategory) {
        let haptics = HapticsWorkerMock()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: HomePresenterSpy(), haptics: haptics)
        
        interactor.nextCategory(current: current)
        #expect(haptics.categoryChangeCount == 1)
        
        interactor.previousCategory(current: current)
        #expect(haptics.categoryChangeCount == 2)
        
        // Não usa o tique da roleta: o toque de troca de grupo é próprio.
        #expect(haptics.selectionTickCount == 0)
    }
    
    // Consistência: swipes seguidos dão um toque por troca, sem perder nenhum.
    @Test func testingSequentialSwipesPlayOneHapticPerChange() {
        let haptics = HapticsWorkerMock()
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: haptics)
        
        var category = ActivityCategory.physical
        for _ in 0..<8 {
            interactor.nextCategory(current: category)
            category = presenterSpy.presentedCategory ?? category
        }
        
        #expect(haptics.categoryChangeCount == 8)
        #expect(category == .physical) // deu duas voltas completas
    }
    
    // Intensidade validada: a troca de grupo é mais suave/redonda que o tique da roleta,
    // e os valores ficam dentro da faixa aceita pela CoreHaptics (0...1).
    @Test func testingCategoryChangeHapticFeel() {
        let feel = HapticFeel.categoryChange
        
        #expect((0...1).contains(feel.intensity))
        #expect((0...1).contains(feel.sharpness))
        #expect(feel.sharpness < HapticFeel.selectionTick.sharpness)
    }
    
    // O zumbido final do chacoalhar precisa ser o toque mais forte do loop: é ele que
    // avisa que o sorteio vai acontecer. Valores também dentro da faixa da CoreHaptics (0...1).
    @Test func testingShakeFinishHapticFeel() {
        let finish = HapticFeel.shakeFinish
        
        #expect((0...1).contains(finish.intensity))
        #expect((0...1).contains(finish.sharpness))
        #expect(finish.intensity >= HapticFeel.shakeTick.intensity)
        #expect(finish.intensity >= HapticFeel.selectionTick.intensity)
    }
    
    // Sem hardware de haptics (simulador/CI) o worker real não abre sessão. Mesmo assim,
    // stop manual e checagem de inatividade nunca podem avisar "sessão terminou",
    // senão sairíamos da tela ou ficaríamos parados e sortearia sem ninguém chacoalhar.
    @Test func testingManualStopAndIdleCheckDoNotEndShakeSession() {
        let worker = HapticsWorker()
        var endedCount = 0
        worker.onShakeSessionEnded = { endedCount += 1 }
        
        worker.stopShakeLoop()                     // stop manual: sem zumbido e sem sorteio
        worker.stopShakeLoopIfIdle(timeout: 0)     // sem sessão em andamento: nada a encerrar
        
        #expect(endedCount == 0)
    }
    
    @Test func testingIfInteractorCatchesWeekCorrectly() throws {
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: HapticsWorkerMock())
        
        interactor.getCurrentWeek()
        
        // #require falha o teste (sem crashar) se a semana não foi apresentada.
        let week = try #require(presenterSpy.week)
        #expect(week.count == 7)
        
        var calendar = Calendar.current
        calendar.firstWeekday = 1
        
        // A semana começa no domingo (weekday == 1).
        #expect(calendar.component(.weekday, from: week[0].date) == 1)
        
        // Os dias são consecutivos.
        for index in 1..<week.count {
            let expected = calendar.date(byAdding: .day, value: 1, to: week[index - 1].date)
            #expect(week[index].date == expected)
        }
    }

    // Cria uma Activity (com ou sem resultado) numa data específica e salva no banco de teste.
    private func addActivity(on date: Date, humor: Humor?, hasResult: Bool = true) throws {
        let result = hasResult ? ActivityResult(time: 60, humor: humor) : nil
        let activity = Activity(category: .physical, result: result, createdAt: date, name: "Teste", description: "", archived: false)
        try makeActivityRepository().add(activity)
    }
    
    @Test func testingIfWeekHumorUsesFirstActivityWithResultOfTheDay() throws {
        let repository = makeActivityRepository()
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: repository, presenter: presenterSpy, haptics: HapticsWorkerMock())
        
        // Pega o domingo da semana atual (primeiro dia apresentado) para não depender do dia de hoje.
        interactor.getCurrentWeek()
        let sunday = try #require(presenterSpy.week?.first?.date)
        let calendar = Calendar.current
        let monday = try #require(calendar.date(byAdding: .day, value: 1, to: sunday))
        
        // Domingo: a mais cedo está sem resultado (ignorada); a primeira com resultado é a das 10h.
        try addActivity(on: sunday.addingTimeInterval(8 * 3600), humor: nil, hasResult: false)
        try addActivity(on: sunday.addingTimeInterval(15 * 3600), humor: .unpleasant)
        try addActivity(on: sunday.addingTimeInterval(10 * 3600), humor: .veryPleasant)
        // Segunda: só uma atividade, com resultado.
        try addActivity(on: monday.addingTimeInterval(9 * 3600), humor: .neutral)
        
        interactor.getCurrentWeek()
        
        let week = try #require(presenterSpy.week)
        #expect(week[0].humor == .veryPleasant)
        #expect(week[1].humor == .neutral)
        // Terça em diante: sem atividades.
        #expect(week[2...].allSatisfy { $0.humor == nil })
    }
    
    @Test func testingIfWeekHumorIsNilWhenDayOnlyHasActivitiesWithoutResult() throws {
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: HapticsWorkerMock())
        
        interactor.getCurrentWeek()
        let sunday = try #require(presenterSpy.week?.first?.date)
        try addActivity(on: sunday.addingTimeInterval(10 * 3600), humor: nil, hasResult: false)
        
        interactor.getCurrentWeek()
        
        #expect(try #require(presenterSpy.week)[0].humor == nil)
    }

    // O carrossel da Home usa `shifted(by:)` para saber a categoria de cada slot.
    // Ordem dos cases: physical, cognitive, social, sensorial.
    @Test(arguments: [
        (ActivityCategory.physical, 1, ActivityCategory.cognitive),   // anda um
        (ActivityCategory.physical, -1, ActivityCategory.sensorial),  // volta ao final
        (ActivityCategory.sensorial, 1, ActivityCategory.physical),   // volta ao início
        (ActivityCategory.cognitive, 2, ActivityCategory.sensorial),  // anda dois
        (ActivityCategory.physical, -2, ActivityCategory.social),     // volta dois, dando a volta
        (ActivityCategory.sensorial, 0, ActivityCategory.sensorial)   // não anda
    ])
    
    func testingCategoryShiftedWrapsAround(start: ActivityCategory, offset: Int, expected: ActivityCategory) {
        #expect(start.shifted(by: offset) == expected)
    }

    // MARK: - ActivityInteractor (sorteio de desafios)

    private struct ActivitySUT {
        let interactor: ActivityInteractor
        let presenter: ActivityPresenterSpy
        let foundation: FoundationWorkerMock
        let haptics: HapticsWorkerMock
        let motion: CoreMotionWorkerMock
        let timer: TimerWorkerMock
        let liveActivity: WidgetWorkerMock
        let share: ShareWorkerMock
        let reminder: ReminderSchedulerMock
        let repository: GenericRepository<Activity>
    }
    
    private func makeActivitySUT() -> ActivitySUT {
        let presenter = ActivityPresenterSpy()
        let foundation = FoundationWorkerMock()
        let haptics = HapticsWorkerMock()
        let motion = CoreMotionWorkerMock()
        let timer = TimerWorkerMock()
        let liveActivity = WidgetWorkerMock()
        let share = ShareWorkerMock()
        let reminder = ReminderSchedulerMock()
        let repository = makeActivityRepository()
        let interactor = ActivityInteractor(
            presenter: presenter,
            activityRepository: repository,
            hapticWorker: haptics,
            coreMotionWorker: motion,
            foundationWorker: foundation,
            camera: CameraWorkerMock(),
            share: share,
            timer: timer,
            liveActivity: liveActivity,
            currentCategory: .physical,
            reminderScheduler: reminder
        )
        return ActivitySUT(interactor: interactor, presenter: presenter, foundation: foundation,
                           haptics: haptics, motion: motion, timer: timer, liveActivity: liveActivity,
                           share: share, reminder: reminder, repository: repository)
        }
    
    /// O sorteio roda dentro de um `Task`; espera até a condição valer (ou 2s).
    private func wait(until condition: () -> Bool) async {
        for _ in 0..<200 where !condition() {
            try? await Task.sleep(for: .milliseconds(10))
        }
    }
    
    // MARK: ActivityInteractor (restaurar o fluxo depois dos Ajustes)

    /// `UserDefaults` só deste teste, para não mexer no do app nem em outros testes.
    private func makeIsolatedDefaults() -> UserDefaults {
        let name = "InteractorTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: name)!
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    /// Deixa o Interactor no step `.photo`: `Activity` e `ActivityResult` já estão no banco.
    @discardableResult
    private func prepareAtPhotoStep(_ sut: ActivitySUT, humor: Humor = .pleasant) throws -> Activity {
        let result = ActivityResult(achievementTitle: "mestre offline",
                                    achievementDescription: "você ficou 5 minutos sem celular",
                                    time: 300,
                                    humor: humor)
        let activity = Activity(category: .physical, result: result, name: "título", description: "sub", archived: false)
        try sut.repository.add(activity)
        sut.interactor.currentActivity = activity
        sut.interactor.result = result
        return activity
    }

    @Test func testingCacheDataThenRestoreDataRestoresInteractorStateAndPresents() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        let activity = try prepareAtPhotoStep(saved, humor: .veryUnpleasant)
        saved.interactor.cacheData(title: "título", subtitle: "sub", description: "descrição")

        // Um Interactor novo, como depois de o iOS encerrar o app.
        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restoreData()

        #expect(restored.interactor.currentActivity === activity)
        #expect(restored.interactor.result === activity.result)
        #expect(restored.interactor.selectedHumor == .veryUnpleasant)
        // A conquista não estava na memória ao salvar: vem do que já estava gravado no `result`.
        #expect(restored.interactor.achievement?.title == "mestre offline")
        #expect(restored.interactor.achievement?.description == "você ficou 5 minutos sem celular")
        #expect(restored.presenter.presentedHumors == [.veryUnpleasant])
        #expect(restored.presenter.restoredChallenges.count == 1)
        #expect(restored.presenter.restoredChallenges.first?.title == "título")
        #expect(restored.presenter.restoredChallenges.first?.subtitle == "sub")
        #expect(restored.presenter.restoredChallenges.first?.description == "descrição")
        #expect(restored.presenter.photoCount == 1)
    }

    @Test func testingContinueFromPhotoAfterRestoreOpensSummaryWithTheStoredAchievement() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        try prepareAtPhotoStep(saved)
        saved.interactor.cacheData(title: "t", subtitle: "s", description: "d")

        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restoreData()
        restored.interactor.continueFromPhoto()

        #expect(restored.presenter.summaryCount == 1)
        #expect(restored.presenter.presentedAchievements.first?.title == "mestre offline")
    }

    @Test func testingCacheDataPrefersTheAchievementInMemory() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        try prepareAtPhotoStep(saved)
        saved.interactor.achievement = Achievement(title: "da memória", description: "descrição da memória")
        saved.interactor.cacheData(title: "t", subtitle: "s", description: "d")

        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restoreData()

        #expect(restored.interactor.achievement?.title == "da memória")
        #expect(restored.interactor.achievement?.description == "descrição da memória")
    }

    @Test func testingCacheDataWithoutActivitySavesNothing() {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults

        sut.interactor.cacheData(title: "t", subtitle: "s", description: "d")

        #expect(defaults.data(forKey: TemporaryData.key) == nil)
    }

    @Test func testingRestoreDataWithoutSnapshotDoesNothing() {
        let sut = makeActivitySUT()
        sut.interactor.defaults = makeIsolatedDefaults()

        sut.interactor.restoreData()

        #expect(sut.interactor.currentActivity == nil)
        #expect(sut.interactor.achievement == nil)
        #expect(sut.presenter.presentedHumors.isEmpty)
        #expect(sut.presenter.restoredChallenges.isEmpty)
        #expect(sut.presenter.photoCount == 0)
    }

    @Test func testingRestoreDataConsumesTheSnapshot() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        try prepareAtPhotoStep(saved)
        saved.interactor.cacheData(title: "t", subtitle: "s", description: "d")

        let first = makeActivitySUT()
        first.interactor.defaults = defaults
        first.interactor.restoreData()
        let second = makeActivitySUT()
        second.interactor.defaults = defaults
        second.interactor.restoreData()

        #expect(defaults.data(forKey: TemporaryData.key) == nil)
        #expect(first.presenter.photoCount == 1)
        #expect(second.presenter.photoCount == 0)
    }

    @Test func testingRestoreDataIgnoresAnExpiredSnapshot() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        let activity = try prepareAtPhotoStep(saved)
        let expired = TemporaryData(step: .photo,
                                    category: .physical,
                                    activityID: activity.activityID,
                                    resultID: try #require(activity.result).resultID,
                                    title: "t",
                                    subtitle: "s",
                                    description: "d",
                                    achievementTitle: "a",
                                    achievementDescription: "b",
                                    savedAt: Date().addingTimeInterval(-2 * 60 * 60))
        defaults.set(try JSONEncoder().encode(expired), forKey: TemporaryData.key)

        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restoreData()

        #expect(restored.interactor.currentActivity == nil)
        #expect(restored.presenter.photoCount == 0)
        // Mesmo expirado, o snapshot é apagado.
        #expect(defaults.data(forKey: TemporaryData.key) == nil)
    }

    @Test func testingRestoreDataIgnoresASnapshotWhoseActivityWasDeleted() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        let activity = try prepareAtPhotoStep(saved)
        saved.interactor.cacheData(title: "t", subtitle: "s", description: "d")
        try saved.repository.delete(activity)

        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restoreData()

        #expect(restored.interactor.currentActivity == nil)
        #expect(restored.presenter.restoredChallenges.isEmpty)
        #expect(restored.presenter.photoCount == 0)
    }

    @Test func testingLoadReturnsAValidSnapshotWithoutDeletingIt() throws {
        let defaults = makeIsolatedDefaults()
        let snapshot = TemporaryData(step: .photo, category: .social, activityID: UUID(), resultID: UUID(),
                                     title: "t", subtitle: "s", description: "d",
                                     achievementTitle: "a", achievementDescription: "b", savedAt: Date())
        defaults.set(try JSONEncoder().encode(snapshot), forKey: TemporaryData.key)

        let loaded = TemporaryData.load(from: defaults)

        #expect(loaded?.category == .social)
        #expect(loaded?.activityID == snapshot.activityID)
        #expect(loaded?.step == .photo)
        // A Home só espia: quem apaga é o `restoreData()`.
        #expect(defaults.data(forKey: TemporaryData.key) != nil)
    }

    @Test func testingLoadWithoutSnapshotReturnsNil() {
        #expect(TemporaryData.load(from: makeIsolatedDefaults()) == nil)
    }

    @Test func testingLoadIgnoresAnExpiredSnapshot() throws {
        let defaults = makeIsolatedDefaults()
        let expired = TemporaryData(step: .photo, category: .physical, activityID: UUID(), resultID: UUID(),
                                    title: "t", subtitle: "s", description: "d",
                                    achievementTitle: "a", achievementDescription: "b",
                                    savedAt: Date().addingTimeInterval(-TemporaryData.lifetime - 1))
        defaults.set(try JSONEncoder().encode(expired), forKey: TemporaryData.key)

        #expect(TemporaryData.load(from: defaults) == nil)
    }

    @Test func testingLoadIgnoresCorruptedData() {
        let defaults = makeIsolatedDefaults()
        defaults.set(Data("não é um json".utf8), forKey: TemporaryData.key)

        #expect(TemporaryData.load(from: defaults) == nil)
    }

    @Test func testingFinishActivityFlowDiscardsALeftoverSnapshot() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        try prepareAtPhotoStep(sut)
        sut.interactor.cacheData(title: "t", subtitle: "s", description: "d")
        #expect(defaults.data(forKey: TemporaryData.key) != nil)

        sut.interactor.finishActivityFlow()

        #expect(defaults.data(forKey: TemporaryData.key) == nil)
        #expect(sut.presenter.flowFinishedCount == 1)
    }

    // MARK: ActivityInteractor (registro pendente: app fechado depois de concluir o desafio)

    @Test func testingCompleteActivitySavesPendingRegistrationAtMood() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults

        sut.interactor.completeActivity(currentCategory: .physical, title: "título", subTitle: "sub", Description: "descrição")

        let pending = try #require(TemporaryData.loadPending(from: defaults))
        #expect(pending.step == .mood)
        #expect(pending.activityID == sut.interactor.currentActivity?.activityID)
        #expect(pending.title == "título")
        #expect(pending.subtitle == "sub")
        #expect(pending.description == "descrição")
    }

    @Test func testingSelectMoodMovesPendingRegistrationToPhoto() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.completeActivity(currentCategory: .physical, title: "t", subTitle: "s", Description: "d")

        sut.interactor.selectMood(humor: .pleasant)

        #expect(TemporaryData.loadPending(from: defaults)?.step == .photo)
    }

    @Test func testingContinueFromPhotoClearsPendingRegistration() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.completeActivity(currentCategory: .physical, title: "t", subTitle: "s", Description: "d")
        sut.interactor.selectMood(humor: .pleasant)

        sut.interactor.continueFromPhoto()

        #expect(TemporaryData.loadPending(from: defaults) == nil)
    }

    @Test func testingFinishActivityFlowClearsPendingRegistration() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.completeActivity(currentCategory: .physical, title: "t", subTitle: "s", Description: "d")

        sut.interactor.finishActivityFlow()

        #expect(TemporaryData.loadPending(from: defaults) == nil)
    }

    @Test func testingRestorePendingRegistrationAtMoodReopensMoodWithChallenge() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        saved.interactor.completeActivity(currentCategory: .physical, title: "título", subTitle: "sub", Description: "descrição")
        let activity = try #require(saved.interactor.currentActivity)

        // Um Interactor novo, como depois de o app ser fechado e aberto de novo.
        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restorePendingRegistration()

        #expect(restored.interactor.currentActivity?.activityID == activity.activityID)
        #expect(restored.interactor.result?.resultID == activity.result?.resultID)
        #expect(restored.interactor.selectedHumor == nil)
        #expect(restored.presenter.restoredChallenges.first?.title == "título")
        #expect(restored.presenter.moodCount == 1)
        #expect(restored.presenter.photoCount == 0)
        // Continua pendente até a foto ser registrada.
        #expect(TemporaryData.loadPending(from: defaults) != nil)
    }

    @Test func testingRestorePendingRegistrationAtPhotoKeepsHumorAndReopensPhoto() throws {
        let defaults = makeIsolatedDefaults()
        let saved = makeActivitySUT()
        saved.interactor.defaults = defaults
        saved.interactor.completeActivity(currentCategory: .physical, title: "t", subTitle: "s", Description: "d")
        saved.interactor.selectMood(humor: .veryPleasant)

        let restored = makeActivitySUT()
        restored.interactor.defaults = defaults
        restored.interactor.restorePendingRegistration()

        #expect(restored.interactor.selectedHumor == .veryPleasant)
        #expect(restored.presenter.presentedHumors == [.veryPleasant])
        #expect(restored.presenter.photoCount == 1)
        #expect(restored.presenter.moodCount == 0)
    }

    @Test func testingRestorePendingRegistrationForMissingActivityClearsIt() throws {
        let defaults = makeIsolatedDefaults()
        let pending = TemporaryData(step: .mood, category: .physical, activityID: UUID(), resultID: UUID(),
                                    title: "t", subtitle: "s", description: "d",
                                    achievementTitle: "", achievementDescription: "", savedAt: Date())
        defaults.set(try JSONEncoder().encode(pending), forKey: TemporaryData.pendingKey)

        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.restorePendingRegistration()

        #expect(sut.interactor.currentActivity == nil)
        #expect(sut.presenter.moodCount == 0)
        #expect(TemporaryData.loadPending(from: defaults) == nil)
    }

    // MARK: HomeInteractor (pop-up de registro pendente)

    /// Salva uma atividade concluída e o registro pendente apontando para ela.
    @discardableResult
    private func savePendingRegistration(in repository: GenericRepository<Activity>, defaults: UserDefaults,
                                         step: ActivityStep = .mood, archived: Bool = false) throws -> Activity {
        let result = ActivityResult(time: 120)
        let activity = Activity(category: .sensorial, result: result, name: "nome no banco", description: "sub", archived: archived)
        try repository.add(activity)
        let pending = TemporaryData(step: step, category: .sensorial, activityID: activity.activityID, resultID: result.resultID,
                                    title: "título do desafio", subtitle: "sub", description: "d",
                                    achievementTitle: "", achievementDescription: "", savedAt: activity.createdAt)
        defaults.set(try JSONEncoder().encode(pending), forKey: TemporaryData.pendingKey)
        return activity
    }

    @Test func testingCheckPendingRegistrationPresentsTitleAndCompletionDate() throws {
        let defaults = makeIsolatedDefaults()
        let repository = makeActivityRepository()
        let activity = try savePendingRegistration(in: repository, defaults: defaults)
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: repository, presenter: presenterSpy, haptics: HapticsWorkerMock(), defaults: defaults)

        interactor.checkPendingRegistration()

        #expect(presenterSpy.pendingRegistrations.count == 1)
        #expect(presenterSpy.pendingRegistrations.first?.title == "título do desafio")
        #expect(presenterSpy.pendingRegistrations.first?.completedAt == activity.createdAt)
    }

    @Test func testingCheckPendingRegistrationWithoutPendingPresentsNothing() {
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: makeActivityRepository(), presenter: presenterSpy, haptics: HapticsWorkerMock(), defaults: makeIsolatedDefaults())

        interactor.checkPendingRegistration()

        #expect(presenterSpy.pendingRegistrations.isEmpty)
    }

    @Test func testingCheckPendingRegistrationForArchivedActivityDiscardsIt() throws {
        let defaults = makeIsolatedDefaults()
        let repository = makeActivityRepository()
        try savePendingRegistration(in: repository, defaults: defaults, archived: true)
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: repository, presenter: presenterSpy, haptics: HapticsWorkerMock(), defaults: defaults)

        interactor.checkPendingRegistration()

        #expect(presenterSpy.pendingRegistrations.isEmpty)
        #expect(TemporaryData.loadPending(from: defaults) == nil)
    }

    @Test func testingResumePendingRegistrationOpensFlowAtSavedStepAndKeepsRecord() throws {
        let defaults = makeIsolatedDefaults()
        let repository = makeActivityRepository()
        try savePendingRegistration(in: repository, defaults: defaults, step: .photo)
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: repository, presenter: presenterSpy, haptics: HapticsWorkerMock(), defaults: defaults)
        interactor.checkPendingRegistration()

        interactor.resumePendingRegistration()

        #expect(presenterSpy.resumedRegistrations.count == 1)
        #expect(presenterSpy.resumedRegistrations.first?.category == .sensorial)
        #expect(presenterSpy.resumedRegistrations.first?.step == .photo)
        #expect(presenterSpy.pendingDismissedCount == 1)
        // Quem apaga é o fluxo de Activity, ao terminar o registro.
        #expect(TemporaryData.loadPending(from: defaults) != nil)
    }

    @Test func testingDismissPendingRegistrationClearsRecord() throws {
        let defaults = makeIsolatedDefaults()
        let repository = makeActivityRepository()
        try savePendingRegistration(in: repository, defaults: defaults)
        let presenterSpy = HomePresenterSpy()
        let interactor = HomeInteractor(repository: repository, presenter: presenterSpy, haptics: HapticsWorkerMock(), defaults: defaults)
        interactor.checkPendingRegistration()

        interactor.dismissPendingRegistration()

        #expect(presenterSpy.pendingDismissedCount == 1)
        #expect(presenterSpy.resumedRegistrations.isEmpty)
        #expect(TemporaryData.loadPending(from: defaults) == nil)
    }

    // MARK: ActivityInteractor (cronômetro em andamento / force close)

    private func makeRunningSnapshot(category: ActivityCategory = .physical,
                                     startDate: Date = Date().addingTimeInterval(-30),
                                     elapsed: TimeInterval = 0,
                                     isPaused: Bool = false,
                                     savedAt: Date = Date()) -> RunningTimerSnapshot {
        RunningTimerSnapshot(category: category, title: "título", subtitle: "sub", description: "descrição",
                             startDate: startDate, elapsed: elapsed, isPaused: isPaused, savedAt: savedAt)
    }

    private func saveRunningSnapshot(_ snapshot: RunningTimerSnapshot, in defaults: UserDefaults) throws {
        defaults.set(try JSONEncoder().encode(snapshot), forKey: RunningTimerSnapshot.key)
    }

    // MARK: RunningTimerSnapshot.load

    @Test func testingRunningSnapshotLoadReturnsAValidSnapshotWithoutDeletingIt() throws {
        let defaults = makeIsolatedDefaults()
        let snapshot = makeRunningSnapshot(category: .social, isPaused: true)
        try saveRunningSnapshot(snapshot, in: defaults)

        let loaded = RunningTimerSnapshot.load(from: defaults)

        #expect(loaded?.category == .social)
        #expect(loaded?.isPaused == true)
        #expect(loaded?.startDate == snapshot.startDate)
        // Quem apaga é o Interactor (ao encerrar ou cancelar), não o `load`.
        #expect(defaults.data(forKey: RunningTimerSnapshot.key) != nil)
    }

    @Test func testingRunningSnapshotLoadWithoutDataReturnsNil() {
        #expect(RunningTimerSnapshot.load(from: makeIsolatedDefaults()) == nil)
    }

    @Test func testingRunningSnapshotLoadIgnoresAnExpiredSnapshot() throws {
        let defaults = makeIsolatedDefaults()
        let expired = makeRunningSnapshot(savedAt: Date().addingTimeInterval(-RunningTimerSnapshot.lifetime - 1))
        try saveRunningSnapshot(expired, in: defaults)

        #expect(RunningTimerSnapshot.load(from: defaults) == nil)
    }

    @Test func testingRunningSnapshotLoadIgnoresCorruptedData() {
        let defaults = makeIsolatedDefaults()
        defaults.set(Data("não é um json".utf8), forKey: RunningTimerSnapshot.key)

        #expect(RunningTimerSnapshot.load(from: defaults) == nil)
    }

    // MARK: Gravar o cronômetro

    @Test func testingCacheRunningTimerSavesTheTimerAndTheChallengeTexts() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")

        let saved = try #require(RunningTimerSnapshot.load(from: defaults))
        #expect(saved.category == .physical)
        #expect(saved.title == "t")
        #expect(saved.subtitle == "s")
        #expect(saved.description == "d")
        #expect(saved.startDate == sut.interactor.timerStartDate)
        #expect(!saved.isPaused)
    }

    // O registro só nasce depois de a View mandar os textos: sozinho o Interactor não os conhece.
    @Test func testingStartActivityAloneDoesNotSaveTheRunningTimer() async {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults

        sut.interactor.startActivity()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.startCalls.count == 1 }

        #expect(defaults.data(forKey: RunningTimerSnapshot.key) == nil)
    }

    @Test func testingPauseTimerSavesThePausedState() async throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")

        sut.interactor.pauseTimer()
        defer { sut.interactor.cancelTimer() }

        let saved = try #require(RunningTimerSnapshot.load(from: defaults))
        #expect(saved.isPaused)
        #expect(saved.elapsed >= 30)
        #expect(saved.elapsed < 31)
    }

    @Test func testingResumeTimerSavesTheRunningState() throws {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")
        sut.interactor.pauseTimer()

        sut.interactor.resumeTimer()
        defer { sut.interactor.cancelTimer() }

        let saved = try #require(RunningTimerSnapshot.load(from: defaults))
        #expect(!saved.isPaused)
        #expect(saved.startDate == sut.interactor.timerStartDate)
    }

    @Test func testingPauseTimerWithoutCachedTextsSavesNothing() {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.pauseTimer()
        defer { sut.interactor.cancelTimer() }

        #expect(defaults.data(forKey: RunningTimerSnapshot.key) == nil)
    }

    // Encerrar e cancelar são os fins normais: sem apagar, o app reabriria num cronômetro que já acabou.
    @Test func testingStopTimerDeletesTheRunningTimer() {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")
        #expect(defaults.data(forKey: RunningTimerSnapshot.key) != nil)

        sut.interactor.stopTimer()

        #expect(defaults.data(forKey: RunningTimerSnapshot.key) == nil)
        #expect(sut.interactor.runningTexts == nil)
    }

    @Test func testingCancelTimerDeletesTheRunningTimer() {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")

        sut.interactor.cancelTimer()

        #expect(defaults.data(forKey: RunningTimerSnapshot.key) == nil)
        #expect(sut.interactor.runningTexts == nil)
    }

    @Test func testingFinishActivityFlowDeletesTheRunningTimer() {
        let defaults = makeIsolatedDefaults()
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.cacheRunningTimer(title: "t", subtitle: "s", description: "d")

        sut.interactor.finishActivityFlow()

        #expect(defaults.data(forKey: RunningTimerSnapshot.key) == nil)
    }

    // O botão da ilha precisa saber que há um Interactor vivo para tratar o toque.
    @Test func testingStartTimerRegistersTheInteractorAsThePauseButtonListener() {
        let sut = makeActivitySUT()

        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }

        #expect(PauseButtonRouting.listener === sut.interactor)
    }

    // MARK: Restaurar o cronômetro

    @Test func testingRestoreDataRestoresARunningTimerUsingTheIslandTime() async throws {
        let defaults = makeIsolatedDefaults()
        // No disco o cronômetro começou há 30s, mas a ilha (fonte da verdade) diz 90s.
        try saveRunningSnapshot(makeRunningSnapshot(startDate: Date().addingTimeInterval(-30)), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        let islandStart = Date().addingTimeInterval(-90)
        sut.liveActivity.adoptedState = RunningLiveActivityState(startTime: islandStart, isRunning: true, elapsedSeconds: 0)

        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.timer.ticksCallCount == 1 }

        #expect(sut.interactor.timerStartDate == islandStart)
        #expect(!sut.interactor.isTimerPaused)
        #expect(sut.presenter.restoredChallenges.first?.title == "título")
        #expect(sut.presenter.restoredChallenges.first?.subtitle == "sub")
        #expect(sut.presenter.restoredChallenges.first?.description == "descrição")
        #expect(sut.presenter.pausedValues == [false])
        let shown = try #require(sut.presenter.presentedTimes.last)
        #expect(shown >= 90)
        #expect(shown < 91)
        // Os ticks voltaram a rodar e a ilha existente foi reassumida, não recriada.
        #expect(sut.timer.ticksCallCount == 1)
        #expect(sut.liveActivity.adoptCount == 1)
        #expect(sut.liveActivity.startCalls.isEmpty)
    }

    // A ilha pode ter sido pausada pelo botão com o app fechado: ela manda, não o disco.
    @Test func testingRestoreDataRestoresAPausedTimerFromTheIsland() throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(isPaused: false), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = RunningLiveActivityState(startTime: Date().addingTimeInterval(-90),
                                                                 isRunning: false,
                                                                 elapsedSeconds: 45)

        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }

        #expect(sut.interactor.isTimerPaused)
        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.interactor.timerElapsed == 45)
        #expect(sut.interactor.currentElapsed() == 45)
        #expect(sut.presenter.pausedValues == [true])
        #expect(sut.presenter.presentedTimes.last == 45)
        // Pausado não há o que contar: os ticks não ligam.
        #expect(sut.timer.ticksCallCount == 0)
    }

    @Test func testingRestoreDataRecreatesTheIslandWhenItIsGone() async throws {
        let defaults = makeIsolatedDefaults()
        let snapshot = makeRunningSnapshot(startDate: Date().addingTimeInterval(-30))
        try saveRunningSnapshot(snapshot, in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = nil

        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.startCalls.count == 1 }

        #expect(sut.interactor.timerStartDate == snapshot.startDate)
        #expect(sut.liveActivity.startCalls.first?.startDate == snapshot.startDate)
        #expect(sut.liveActivity.startCalls.first?.name == ActivityCategory.physical.text)
        #expect(sut.liveActivity.pauseElapsed.isEmpty)
    }

    @Test func testingRestoreDataRecreatesAPausedIslandAlreadyPaused() async throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(elapsed: 45, isPaused: true), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = nil

        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.pauseElapsed.count == 1 }

        #expect(sut.interactor.isTimerPaused)
        #expect(sut.liveActivity.startCalls.count == 1)
        #expect(sut.liveActivity.pauseElapsed == [45])
    }

    // Diferente do snapshot da câmera, este NÃO é consumido: o cronômetro continua em andamento.
    @Test func testingRestoreDataKeepsTheRunningTimerSaved() throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = RunningLiveActivityState(startTime: Date().addingTimeInterval(-30),
                                                                 isRunning: true,
                                                                 elapsedSeconds: 0)

        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }

        #expect(RunningTimerSnapshot.load(from: defaults) != nil)
    }

    @Test func testingRestoreDataIgnoresARunningTimerOfAnotherCategory() throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(category: .social), in: defaults)
        let sut = makeActivitySUT()       // o Interactor de teste é da categoria `.physical`
        sut.interactor.defaults = defaults

        sut.interactor.restoreData()

        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.presenter.restoredChallenges.isEmpty)
        #expect(sut.presenter.pausedValues.isEmpty)
        #expect(sut.liveActivity.adoptCount == 0)
    }

    @Test func testingRestoreDataIgnoresAnExpiredRunningTimer() throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(savedAt: Date().addingTimeInterval(-RunningTimerSnapshot.lifetime - 1)),
                                in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults

        sut.interactor.restoreData()

        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.presenter.restoredChallenges.isEmpty)
        #expect(sut.liveActivity.adoptCount == 0)
    }

    // Depois de restaurar, o botão da tela e o da ilha continuam funcionando e regravando o registro.
    @Test func testingTogglePauseAfterRestoringPausesTheIslandAndSavesIt() async throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = RunningLiveActivityState(startTime: Date().addingTimeInterval(-30),
                                                                 isRunning: true,
                                                                 elapsedSeconds: 0)
        sut.interactor.restoreData()
        defer { sut.interactor.cancelTimer() }

        sut.interactor.togglePause()
        await wait { sut.liveActivity.pauseElapsed.count == 1 }

        #expect(sut.interactor.isTimerPaused)
        #expect(sut.liveActivity.pauseElapsed.count == 1)
        #expect(RunningTimerSnapshot.load(from: defaults)?.isPaused == true)
    }

    @Test func testingStopTimerAfterRestoringDeletesTheRunningTimer() throws {
        let defaults = makeIsolatedDefaults()
        try saveRunningSnapshot(makeRunningSnapshot(), in: defaults)
        let sut = makeActivitySUT()
        sut.interactor.defaults = defaults
        sut.liveActivity.adoptedState = RunningLiveActivityState(startTime: Date().addingTimeInterval(-30),
                                                                 isRunning: true,
                                                                 elapsedSeconds: 0)
        sut.interactor.restoreData()

        sut.interactor.stopTimer()

        #expect(RunningTimerSnapshot.load(from: defaults) == nil)
    }

    @Test func testingRerollPresentsSearchingThenChallenge() async {
        let sut = makeActivitySUT()
        
        sut.interactor.reroll(for: .cognitive)
        await wait { sut.presenter.events.count >= 2 }
        
        #expect(sut.presenter.events == [.searching, .challenge(title: "título")])
        #expect(sut.foundation.generateCalls.first?.category == .cognitive)
        #expect(sut.interactor.isRaffling == false)
    }
    
    @Test func testingRaffleFailureStatePresentsSearchFailed() async {
        let sut = makeActivitySUT()
        sut.foundation.stateAfterGenerate = .failed("sem modelo")
        
        sut.interactor.reroll(for: .physical)
        await wait { sut.presenter.events.count >= 2 }
        
        #expect(sut.presenter.events == [.searching, .searchFailed])
        #expect(sut.interactor.isRaffling == false)
    }
    
    @Test func testingRaffleWithoutFinishedStatePresentsSearchFailed() async {
        let sut = makeActivitySUT()
        sut.foundation.stateAfterGenerate = .idle
        
        sut.interactor.reroll(for: .social)
        await wait { sut.presenter.events.count >= 2 }
        
        #expect(sut.presenter.events == [.searching, .searchFailed])
    }
    
    @Test func testingRafflePassesOnlyArchivedActivitiesToWorker() async throws {
        let sut = makeActivitySUT()
        let archived = Activity(category: .sensorial, result: nil, name: "Arquivada", description: "-", archived: true)
        let notArchived = Activity(category: .sensorial, result: nil, name: "Normal", description: "-", archived: false)
        try sut.repository.add(archived)
        try sut.repository.add(notArchived)
        
        sut.interactor.reroll(for: .sensorial)
        await wait { sut.presenter.events.count >= 2 }
        
        let passed = try #require(sut.foundation.generateCalls.first).archived
        #expect(passed.map(\.name) == ["Arquivada"])
    }
    
    // MARK: ActivityInteractor (prepare / arquivar)
    
    @Test func testingPrepareWarmsUpModelWhenAvailable() {
        let sut = makeActivitySUT()
        
        sut.interactor.prepare(for: .physical)
        
        #expect(sut.foundation.prewarmedCategories == [.physical])
    }
    
    @Test func testingPrepareDoesNothingWhenModelUnavailable() {
        let sut = makeActivitySUT()
        sut.foundation.availability = .unavailable(.deviceNotEligible)
        
        sut.interactor.prepare(for: .physical)
        
        #expect(sut.foundation.prewarmedCategories.isEmpty)
    }
    
    @Test func testingArchiveChallengeSavesArchivedActivityAndPrewarms() throws {
        let sut = makeActivitySUT()
        
        sut.interactor.archiveActivity(title: "Cardio sem fones", description: "Faça cardio", in: .physical)
        
        let saved = try sut.repository.getAll()
        #expect(saved.count == 1)
        #expect(saved.first?.name == "Cardio sem fones")
        #expect(saved.first?.activityDescription == "Faça cardio")
        #expect(saved.first?.category == .physical)
        #expect(saved.first?.archived == true)
        #expect(sut.foundation.prewarmedCategories == [.physical])
    }
    
    // MARK: ActivityInteractor (detecção do chacoalhar)
    
    @Test func testingDetectMotionStartsHapticsAndMonitoring() {
        let sut = makeActivitySUT()
        
        sut.interactor.detectMotion(for: .physical)
        defer { sut.interactor.finishDetection() }
        
        #expect(sut.haptics.prepareCount == 1)
        #expect(sut.motion.startCount == 1)
    }
    
    @Test func testingLightMotionDoesNotStartHaptic() {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .physical)
        defer { sut.interactor.finishDetection() }
        
        // Abaixo do motionFeedbackThreshold (0.3).
        sut.motion.onMotionUpdate?(0.1)
        
        #expect(sut.haptics.startLoopCount == 0)
        #expect(sut.haptics.intensities.isEmpty)
    }
    
    @Test func testingMotionIntensityIsNormalizedAndCapped() {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .physical)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(1.25)   // metade do threshold (2.5)
        sut.motion.onMotionUpdate?(10)     // muito acima: limitado a 1
        
        #expect(sut.haptics.startLoopCount == 2)
        #expect(sut.haptics.intensities == [0.5, 1.0])
    }
    
    @Test func testingStrongShakeThenStopTriggersRaffle() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .cognitive)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(5)             // cruza o shakeThreshold
        sut.haptics.onShakeSessionEnded?()        // pessoa parou de sacudir
        await wait { sut.presenter.events.count >= 2 }
        
        #expect(sut.presenter.events == [.searching, .challenge(title: "título")])
        #expect(sut.foundation.generateCalls.first?.category == .cognitive)
    }
    
    @Test func testingWeakShakeThenStopDoesNotRaffle() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .cognitive)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(1)             // vibra, mas não cruza o shakeThreshold
        sut.haptics.onShakeSessionEnded?()
        try? await Task.sleep(for: .milliseconds(100))
        
        #expect(sut.presenter.events.isEmpty)
        #expect(sut.foundation.generateCalls.isEmpty)
    }
    
    @Test func testingShakeSessionRafflesOnlyOncePerShake() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .social)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(5)
        sut.haptics.onShakeSessionEnded?()
        sut.haptics.onShakeSessionEnded?()        // a flag é zerada após o primeiro sorteio
        await wait { sut.presenter.events.count >= 2 }
        try? await Task.sleep(for: .milliseconds(100))
        
        #expect(sut.foundation.generateCalls.count == 1)
    }
    
    // Com a contagem por passos, a sessão pode terminar no passo final mesmo com a pessoa
    // ainda sacudindo. O callback é o mesmo, então o sorteio acontece do mesmo jeito.
    @Test func testingShakeSessionEndedWhileStillShakingRaffles() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .physical)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(5)
        sut.motion.onMotionUpdate?(5)             // continua sacudindo até o passo final
        sut.haptics.onShakeSessionEnded?()
        await wait { sut.presenter.events.count >= 2 }
        
        #expect(sut.foundation.generateCalls.count == 1)
        #expect(sut.presenter.events == [.searching, .challenge(title: "título")])
    }
    
    // Depois do zumbido final, o worker só libera um novo chacoalhar quando a pessoa para.
    // Quando isso acontece, uma nova sessão forte tem que poder sortear de novo.
    @Test func testingNewStrongShakeAfterSessionEndedCanRaffleAgain() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .social)
        defer { sut.interactor.finishDetection() }
        
        sut.motion.onMotionUpdate?(5)
        sut.haptics.onShakeSessionEnded?()
        await wait { sut.foundation.generateCalls.count == 1 }
        
        sut.motion.onMotionUpdate?(5)             // nova sessão
        sut.haptics.onShakeSessionEnded?()
        await wait { sut.foundation.generateCalls.count == 2 }
        
        #expect(sut.foundation.generateCalls.count == 2)
    }
    
    // O Interactor é quem "bate o ponto" da inatividade: o timer chama o worker com o
    // timeout de 0.25s, e é o worker que encerra a sessão (zumbido final + sorteio).
    @Test func testingIdleTimerPollsHapticsWorkerWithTimeout() async {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .physical)
        defer { sut.interactor.finishDetection() }
        
        await wait { !sut.haptics.idleTimeouts.isEmpty }
        
        #expect(sut.haptics.idleTimeouts.allSatisfy { $0 == 0.25 })
    }
    
    @Test func testingFinishDetectionStopsMotionAndHaptics() {
        let sut = makeActivitySUT()
        sut.interactor.detectMotion(for: .physical)
        
        sut.interactor.finishDetection()
        
        #expect(sut.motion.stopCount == 1)
        #expect(sut.haptics.stopLoopCount == 1)
        #expect(sut.interactor.shakeIdleTimer == nil)
    }
    
    // MARK: ActivityInteractor (cronômetro)

    @Test func testingStartTimerStoresStartDateAndListensToTicks() async {
        let sut = makeActivitySUT()

        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.timer.ticksCallCount == 1 }

        #expect(sut.interactor.timerStartDate != nil)
        #expect(sut.timer.ticksCallCount == 1)
    }

    @Test func testingEachTickPresentsElapsedTime() async {
        let sut = makeActivitySUT()
        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.timer.ticksCallCount == 1 }

        sut.timer.emitTick()
        sut.timer.emitTick()
        await wait { sut.presenter.presentedTimes.count >= 2 }

        #expect(sut.presenter.presentedTimes.count == 2)
        #expect(sut.presenter.presentedTimes.allSatisfy { $0 >= 0 })
    }

    // O tempo vem da data de início, não de um contador: 90s atrás tem que dar ~90s.
    @Test func testingCurrentElapsedIsCalculatedFromStartDate() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-90)

        let elapsed = sut.interactor.currentElapsed()

        #expect(elapsed >= 90)
        #expect(elapsed < 91)
    }

    @Test func testingCurrentElapsedIsZeroWhenTimerIsNotRunning() {
        let sut = makeActivitySUT()

        #expect(sut.interactor.currentElapsed() == 0)
    }

    @Test func testingStopTimerFixesFinalElapsedTimeAndClearsStartDate() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.stopTimer()

        #expect(sut.interactor.timerElapsed >= 30)
        #expect(sut.interactor.timerElapsed < 31)
        #expect(sut.interactor.timerStartDate == nil)
    }

    @Test func testingStopTimerStopsListeningToTicks() async {
        let sut = makeActivitySUT()
        sut.interactor.startTimer()
        await wait { sut.timer.ticksCallCount == 1 }

        sut.interactor.stopTimer()
        await wait { sut.timer.terminationCount == 1 }
        let updatesBefore = sut.presenter.presentedTimes.count
        sut.timer.emitTick()
        try? await Task.sleep(for: .milliseconds(100))

        #expect(sut.timer.terminationCount == 1)
        #expect(sut.presenter.presentedTimes.count == updatesBefore)
    }

    @Test func testingCancelTimerDiscardsTimeAndPresentsZero() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.timerElapsed = 45

        sut.interactor.cancelTimer()

        #expect(sut.interactor.timerElapsed == 0)
        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.interactor.timerTask == nil)
        #expect(sut.presenter.presentedTimes == [0])
    }

    @Test func testingCancelTimerStopsListeningToTicks() async {
        let sut = makeActivitySUT()
        sut.interactor.startTimer()
        await wait { sut.timer.ticksCallCount == 1 }

        sut.interactor.cancelTimer()
        await wait { sut.timer.terminationCount == 1 }
        let updatesBefore = sut.presenter.presentedTimes.count
        sut.timer.emitTick()
        try? await Task.sleep(for: .milliseconds(100))

        #expect(sut.timer.terminationCount == 1)
        #expect(sut.presenter.presentedTimes.count == updatesBefore)
    }

    // Começar duas vezes não pode deixar dois "ouvintes": o primeiro é cancelado.
    @Test func testingStartingTimerTwiceKeepsOnlyOneListener() async {
        let sut = makeActivitySUT()
        sut.interactor.startTimer()
        await wait { sut.timer.ticksCallCount == 1 }

        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.timer.ticksCallCount == 2 && sut.timer.terminationCount == 1 }

        sut.timer.emitTick()
        await wait { !sut.presenter.presentedTimes.isEmpty }
        try? await Task.sleep(for: .milliseconds(100))

        #expect(sut.timer.terminationCount == 1)
        #expect(sut.presenter.presentedTimes.count == 1)
    }

    @Test func testingStartActivityStartsTimerAndGoesToInProgress() async {
        let sut = makeActivitySUT()

        sut.interactor.startActivity()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.timer.ticksCallCount == 1 }

        #expect(sut.interactor.timerStartDate != nil)
        #expect(sut.presenter.inProgressCount == 1)
    }

    @Test func testingCompleteActivityStopsTimerAndGoesToMood() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)

        completeActivity(on: sut)

        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.interactor.timerElapsed >= 10)
        #expect(sut.presenter.moodCount == 1)
    }

    // Concluir o desafio avisa o Worker: ele refaz a janela de lembretes sem o dia de hoje.
    @Test func testingCompleteActivityRefreshesTheReminder() async {
        let sut = makeActivitySUT()

        sut.interactor.completeActivity(currentCategory: .physical, title: "t",
                                        subTitle: "s", Description: "d")
        await wait { sut.reminder.refreshCount == 1 }

        #expect(sut.reminder.refreshCount == 1)
    }

    // Começar ou cancelar o desafio não mexe no lembrete: só concluir conta como "fez hoje".
    @Test func testingStartingAndCancellingActivityDoesNotRefreshTheReminder() async {
        let sut = makeActivitySUT()

        sut.interactor.startActivity()
        sut.interactor.cancelTimer()
        try? await Task.sleep(for: .milliseconds(50))

        #expect(sut.reminder.refreshCount == 0)
    }

    // MARK: ActivityInteractor (persistência ao longo do fluxo)

    private func completeActivity(on sut: ActivitySUT,
                                  category: ActivityCategory = .physical,
                                  title: String = "Cardio sem fones",
                                  subTitle: String = "Faça cardio",
                                  description: String = "Porque faz bem") {
        sut.interactor.completeActivity(currentCategory: category, title: title,
                                        subTitle: subTitle, Description: description)
    }

    // Ao completar, a atividade já nasce no banco (não arquivada) e fica em `currentActivity`.
    @Test func testingCompleteActivitySavesNonArchivedActivityInRepository() throws {
        let sut = makeActivitySUT()

        completeActivity(on: sut, category: .social)

        let saved = try sut.repository.getAll()
        #expect(saved.count == 1)
        #expect(saved.first?.name == "Cardio sem fones")
        #expect(saved.first?.activityDescription == "Faça cardio")
        #expect(saved.first?.category == .social)
        #expect(saved.first?.archived == false)
        #expect(sut.interactor.currentActivity === saved.first)
    }

    @Test func testingSelectMoodUpdatesResultAndGoesToPhoto() {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        let result = ActivityResult(time: 10, humor: .veryPleasant)
        sut.interactor.result = result

        sut.interactor.selectMood(humor: .veryUnpleasant)

        #expect(result.humor == .veryUnpleasant)
        #expect(sut.interactor.currentActivity?.result === result)
        #expect(sut.presenter.photoCount == 1)
    }

    @Test func testingContinueFromPhotoStoresPhotoInResultAndGoesToSummary() {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        let result = ActivityResult(time: 10, humor: .veryPleasant)
        let photo = Data([0x01, 0x02])
        sut.interactor.result = result
        sut.interactor.selectedPhoto = photo
        sut.interactor.achievement = Achievement(title: "mestre offline", description: "você passou 1h offline")

        sut.interactor.continueFromPhoto()

        #expect(result.photo == photo)
        #expect(sut.interactor.currentActivity?.result === result)
        #expect(sut.presenter.summaryCount == 1)
    }

    @Test func testingContinueFromPhotoWithoutPhotoKeepsResultPhotoNil() {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        let result = ActivityResult(time: 10, humor: .veryPleasant)
        sut.interactor.result = result
        sut.interactor.achievement = Achievement(title: "mestre offline", description: "você passou 1h offline")

        sut.interactor.continueFromPhoto()

        #expect(result.photo == nil)
        #expect(sut.presenter.summaryCount == 1)
    }
    
    // Ao completar, o resultado já nasce com o tempo (sem humor nem foto),
    // para o tempo não se perder se o usuário sair na tela de humor.
    @Test func testingCompleteActivitySavesResultWithTimeAndNoHumor() throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)

        completeActivity(on: sut)

        let saved = try #require(sut.repository.getAll().first)
        let result = try #require(saved.result)
        #expect(result.time >= 10)
        #expect(result.humor == nil)
        #expect(result.photo == nil)
        #expect(sut.interactor.result === result)
    }

    // Sair na tela de humor mantém o tempo salvo (o `cancelTimer` só zera o valor em memória).
    @Test func testingFinishFlowAfterCompletingKeepsSavedTime() throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)
        completeActivity(on: sut)

        sut.interactor.finishActivityFlow()

        let saved = try #require(sut.repository.getAll().first)
        #expect((saved.result?.time ?? 0) >= 10)
    }

    // A conquista que o Interactor guardou é a que vai para o summary (e daí para a Store).
    @Test func testingContinueFromPhotoPresentsTheStoredAchievement() {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        sut.interactor.result = ActivityResult(time: 10, humor: .veryPleasant)
        sut.interactor.achievement = Achievement(title: "mestre offline", description: "você passou 1h offline")

        sut.interactor.continueFromPhoto()

        #expect(sut.presenter.presentedAchievements.first?.title == "mestre offline")
        #expect(sut.presenter.presentedAchievements.first?.description == "você passou 1h offline")
    }

    // MARK: ActivityInteractor (conquista)

    // A conquista nasce ao parar o cronômetro, a partir da atividade já salva e do tempo final.
    @Test func testingStopTimerGeneratesAchievementForCurrentActivity() async throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        completeActivity(on: sut, title: "Cardio sem fones")
        await sut.interactor.achievementTask?.value

        let call = try #require(sut.foundation.achievementCalls.first)
        #expect(sut.foundation.achievementCalls.count == 1)
        #expect(call.activity === sut.interactor.currentActivity)
        #expect(call.activity.name == "Cardio sem fones")
        #expect(call.elapsed >= 30)
        #expect(call.elapsed < 31)
        #expect(sut.interactor.achievement?.title == "título da conquista")
        #expect(sut.interactor.achievement?.description == "descrição da conquista")
    }

    // Sem atividade salva não há o que celebrar: nem chama o modelo.
    @Test func testingStopTimerWithoutCurrentActivityDoesNotGenerateAchievement() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.stopTimer()

        #expect(sut.interactor.achievementTask == nil)
        #expect(sut.interactor.achievement == nil)
        #expect(sut.foundation.achievementCalls.isEmpty)
    }

    // Humor escolhido ANTES da conquista chegar: o result já existe e recebe os textos depois.
    @Test func testingAchievementArrivingAfterResultIsWrittenInIt() async {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        let result = ActivityResult(time: 10, humor: .veryPleasant)
        sut.interactor.result = result

        await sut.interactor.achievementTask?.value

        #expect(result.achievementTitle == "título da conquista")
        #expect(result.achievementDescription == "descrição da conquista")
    }

    // Conquista pronta ANTES do humor: o result criado depois já nasce com os textos.
    @Test func testingResultCreatedAfterAchievementStartsWithItsTexts() async {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        await sut.interactor.achievementTask?.value

        let result = sut.interactor.makeResultIfNeeded()

        #expect(result.achievementTitle == "título da conquista")
        #expect(result.achievementDescription == "descrição da conquista")
    }

    @Test func testingResultCreatedBeforeAchievementStartsWithEmptyTexts() {
        let sut = makeActivitySUT()

        let result = sut.interactor.makeResultIfNeeded()

        #expect(result.achievementTitle.isEmpty)
        #expect(result.achievementDescription.isEmpty)
    }

    // Cancelar (ou sair do fluxo) antes de a conquista chegar não pode deixá-la vazar para o result.
    @Test func testingCancelTimerDiscardsAchievementStillBeingGenerated() async {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        let result = ActivityResult(time: 10, humor: .veryPleasant)
        sut.interactor.result = result

        sut.interactor.cancelTimer()
        try? await Task.sleep(for: .milliseconds(100))

        #expect(sut.interactor.achievementTask == nil)
        #expect(sut.interactor.achievement == nil)
        #expect(result.achievementTitle.isEmpty)
    }

    @Test func testingCancelTimerClearsAchievementAlreadyGenerated() async {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        await sut.interactor.achievementTask?.value

        sut.interactor.cancelTimer()

        #expect(sut.interactor.achievement == nil)
    }

    // Terminar o fluxo passa por `cancelTimer`: a conquista de uma atividade não vai para a próxima.
    @Test func testingFinishActivityFlowClearsAchievement() async {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        await sut.interactor.achievementTask?.value

        sut.interactor.finishActivityFlow()

        #expect(sut.interactor.achievement == nil)
        #expect(sut.interactor.achievementTask == nil)
    }

    // Sair do fluxo no meio (ou cancelar) descarta o tempo e não deixa o cronômetro rodando.
    @Test func testingFinishActivityFlowCancelsTimerAndFinishesFlow() {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)
        sut.interactor.timerElapsed = 10

        sut.interactor.finishActivityFlow()

        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.interactor.timerElapsed == 0)
        #expect(sut.presenter.flowFinishedCount == 1)
    }

    // Ao finalizar, o estado do fluxo é limpo, mas o que já foi salvo continua no banco.
    @Test func testingFinishActivityFlowClearsFlowStateAndKeepsSavedActivity() throws {
        let sut = makeActivitySUT()
        completeActivity(on: sut)
        sut.interactor.result = ActivityResult(time: 10, humor: .veryPleasant)

        sut.interactor.finishActivityFlow()

        #expect(sut.interactor.currentActivity == nil)
        #expect(sut.interactor.result == nil)
        #expect(try sut.repository.getAll().count == 1)
    }
    
    
    // MARK: - ActivityInteractor (humor)

    @Test func testingNextHumorWrapsFromLastToFirst() {
        let sut = makeActivitySUT()
        let first = Humor.allCases.first!
        let last = Humor.allCases.last!
        sut.interactor.selectedHumor = last   // último da roleta

        sut.interactor.nextHumor()

        #expect(sut.interactor.selectedHumor == first)
        #expect(sut.presenter.presentedHumors == [first])
    }

    @Test func testingPreviousHumorWrapsFromFirstToLast() {
        let sut = makeActivitySUT()
        let first = Humor.allCases.first!
        let last = Humor.allCases.last!
        sut.interactor.selectedHumor = first   // primeiro da roleta

        sut.interactor.previousHumor()

        #expect(sut.interactor.selectedHumor == last)
        #expect(sut.presenter.presentedHumors == [last])
    }
    
    @Test func testingEachHumorChangePlaysOneSelectionTick() {
        let sut = makeActivitySUT()
 
        sut.interactor.nextHumor()
        sut.interactor.nextHumor()
        sut.interactor.previousHumor()
 
        #expect(sut.haptics.selectionTickCount == 3)
    }
    
    // MARK: - Humor (roleta)

    @Test(arguments: [
        (0, 1, 1),     // anda uma fatia
        (4, 1, 0),     // dá a volta no fim
        (0, -1, 4),    // dá a volta no começo
        (2, 0, 2),     // não anda
        (2, 5, 2)      // uma volta inteira
    ])
    func testingHumorMovedWrapsAroundTheWheel(startIndex: Int, offset: Int, expectedIndex: Int) {
        let all = Humor.allCases
        #expect(all[startIndex].moved(by: offset) == all[expectedIndex])
    }

    // MARK: - ActivityInteractor (compartilhamento)

    @Test func testingShareStoryWithoutImagePresentsError() {
        let sut = makeActivitySUT()

        sut.interactor.shareStory(nil)

        #expect(sut.presenter.presentedErrors.first as? ShareError == .renderFailed)
        #expect(sut.presenter.shareSheetURL == nil)
    }

    @Test func testingShareStoryOpensShareSheetWithFile() {
        let sut = makeActivitySUT()

        sut.interactor.shareStory(UIImage())

        #expect(sut.share.receivedImage != nil)
        #expect(sut.presenter.shareSheetURL == sut.share.url)
    }

    @Test func testingShareStoryWorkerFailurePresentsError() {
        let sut = makeActivitySUT()
        sut.share.errorToThrow = ShareError.encodingFailed

        sut.interactor.shareStory(UIImage())

        #expect(sut.presenter.presentedErrors.first as? ShareError == .encodingFailed)
        #expect(sut.presenter.shareSheetURL == nil)
    }

    // MARK: ActivityInteractor (Live Activity / Dynamic Island)

    // A ilha precisa começar no MESMO instante do cronômetro do app, senão os dois mostram tempos diferentes.
    @Test func testingStartTimerStartsLiveActivityWithSameStartDate() async {
        let sut = makeActivitySUT()

        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.startCalls.count == 1 }

        #expect(sut.liveActivity.startCalls.count == 1)
        #expect(sut.liveActivity.startCalls.first?.startDate == sut.interactor.timerStartDate)
    }

    // O grupo da atividade (escolhido na Home) é o nome que aparece na ilha (o `.text` da categoria).
    @Test func testingStartTimerSendsCategoryNameToLiveActivity() async {
        let sut = makeActivitySUT()

        sut.interactor.startTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.startCalls.count == 1 }

        #expect(sut.liveActivity.startCalls.first?.name == ActivityCategory.physical.text)
    }

    @Test func testingStopTimerSendsFinalTimeToLiveActivity() async throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.stopTimer()
        await wait { sut.liveActivity.stopElapsed.count == 1 }

        let elapsed = try #require(sut.liveActivity.stopElapsed.first)
        #expect(elapsed >= 30)
        #expect(elapsed < 31)
        #expect(sut.liveActivity.cancelCount == 0)
    }

    @Test func testingCancelTimerCancelsLiveActivityWithoutSendingTime() async {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.cancelTimer()
        await wait { sut.liveActivity.cancelCount == 1 }

        #expect(sut.liveActivity.cancelCount == 1)
        #expect(sut.liveActivity.stopElapsed.isEmpty)
    }

    // Pausar congela o tempo acumulado e avisa a ilha e a tela com ele.
    @Test func testingPauseTimerSendsElapsedToLiveActivity() async throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)

        sut.interactor.pauseTimer()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.pauseElapsed.count == 1 }

        let elapsed = try #require(sut.liveActivity.pauseElapsed.first)
        #expect(elapsed >= 30)
        #expect(elapsed < 31)
        #expect(sut.interactor.isTimerPaused)
        #expect(sut.interactor.timerStartDate == nil)
        #expect(sut.presenter.pausedValues == [true])
    }

    // Pausar sem o cronômetro rodando não faz nada.
    @Test func testingPauseTimerWithoutRunningTimerDoesNothing() async {
        let sut = makeActivitySUT()

        sut.interactor.pauseTimer()
        try? await Task.sleep(for: .milliseconds(50))

        #expect(!sut.interactor.isTimerPaused)
        #expect(sut.liveActivity.pauseElapsed.isEmpty)
        #expect(sut.presenter.pausedValues.isEmpty)
    }

    // Retomar desloca o início: o tempo continua de onde parou, sem contar a pausa.
    @Test func testingResumeTimerContinuesFromPausedTime() async throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.pauseTimer()
        defer { sut.interactor.cancelTimer() }

        sut.interactor.resumeTimer()
        // Mede logo após retomar, antes de esperar o mock: `currentElapsed()` cresce com o relógio,
        // e em CI lento a espera poderia passar de 1s e estourar o limite superior.
        let elapsed = sut.interactor.currentElapsed()
        await wait { sut.liveActivity.resumeCalls.count == 1 }

        #expect(!sut.interactor.isTimerPaused)
        #expect(elapsed >= 30)
        #expect(elapsed < 31)
        #expect(sut.liveActivity.resumeCalls.first == sut.interactor.timerStartDate)
        #expect(sut.presenter.pausedValues == [true, false])
    }

    // O botão da ilha alterna: rodando pausa, pausado retoma.
    @Test func testingTogglePauseAlternatesBetweenPauseAndResume() async {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        defer { sut.interactor.cancelTimer() }

        sut.interactor.togglePause()
        #expect(sut.interactor.isTimerPaused)

        sut.interactor.togglePause()
        #expect(!sut.interactor.isTimerPaused)
    }

    // Parar enquanto pausado mantém o tempo congelado, sem zerar nem contar a pausa.
    @Test func testingStopTimerWhilePausedKeepsPausedTime() async throws {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-30)
        sut.interactor.pauseTimer()

        sut.interactor.stopTimer()
        await wait { sut.liveActivity.stopElapsed.count == 1 }

        let elapsed = try #require(sut.liveActivity.stopElapsed.first)
        #expect(elapsed >= 30)
        #expect(elapsed < 31)
        #expect(!sut.interactor.isTimerPaused)
    }

    @Test func testingStartActivityStartsLiveActivity() async {
        let sut = makeActivitySUT()

        sut.interactor.startActivity()
        defer { sut.interactor.cancelTimer() }
        await wait { sut.liveActivity.startCalls.count == 1 }

        #expect(sut.liveActivity.startCalls.count == 1)
    }

    @Test func testingCompleteActivityStopsLiveActivityInsteadOfCancelling() async {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)

        completeActivity(on: sut)
        await wait { sut.liveActivity.stopElapsed.count == 1 }

        #expect(sut.liveActivity.stopElapsed.count == 1)
        #expect(sut.liveActivity.cancelCount == 0)
    }

    // Sair do fluxo no meio não pode deixar a ilha "órfã" na tela.
    @Test func testingFinishActivityFlowCancelsLiveActivity() async {
        let sut = makeActivitySUT()
        sut.interactor.timerStartDate = Date().addingTimeInterval(-10)

        sut.interactor.finishActivityFlow()
        await wait { sut.liveActivity.cancelCount == 1 }

        #expect(sut.liveActivity.cancelCount == 1)
        #expect(sut.liveActivity.stopElapsed.isEmpty)
    }
    
    // MARK: ActivityInteractor (seta de voltar)

    @Test func testingBackOnDrawFinishesFlow() async {
        let sut = makeActivitySUT()

        sut.interactor.didTapBack(on: .draw)
        await wait { sut.liveActivity.cancelCount == 1 }

        #expect(sut.presenter.flowFinishedCount == 1)
        #expect(sut.liveActivity.cancelCount == 1)
    }

    @Test func testingBackOnPhotoGoesToMood() {
        let sut = makeActivitySUT()

        sut.interactor.didTapBack(on: .photo)

        #expect(sut.presenter.moodCount == 1)
        #expect(sut.presenter.flowFinishedCount == 0)
    }

    @Test func testingBackOnSummaryGoesToPhoto() {
        let sut = makeActivitySUT()

        sut.interactor.didTapBack(on: .summary)

        #expect(sut.presenter.photoCount == 1)
        #expect(sut.presenter.flowFinishedCount == 0)
    }

    // Esses steps não usam a seta: a chamada não pode navegar nem encerrar o fluxo.
    @Test(arguments: [ActivityStep.challenge, .inProgress, .mood])
    func testingBackOnStepsWithoutBackActionDoesNothing(step: ActivityStep) {
        let sut = makeActivitySUT()

        sut.interactor.didTapBack(on: step)

        #expect(sut.presenter.moodCount == 0)
        #expect(sut.presenter.photoCount == 0)
        #expect(sut.presenter.flowFinishedCount == 0)
        #expect(sut.presenter.presentedTimes.isEmpty)
    }

    // MARK: - ChallengesInteractor (listagem)

    private struct ChallengesSUT {
        let interactor: ChallengesInteractor
        let presenter: ChallengesPresenterSpy
        let repository: GenericRepository<Activity>
        let share: ShareWorkerMock
        let camera: ConfigurableCameraWorkerMock
        let haptics: HapticsWorkerMock
    }

    private func makeChallengesSUT() -> ChallengesSUT {
        let presenter = ChallengesPresenterSpy()
        let repository = makeActivityRepository()
        let share = ShareWorkerMock()
        let camera = ConfigurableCameraWorkerMock()
        let haptics = HapticsWorkerMock()
        let interactor = ChallengesInteractor(repository: repository, presenter: presenter, share: share, camera: camera, haptics: haptics)
        return ChallengesSUT(interactor: interactor, presenter: presenter, repository: repository, share: share, camera: camera, haptics: haptics)
        }

    /// Concluído = não arquivado e com `ActivityResult`. `humor == nil` cria sem resultado.
    @discardableResult
    private func addChallenge(_ name: String,
                              category: ActivityCategory = .physical,
                              humor: Humor? = .pleasant,
                              archived: Bool = false,
                              createdAt: Date = Date(),
                              in repository: GenericRepository<Activity>) throws -> Activity {
        let result = archived ? nil : ActivityResult(time: 10, humor: humor)
        let activity = Activity(category: category, result: result, createdAt: createdAt,
                                name: name, description: "-", archived: archived)
        try repository.add(activity)
        return activity
    }

    @Test func testingLoadChallengesWithEmptyDatabasePresentsEmptyLists() throws {
        let sut = makeChallengesSUT()

        sut.interactor.loadChallenges()

        let call = try #require(sut.presenter.challengesCalls.last)
        #expect(call.activities.isEmpty)
        #expect(call.hasCompletedChallenges == false)
        #expect(call.selectedCategory == nil)
        #expect(sut.presenter.archivedCalls.last?.isEmpty == true)
        #expect(sut.presenter.errors.isEmpty)
    }

    // Concluídos (com ou sem humor) e arquivados vão para listas diferentes.
    @Test func testingLoadChallengesSplitsCompletedAndArchived() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", in: sut.repository)
        try addChallenge("Leitura", category: .cognitive, humor: .veryPleasant, in: sut.repository)
        try addChallenge("Sem humor", humor: nil, in: sut.repository)
        try addChallenge("Arquivada", archived: true, in: sut.repository)

        sut.interactor.loadChallenges()

        #expect(sut.presenter.lastChallengeNames == ["Caminhada", "Leitura", "Sem humor"])
        #expect(sut.presenter.challengesCalls.last?.hasCompletedChallenges == true)
        #expect(sut.presenter.lastArchivedNames == ["Arquivada"])
    }
    
    // Devolver = apagar a marca de arquivado: o sorteio volta a poder sugerir o desafio.
    @Test func testingRestoreChallengeDeletesItAndRefreshesArchivedList() throws {
        let sut = makeChallengesSUT()
        let first = try addChallenge("Arquivada 1", archived: true, in: sut.repository)
        try addChallenge("Arquivada 2", archived: true, in: sut.repository)

        sut.interactor.restoreChallenge(first)

        #expect(try sut.repository.getAll().map(\.name) == ["Arquivada 2"])
        #expect(sut.presenter.lastArchivedNames == ["Arquivada 2"])
        #expect(sut.presenter.errors.isEmpty)
    }

    // MARK: ChallengesInteractor (busca e filtro)

    @Test func testingSearchIgnoresCaseAndAccents() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Meditação guiada", in: sut.repository)
        try addChallenge("Caminhada", in: sut.repository)

        sut.interactor.search("MEDITACAO")

        #expect(sut.presenter.lastChallengeNames == ["Meditação guiada"])
        #expect(sut.interactor.searchText == "MEDITACAO")
    }

    @Test func testingSearchWithOnlySpacesShowsEverything() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", in: sut.repository)
        try addChallenge("Leitura", in: sut.repository)

        sut.interactor.search("   ")

        #expect(sut.presenter.lastChallengeNames == ["Caminhada", "Leitura"])
    }

    // Lista vazia, mas existem concluídos: o Presenter precisa saber para mostrar "nenhum encontrado".
    @Test func testingSearchWithoutMatchesStillReportsCompletedChallenges() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", in: sut.repository)

        sut.interactor.search("xadrez")

        let call = try #require(sut.presenter.challengesCalls.last)
        #expect(call.activities.isEmpty)
        #expect(call.hasCompletedChallenges)
    }

    @Test func testingToggleCategoryFiltersByCategory() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", category: .physical, in: sut.repository)
        try addChallenge("Leitura", category: .cognitive, in: sut.repository)

        sut.interactor.toggleCategory(.cognitive)

        #expect(sut.presenter.lastChallengeNames == ["Leitura"])
        #expect(sut.presenter.challengesCalls.last?.selectedCategory == .cognitive)
    }

    // Tocar de novo no mesmo filtro limpa.
    @Test func testingToggleSameCategoryTwiceClearsFilter() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", category: .physical, in: sut.repository)
        try addChallenge("Leitura", category: .cognitive, in: sut.repository)

        sut.interactor.toggleCategory(.cognitive)
        sut.interactor.toggleCategory(.cognitive)

        #expect(sut.interactor.selectedCategory == nil)
        #expect(sut.presenter.challengesCalls.last?.selectedCategory == nil)
        #expect(sut.presenter.lastChallengeNames == ["Caminhada", "Leitura"])
    }

    @Test func testingToggleAnotherCategoryReplacesFilter() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada", category: .physical, in: sut.repository)
        try addChallenge("Leitura", category: .cognitive, in: sut.repository)

        sut.interactor.toggleCategory(.cognitive)
        sut.interactor.toggleCategory(.physical)

        #expect(sut.interactor.selectedCategory == .physical)
        #expect(sut.presenter.lastChallengeNames == ["Caminhada"])
    }

    // Busca e filtro valem juntos, e continuam valendo quando a tela recarrega.
    @Test func testingSearchAndCategoryCombineAndSurviveReload() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Caminhada no parque", category: .physical, in: sut.repository)
        try addChallenge("Caminhada consciente", category: .sensorial, in: sut.repository)
        try addChallenge("Alongamento", category: .physical, in: sut.repository)

        sut.interactor.toggleCategory(.physical)
        sut.interactor.search("caminhada")
        sut.interactor.loadChallenges()

        #expect(sut.presenter.lastChallengeNames == ["Caminhada no parque"])
    }

    // MARK: ChallengesInteractor (arquivados)

    @Test func testingOpenArchivedRefreshesListAndOpensSheet() throws {
        let sut = makeChallengesSUT()
        try addChallenge("Arquivada", humor: nil, archived: true, in: sut.repository)

        sut.interactor.openArchived()

        #expect(sut.presenter.lastArchivedNames == ["Arquivada"])
        #expect(sut.presenter.archivedSheetStates == [true])
    }

    @Test func testingCloseArchivedClosesSheet() {
        let sut = makeChallengesSUT()

        sut.interactor.closeArchived()

        #expect(sut.presenter.archivedSheetStates == [false])
    }
    
    // Devolvido ao grupo sem resultado: volta para o sorteio, não para a lista de concluídos.
    @Test func testingRestoredChallengeWithoutResultDoesNotAppearAsCompleted() throws {
        let sut = makeChallengesSUT()
        let archived = try addChallenge("Arquivada", humor: nil, archived: true, in: sut.repository)

        sut.interactor.restoreChallenge(archived)
        sut.interactor.loadChallenges()

        #expect(sut.presenter.lastChallengeNames == [])
        #expect(sut.presenter.lastArchivedNames == [])
    }

    @Test func testingRestoreChallengeThatIsNotArchivedDoesNothing() throws {
        let sut = makeChallengesSUT()
        let completed = try addChallenge("Caminhada", in: sut.repository)

        sut.interactor.restoreChallenge(completed)

        #expect(completed.archived == false)
        #expect(sut.presenter.archivedCalls.isEmpty)
    }

    // MARK: ChallengesInteractor (resumo)

    @Test func testingOpenSummaryPresentsActivityAndRemembersIt() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)

        sut.interactor.openSummary(activity)

        #expect(sut.presenter.summaries.count == 1)
        #expect(sut.presenter.summaries.first! === activity)
        #expect(sut.interactor.selectedActivity === activity)
    }

    @Test func testingCloseSummaryPresentsNilAndForgetsActivity() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)

        sut.interactor.closeSummary()

        #expect(sut.presenter.summaries.count == 2)
        #expect(sut.presenter.summaries.last! == nil)
        #expect(sut.interactor.selectedActivity == nil)
    }

    // MARK: ChallengesInteractor (compartilhar)

    @Test func testingChallengesShareStoryWithoutOpenSummaryPresentsError() {
        let sut = makeChallengesSUT()

        sut.interactor.shareStory()

        #expect(sut.presenter.errors.count == 1)
        #expect(sut.presenter.errors.first??.isEmpty == false)
        #expect(sut.presenter.shareSheetURL == nil)
        #expect(sut.share.receivedImage == nil)
    }

    @Test func testingChallengesShareStoryRendersImageAndOpensShareSheet() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)

        sut.interactor.shareStory()

        #expect(sut.share.receivedImage != nil)
        #expect(sut.presenter.shareSheetURL == sut.share.url)
        #expect(sut.presenter.errors.isEmpty)
    }

    @Test func testingChallengesShareStoryWorkerFailurePresentsError() throws {
        let sut = makeChallengesSUT()
        sut.share.errorToThrow = ShareError.encodingFailed
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)

        sut.interactor.shareStory()

        #expect(sut.presenter.errors.count == 1)
        #expect(sut.presenter.shareSheetURL == nil)
    }

    // Depois de fechar o resumo, não há mais o que compartilhar.
    @Test func testingChallengesShareStoryAfterClosingSummaryPresentsError() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.closeSummary()

        sut.interactor.shareStory()

        #expect(sut.presenter.errors.count == 1)
        #expect(sut.presenter.shareSheetURL == nil)
    }

    @Test(arguments: [true, false])
    func testingChallengesDidFinishSharingPresentsResult(completed: Bool) {
        let sut = makeChallengesSUT()

        sut.interactor.didFinishSharing(completed: completed)

        #expect(sut.presenter.shareFinished == completed)
    }

    @Test func testingDismissErrorClearsMessage() {
        let sut = makeChallengesSUT()

        sut.interactor.dismissError()

        #expect(sut.presenter.errors.count == 1)
        #expect(sut.presenter.errors.first! == nil)
    }
    
    // MARK: ChallengesInteractor (reflita)

    @Test func testingChallengesOpenMoodStartsAtNeutralAndOpensMood() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.interactor.openSummary(activity)

        sut.interactor.openMood()

        #expect(sut.interactor.reflectionHumor == .neutral)
        #expect(sut.presenter.presentedHumors == [.neutral])
        #expect(sut.presenter.moodStates == [true])
    }

    @Test func testingChallengesOpenMoodWithoutSummaryDoesNothing() {
        let sut = makeChallengesSUT()

        sut.interactor.openMood()

        #expect(sut.presenter.presentedHumors.isEmpty)
        #expect(sut.presenter.moodStates.isEmpty)
    }

    @Test func testingChallengesHumorWheelMovesAndPlaysTick() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()

        sut.interactor.nextHumor()
        sut.interactor.nextHumor()
        sut.interactor.previousHumor()

        // Abre no neutro, anda +1, +1, -1: termina uma fatia depois do neutro.
        let afterNeutral = Humor.neutral.moved(by: 1)
        #expect(sut.interactor.reflectionHumor == afterNeutral)
        #expect(sut.presenter.presentedHumors == [.neutral, afterNeutral, Humor.neutral.moved(by: 2), afterNeutral])
        #expect(sut.haptics.selectionTickCount == 3)
    }

    @Test func testingChallengesSaveHumorSavesClosesMoodAndRefreshes() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()
        sut.interactor.previousHumor()   // neutro -> uma fatia para trás

        sut.interactor.saveHumor()

        #expect(activity.result?.humor == Humor.neutral.moved(by: -1))
        #expect(sut.presenter.moodStates == [true, false])
        #expect(sut.presenter.summaries.last! === activity)   // o resumo continua aberto, agora com humor
        #expect(sut.presenter.challengesCalls.isEmpty == false)
    }

    @Test func testingChallengesSaveHumorCreatesResultWhenMissing() throws {
        let sut = makeChallengesSUT()
        let activity = Activity(category: .physical, result: nil, name: "Sem resultado", description: "-", archived: false)
        try sut.repository.add(activity)
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()

        sut.interactor.saveHumor()

        #expect(activity.result != nil)
        #expect(activity.result?.humor == .neutral)
    }

    @Test func testingChallengesSaveHumorKeepsThePhoto() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        activity.result?.photo = Data([7])
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()

        sut.interactor.saveHumor()

        #expect(activity.result?.photo == Data([7]))
    }

    @Test func testingChallengesCloseMoodDoesNotSaveHumor() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()
        sut.interactor.nextHumor()

        sut.interactor.closeMood()

        #expect(activity.result?.humor == nil)
        #expect(sut.presenter.moodStates == [true, false])
    }

    @Test func testingChallengesReopeningMoodStartsAtNeutralAgain() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.openMood()
        sut.interactor.nextHumor()
        sut.interactor.closeMood()

        sut.interactor.openMood()

        #expect(sut.interactor.reflectionHumor == .neutral)
    }
    
    // MARK: ChallengesInteractor (ordenação)

    // Mais recentes primeiro.
    @Test func testingLoadChallengesSortsByMostRecent() throws {
        let sut = makeChallengesSUT()
        let now = Date()
        try addChallenge("Antigo", createdAt: now.addingTimeInterval(-200), in: sut.repository)
        try addChallenge("Novo", createdAt: now, in: sut.repository)
        try addChallenge("Meio", createdAt: now.addingTimeInterval(-100), in: sut.repository)

        sut.interactor.loadChallenges()

        // Sem o `.sorted()` do atalho: aqui a ordem importa.
        #expect(sut.presenter.challengesCalls.last?.activities.map(\.name) == ["Novo", "Meio", "Antigo"])
    }

    // MARK: ChallengesInteractor (tirar outra foto)

    // Primeiro o resumo fecha: a câmera só abre quando o sheet terminou de fechar.
    @Test func testingChallengesRetakePhotoOnlyHidesSummaryAtFirst() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)

        sut.interactor.retakePhoto()

        #expect(sut.interactor.isRetakingPhoto)
        #expect(sut.presenter.summaries.last! == nil)
        #expect(sut.presenter.cameraStates.isEmpty)
        #expect(sut.camera.startCount == 0)
        // Continua selecionado: é ele que recebe a foto nova.
        #expect(sut.interactor.selectedActivity === activity)
    }

    @Test func testingChallengesSummaryDismissedWhileRetakingOpensCamera() throws {
        let sut = makeChallengesSUT()
        sut.interactor.openSummary(try addChallenge("Caminhada", in: sut.repository))
        sut.interactor.retakePhoto()

        sut.interactor.summaryDismissed()

        #expect(sut.presenter.cameraStates == [true])
        #expect(sut.presenter.flashStates == [false])
        #expect(sut.camera.startCount == 1)
    }

    // O resumo também fecha arrastando: nada de câmera.
    @Test func testingChallengesSummaryDismissedWithoutRetakingDoesNotOpenCamera() {
        let sut = makeChallengesSUT()

        sut.interactor.summaryDismissed()

        #expect(sut.presenter.cameraStates.isEmpty)
        #expect(sut.camera.startCount == 0)
    }

    // Câmera fechada: o mesmo desafio volta para o resumo, uma vez só.
    @Test func testingChallengesCameraDismissedBringsSummaryBack() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        sut.interactor.openSummary(activity)
        sut.interactor.retakePhoto()
        sut.interactor.summaryDismissed()

        sut.interactor.cameraDismissed()
        sut.interactor.cameraDismissed()

        // abrir, esconder para a câmera, voltar
        #expect(sut.presenter.summaries.count == 3)
        #expect(sut.presenter.summaries.last! === activity)
        #expect(sut.interactor.isRetakingPhoto == false)
    }

    @Test func testingChallengesRetakePhotoWithDeniedPermissionKeepsSummaryOpen() throws {
        let sut = makeChallengesSUT()
        sut.camera.permission = .denied
        sut.interactor.openSummary(try addChallenge("Caminhada", in: sut.repository))

        sut.interactor.retakePhoto()

        #expect(sut.presenter.permissionDeniedCount == 1)
        #expect(sut.interactor.isRetakingPhoto == false)
        #expect(sut.presenter.summaries.count == 1)
    }

    @Test func testingChallengesRetakePhotoAsksPermissionWhenNotDetermined() throws {
        let sut = makeChallengesSUT()
        sut.camera.permission = .notDetermined
        sut.camera.permissionGranted = false
        sut.interactor.openSummary(try addChallenge("Caminhada", in: sut.repository))

        sut.interactor.retakePhoto()

        #expect(sut.camera.requestPermissionCount == 1)
        #expect(sut.presenter.permissionDeniedCount == 1)
    }

    @Test func testingChallengesSessionFailureClosesCameraAndPresentsError() throws {
        let sut = makeChallengesSUT()
        sut.camera.startResult = .failure(CameraError.configurationFailed)
        sut.interactor.openSummary(try addChallenge("Caminhada", in: sut.repository))
        sut.interactor.retakePhoto()

        sut.interactor.summaryDismissed()

        #expect(sut.camera.stopCount == 1)
        #expect(sut.presenter.cameraClosedCount == 1)
        #expect(sut.presenter.cameraErrors.first as? CameraError == .configurationFailed)
    }

    // O ponto principal: a foto nova vai para o desafio e para o banco, e a grade recarrega.
    @Test func testingChallengesTakePhotoSavesPhotoAndReloadsList() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        activity.result?.photo = Data([9])
        let newPhoto = Data([1, 2, 3])
        sut.camera.captureResult = .success(newPhoto)
        sut.interactor.openSummary(activity)

        sut.interactor.takePhoto()

        #expect(activity.result?.photo == newPhoto)
        #expect(try sut.repository.getAll().first?.result?.photo == newPhoto)
        #expect(sut.camera.stopCount == 1)
        #expect(sut.presenter.cameraClosedCount == 1)
        #expect(sut.presenter.lastChallengeNames == ["Caminhada"])
    }

    // Concluído sem humor também troca a foto; o humor continua `nil`.
    @Test func testingChallengesTakePhotoOnChallengeWithoutHumor() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Sem humor", humor: nil, in: sut.repository)
        sut.camera.captureResult = .success(Data([1, 2, 3]))
        sut.interactor.openSummary(activity)

        sut.interactor.takePhoto()

        #expect(activity.result?.photo == Data([1, 2, 3]))
        #expect(activity.result?.humor == nil)
    }

    @Test func testingChallengesTakePhotoFailureKeepsOldPhoto() throws {
        let sut = makeChallengesSUT()
        let activity = try addChallenge("Caminhada", in: sut.repository)
        activity.result?.photo = Data([9])
        sut.camera.captureResult = .failure(CameraError.captureFailed)
        sut.interactor.openSummary(activity)

        sut.interactor.takePhoto()

        #expect(activity.result?.photo == Data([9]))
        #expect(sut.presenter.cameraErrors.first as? CameraError == .captureFailed)
        #expect(sut.presenter.cameraClosedCount == 0)
    }

    @Test func testingChallengesTakePhotoUsesCurrentFlash() {
        let sut = makeChallengesSUT()
        sut.interactor.toggleFlash()

        sut.interactor.takePhoto()

        #expect(sut.camera.captureFlashValues == [true])
    }

    @Test func testingChallengesCloseCameraStopsSessionAndClosesScreen() {
        let sut = makeChallengesSUT()

        sut.interactor.closeCamera()

        #expect(sut.camera.stopCount == 1)
        #expect(sut.presenter.cameraClosedCount == 1)
    }

    @Test func testingChallengesSwitchCameraFailurePresentsError() {
        let sut = makeChallengesSUT()
        sut.camera.switchResult = .failure(CameraError.deviceUnavailable)

        sut.interactor.switchCamera()

        #expect(sut.camera.switchCount == 1)
        #expect(sut.presenter.cameraErrors.first as? CameraError == .deviceUnavailable)
    }

    // MARK: - FeelingsInteractor (carregar sentimentos)

    private struct FeelingsSUT {
        let interactor: FeelingsInteractor
        let presenter: FeelingsPresenterSpy
        let repository: GenericRepository<Activity>
        let camera: ConfigurableCameraWorkerMock
        let share: ShareWorkerMock
    }

    private func makeFeelingsSUT() -> FeelingsSUT {
        let presenter = FeelingsPresenterSpy()
        let repository = makeActivityRepository()
        let camera = ConfigurableCameraWorkerMock()
        let share = ShareWorkerMock()
        let interactor = FeelingsInteractor(presenter: presenter, activityRepository: repository, camera: camera, share: share)
        return FeelingsSUT(interactor: interactor, presenter: presenter, repository: repository, camera: camera, share: share)
    }

    /// `humor == nil` cria a atividade sem `ActivityResult`, como ela fica antes de o usuário escolher o humor.
    private func makeFeelingActivity(named name: String, humor: Humor?, archived: Bool = false) -> Activity {
        let result = humor.map { ActivityResult(time: 10, humor: $0) }
        return Activity(category: .physical, result: result, name: name, description: "-", archived: archived)
    }

    @Test func testingLoadFeelingsWithEmptyDatabasePresentsEmptyList() {
        let sut = makeFeelingsSUT()

        sut.interactor.loadFeelings()

        #expect(sut.presenter.presentedActivities.count == 1)
        #expect(sut.presenter.presentedActivities.first?.isEmpty == true)
    }

    // Atividades sem resultado (em andamento, abandonadas ou arquivadas) não entram nos sentimentos.
    @Test func testingLoadFeelingsPresentsOnlyActivitiesWithResult() throws {
        let sut = makeFeelingsSUT()
        try sut.repository.add(makeFeelingActivity(named: "Caminhada", humor: .pleasant))
        try sut.repository.add(makeFeelingActivity(named: "Leitura", humor: .veryPleasant))
        try sut.repository.add(makeFeelingActivity(named: "Sem resultado", humor: nil))
        try sut.repository.add(makeFeelingActivity(named: "Arquivada", humor: nil, archived: true))

        sut.interactor.loadFeelings()

        let presented = try #require(sut.presenter.presentedActivities.first)
        #expect(presented.map(\.name).sorted() == ["Caminhada", "Leitura"])
    }

    @Test func testingLoadFeelingsWithOnlyUnfinishedActivitiesPresentsEmptyList() throws {
        let sut = makeFeelingsSUT()
        try sut.repository.add(makeFeelingActivity(named: "Sem resultado", humor: nil))

        sut.interactor.loadFeelings()

        #expect(sut.presenter.presentedActivities.count == 1)
        #expect(sut.presenter.presentedActivities.first?.isEmpty == true)
    }

    @Test func testingLoadFeelingsPresentsTheSameActivitiesStoredInRepository() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        try sut.repository.add(activity)

        sut.interactor.loadFeelings()

        let presented = try #require(sut.presenter.presentedActivities.first)
        #expect(presented.first === activity)
        #expect(presented.first?.result?.humor == .pleasant)
    }

    // A tela chama `loadFeelings()` toda vez que aparece: cada chamada tem que refletir o banco naquele momento.
    @Test func testingLoadFeelingsReflectsActivitiesAddedBetweenCalls() throws {
        let sut = makeFeelingsSUT()
        try sut.repository.add(makeFeelingActivity(named: "Caminhada", humor: .pleasant))
        sut.interactor.loadFeelings()

        try sut.repository.add(makeFeelingActivity(named: "Leitura", humor: .veryPleasant))
        sut.interactor.loadFeelings()

        #expect(sut.presenter.presentedActivities.map(\.count) == [1, 2])
    }

    // MARK: - FeelingsInteractor (selecionar e apagar)

    @Test func testingSelectActivityPresentsTheSelectedActivity() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        try sut.repository.add(activity)

        sut.interactor.selectActivity(activity: activity)

        #expect(sut.presenter.selectedActivities.count == 1)
        #expect(sut.presenter.selectedActivities.first === activity)
        #expect(sut.interactor.selectedActivity === activity)
    }

    // Depois de apagar, a lista é recarregada sem a atividade apagada.
    @Test func testingDeleteActivityRemovesItAndReloadsFeelings() throws {
        let sut = makeFeelingsSUT()
        let walk = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        let read = makeFeelingActivity(named: "Leitura", humor: .veryPleasant)
        try sut.repository.add(walk)
        try sut.repository.add(read)

        sut.interactor.deleteActivity(activity: walk)

        #expect(try sut.repository.getAll().map(\.name) == ["Leitura"])
        #expect(sut.presenter.presentedActivities.last?.map(\.name) == ["Leitura"])
    }

    // MARK: - FeelingsInteractor (tirar outra foto)

    // Primeiro o detalhe fecha: a câmera só abre quando o sheet terminou de fechar.
    @Test func testingRetakePhotoWithPermissionOnlyHidesDetailAtFirst() {
        let sut = makeFeelingsSUT()

        sut.interactor.retakePhoto()

        #expect(sut.presenter.detailVisibilityChanges == [false])
        #expect(sut.interactor.isRetakingPhoto)
        #expect(sut.presenter.cameraPresentedCount == 0)
        #expect(sut.camera.startCount == 0)
        #expect(sut.presenter.permissionDeniedCount == 0)
    }

    @Test func testingDetailDismissedWhileRetakingOpensCameraAndStartsSession() {
        let sut = makeFeelingsSUT()
        sut.interactor.retakePhoto()

        sut.interactor.detailDismissed()

        #expect(sut.presenter.cameraPresentedCount == 1)
        #expect(sut.camera.startCount == 1)
    }

    // O sheet também fecha por conta própria (arrastando, ou no "xmark"): nada de câmera.
    @Test func testingDetailDismissedWithoutRetakingDoesNotOpenCamera() {
        let sut = makeFeelingsSUT()

        sut.interactor.detailDismissed()

        #expect(sut.presenter.cameraPresentedCount == 0)
        #expect(sut.camera.startCount == 0)
    }

    // O flash atual é mostrado assim que a câmera abre.
    @Test func testingDetailDismissedWhileRetakingPresentsCurrentFlashState() {
        let sut = makeFeelingsSUT()
        sut.interactor.retakePhoto()

        sut.interactor.detailDismissed()

        #expect(sut.presenter.flashStates == [false])
    }

    // Câmera fechada (com foto ou sem): o detalhe volta, uma vez só.
    @Test func testingCameraDismissedWhileRetakingBringsDetailBack() {
        let sut = makeFeelingsSUT()
        sut.interactor.retakePhoto()
        sut.interactor.detailDismissed()

        sut.interactor.cameraDismissed()
        sut.interactor.cameraDismissed()

        #expect(sut.presenter.detailVisibilityChanges == [false, true])
        #expect(sut.interactor.isRetakingPhoto == false)
    }

    @Test func testingCameraDismissedWithoutRetakingKeepsDetailAsIs() {
        let sut = makeFeelingsSUT()

        sut.interactor.cameraDismissed()

        #expect(sut.presenter.detailVisibilityChanges.isEmpty)
    }

    @Test func testingRetakePhotoWithDeniedPermissionPresentsDeniedAndKeepsCameraOff() {
        let sut = makeFeelingsSUT()
        sut.camera.permission = .denied

        sut.interactor.retakePhoto()

        #expect(sut.presenter.permissionDeniedCount == 1)
        #expect(sut.presenter.cameraPresentedCount == 0)
        #expect(sut.camera.startCount == 0)
        // O detalhe fica aberto para mostrar o alerta.
        #expect(sut.presenter.detailVisibilityChanges.isEmpty)
        #expect(sut.interactor.isRetakingPhoto == false)
    }

    @Test func testingRetakePhotoAsksPermissionWhenNotDeterminedAndGranted() {
        let sut = makeFeelingsSUT()
        sut.camera.permission = .notDetermined
        sut.camera.permissionGranted = true

        sut.interactor.retakePhoto()
        sut.interactor.detailDismissed()

        #expect(sut.camera.requestPermissionCount == 1)
        #expect(sut.presenter.cameraPresentedCount == 1)
        #expect(sut.camera.startCount == 1)
    }

    @Test func testingRetakePhotoAsksPermissionWhenNotDeterminedAndRefused() {
        let sut = makeFeelingsSUT()
        sut.camera.permission = .notDetermined
        sut.camera.permissionGranted = false

        sut.interactor.retakePhoto()

        #expect(sut.camera.requestPermissionCount == 1)
        #expect(sut.presenter.permissionDeniedCount == 1)
        #expect(sut.camera.startCount == 0)
        #expect(sut.presenter.detailVisibilityChanges.isEmpty)
    }

    // Se a sessão não liga, a tela fecha e o erro aparece.
    @Test func testingRetakePhotoWhenSessionFailsClosesCameraAndPresentsError() {
        let sut = makeFeelingsSUT()
        sut.camera.startResult = .failure(CameraError.deviceUnavailable)

        sut.interactor.retakePhoto()
        sut.interactor.detailDismissed()

        #expect(sut.presenter.cameraClosedCount == 1)
        #expect(sut.camera.stopCount == 1)
        #expect(sut.presenter.presentedErrors.count == 1)
    }

    @Test func testingCloseCameraStopsSessionAndClosesScreen() {
        let sut = makeFeelingsSUT()

        sut.interactor.closeCamera()

        #expect(sut.camera.stopCount == 1)
        #expect(sut.presenter.cameraClosedCount == 1)
    }

    // Fechar sem fotografar não pode mexer na foto que a atividade já tinha.
    @Test func testingCloseCameraKeepsTheCurrentPhoto() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        activity.result?.photo = Data([9])
        try sut.repository.add(activity)
        sut.interactor.selectActivity(activity: activity)

        sut.interactor.retakePhoto()
        sut.interactor.closeCamera()

        #expect(activity.result?.photo == Data([9]))
        #expect(sut.presenter.photoUpdates.isEmpty)
    }

    @Test func testingToggleFlashAlternatesAndPresentsEachState() {
        let sut = makeFeelingsSUT()

        sut.interactor.toggleFlash()
        sut.interactor.toggleFlash()

        #expect(sut.presenter.flashStates == [true, false])
    }

    @Test func testingSwitchCameraFailurePresentsError() {
        let sut = makeFeelingsSUT()
        sut.camera.switchResult = .failure(CameraError.configurationFailed)

        sut.interactor.switchCamera()

        #expect(sut.camera.switchCount == 1)
        #expect(sut.presenter.presentedErrors.count == 1)
    }

    @Test func testingSwitchCameraSuccessPresentsNothing() {
        let sut = makeFeelingsSUT()

        sut.interactor.switchCamera()

        #expect(sut.presenter.presentedErrors.isEmpty)
    }

    // O ponto principal da feature: a foto nova substitui a antiga e vai para o banco.
    @Test func testingTakePhotoReplacesActivityPhotoAndPresentsUpdate() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        activity.result?.photo = Data([9])
        try sut.repository.add(activity)
        sut.interactor.selectActivity(activity: activity)
        let newPhoto = Data([1, 2, 3])
        sut.camera.captureResult = .success(newPhoto)

        sut.interactor.takePhoto()

        #expect(activity.result?.photo == newPhoto)
        #expect(try sut.repository.getAll().first?.result?.photo == newPhoto)
        #expect(sut.presenter.photoUpdates == [newPhoto])
        #expect(sut.camera.stopCount == 1)
    }

    // O story usa a foto, então precisa ser gerado de novo com a nova.
    @Test func testingTakePhotoRendersTheStoryAgain() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        try sut.repository.add(activity)
        sut.interactor.selectActivity(activity: activity)

        sut.interactor.takePhoto()

        #expect(sut.presenter.storyActivities.count == 1)
        #expect(sut.presenter.storyActivities.first === activity)
    }

    @Test func testingTakePhotoUsesCurrentFlashState() {
        let sut = makeFeelingsSUT()
        sut.interactor.toggleFlash()

        sut.interactor.takePhoto()

        #expect(sut.camera.captureFlashValues == [true])
    }

    @Test func testingTakePhotoFailurePresentsErrorAndKeepsPhoto() throws {
        let sut = makeFeelingsSUT()
        let activity = makeFeelingActivity(named: "Caminhada", humor: .pleasant)
        activity.result?.photo = Data([9])
        try sut.repository.add(activity)
        sut.interactor.selectActivity(activity: activity)
        sut.camera.captureResult = .failure(CameraError.captureFailed)

        sut.interactor.takePhoto()

        #expect(sut.presenter.presentedErrors.count == 1)
        #expect(sut.presenter.photoUpdates.isEmpty)
        #expect(activity.result?.photo == Data([9]))
    }

    // Sem atividade selecionada não há onde guardar a foto: nada quebra.
    @Test func testingTakePhotoWithoutSelectedActivityDoesNotCrash() {
        let sut = makeFeelingsSUT()

        sut.interactor.takePhoto()

        #expect(sut.presenter.storyActivities.isEmpty)
    }

    @Test func testingDismissAlertsAsksPresenterToClearThem() {
        let sut = makeFeelingsSUT()

        sut.interactor.dismissAlerts()

        #expect(sut.presenter.alertsDismissedCount == 1)
    }

    // MARK: - FeelingsInteractor (compartilhar)

    private func makeStoryImage() -> UIImage {
        UIGraphicsImageRenderer(size: CGSize(width: 4, height: 4)).image { _ in }
    }

    @Test func testingShareStoryWritesFileAndPresentsShareSheet() {
        let sut = makeFeelingsSUT()
        let image = makeStoryImage()

        sut.interactor.shareStory(image)

        #expect(sut.share.receivedImage === image)
        #expect(sut.presenter.shareSheetURL == sut.share.url)
        #expect(sut.presenter.presentedErrors.isEmpty)
    }

    // Imagem nula = a renderização falhou: mostra o erro em vez de abrir um sheet vazio.
    @Test func testingShareStoryWithoutImagePresentsRenderError() {
        let sut = makeFeelingsSUT()

        sut.interactor.shareStory(nil)

        #expect(sut.presenter.shareSheetURL == nil)
        #expect(sut.presenter.presentedErrors.first as? ShareError == .renderFailed)
    }

    @Test func testingShareStoryWhenWorkerFailsPresentsErrorAndNoSheet() {
        let sut = makeFeelingsSUT()
        sut.share.errorToThrow = ShareError.encodingFailed

        sut.interactor.shareStory(makeStoryImage())

        #expect(sut.presenter.shareSheetURL == nil)
        #expect(sut.presenter.presentedErrors.first as? ShareError == .encodingFailed)
    }

    @Test(arguments: [true, false])
    func testingDidFinishSharingPresentsResult(completed: Bool) {
        let sut = makeFeelingsSUT()

        sut.interactor.didFinishSharing(completed: completed)

        #expect(sut.presenter.shareFinished == completed)
    }

    // MARK: - ProfileInteractor

    private struct ProfileSUT {
        let interactor: ProfileInteractor
        let presenter: ProfilePresenterSpy
        let themeApplier: ThemeApplierMock
        let reminder: ReminderSchedulerMock
        let profileRepository: GenericRepository<Profile>
        let activityRepository: GenericRepository<Activity>
    }

    /// `startingTheme` começa diferente do padrão para o teste ver que o Interactor aplicou o tema salvo.
    private func makeProfileSUT(startingTheme: Theme = .techNature) -> ProfileSUT {
        let presenter = ProfilePresenterSpy()
        let themeApplier = ThemeApplierMock(currentTheme: startingTheme)
        let reminder = ReminderSchedulerMock()
        let profileRepository = makeProfileRepository()
        let activityRepository = makeActivityRepository()
        let interactor = ProfileInteractor(presenter: presenter,
                                           profileRepository: profileRepository,
                                           activityRepository: activityRepository,
                                           themeApplier: themeApplier,
                                           reminderScheduler: reminder)
        return ProfileSUT(interactor: interactor, presenter: presenter, themeApplier: themeApplier,
                          reminder: reminder,
                          profileRepository: profileRepository, activityRepository: activityRepository)
    }

    // MARK: ProfileInteractor (carregamento)

    // Primeira vez no app: não existe perfil, então cria o padrão e aplica o tema dele.
    @Test func testingFetchProfileCreatesDefaultWhenMissing() throws {
        let sut = makeProfileSUT()

        sut.interactor.fetchProfile()

        #expect(try sut.profileRepository.getAll().count == 1)
        #expect(sut.presenter.lastProfile?.streak == 0)
        #expect(sut.presenter.presentedThemes == [.sober])
        #expect(sut.themeApplier.currentTheme == .sober)
        #expect(sut.presenter.presentedErrors.isEmpty)
    }

    @Test func testingFetchProfileReusesSavedProfileAndAppliesItsTheme() throws {
        let sut = makeProfileSUT(startingTheme: .sober)
        let saved = Profile(name: "Raquel", theme: .pop)
        try sut.profileRepository.add(saved)

        sut.interactor.fetchProfile()

        #expect(try sut.profileRepository.getAll().count == 1)
        #expect(sut.presenter.lastProfile === saved)
        #expect(sut.presenter.presentedThemes == [.pop])
        #expect(sut.themeApplier.currentTheme == .pop)
    }

    // Chamar de novo (ex.: voltar para a aba) não cria outro perfil.
    @Test func testingFetchProfileTwiceKeepsASingleProfile() throws {
        let sut = makeProfileSUT()

        sut.interactor.fetchProfile()
        sut.interactor.fetchProfile()

        #expect(try sut.profileRepository.getAll().count == 1)
        #expect(sut.presenter.presentedProfiles.count == 2)
        #expect(sut.presenter.presentedProfiles[0] === sut.presenter.presentedProfiles[1])
    }

    // O streak só conta atividades concluídas (com resultado) e é salvo no perfil.
    @Test func testingFetchProfileCountsStreakOnlyFromCompletedActivities() throws {
        let sut = makeProfileSUT()
        let today = Date()
        let yesterday = try #require(Calendar.current.date(byAdding: .day, value: -1, to: today))
        let twoDaysAgo = try #require(Calendar.current.date(byAdding: .day, value: -2, to: today))
        try sut.activityRepository.add(Activity(category: .physical, result: ActivityResult(time: 60, humor: .pleasant),
                                                createdAt: today, name: "Hoje", description: "", archived: false))
        try sut.activityRepository.add(Activity(category: .social, result: ActivityResult(time: 60, humor: .neutral),
                                                createdAt: yesterday, name: "Ontem", description: "", archived: false))
        // Sem resultado: não conta, então a sequência para em ontem.
        try sut.activityRepository.add(Activity(category: .cognitive, result: nil,
                                                createdAt: twoDaysAgo, name: "Arquivada", description: "", archived: true))

        sut.interactor.fetchProfile()

        #expect(sut.presenter.lastProfile?.streak == 2)
        #expect(try sut.profileRepository.getAll().first?.streak == 2)
    }

    // MARK: ProfileInteractor (streak - regra de dias)

    private let streakCalendar = Calendar(identifier: .gregorian)
    private var streakToday: Date {
        streakCalendar.date(from: DateComponents(year: 2026, month: 11, day: 20, hour: 15))!
    }

    /// Datas `offsets` dias antes de `streakToday` (0 = hoje, 1 = ontem...).
    private func streakDates(_ offsets: [Int]) -> [Date] {
        offsets.compactMap { streakCalendar.date(byAdding: .day, value: -$0, to: streakToday) }
    }

    @Test(arguments: [
        ([Int](), 0),          // nunca concluiu nada
        ([0], 1),              // só hoje
        ([0, 1, 2], 3),        // três dias seguidos até hoje
        ([1, 2], 2),           // hoje ainda não fez: a sequência de ontem continua valendo
        ([2, 3], 0),           // pulou ontem: a sequência quebrou
        ([0, 1, 3, 4], 2),     // buraco no meio: só conta até o buraco
        ([0, 0, 0], 1)         // várias no mesmo dia contam como um dia
    ])
    
    func testingStreakCountsConsecutiveDays(offsets: [Int], expected: Int) {
        let sut = makeProfileSUT()

        let streak = sut.interactor.streak(from: streakDates(offsets), today: streakToday, calendar: streakCalendar)

        #expect(streak == expected)
    }

    @Test func testingStreakIgnoresTimeOfDay() throws {
        let sut = makeProfileSUT()
        let startOfToday = streakCalendar.startOfDay(for: streakToday)
        let earlyToday = startOfToday.addingTimeInterval(5 * 60)
        let lateYesterday = startOfToday.addingTimeInterval(-5 * 60)

        let streak = sut.interactor.streak(from: [earlyToday, lateYesterday], today: streakToday, calendar: streakCalendar)

        #expect(streak == 2)
    }

    // MARK: ProfileInteractor (edição do nome)

    @Test func testingStartEditingPresentsCurrentName() throws {
        let sut = makeProfileSUT()
        try sut.profileRepository.add(Profile(name: "Raquel"))
        sut.interactor.fetchProfile()

        sut.interactor.startEditing()

        #expect(sut.presenter.editingCalls.last?.isEditing == true)
        #expect(sut.presenter.editingCalls.last?.currentName == "Raquel")
    }

    @Test func testingSaveEditingTrimsAndPersistsName() throws {
        let sut = makeProfileSUT()
        sut.interactor.fetchProfile()

        sut.interactor.saveEditing(name: "  Raquel  \n")

        #expect(try sut.profileRepository.getAll().first?.name == "Raquel")
        #expect(sut.presenter.lastProfile?.name == "Raquel")
        #expect(sut.presenter.editingCalls.last?.isEditing == false)
        #expect(sut.presenter.editingCalls.last?.currentName == "Raquel")
    }

    @Test(arguments: ["", "   ", "\n\t"])
    func testingSaveEditingWithBlankNameKeepsPreviousName(blank: String) throws {
        let sut = makeProfileSUT()
        try sut.profileRepository.add(Profile(name: "Raquel"))
        sut.interactor.fetchProfile()

        sut.interactor.saveEditing(name: blank)

        #expect(try sut.profileRepository.getAll().first?.name == "Raquel")
        #expect(sut.presenter.editingCalls.last?.isEditing == false)
        #expect(sut.presenter.editingCalls.last?.currentName == "Raquel")
    }

    // MARK: ProfileInteractor (temas)

    @Test func testingUpdateThemePersistsAppliesAndPresents() throws {
        let sut = makeProfileSUT()
        sut.interactor.fetchProfile()

        sut.interactor.updateTheme(.pop)

        #expect(try sut.profileRepository.getAll().first?.theme == .pop)
        #expect(sut.themeApplier.currentTheme == .pop)
        #expect(sut.presenter.presentedThemes.last == .pop)
    }

    // Tocar no tema que já está ativo não faz nada.
    @Test func testingUpdateThemeWithCurrentThemeDoesNothing() {
        let sut = makeProfileSUT()
        sut.interactor.fetchProfile()
        let themesBefore = sut.presenter.presentedThemes

        sut.interactor.updateTheme(.sober)

        #expect(sut.presenter.presentedThemes == themesBefore)
    }

    // MARK: ProfileInteractor (configurações)

    @Test func testingOpenAndCloseSettingsPresentSheet() {
        let sut = makeProfileSUT()

        sut.interactor.openSettings()
        sut.interactor.closeSettings()

        #expect(sut.presenter.settingsSheetStates == [true, false])
    }

    // Ao abrir a tela, o toggle mostra o estado que o Worker guarda.
    @Test(arguments: [true, false])
    func testingFetchProfilePresentsReminderState(isEnabled: Bool) {
        let sut = makeProfileSUT()
        sut.reminder.isEnabled = isEnabled

        sut.interactor.fetchProfile()

        #expect(sut.presenter.notificationsStates == [isEnabled])
    }

    // A tela responde na hora, antes de o Worker (e a permissão do sistema) terminarem.
    @Test(arguments: [true, false])
    func testingUpdateNotificationsPresentsRequestedValueImmediately(isOn: Bool) {
        let sut = makeProfileSUT()

        sut.interactor.updateNotifications(isOn)

        #expect(sut.presenter.notificationsStates.first == isOn)
    }

    @Test func testingUpdateNotificationsGrantedTurnsOn() async {
        let sut = makeProfileSUT()

        sut.interactor.updateNotifications(true)
        await wait { sut.presenter.notificationsStates.count >= 2 }

        #expect(sut.reminder.setEnabledCalls == [true])
        #expect(sut.presenter.notificationsStates == [true, true])
        #expect(sut.presenter.notificationsDeniedCount == 0)
        #expect(sut.presenter.presentedErrors.isEmpty)
    }

    // Permissão negada: o toggle volta para desligado e aparece o alerta de "abrir ajustes".
    @Test func testingUpdateNotificationsDeniedTurnsBackOffAndAlerts() async {
        let sut = makeProfileSUT()
        sut.reminder.setEnabledResult = false

        sut.interactor.updateNotifications(true)
        await wait { sut.presenter.notificationsStates.count >= 2 }

        #expect(sut.presenter.notificationsStates == [true, false])
        #expect(sut.presenter.notificationsDeniedCount == 1)
        #expect(sut.presenter.presentedErrors.isEmpty)
    }

    // Desligar passa pelo Worker (que cancela o lembrete) e não mostra alerta nenhum.
    @Test func testingUpdateNotificationsOffTurnsOffWithoutAlert() async {
        let sut = makeProfileSUT()
        sut.reminder.isEnabled = true

        sut.interactor.updateNotifications(false)
        await wait { sut.presenter.notificationsStates.count >= 2 }

        #expect(sut.reminder.setEnabledCalls == [false])
        #expect(sut.presenter.notificationsStates == [false, false])
        #expect(sut.presenter.notificationsDeniedCount == 0)
    }

    // Erro do Worker: o toggle volta para desligado e o erro vai para o Presenter (não é "permissão negada").
    @Test func testingUpdateNotificationsErrorTurnsBackOffAndPresentsError() async {
        let sut = makeProfileSUT()
        sut.reminder.setEnabledError = PhotoLibraryError.loadFailed

        sut.interactor.updateNotifications(true)
        await wait { sut.presenter.notificationsStates.count >= 2 }

        #expect(sut.presenter.notificationsStates == [true, false])
        #expect(sut.presenter.presentedErrors.count == 1)
        #expect(sut.presenter.notificationsDeniedCount == 0)
    }

    // MARK: ProfileInteractor (alertas)

    @Test func testingDismissAlertsForwardsToPresenter() {
        let sut = makeProfileSUT()

        sut.interactor.dismissAlerts()

        #expect(sut.presenter.alertsDismissedCount == 1)
    }
}
