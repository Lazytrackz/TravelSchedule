//
//  ScheduleModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 08.12.2026.
//

import Foundation

//MARK: - ScheduleModel

struct ScheduleModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let departureDate: String
    let departureTime: String
    let arrivalTime: String
    let transfer: String
    let duration: String
    let carrier: CarrierModel
}
