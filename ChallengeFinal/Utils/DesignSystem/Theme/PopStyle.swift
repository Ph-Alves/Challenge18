//
//  PopStyle.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 21/11/26.
//

import Foundation
import SwiftUI

struct PopStyle: ThemeStyleProtocol {

    // MARK: - Fontes
    private static let titleFont         = "CalSans-Regular"
    private static let subtitleBold      = "Montserrat-Bold"
    private static let subtitleSemiBold  = "Montserrat-SemiBold"
    private static let textRegular       = "Montserrat-Regular"
    private static let textBold          = "SpecialGothic-Bold"

    let typography = Typography(
        title1: .custom(titleFont, size: 28, relativeTo: .largeTitle),
        title2: .custom(titleFont, size: 20, relativeTo: .title),
        title3: .custom(titleFont, size: 16, relativeTo: .title3),
        title4: .custom(titleFont, size: 18, relativeTo: .title3),

        subtitle1: .custom(subtitleBold,     size: 22, relativeTo: .title2),
        subtitle2: .custom(subtitleSemiBold, size: 14, relativeTo: .title3),
        subtitle3: .custom(subtitleBold,     size: 14, relativeTo: .subheadline),

        text1: .custom(textRegular, size: 20, relativeTo: .title2),
        text2: .custom(textRegular, size: 16, relativeTo: .callout),
        text3: .custom(textRegular, size: 12, relativeTo: .caption),
        text4: .custom(textBold,    size: 36, relativeTo: .title))

    // MARK: - Cores
    let colors = ColorPalette(
        
        //específico da home:
        todayWeekStroke: .popConstantLight,
        tomorrowWeekStroke: .popConstantGray,
        
        //comuns para todos:
        textPrimary: .popConstantLight,
        textInverse: .popConstantDark,
        background: .popConstantDark,
        textConstantLight: .textConstantLight,
        
        //botoes -- comuns para todos
        buttonPrimaryBackground: .popConstantLight,
        buttonPrimaryText: .popConstantDark,
        buttonSecondaryBackground: .popConstantDark,
        buttonSecondaryText: .popConstantLight,
        buttonSecondaryStroke: .popConstantLight,
        buttonTertiaryText: .popConstantLight,
        
        //específico para a tela de sortear desafio:
        confirmChallengeStroke: .categoryColor,
        
        //específico para a tela de desafio aceito
        acceptedCardBackground: .categoryColor,
        AcceptedCardText: .popConstantLight,
        
        //cores da categoria
        themeVeryPleasant: .popVeryPleasant,
        themePleasant: .popPleasant,
        themeNeutral: .popNeutral,
        themeVeryUnpleasant: .popVeryUnpleasant,
        themeUnpleasant: .popUnpleasant,
        
        //tela de desafios
        iconCircleBackground: .popConstantLight,
        challengeCardStroke: .popPhysical,
        emotionComponentBackground: .fixed(.clear), // no Pop não tem essa cor
        archivedCardBackground: .categoryColor,
        
        //tela de sentimentos
        feelingsBoardBackground: .popConstantDark,
        feelingsBoardStroke: .popConstantLight,
        feelingsBarStroke: .popConstantLight,
        feelingsChallengeCardStroke: .categoryColor,
        emotionCardBackground: .emotionColor,
        emotionCardText: .popConstantDark,
        emotionCardSelectedBackground: .emotionColor,
        emotionCardSelectedText: .popConstantDark,
        emotionCardStroke: .emotionColor,
        
        //cores das categorias:
        themeCognitiveColor: .popCognitive,
        themeSensorialColor: .popSensorial,
        themePhysicalColor: .popPhysical,
        themeSocialColor: .popSocial,
        
        //tela de perfil
        profileInfoBackground: .popConstantDark,
        profileInfoText: .popConstantLight,
        profileInfoStroke: .popConstantDark,
        themeProfileButtonBackground: .popConstantLight,
        themeProfileText: .popConstantDark,
        themeProfileBackgroundNotSelected: .popConstantDark //nao precisa criar asset
    )

    // MARK: - Ícones
    let icons = IconsSet(

        //categorias
        activityIcons: [
            .cognitive: (homeCarousel: "diceCard", defaultClosed: "popDice", defaultOpen: "openDice", activityFlowCard: "popDice"),
            .physical: (homeCarousel: "coneCard", defaultClosed: "cone", defaultOpen: "openCone", activityFlowCard: "cone"),
            .sensorial: (homeCarousel: "lampCard", defaultClosed: "lamp", defaultOpen: "openLamp", activityFlowCard: "lamp"),
            .social: (homeCarousel: "tomatoCard", defaultClosed: "tomato", defaultOpen: "openTomato", activityFlowCard: "tomato"),
        ],

        //sentimentos
        feelingIcons: [
            .veryUnpleasant: (base: "popVeryUnpleasantHumor", humor: "popVeryUnpleasantHumor", card: "popVeryUnpleasantHumor", white: "popVeryUnpleasantHumor", list: nil, listSelected: nil),
            .unpleasant:     (base: "popUnpleasantHumor",     humor: "popUnpleasantHumor",     card: "popUnpleasantHumor",     white: "popUnpleasantHumor", list: nil, listSelected: nil),
            .neutral:        (base: "popNeutralHumor",        humor: "popNeutralHumor",        card: "popNeutralHumor",        white: "popNeutralHumor", list: nil, listSelected: nil),
            .pleasant:       (base: "popPleasantHumor",        humor: "popPleasantHumor",       card: "popPleasantHumor",       white: "popPleasantHumor", list: nil, listSelected: nil),
            .veryPleasant:   (base: "popVeryPleasantHumor",   humor: "popVeryPleasantHumor",   card: "popVeryPleasantHumor",   white: "popVeryPleasantHumor", list: nil, listSelected: nil)
        ],
        
        //placeholders
        placeholderCheckIcon: "popCheckIconPlaceholder",
        photoPlaceholder: "popPhotoPlaceholder",
        
        archivedChallengeIcon: "popArchiveIcon",
        archivedInvertedChallengeIcon: "archiveInvertedIcon",
        shareIcon: (base: "shareIcon", card: "shareIconCard"),
        retryIcon: (base: "retryIcon", card: "retryIconCard"),
        profilePlaceholder: "popProfilePlaceholder",
        takePicturePlaceholder: "popPhotoPlaceholder",
        cameraIcon: "cameraIcon",
        nextIcon: "nextIcon",
        pauseIcon: "pause.fill",
        
        //tabBar
        challengeTab: .system(base: "dice", selected: "dice.fill"),
        
        playIcon: "play.fill",
        handIcon: "handIcon")

    // MARK: - Roda de humor
    let humorWheel = HumorWheelStyle(
        pointerAsset: "popWheelarrow",
        backgroundAsset: nil)

    // MARK: - Perfil
    let profile = ProfileStyle(
        headerBackground: "popHeaderBackground")
}
