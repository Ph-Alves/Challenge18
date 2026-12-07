//
//  TechNatureStyle.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 26/11/26.
//

import Foundation
import SwiftUI

struct TechNatureStyle: ThemeStyleProtocol {
        
    let typography = Typography(
        title1: .custom("Bodoni 72", size: 36, relativeTo: .largeTitle),
        title2: .custom("Bodoni 72", size: 32, relativeTo: .title),
        title3: .custom("Bodoni 72", size: 24, relativeTo: .title3),
        title4: .custom("Bodoni 72", size: 18, relativeTo: .title3),
        
        subtitle1:.custom("SpecialGothic-Bold", size: 22, relativeTo: .title2),
        subtitle2: .custom("SpecialGothic-SemiBold", size: 18, relativeTo: .title3),
        subtitle3: .custom("SpecialGothic-Bold", size: 14, relativeTo: .subheadline),
        
        text1: .custom("SpecialGothic-Regular", size: 22, relativeTo: .title2),
        text2: .custom("SpecialGothic-Regular", size: 16, relativeTo: .callout),
        text3: .custom("SpecialGothic-Regular", size: 12, relativeTo: .caption),
        text4: .custom("SpecialGothic-Bold", size: 36, relativeTo: .title))

    
    // MARK: - Cores
    let colors = ColorPalette(
        
        //específico da home:
        todayWeekStroke: .techConstanceGreen,
        tomorrowWeekStroke: .techLightStroke,
        
        //comuns para todos:
        textPrimary: .techConstanceGreen,
        textInverse: .techTextInverse,
        background: .techConstanceWhite,
        textConstantLight: .textConstantLight,
        
        //botoes -- comuns para todos
        buttonPrimaryBackground: .techConstanceGreen,
        buttonPrimaryText: .techTextInverse,
        buttonSecondaryBackground: .techConstanceWhite,
        buttonSecondaryText: .techConstanceGreen,
        buttonSecondaryStroke: .techConstanceGreen,
        buttonTertiaryText: .techConstanceGreen,
        
        //específico para a tela de sortear desafio:
        confirmChallengeStroke: .categoryColor,
        
        //específico para a tela de desafio aceito
        acceptedCardBackground: .categoryColor,
        AcceptedCardText: .techConstanceWhite,
        
        //cores da categoria
        themeVeryPleasant: .techVeryPleasant,
        themePleasant: .techPleasant,
        themeNeutral: .techNeutral,
        themeVeryUnpleasant: .techVeryUnpleasant,
        themeUnpleasant: .techUnpleasant,
        
        //tela de desafios
        iconCircleBackground: .techConstanceGreen,
        challengeCardStroke: .techConstanceGreen,
        registeredCardStroke: .categoryColor,
        emotionComponentBackground: .categoryColor,
        archivedCardBackground: .fixed(.clear),
        
        //tela de sentimentos
        feelingsBoardBackground: .techConstanceWhite,
        feelingsBoardStroke: .techConstanceGreen,
        feelingsBarStroke: .techConstanceGreen,
        feelingsChallengeCardStroke: .categoryColor,
        emotionCardBackground: .emotionColor,
        emotionCardText: .techConstanceGreen,
        emotionCardSelectedBackground: .emotionColor,
        emotionCardSelectedText: .techConstanceGreen,
        emotionCardStroke: .emotionColor,
        
        //cores das categorias:
        themeCognitiveColor: .techCognitive,
        themeSensorialColor: .techSensorial,
        themePhysicalColor: .techPhysical,
        themeSocialColor: .techSocial,
        
        //tela de perfil
        profileInfoBackground: .techConstanceWhite,
        profileInfoText: .techConstanceGreen,
        profileInfoStroke: .techConstanceWhite,
        themeProfileButtonBackground: .techConstanceGreen,
        themeProfileText: .techConstanceWhite,
        themeProfileBackgroundNotSelected: .techConstanceWhite, //nao precisa criar asset
        backGroundCard: .techConstanceWhite
    )
        
    
    let icons = IconsSet(
        //categorias
        activityIcons: [
            .cognitive: (homeCarousel: "techCognitiveCard", defaultClosed: "techCognitive", defaultOpen: "techCognitive", activityFlowCard: "techCognitiveWhite"),
            .physical: (homeCarousel: "techPyhsicalCard", defaultClosed: "techPhysical", defaultOpen: "techPhysical",  activityFlowCard: "techPhysicalWhite"),
            .sensorial: (homeCarousel: "techSensorialCard", defaultClosed: "techSensorial", defaultOpen: "techSensorial", activityFlowCard: "techSensorialWhite"),
            .social: (homeCarousel: "techSocialCard", defaultClosed: "techSocial", defaultOpen: "techSocial", activityFlowCard: "techSocialWhite"),
        ],
        
        feelingIcons: [
            .veryUnpleasant: (base: "techVeryUnpleasantHumor", humor: "techVeryUnpleasantHumor", card: "techVeryUnpleasantWhite", white: "techVeryUnpleasantWhite", list: "techVeryUnpleasantWhite", listSelected: "techVeryUnpleasantWhite"),
            .unpleasant:     (base: "techVeryPleasantHumor",     humor: "techVeryPleasantHumor",     card: "techUnpleasantWhite",     white: "techUnpleasantWhite", list: "techUnpleasantWhite", listSelected: "techUnpleasantWhite"),
            .neutral:        (base: "techNeutralHumor",        humor: "techNeutralHumor",        card: "techNeutralWhite",        white: "techNeutralWhite", list: "techNeutralWhite", listSelected: "techNeutralWhite"),
            .pleasant:       (base: "techPleasantHumor",        humor: "techPleasantHumor",        card: "techPleasantWhite",       white: "techPleasantWhite", list: "techPleasantWhite", listSelected: "techPleasantWhite"),
            .veryPleasant:   (base: "techVeryPleasantHumor",   humor: "techVeryPleasantHumor",   card: "techVeryPleasantWhite",   white: "techVeryPleasantWhite", list: "techVeryPleasantWhite", listSelected: "techVeryPleasantWhite")
        ],
        
        placeholderCheckIcon: "techCheckIconPlaceholder",
        photoPlaceholder: "techPhotoPlaceholder",
        archivedChallengeIcon: "techArchiveIcon",
        archivedInvertedChallengeIcon: "archiveInvertedIcon",
        shareIcon: (base: "shareIcon", card: "shareIconCard"),
        retryIcon: (base: "retryIcon", card: "retryIconCard"),
        profilePlaceholder: "techProfilePlaceholder",
        takePicturePlaceholder: "techCameraPlaceholder",
        cameraIcon: "camera",
        nextIcon: "nextIcon",
        pauseIcon: "pause.fill",
        challengeTab: .system(base: "camera.macro.circle", selected:"camera.macro.circle.fill"),
        playIcon: "play.fill", handIcon: "handIcon")
    
