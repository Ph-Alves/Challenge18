//
//  AppIconWorker.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 01/12/26.
//

import UIKit

/// Troca o ícone do app (o da tela inicial) para combinar com o tema.
///
/// Os ícones ficam em `Utils/` como arquivos `.icon` (Icon Composer):
/// - `icon.icon`           → ícone principal (sober)
/// - `popIcon.icon`        → pop
/// - `techNatureIcon.icon` → tech nature
///
/// O build setting `ASSETCATALOG_COMPILER_INCLUDE_ALL_APPICON_ASSETS = YES`
/// já inclui os alternativos no app, então não precisa mexer no Info.plist.
protocol AppIconWorkerProtocol {
    func applyIcon(for theme: Theme)
}

final class AppIconWorker: AppIconWorkerProtocol {

    func applyIcon(for theme: Theme) {
        let application = UIApplication.shared
        guard application.supportsAlternateIcons else { return }

        // Já está com o ícone certo: não chama de novo (evita o alerta do sistema à toa).
        guard application.alternateIconName != theme.appIconName else { return }

        application.setAlternateIconName(theme.appIconName) { error in
            if let error {
                print("[AppIconWorker] não consegui trocar o ícone: \(error.localizedDescription)")
            }
        }
    }
}
