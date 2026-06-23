//
//  aiAsistant.swift
//  test
//
//  Created by Sreynaet.NHAN on 25/5/26.
//
import SwiftUI

struct AIAssistantResponse: Decodable {
    let success: Bool?
    let response: String?
    let answer: String?
    let message: String?
}
