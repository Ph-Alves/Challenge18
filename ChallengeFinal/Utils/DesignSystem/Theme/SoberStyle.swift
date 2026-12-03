//
//  SoberStyle.swift
//  ChallengeFinal
//
//  Created by Rebeca Maria de Morais Guimães on 03/11/26.
//

import Foundation
import SwiftUI

struct SoberStyle: ThemeStyleProtocol {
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
        todayWeekStroke: .soberTodayWeekStroke,
        tomorrowWeekStroke: .soberTomorrowWeekStroke,
        
        //comuns para todos:
        textPrimary: .soberTextPrimary,
        textInverse: .soberTextInverse,
        background: .soberBackground,
        textConstantLight: .textConstantLight,
        
        //botoes -- comuns para todos
        buttonPrimaryBackground: .soberBackgroundInverse,
        buttonPrimaryText: .soberTextInverse,
        buttonSecondaryBackground: .soberBackground,
        buttonSecondaryText: .soberTextPrimary,
        buttonSecondaryStroke: .soberTextPrimary,
        buttonTertiaryText: .soberTextPrimary,
        
        //específico para a tela de sortear desafio:
        confirmChallengeStroke: .categoryColor,
        
        //específico para a tela de desafio aceito
        acceptedCardBackground: .categoryColor,
        AcceptedCardText: .soberTextInverse,
        
        //cores da categoria
        themeVeryPleasant: .soberVeryPleasant,
        themePleasant: .soberPleasant,
        themeNeutral: .soberNeutral,
        themeVeryUnpleasant: .soberVeryUnpleasant,
        themeUnpleasant: .soberUnpleasant,
        
        //tela de desafios
        iconCircleBackground: .soberBackgroundInverse,
        challengeCardStroke: .soberBackgroundInverse,
        emotionComponentBackground: .fixed(.soberBackgroundInverse),
        archivedCardBackground: .fixed(.soberTextInverse),
        
        //tela de sentimentos
        feelingsBoardBackground: .soberTextInverse,
        feelingsBoardStroke: .soberConstantDark,
        feelingsBarStroke: .soberTextPrimary,
        feelingsChallengeCardStroke: .fixed(.soberBackgroundInverse),
        emotionCardBackground: .fixed(.soberTextInverse),
        emotionCardText: .soberTextPrimary,
        emotionCardSelectedBackground: .fixed(.soberBackgroundInverse),
        emotionCardSelectedText: .soberTextInverse,
        emotionCardStroke: .fixed(.soberBackgroundInverse),
        
        //cores das categorias:
        themeCognitiveColor: .soberTextPrimary,
        themeSensorialColor: .soberTextPrimary,
        themePhysicalColor: .soberTextPrimary,
        themeSocialColor: .soberTextPrimary,
        
        //tela de perfil
        profileInfoBackground: .soberConstantDark,
        profileInfoText: .soberConstantLight,
        profileInfoStroke: .popConstantLight,
        themeProfileButtonBackground: .soberBackgroundInverse,
        themeProfileText: .soberTextInverse,
        themeProfileBackgroundNotSelected: .soberBackground //nao precisa criar asset
    )

        
    
    let icons = IconsSet(
        //categorias
        activityIcons: [
            .cognitive: (homeCarousel: "coffee", defaultClosed: "coffee", defaultOpen: "openCoffee", activityFlowCard: "coffeeCard"),
            .physical: (homeCarousel: "eightBall", defaultClosed: "eightBall", defaultOpen: "openBall",  activityFlowCard: "eightCard"),
            .sensorial: (homeCarousel: "cookie", defaultClosed: "cookie", defaultOpen: "openCookie", activityFlowCard: "cookieCard"),
            .social: (homeCarousel: "telephone", defaultClosed: "telephone", defaultOpen: "openPhone", activityFlowCard: "telephoneCard"),
        ],
        
        feelingIcons: [
            .veryUnpleasant: (base: "veryUnpleasantBase", humor: "veryUnpleasantHumor", card: "veryUnpleasantCard", white: "veryUnpleasantWhite", list: "veryUnpleasantHumor", listSelected: "soberVeryUnpleasantInverse"),
            .unpleasant:     (base: "unpleasantBase",     humor: "unpleasantHumor",     card: "unpleasantCard",     white: "unpleasantWhite", list: "unpleasantHumor", listSelected: "soberUnpleasantInverse"),
            .neutral:        (base: "neutralBase",        humor: "neutralHumor",        card: "neutralCard",        white: "neutralWhite", list: "neutralHumor", listSelected: "soberNeutralInverse"),
            .pleasant:       (base: "plesantBase",        humor: "plesantHumor",        card: "pleasantCard",       white: "plesantWhite", list: "plesantHumor", listSelected: "soberPleasantInverse"),
            .veryPleasant:   (base: "veryPleasantBase",   humor: "veryPleasantHumor",   card: "veryPleasantCard",   white: "veryPleasantWhite", list: "veryPleasantHumor", listSelected: "soberVeryPleasantInverse")
        ],
        
        placeholderCheckIcon: "placeholderCheckIcon",
        photoPlaceholder: "photoPlaceholder",
        archivedChallengeIcon: "archiveIcon",
        archivedInvertedChallengeIcon: "archiveInvertedIcon",
        shareIcon: (base: "shareIcon", card: "shareIconCard"),
        retryIcon: (base: "retryIcon", card: "retryIconCard"),
        profilePlaceholder: "profilePlaceholder",
        takePicturePlaceholder: "camera",
        cameraIcon: "cameraIcon",
        nextIcon: "nextIcon",
        pauseIcon: "pause.fill",
        challengeTab: .asset(base: "challengeTabIcon", selected: "challengeTabFill"),
        playIcon: "play.fill", handIcon: "handIcon")

    
    let humorWheel = HumorWheelStyle(
        pointerAsset: "wheelArrow",
        backgroundAsset: "wheelBackground")
    
    let photoFilter: PhotoFilter? = PhotoFilter(
        saturation: 0,
        overlayColor: .black,
        overlayOpacity: 0.6)
    
    let profile = ProfileStyle(
        headerBackground: "soberHeaderBackground")
}
