//
//  background.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.
//
import SwiftUI

private extension HomeView{
    var backgroundView: some View {
        LinearGradient(
            colors: [
                Color(.systemGroupedBackground),
                Color(.systemBackground)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
