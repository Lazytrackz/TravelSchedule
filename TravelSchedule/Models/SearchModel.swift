//
//  SearchModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 29.12.2026.
//

import Foundation

//MARK: - SearchModel

struct SearchModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let departureDate: String
    let departureTime: String
    let arrivalTime: String
    let hasTransfer: Bool
    let duration: Int
    let carrier: CarrierModel
    let details: [ThreadModel]
    let transferPoints: [String]
}
