//
//  ViewState.swift
//  test
//
//  Created by Sreynaet.NHAN on 21/5/26.
//

import Foundation

enum ViewState<T> {
    case idle
    case loading
    case success(T)
    case failure(String)
}
