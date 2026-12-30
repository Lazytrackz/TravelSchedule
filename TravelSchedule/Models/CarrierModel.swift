//
//  CarrierModel2.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 08.12.2026.
//

import Foundation

//MARK: - CarrierModel

struct CarrierModel: Hashable, Identifiable {
    let id = UUID()
    let carrierLogo: String
    let carrierLogoLarge: String
    let carrierName: String
    let email: String
    let phoneNumber: String
}
