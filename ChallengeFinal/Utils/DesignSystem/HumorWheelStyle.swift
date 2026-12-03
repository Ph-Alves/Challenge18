//
//  HumorWheelStyle.swift
//  ChallengeFinal
//
//  Created by Rebeca Maria de Morais Guimães on 03/11/26.
//

import Foundation
import SwiftUI

struct HumorWheelStyle {
    let pointerAsset: String
    var backgroundAsset: String? = nil
    /// `true` = a parte de baixo da tela de humor ganha um degradê do fundo até a cor do humor selecionado.
    var showsHumorGradient: Bool = false
    /// Espessura da borda de cada fatia da roleta, em pt. `0` = sem borda.
    var segmentBorderWidth: CGFloat = 0
    var segmentBorderColor: Color = .white
}