    // MARK: - Layout
    let layout = ThemeLayout(
        // Sem arte aberta: a mesma flor, reduzida, com o texto abaixo (sem rotação nem deslocamento).
        // TODO: calibrar a escala (única por enquanto; no design varia de uma flor para outra)
        circle: ChallengeCircleStyle(
            openArt: .sameAsClosed(scale: 0.55),
            textPlacement: .below(spacing: 16),
            categories: CategoryValues(
                physical: .init(rotation: Angle(), textOffset: .zero, textWidth: 224, usesInverseText: false, openArtWidth: nil),
                cognitive: .init(rotation: Angle(), textOffset: .zero, textWidth: 224, usesInverseText: false, openArtWidth: nil),
                sensorial: .init(rotation: Angle(), textOffset: .zero, textWidth: 224, usesInverseText: false, openArtWidth: nil),
                social: .init(rotation: Angle(), textOffset: .zero, textWidth: 224, usesInverseText: false, openArtWidth: nil)),
            closedIconSize: 346),
        // 43 pt entre os cards (221x311 visíveis, centro a 0,8 e lateral a 0,4 de um frame de 346).
        // Texto no centro da faixa abaixo do divisor (y de 272 a 311 em 311)
        homeCarousel: HomeCarouselStyle(slotDistance: 190.5, textBottomInset: 22.5),
        // TODO: valor único estimado a olho pelas telas do Figma; conferir no app
        challengeDisplay: ChallengeDisplayStyle(
            circleOffsets: CategoryValues(
                physical: CGSize(width: 0, height: -210),
                cognitive: CGSize(width: 0, height: -210),
                sensorial: CGSize(width: 0, height: -210),
                social: CGSize(width: 0, height: -210)),
            actionsBottomPadding: 225),
        challenges: ChallengesStyle(
            filterIconSize: 63,
            cardPlaceholderSize: nil,
            summaryPlaceholderSize: CGSize(width: 182, height: 190),
            summaryPhotoStrokeWidth: 0,
            // Borda fina como no Figma (estimada: ~1 pt)
            archivedRowStrokeWidth: 1,
            archivedIconSize: 44,
            archivedIconBackground: nil),
        // Selo em arco 107x111 (altura flexível).
        humorBadge: HumorBadgeStyle(
            showsLabel: true,
            hasBackground: true,
            usesHumorBackground: true,
            imageWidth: 61,
            minWidth: 107,
            minHeight: 111,
            topCornerRadius: 53,
            bottomCornerRadius: 12,
            withPhoto: .init(alignment: .topTrailing, offset: CGSize(width: 16, height: -35)),
            withoutPhoto: .init(alignment: .bottomLeading, offset: CGSize(width: 30, height: 10))),
        text: TextStyle(titleCase: nil, cardTitleIsBold: false))

    let humorWheel = HumorWheelStyle(
        pointerAsset: "techWheelArrow",
        backgroundAsset: nil)
    
    let profile = ProfileStyle(
        headerBackground: "techHeaderBackground")
    
    let dialog = DialogStyle(
        titleFont: \.title3,
        uppercasedTitles: false,
        border: .techConstanceGreen,
        cardFill: [
            .cognitive: .techCognitive,
            .physical: .techPhysical,
            .sensorial: .techSensorial,
            .social: .techSocial
        ],
        iconBackground: nil)
}
