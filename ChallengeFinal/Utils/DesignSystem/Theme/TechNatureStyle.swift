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

    
    let colors = ColorPalette(
        backgroundPrimary: .techConstanceWhite,
        backgroundInverse: .techConstanceWhite,
        fillPrimary: .techConstanceGreen,
        fillPlaceholder: .techConstanceGreen,
        fillConstantDark: .techConstanceWhite,
        fillConstantLight: .techConstanceWhite,
        textPrimary: .techConstanceGreen,
        textSecondary: .techConstanceGreen,
        textInverse: .techConstanceWhite,
        strokeDefault: .techConstanceGreen,
        strokeSecondary: .techConstanceGreen,
        strokeMuted: .techLightStroke,
        emotionOtimo: .techVeryPleasant,
        emotionAgradavel: .techPleasant,
        emotionNeutro: .techNeutral,
        emotionDesagradavel: .techUnpleasant,
        emotionPessimo: .techVeryUnpleasant,
        emotionBGFill: .soberEmotionBGFill,
        strokeConstantDark: .techConstanceGreen,
        strokeConstantLight: .techConstanceGreen,
        profileHeaderText: .techConstanceGreen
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
            .veryUnpleasant: (base: "techVeryUnpleasantHumor", humor: "techVeryUnpleasantHumor", card: "techVeryUnpleasantWhite", white: "techVeryUnpleasantWhite"),
            .unpleasant:     (base: "techVeryPleasantHumor",     humor: "techVeryPleasantHumor",     card: "techUnpleasantWhite",     white: "techUnpleasantWhite"),
            .neutral:        (base: "techNeutralHumor",        humor: "techNeutralHumor",        card: "techNeutralWhite",        white: "techNeutralWhite"),
            .pleasant:       (base: "techPleasantHumor",        humor: "techPleasantHumor",        card: "techPleasantWhite",       white: "techPleasantWhite"),
            .veryPleasant:   (base: "techVeryPleasantHumor",   humor: "techVeryPleasantHumor",   card: "techVeryPleasantWhite",   white: "techVeryPleasantWhite")
        ],
        
        placeholderCheckIcon: "techCheckIconPlaceholder",
        photoPlaceholder: "techPhotoPlaceholder",
        archivedChallengeIcon: "archiveIcon",
        archivedInvertedChallengeIcon: "archiveInvertedIcon",
        shareIcon: (base: "shareIcon", card: "shareIconCard"),
        retryIcon: (base: "retryIcon", card: "retryIconCard"),
        profilePlaceholder: "techProfilePlaceholder",
        takePicturePlaceholder: "techCameraPlaceholder",
        cameraIcon: "cameraIcon",
        nextIcon: "nextIcon",
        pauseIcon: "pauseIcon",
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
        challenges: ChallengesStyle(filterIconSize: 63, cardPlaceholderSize: nil, summaryPlaceholderSize: nil))

    let humorWheel = HumorWheelStyle(
        pointerAsset: "techWheelArrow",
        backgroundAsset: nil)
    
    let profile = ProfileStyle(
        headerBackground: "techHeaderBackground")
}
