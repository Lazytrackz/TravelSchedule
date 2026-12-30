//
//  StationModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 20.12.2026.
//

import Foundation

//MARK: - StationModel

struct StationModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let title: String
    let code: String
}
