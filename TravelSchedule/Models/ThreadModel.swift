//
//  ThreadModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.12.2026.
//

import Foundation

//MARK: - ThreadModel

struct ThreadModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let duration: Int
    let carrierCode: Int
}
