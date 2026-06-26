//
//  HapticManager.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import UIKit

struct HapticManager {
    static let shared = HapticManager()
    
    private init() {} 
    
    func triggerImpact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.prepare()
        generator.impactOccurred()
    }
    
    func triggerNotification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(type)
    }
}
