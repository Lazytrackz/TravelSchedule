//
//  DestinationModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 21.11.2026.
//

import Foundation

//MARK: - DestinationModel

struct DestinationModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let city: String
    let stations: [StationModel]
}
