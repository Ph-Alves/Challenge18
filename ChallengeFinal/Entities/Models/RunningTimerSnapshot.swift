//
//  RunningTimerSnapshot.swift
//  ChallengeFinal
//

import Foundation

/// O cronômetro em andamento, guardado em disco para sobreviver a um force close.
/// Os textos e a categoria só a Store/Interactor conhecem; o tempo é uma foto do momento da
/// última mudança (iniciar, pausar, retomar). Se a ilha ainda existir, é ela que manda no tempo.
struct RunningTimerSnapshot: Codable {
    var category: ActivityCategory
    var title: String
    var subtitle: String
    var description: String
    var startDate: Date
    var elapsed: TimeInterval
    var isPaused: Bool
    var savedAt: Date
}

extension RunningTimerSnapshot {
    /// Chave do snapshot no `UserDefaults` (separada do `TemporaryData`, que é do step da câmera).
    static let key = "activity.runningTimer"
    
    /// 8h: o máximo que uma Live Activity vive. Passou disso, é descartado.
    static let lifetime: TimeInterval = 8 * 60 * 60
    
    /// Devolve o snapshot se existir e ainda for válido. Não apaga nada.
    static func load(from defaults: UserDefaults = .standard) -> RunningTimerSnapshot? {
        guard let data = defaults.data(forKey: key),
              let snapshot = try? JSONDecoder().decode(RunningTimerSnapshot.self, from: data),
              Date().timeIntervalSince(snapshot.savedAt) < lifetime else {
            return nil
        }
        return snapshot
    }
}
