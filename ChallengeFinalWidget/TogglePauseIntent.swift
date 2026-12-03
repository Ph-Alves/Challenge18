import AppIntents
import Foundation
import ActivityKit

extension Notification.Name {
    /// Postada pelo botão da Live Activity; o Interactor observa e pausa ou retoma.
    nonisolated static let toggleTimerPause = Notification.Name("toggleTimerPause")
}

/// Diz ao botão da ilha quem deve tratar o toque.
enum PauseButtonRouting {
    /// O Interactor, enquanto o app está vivo e a tela montada. É `weak`: some sozinho quando ele é liberado.
    /// Com o app fechado (acordado só em segundo plano pelo botão) não há ninguém aqui.
    static weak var listener: AnyObject?
}

struct TogglePauseIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Pausar ou retomar"
    
    @MainActor
    func perform() async throws -> some IntentResult {
        if PauseButtonRouting.listener != nil {
            // App vivo: o Interactor pausa ou retoma e atualiza a ilha.
            NotificationCenter.default.post(name: .toggleTimerPause, object: nil)
        } else {
            // App fechado: não existe Interactor, então alterna direto na ilha.
            await toggleLiveActivityDirectly()
        }
        return .result()
    }
    
    /// Mesma regra do Interactor, só que lendo e gravando o estado da própria ilha:
    /// rodando -> pausa guardando o tempo; pausada -> retoma deslocando o início.
    private func toggleLiveActivityDirectly() async {
        guard let activity = ActivityKit.Activity<ChallengeFinalWidgetAttributes>.activities
            .first(where: { $0.activityState == .active }) else { return }
        
        let current = activity.content.state
        let newState: ChallengeFinalWidgetAttributes.ContentState
        
        if current.isRunning {
            newState = .init(emoji: current.emoji,
                             startTime: current.startTime,
                             isRunning: false,
                             elapsedSeconds: Int(Date().timeIntervalSince(current.startTime)))
        } else {
            newState = .init(emoji: current.emoji,
                             startTime: Date().addingTimeInterval(-TimeInterval(current.elapsedSeconds)),
                             isRunning: true,
                             elapsedSeconds: 0)
        }
        
        await activity.update(ActivityContent(state: newState, staleDate: nil))
    }
}
