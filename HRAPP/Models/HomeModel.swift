//
//  HomeModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//

import Foundation

struct HomeFeatureItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let destination: HomeDestination
}

enum HomeDestination: Hashable {
    case leave
    case payslip
    case contacts
    case scanQR
    case assets
    case hrTicket
    case attendance
    case conflictInterest
    case missionCheck
}
