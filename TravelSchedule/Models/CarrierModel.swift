//
//  CarrierModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import Foundation

//MARK: - CarrierModel

struct CarrierModel: Hashable, Identifiable {
    let id = UUID()
    let carrierLogo: String
    let carrierName: String
    let departureDate: String
    let departureTime: String
    let arrivalTime: String
    let transfer: String
    let duration: String
}
