//
//  CarrierViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import Foundation
import SwiftUI

//MARK: - CarrierViewModel

@Observable class CarrierViewModel {
    
    //MARK: - Public properties
    
    var carriers: [CarrierModel]
    var intervals: [(String, String)] = []
    var isTransfer: Bool = false
    
    var filteredCarriers: [CarrierModel] {
        var carriersArray = [CarrierModel]()
        guard !intervals.isEmpty else { return carriers }
        for carrier in carriers {
            for (departureFrom, departureTo) in intervals {
                let checkingDepartureTo = departureTo == "00:00" ? "23:59" : departureTo
                if isTransfer {
                    if (timeConverter(carrier.departureTime) >= timeConverter(departureFrom)) && (timeConverter(carrier.departureTime) < timeConverter(checkingDepartureTo)) {
                        carriersArray.append(carrier)
                    }
                } else {
                    if carrier.transfer.isEmpty {
                        if (timeConverter(carrier.departureTime) >= timeConverter(departureFrom)) && (timeConverter(carrier.departureTime) < timeConverter(checkingDepartureTo)) {
                            carriersArray.append(carrier)
                        }
                    }
                }
            }
        }
        return carriersArray
    }
    
    //MARK: - Private properties
    
    private var timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
    //MARK: - Init
    
    init() {
        let carrier1 = CarrierModel(carrierLogo: "brandIcon1", carrierName: "РЖД", departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов")
        let carrier2 = CarrierModel(carrierLogo: "brandIcon2", carrierName: "ФГК", departureDate: "15 января", departureTime: "01:15", arrivalTime: "09:00", transfer: "", duration: "9 часов")
        let carrier3 = CarrierModel(carrierLogo: "brandIcon3", carrierName: "Урал логистика", departureDate: "16 января", departureTime: "12:30", arrivalTime: "21:00", transfer: "", duration: "9 часов")
        let carrier4 = CarrierModel(carrierLogo: "brandIcon1", carrierName: "РЖД", departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов")
        let carrier5 = CarrierModel(carrierLogo: "brandIcon1", carrierName: "РЖД", departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов")
        self.carriers = [carrier1, carrier2, carrier3, carrier4, carrier5]
    }
    
    //MARK: - Private methods
    
    private func timeConverter(_ timeString: String) -> Date {
        guard let time = timeFormatter.date(from: timeString) else { return Date()}
        return time
    }
}
