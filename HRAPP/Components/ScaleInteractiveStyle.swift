//
//  ScaleInteractiveStyle.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.
//

import SwiftUI

struct ScaleInteractiveStyle: ButtonStyle {

    func makeBody(
        configuration: Configuration
    ) -> some View {

        configuration.label
            .scaleEffect(
                configuration.isPressed ? 0.94 : 1.0
            )
            .opacity(
                configuration.isPressed ? 0.85 : 1.0
            )
            .animation(
                .spring(
                    response: 0.2,
                    dampingFraction: 0.7,
                    blendDuration: 0
                ),
                value: configuration.isPressed
            )
    }
}
