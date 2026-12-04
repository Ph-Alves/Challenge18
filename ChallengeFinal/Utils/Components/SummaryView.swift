//
//  SummaryView.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 03/11/26.
//

import SwiftUI

enum SummaryStyle {
    case activity
    case display
}

struct SummaryView: View {
    
    //MARK: Design System
    @Environment(DesignSystem.self) private var designSystem

    // MARK: - Estado do desafio aberto
    
    /// Os três jeitos de visualizar um desafio já aberto.
    private enum DisplayState {
        /// Sem foto → botão "adicionar foto".
        case withoutPhoto
        /// Com foto → botão "substituir foto".
        case withPhoto
        /// Sem humor registrado → ganha o botão "reflita!".
        case withoutFeeling
    }
    
    /// Calculado a partir do que a view já recebe.
    /// Sem humor tem prioridade, porque é o único que muda o layout.
    private var displayState: DisplayState {
        if humor == nil { return .withoutFeeling }
        if photo == nil { return .withoutPhoto }
        return .withPhoto
    }
    
    /// Onde o selo de humor fica: o tema define a posição com foto e a posição sem foto.
    private var humorPlacement: HumorBadgeStyle.Placement {
        let badge = designSystem.style.layout.humorBadge
        return photo == nil ? badge.withoutPhoto : badge.withPhoto
    }
    
    /// Sheet de escolha do estilo do story.
    @State private var selectTypeShare = false
    
    /// Estilo escolhido na sheet. Só vira `onShare` quando ela termina de fechar,
    /// porque o share sheet do sistema não abre enquanto ela ainda está na tela.
    @State private var pendingShareStyle: StoryCardStyle?
    
    /// Estilo do componente (para mudar com base no fluxo)
    let style: SummaryStyle
    
    /// Categoria do desafio (define o ícone do círculo).
    let category: ActivityCategory
    
    /// Data de criação já formatada. `nil` = não exibe.
    var createdAt: String? = nil
    
    /// Título do desafio
    let title: String
    
    /// Descrição do desafio.
    var description: String
    
    /// Foto do resultado. `nil` = card vazio (pontilhado).
    var photo: Image? = nil
    
    /// Humor registrado
    let humor: Humor?
    
    /// Toque em "finalizar".
    let onFinish: () -> Void
    
    /// Confirmou o estilo do story na sheet de compartilhar.
    let onShare: (StoryCardStyle) -> Void
    
    /// Toque em "reflita!" (só aparece no `.display` quando não há humor registrado).
    var onReflect: () -> Void = {}
    
    var body: some View {
        VStack(spacing: 0) {
            header
            
            photoCard
                .padding(.top, 36)
                .padding(.bottom, 72)
            
            buttons
                .padding(.bottom, 28)
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle(createdAt ?? "")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $selectTypeShare, onDismiss: {
            guard let style = pendingShareStyle else { return }
            pendingShareStyle = nil
            onShare(style)
        }, content: {
            ShareStorySheet(
                challengeTitle: title,
                challengeDescription: description,
                challengeIcon: category.defaultClosed,
                photo: photo,
                onConfirm: { style in
                    pendingShareStyle = style
                    selectTypeShare = false
                }
            )
        })
        .background(designSystem.style.colors.background)
    }
    
    private var header: some View {
        VStack(spacing: 0) {
            
            ChallengeCircle(category: category, text: nil, isOpen: false)
                .scaleEffect(72 / 346)
                .frame(width: 72, height: 72)
            
            if designSystem.currentTheme == .pop {
                Text(title.uppercased())
                    .font(designSystem.currentTheme.style.typography.title3)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .padding(.top, 16)
            } else {
                Text(title)
                    .font(designSystem.currentTheme.style.typography.title3)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .padding(.top, 16)
            }
            
            Text(description)
                .font(designSystem.currentTheme.style.typography.text2)
                .foregroundStyle(designSystem.style.colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 12)
        }
        .multilineTextAlignment(.center)
    }
    
