//
//  SettingsView.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 16/11/26.
//

import SwiftUI



/// Sheet de configurações
/// Recebe só dados e closures; cada toggle avisa o Interactor, que decide se vale (permissões).
struct SettingsView: View {
    @Environment(DesignSystem.self) private var designSystem

    let notifications: Bool
    let closeAction: () -> Void
    let notificationsAction: (Bool) -> Void

    private var typography: Typography { designSystem.style.typography }

    /// Fundo do card da seção: depende do tema.
    private var sectionBackground: Color {
        switch designSystem.currentTheme {
        case .techNature: .white
        case .pop:  .black
        case .sober:    designSystem.style.colors.backGroundCard
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if designSystem.currentTheme == .pop {
                        Text("configurações".uppercased())
                            .font(typography.title1)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 4, leading: 10, bottom: 0, trailing: 10))
                    } else {
                        Text("configurações")
                            .font(typography.title1)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 4, leading: 10, bottom: 0, trailing: 10))
                    }
                }

                settingsSection(
                    title: "notificações",
                    description: "ative as notificações, seja lembrado e receba desafios personalizados para onde estiver :)",
                    toggleLabel: "ativar notificações",
                    isOn: binding(notifications, notificationsAction)
                )

            }
            .listSectionSpacing(16)
            .scrollContentBackground(.hidden)    // tira o cinza padrão da tela
            .background(designSystem.style.colors.background)
            .foregroundStyle(designSystem.style.colors.textPrimary)
            .navigationTitle("configurações")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(role: .close, action: closeAction)
                }
            }
        }
    }

    // MARK: - Card (Section nativa)

    /// Uma Section = um card: linha de texto + divisor automático + linha do toggle.
    private func settingsSection(title: LocalizedStringKey, description: LocalizedStringKey,
                                 toggleLabel: LocalizedStringKey, isOn: Binding<Bool>) -> some View {
        Section {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(typography.subtitle2)
                Text(description)
                    .font(typography.text2)
            }
            .padding(.vertical, 4)

            Toggle(toggleLabel, isOn: isOn)
                .font(typography.text2)
                .tint(.green)
        }
        .listRowBackground(sectionBackground)
    }

    /// O valor vem da Store (via Presenter); a mudança vai para o Interactor.
    private func binding(_ value: Bool, _ action: @escaping (Bool) -> Void) -> Binding<Bool> {
        Binding(get: { value }, set: { action($0) })
    }
}

#Preview {
    SettingsView(notifications: true, closeAction: {}, notificationsAction: { _ in })
        .environment(DesignSystem.shared)
}
