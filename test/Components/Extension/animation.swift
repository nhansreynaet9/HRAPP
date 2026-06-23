//
//  animation.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.
//
import SwiftUI

extension View {
    @ViewBuilder
    func applyPunchAnimation(isActive: Bool) -> some View {
        if #available(iOS 17.0, *) {
            self.symbolEffect(.bounce, value: isActive)
        } else {
            // Fallback for iOS 16 and older (renders static icon safely)
            self
        }
    }
}
