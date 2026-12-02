//
//  ThemeStyleProtocol.swift
//  ChallengeFinal
//
//  Created by Rebeca Maria de Morais Guimães on 03/11/26.
//

import Foundation
import SwiftUI

protocol ThemeStyleProtocol {
    var typography: Typography { get }
    var colors: ColorPalette { get }
    var icons: IconsSet { get }
    var challengeCircle: ChallengeCircleStyle { get }
    var challengeDisplay: ChallengeDisplayStyle { get }
    var humorWheel: HumorWheelStyle { get }
    var photoFilter: PhotoFilter? { get }
    var profile: ProfileStyle { get }
}

extension ThemeStyleProtocol {
    var photoFilter: PhotoFilter? { nil }
}
