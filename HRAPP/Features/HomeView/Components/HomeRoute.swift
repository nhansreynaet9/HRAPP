//
//  HomeRoute.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//


import SwiftUI

struct HomeRouter {
    @ViewBuilder
    static func view(for destination: HomeDestination) -> some View {
        switch destination {
        case .leave:            LeaveView()
        case .payslip:          Text("Payslip").navigationTitle("Payslip")
        case .contacts:         Text("Contacts").navigationTitle("Contacts")
        case .scanQR:           Text("Scan QR").navigationTitle("Scan QR")
        case .assets:           Text("Assets").navigationTitle("Assets")
        case .hrTicket:         Text("HR Ticket").navigationTitle("HR Ticket")
        case .attendance:       Text("Attendance").navigationTitle("Attendance")
        case .conflictInterest: Text("Conflict Interest").navigationTitle("Conflict Interest")
        case .missionCheck:     Text("Mission Check").navigationTitle("Mission Check")
        }
    }
}
