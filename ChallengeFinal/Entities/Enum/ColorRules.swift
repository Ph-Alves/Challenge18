//
//  ColorRules.swift
//  ChallengeFinal
//

import SwiftUI

/// Diz se um token usa sempre a mesma cor ou a cor da categoria do desafio.
enum CategoryColorRule {
    case fixed(Color)      // sempre a mesma cor (ex.: Sober)
    case categoryColor     // cor da categoria do desafio (ex.: Pop e Tech Nature)
}

/// Diz se um token usa sempre a mesma cor ou a cor da emoção.
enum EmotionColorRule {
    case fixed(Color)      // sempre a mesma cor (ex.: Sober)
    case emotionColor      // cor da emoção (ex.: Pop e Tech Nature)
}
