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
        subtitle2: .custom(subtitleSemiBold, size: 18, relativeTo: .title3),
        subtitle3: .custom(subtitleBold,     size: 14, relativeTo: .subheadline),

        text1: .custom(textRegular, size: 20, relativeTo: .title2),
        text2: .custom(textRegular, size: 16, relativeTo: .callout),
        text3: .custom(textRegular, size: 12, relativeTo: .caption),
        text4: .custom(textBold,    size: 36, relativeTo: .title))

    // MARK: - Cores
    let colors = ColorPalette(
        
        //Base Colors
        backgroundPrimary: .popConstantDark,
        backgroundInverse: .popConstantDark,
        fillPrimary: .popConstantLight,
        fillPlaceholder: .popConstantLight,
        fillConstantDark: .popConstantDark,
        fillConstantLight: .popConstantGray,
        textPrimary: .popConstantLight,
        textSecondary: .popConstantGray,
        textInverse: .popConstantLight,
        strokeDefault: .popConstantLight,
        strokeSecondary: .popConstantGray,
        strokeMuted: .popConstantLight,
        
        // Emoções
        emotionOtimo: .popVeryPleasant,
        emotionAgradavel: .popPleasant,
        emotionNeutro: .popNeutral,
        emotionDesagradavel: .popUnpleasant,
        emotionPessimo: .popVeryUnpleasant,

        emotionBGFill: .soberEmotionBGFill,       // TODO
        strokeConstantDark: .popConstantDark,
        strokeConstantLight: .popConstantGray,
        profileHeaderText: .popConstantLight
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
            .veryUnpleasant: (base: "popVeryUnpleasantHumor", humor: "popVeryUnpleasantHumor", card: "popVeryUnpleasantHumor", white: "popVeryUnpleasantHumor"),
            .unpleasant:     (base: "popUnpleasantHumor",     humor: "popUnpleasantHumor",     card: "popUnpleasantHumor",     white: "popUnpleasantHumor"),
            .neutral:        (base: "popNeutralHumor",        humor: "popNeutralHumor",        card: "popNeutralHumor",        white: "popNeutralHumor"),
            .pleasant:       (base: "popPleasantHumor",        humor: "popPleasantHumor",       card: "popPleasantHumor",       white: "popPleasantHumor"),
            .veryPleasant:   (base: "popVeryPleasantHumor",   humor: "popVeryPleasantHumor",   card: "popVeryPleasantHumor",   white: "popVeryPleasantHumor")
        ],
        
        //placeholders
        placeholderCheckIcon: "popCheckIconPlaceholder",
        photoPlaceholder: "popPhotoPlaceholder",
        
        archivedChallengeIcon: "archiveIcon",
        archivedInvertedChallengeIcon: "archiveInvertedIcon",
        shareIcon: (base: "shareIcon", card: "shareIconCard"),
        retryIcon: (base: "retryIcon", card: "retryIconCard"),
        profilePlaceholder: "popProfilePlaceholder",
        takePicturePlaceholder: "popPhotoPlaceholder",
        cameraIcon: "cameraIcon",
        nextIcon: "nextIcon",
        pauseIcon: "pauseIcon",
        
        //tabBar
        challengeTab: .system(base: "dice", selected: "dice.fill"),
        
        playIcon: "play.fill",
        handIcon: "handIcon")

    // MARK: - Layout
    let layout = ThemeLayout(
        // Valores tirados das telas do Pop no Figma (arte aberta redimensionada, texto sobre a arte).
        // Offsets medidos a partir do centro da arte; a largura da lâmpada é estimada.
        circle: ChallengeCircleStyle(
            openArt: .distinct,
            textPlacement: .overlay,
            categories: CategoryValues(
                physical: .init(rotation: Angle(), textOffset: CGSize(width: 0, height: 149), textWidth: 224, usesInverseText: false, openArtWidth: 331),
                cognitive: .init(rotation: Angle(), textOffset: CGSize(width: -3, height: 0), textWidth: 224, usesInverseText: false, openArtWidth: 371),
                sensorial: .init(rotation: Angle(), textOffset: CGSize(width: 0, height: -29), textWidth: 224, usesInverseText: false, openArtWidth: 355),
                social: .init(rotation: Angle(), textOffset: CGSize(width: 0, height: 33), textWidth: 224, usesInverseText: false, openArtWidth: 331)),
            closedIconSize: 311),
        // 30 pt entre os cards (260x347, centro a 0,8 e lateral a 0,4 de um frame de 346).
        // Texto no centro da faixa pintada na base do card
        homeCarousel: HomeCarouselStyle(slotDistance: 185.5, textBottomInset: 34),
        // TODO: valores estimados a olho pelas telas do Figma; conferir no app
        challengeDisplay: ChallengeDisplayStyle(
            circleOffsets: CategoryValues(
                physical: CGSize(width: 0, height: -200),
                cognitive: CGSize(width: 0, height: -157),
                sensorial: CGSize(width: 0, height: -120),
                social: CGSize(width: 0, height: -170)),
            actionsBottomPadding: 184),
        // Ícones de categoria dos filtros: 67x67; celular do estado sem foto (Figma)
        challenges: ChallengesStyle(
            filterIconSize: 67,
            cardPlaceholderSize: CGSize(width: 96, height: 85),
            summaryPlaceholderSize: CGSize(width: 218, height: 193)))

    // MARK: - Roda de humor
    let humorWheel = HumorWheelStyle(
        pointerAsset: "wheelArrow",
        backgroundAsset: nil)

    // MARK: - Perfil
    let profile = ProfileStyle(
        headerBackground: "popHeaderBackground")
}
