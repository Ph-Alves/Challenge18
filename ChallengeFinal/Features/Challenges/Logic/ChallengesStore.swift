//
//  ChallengesStore.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 03/11/26.
//

import SwiftUI

// MARK: - Protocol
// O que o Presenter enxerga da Store.
@MainActor
protocol ChallengesStoreProtocol: AnyObject {
    func displayChallenges(_ challenges: [Activity], selectedCategory: ActivityCategory?, emptyState: ChallengesEmptyState?) //quem decide qual estado vazio mostrar é o Presenter, e a Store só guarda o que recebe, e um estado vazio pode ser ou de não ter nada ou de não ter achado nada na busca.
    func displayArchivedChallenges(_ challenges: [Activity], emptyState: ChallengesEmptyState?) //lista de conteúdos dentro da sheet
    func displayArchivedSheet(isPresented: Bool) //bool pra ativar a sheet.
    func displaySummary(_ activity: Activity?, photo: Image?, createdAt: String?)
    func displayShareSheet(_ item: ShareItem?)
    func displayError(_ message: String?)
    // MARK: Câmera
    func displayCamera(isPresented: Bool)
    func displayCameraFlashIcon(_ icon: String)
    // MARK: Reflita (humor no resumo)
    func displayHumor(_ humor: Humor)
    func displayMood(isPresented: Bool)
    
}

// MARK: - Class
// Estado da aba Desafios. A View só LÊ daqui; quem escreve é o Presenter.
// Também repassa a navegação ao Coordinator.
@MainActor
@Observable
final class ChallengesStore: ChallengesStoreProtocol {

    // MARK: - Variables

    // Listagem
    /// Desafios concluídos, já filtrados e ordenados pelo Interactor.
    private(set) var challenges: [Activity] = []
    
    /// Filtro ativo. `nil` = todas as categorias.
    private(set) var selectedCategory: ActivityCategory?
    
    /// `nil` = tem desafios para mostrar.
    private(set) var emptyState: ChallengesEmptyState?

    // Arquivados (sheet)
    private(set) var archivedChallenges: [Activity] = []
    private(set) var archivedEmptyState: ChallengesEmptyState?
    private(set) var isArchivedPresented = false
    
    //Summary. Desafio aberto no resumo. `nil` = sheet fechada.
    private(set) var selectedChallenge: Activity?
    
    /// Foto do desafio aberto, já pronta para exibir. `nil` = card vazio.
    private(set) var selectedPhoto: Image?
    
    private(set) var selectedCreatedAt: String?
    
    // Compartilhar
    /// Controla o `.sheet(item:)` do share sheet. `nil` = fechado.
    private(set) var shareItem: ShareItem?

    // Erro. `nil` = sem alerta.
    private(set) var errorMessage: String?
    
    // Câmera (tirar outra foto no resumo)
    private(set) var isCameraPresented = false
    private(set) var cameraFlashIcon = "bolt.slash"
    
    // Reflita (registrar o humor de um desafio que ficou sem)
    /// Humor no topo da roleta do `MoodStepView`.
    private(set) var reflectionHumor: Humor = .neutral
    /// Controla a `fullScreenCover` do `MoodStepView`, aberta por cima do resumo.
    private(set) var isMoodPresented = false

    // MARK: - Funções do ciclo VIP

    func displayChallenges(_ challenges: [Activity], selectedCategory: ActivityCategory?, emptyState: ChallengesEmptyState?) {
        self.challenges = challenges
        self.selectedCategory = selectedCategory
        self.emptyState = emptyState
    }

    func displayArchivedChallenges(_ challenges: [Activity], emptyState: ChallengesEmptyState?) {
        self.archivedChallenges = challenges
        self.archivedEmptyState = emptyState
    }

    func displayArchivedSheet(isPresented: Bool) {
        self.isArchivedPresented = isPresented
    }
    
    
    func displaySummary(_ activity: Activity?, photo: Image?, createdAt: String?) {
        selectedChallenge = activity
        selectedPhoto = photo
        selectedCreatedAt = createdAt
    }
    
    func displayShareSheet(_ item: ShareItem?) {
        shareItem = item
    }

    func displayError(_ message: String?) {
        self.errorMessage = message
    }
    
    func displayCamera(isPresented: Bool) {
        isCameraPresented = isPresented
    }
    
    func displayCameraFlashIcon(_ icon: String) {
        cameraFlashIcon = icon
    }
    
    func displayHumor(_ humor: Humor) {
        reflectionHumor = humor
    }
    
    func displayMood(isPresented: Bool) {
        isMoodPresented = isPresented
    }
}

// MARK: - Estados vazios da aba Desafios
// O Presenter decide QUAL estado mostrar; os textos ficam aqui.
// Não é dado do banco: é só o que a tela mostra quando não há o que listar.
enum ChallengesEmptyState: Equatable {
    case noCompleted   // ainda não concluiu nenhum desafio
    case noResults     // tem desafios, mas a busca/filtro não encontrou nenhum
    case noArchived    // nenhum desafio arquivado

    var title: String {
        switch self {
        case .noCompleted: String(localized: "nenhum desafio concluído")
        case .noResults: String(localized: "nenhum desafio encontrado")
        case .noArchived: String(localized: "nada arquivado por aqui")
        }
    }

    var message: String {
        switch self {
        case .noCompleted: String(localized: "procure um novo desafio na home :)")
        case .noResults: String(localized: "tente buscar por outro título ou trocar a categoria.")
        case .noArchived: String(localized: "quando você arquivar um desafio no sorteio, ele aparece nesta lista.")
        }
    }
}
