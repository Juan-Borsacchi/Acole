//
//  PasswordBoxObject.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 15/04/26.
//

internal import CoreFoundation
class PasswordBoxObject{
    public static let passwordBoxPadrão = [
        PasswordBoxClass(icon: "key", colorIcon: .colorPrincipalBrown ,placeHolder: " Inserir senha", colorplaceHolder: .colorPlaceHolder, colorUserText: .colorContrastBrown, colorBoxLine: .colorPrincipalBrown, angleIcon: 30, widthFrame: 300, heightFrame: 50, radius: 30),
        PasswordBoxClass(icon: "key", colorIcon: .colorPrincipalBrown ,placeHolder: " Confirmar Senha", colorplaceHolder: .colorPlaceHolder, colorUserText: .colorContrastBrown, colorBoxLine: .colorPrincipalBrown, angleIcon: 30, widthFrame: 300, heightFrame: 50, radius: 30)
    ]
        
}
