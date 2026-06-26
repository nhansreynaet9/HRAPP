//
//  Button.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 26/6/26.
//

import SwiftUI

struct SpringCardButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: configuration.isPressed)
    }
}
