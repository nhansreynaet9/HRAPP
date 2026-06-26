//
//  InlineSymbolAnimationModifier.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.
//

import SwiftUI

struct InlineSymbolAnimationModifier: ViewModifier {

    let isActive: Bool

    func body(content: Content) -> some View {

        if #available(iOS 17.0, *) {

            content
                .symbolEffect(
                    .bounce,
                    value: isActive
                )

        } else {

            content
        }
    }
}
