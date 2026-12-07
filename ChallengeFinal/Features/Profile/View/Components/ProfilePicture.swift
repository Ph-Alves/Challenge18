//
//  ProfilePicture.swift
//  ChallengeFinal
//
//  Created by Raquel Souza on 17/11/26.
//

import SwiftUI

/// Default: foto do usuário (ou placeholder). Edit: fundo claro com ícone de câmera.
struct ProfilePicture: View {
    @Environment(DesignSystem.self) private var designSystem

    let userPhoto: Image?
    let isEditing: Bool

    private var colors: ColorPalette { designSystem.style.colors }
    private var icons: IconsSet { designSystem.style.icons }
    private var placeholderSize: CGSize {
        switch designSystem.currentTheme {
        case .sober:
            return CGSize(width: 88, height: 94)
        case .pop:
            return CGSize(width: 54, height: 72)
        case .techNature:
            return CGSize(width: 42, height: 54)
        }
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(colors.background)

            if isEditing {
                Image(systemName: icons.cameraIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 44, height: 26)
                    .foregroundStyle(designSystem.currentTheme == .pop ? .white : .black)
            } else if let userPhoto {
                userPhoto
                    .resizable()
                    .scaledToFill()
            } else {
                Image(icons.profilePlaceholder)
                    .resizable()
                    .scaledToFit()
                    .frame(width: placeholderSize.width, height: placeholderSize.height)
            }
        }
        .frame(width: 98, height: 98)
        .clipShape(Circle())
        .overlay(Circle().stroke(colors.profileInfoStroke, lineWidth: 1))
        .animation(.easeInOut(duration: 0.2), value: isEditing)
        .accessibilityLabel(isEditing ? "trocar foto" : "foto de perfil")
    }
}

#Preview("Sober") {
    DesignSystem.shared.currentTheme = .sober
    
    return HStack(spacing: 20) {
        ProfilePicture(userPhoto: nil, isEditing: false)
        ProfilePicture(userPhoto: nil, isEditing: true)
    }
    .padding()
    .background(.gray)
    .environment(DesignSystem.shared)
}

#Preview("Pop") {
    DesignSystem.shared.currentTheme = .pop
    
    return HStack(spacing: 20) {
        ProfilePicture(userPhoto: nil, isEditing: false)
        ProfilePicture(userPhoto: nil, isEditing: true)
    }
    .padding()
    .background(.gray)
    .environment(DesignSystem.shared)
}

#Preview("Tech") {
    DesignSystem.shared.currentTheme = .techNature
    
    return HStack(spacing: 20) {
        ProfilePicture(userPhoto: nil, isEditing: false)
        ProfilePicture(userPhoto: nil, isEditing: true)
    }
    .padding()
    .background(.gray)
    .environment(DesignSystem.shared)
}
