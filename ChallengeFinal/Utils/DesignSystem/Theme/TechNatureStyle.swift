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
        emotionComponentBackground: .categoryColor,
        archivedCardBackground: .categoryColor,
        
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
        themeProfileBackgroundNotSelected: .techConstanceWhite //nao precisa criar asset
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
        cameraIcon: "cameraIcon",
        nextIcon: "nextIcon",
        pauseIcon: "pause.fill",
        challengeTab: .system(base: "camera.macro.circle", selected:"camera.macro.circle.fill"),
        playIcon: "play.fill", handIcon: "handIcon")
    
    let humorWheel = HumorWheelStyle(
        pointerAsset: "techWheelArrow",
        backgroundAsset: nil)
    
    let profile = ProfileStyle(
        headerBackground: "techHeaderBackground")
}