    /// Data de criação no centro da navigation bar. `nil` = não exibe nada.
    @ToolbarContentBuilder
    private var titleToolbar: some ToolbarContent {
        if let createdAt {
            ToolbarItem(placement: .principal) {
                Text(createdAt)
                    .font(designSystem.currentTheme.style.typography.text2)
                    .foregroundStyle(designSystem.style.colors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
        }
    }
    
    // MARK: - Foto + humor
    
    private var photoCard: some View {
        PhotoCard(photo: photo, humor: humor, kind: .summary, height: 260, placeholderSize: designSystem.style.layout.challenges.summaryPlaceholderSize)
//            .frame(width: 160)
            .overlay(alignment: humorPlacement.alignment) {
                if let humor {
                    EmojiLabelComponent(humor: humor, highlighted: true)
                        .offset(humorPlacement.offset)
                }
            }
    }
    
    // MARK: - Botões
    @ViewBuilder
    private var buttons: some View {
        VStack(spacing: 24) {
            switch style {
            case .activity:
                activityButtons
            case .display:
                switch displayState {
                case .withoutFeeling:
                    withoutFeelingButtons
                case .withPhoto, .withoutPhoto:
                    photoButtons
                }
            }
        }
        .frame(width: 213)
    }
    
    //MARK: - Grupos de botões utilizados em cada caso.
    @ViewBuilder
    //botoes da tela summary view no fluxo de atividade
    private var activityButtons: some View {
        CustomButtonComponent(title: "finalizar", icon: nil, type: .secondary, action: onFinish)
            .bold()
        shareButton(type: .primary)
    }
    
    @ViewBuilder
    //botoes da summaryview quando um desafio é aberto e possui foto e humor.
    private var photoButtons: some View {
        photoButton(type: .primary)
        shareButton(type: .secondary)
    }
    
    @ViewBuilder
    //botoes da summaryview quando um desafio é aberto e nao possui humor.
    private var withoutFeelingButtons: some View {
        CustomButtonComponent(title: "reflita!", icon: nil, type: .primary, action: onReflect)
        photoButton(type: .secondary)
        shareButton(type: .tertiary)
    }
    
    //MARK: - Botões reutilizáveis ao longo das subviews
    
    private func shareButton(type: CustomButtonType) -> some View {
        CustomButtonComponent(title: "compartilhar", icon: type != .primary ? designSystem.style.icons.shareIcon.base : designSystem.style.icons.shareIcon.card, type: type, action: {
            selectTypeShare = true
        })
    }
    
    private func photoButton(type: CustomButtonType) -> some View {
        CustomButtonComponent(
            title: photo == nil ? "adicionar foto" : "trocar foto",
            icon: photo == nil ? nil : designSystem.style.icons.retryIcon.card,
            type: type,
            action: onFinish
        )
    }
}
    
#Preview("display com foto") {
    DesignSystem.shared.currentTheme = .pop
    return SummaryView(
        style: .display,
        category: .physical,
        createdAt: "9 de outubro de 2026",
        title: "mestre offline",
        description: "você passou 1h se exercitando sem entrar em nenhuma rede social",
        photo: Image(systemName: "photo"),
        humor: .unpleasant,
        onFinish: {},
        onShare: { _ in }
    )
    .environment(DesignSystem.shared)
}

#Preview("display sem foto") {
    DesignSystem.shared.currentTheme = .pop
    return SummaryView(
        style: .display,
        category: .physical,
        createdAt: "9 de outubro de 2026",
        title: "mestre offline",
        description: "você passou 1h se exercitando sem entrar em nenhuma rede social",
        photo: nil,
        humor: .unpleasant,
        onFinish: {},
        onShare: { _ in }
    )
    .environment(DesignSystem.shared)
}

#Preview("activity com foto") {
    DesignSystem.shared.currentTheme = .pop
    return SummaryView(
        style: .activity,
        category: .physical,
        createdAt: "9 de outubro de 2026",
        title: "mestre offline",
        description: "você passou 1h se exercitando sem entrar em nenhuma rede social",
        photo: Image(systemName: "photo"),
        humor: .unpleasant,
        onFinish: {},
        onShare: { _ in }
    )
    .environment(DesignSystem.shared)
}

#Preview("activity sem foto") {
    DesignSystem.shared.currentTheme = .pop
    return SummaryView(
        style: .activity,
        category: .physical,
        createdAt: "9 de outubro de 2026",
        title: "mestre offline",
        description: "você passou 1h se exercitando sem entrar em nenhuma rede social",
        photo: nil,
        humor: .unpleasant,
        onFinish: {},
        onShare: { _ in }
    )
    .environment(DesignSystem.shared)
}

// MARK: - Previews por tema (o tema precisa ser definido antes de montar a view)
@MainActor
private func summaryPreview(theme: Theme, withPhoto: Bool) -> some View {
    DesignSystem.shared.currentTheme = theme
    return SummaryView(
        style: .display,
        category: .physical,
        createdAt: "9 de outubro de 2026",
        title: "mestre offline",
        description: "você passou 1h se exercitando sem entrar em nenhuma rede social",
        photo: withPhoto ? Image(systemName: "photo") : nil,
        humor: .veryPleasant,
        onFinish: {},
        onShare: { _ in }
    )
    .environment(DesignSystem.shared)
}

#Preview("Pop com foto") { summaryPreview(theme: .pop, withPhoto: true) }
#Preview("Pop sem foto") { summaryPreview(theme: .pop, withPhoto: false) }
#Preview("Tech Nature com foto") { summaryPreview(theme: .techNature, withPhoto: true) }
#Preview("Tech Nature sem foto") { summaryPreview(theme: .techNature, withPhoto: false) }
