//
//  PasswordBoxClass.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 15/04/26.
//

import SwiftUI

struct PasswordBoxClass: Hashable {
        //Declaracoes das variáveis
        var icon : String
        var colorIcon: Color
        var placeHolder: String
        var colorplaceHolder: Color
        var colorUserText: Color
        var colorBoxLine: Color
        var angleIcon: Double
        var widthFrame: CGFloat
        var heightFrame: CGFloat
        var radius: CGFloat
        
        
        init(icon: String, colorIcon: Color, placeHolder: String, colorplaceHolder: Color, colorUserText: Color, colorBoxLine: Color, angleIcon: Double, widthFrame: CGFloat, heightFrame: CGFloat, radius: CGFloat) {
            self.icon = icon
            self.colorIcon = colorIcon
            self.placeHolder = placeHolder
            self.colorplaceHolder = colorplaceHolder
            self.colorUserText = colorUserText
            self.colorBoxLine = colorBoxLine
            self.angleIcon = angleIcon
            self.widthFrame = widthFrame
            self.heightFrame = heightFrame
            self.radius = radius
    }
}



