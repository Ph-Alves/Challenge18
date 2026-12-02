//
//  HomeStore.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 21/10/26.
//

import Foundation
import SwiftUI

// MARK: - Dia da semana
// Já vem pronto para a View desenhar (o Presenter decide o que cada campo vale).
// É struct (e não tupla) porque o ForEach da View precisa de um tipo Hashable.
struct WeekDay: Hashable {
    let label: String      // letra do dia ("D", "S", "T"...)
    let humor: Humor?      // humor registrado no dia; nil = ainda sem registro
    var isToday: Bool = false  // hoje sem humor: círculo com stroke preto (ainda dá para registrar)
    var isFuture: Bool = false // dia depois de hoje: círculo apagado, ainda não pode ter registro
}

// MARK: - Registro pendente
// O que o pop-up de "reflita!" mostra, já formatado pelo Presenter.
struct PendingRegistrationViewModel: Equatable {
    let title: String        // título do desafio concluído
    let completedAt: String  // "finalizado em: 01/12/2026"
    let category: ActivityCategory // ícone (e, no pop, a cor) do card do desafio
}

// MARK: - Protocol
@MainActor
protocol HomeStoreProtocol: AnyObject {
    func displayCategory(_ current: ActivityCategory) // Mostrar a categoria para a view
    func displayWeek(days: [WeekDay]) // Salvar a semana que vai ser mostrada
    func displayActivityFlow()
    func displayPendingRegistration(_ pending: PendingRegistrationViewModel?) // nil = esconde o pop-up
    func displayResumeRegistration(category: ActivityCategory, step: ActivityStep)
}

// MARK: - Class
// Main actor aqui é necessário por que estamos trabalhando com uma classe que age diretamente com a view
// então deve rodar na thread principal
// as outras classes vão ser @MainActor por efeito cascata.
@MainActor
@Observable
final class HomeStore: HomeStoreProtocol {
    // MARK: - Variables
    
    // Recebe o coordinator (vai disparar os fluxos novos)
    var coordinator: HomeRouting
    
    // Dados da view
    private(set) var currentCategory: ActivityCategory = .physical // categoria atual
    var daysOfWeek: [WeekDay] = [] // Dias da semana atual
    private(set) var pendingRegistration: PendingRegistrationViewModel? // pop-up de registro pendente
    
    // MARK: - Init
    init(coordinator: HomeRouting) {
        self.coordinator = coordinator
    }
    
    // MARK: - Navigation Functions
    
    // Abre o fluxo de Activity levando a categoria que está na tela agora.
    func displayActivityFlow() {
        self.coordinator.startActivityFlow(category: currentCategory)
    }
    
    // MARK: - Funções do ciclo VIP
    
    func displayCategory(_ category: ActivityCategory) {
        self.currentCategory = category
    }
    
    func displayWeek(days: [WeekDay]) {
        self.daysOfWeek = days
    }

    func displayPendingRegistration(_ pending: PendingRegistrationViewModel?) {
        self.pendingRegistration = pending
    }

    // Reabre o fluxo de Activity no step em que o registro parou.
    func displayResumeRegistration(category: ActivityCategory, step: ActivityStep) {
        self.coordinator.resumePendingRegistration(category: category, step: step)
    }
}
