//
//  CarrierViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import Foundation
import SwiftUI

//MARK: - ScheduleViewModel

@Observable class ScheduleViewModel {
    
    //MARK: - Public properties
    
    var schedule: [ScheduleModel]
    var intervals: [(String, String)] = []
    var isTransfer: Bool = false
    
    var filteredSchedule: [ScheduleModel] {
        var scheduleArray = [ScheduleModel]()
        guard !intervals.isEmpty else { return schedule }
        for result in schedule {
            for (departureFrom, departureTo) in intervals {
                let checkingDepartureTo = departureTo == "00:00" ? "23:59" : departureTo
                if isTransfer {
                    if (timeConverter(result.departureTime) >= timeConverter(departureFrom)) && (timeConverter(result.departureTime) < timeConverter(checkingDepartureTo)) {
                        scheduleArray.append(result)
                    }
                } else {
                    if result.transfer.isEmpty {
                        if (timeConverter(result.departureTime) >= timeConverter(departureFrom)) && (timeConverter(result.departureTime) < timeConverter(checkingDepartureTo)) {
                            scheduleArray.append(result)
                        }
                    }
                }
            }
        }
        return scheduleArray
    }
    
    
    //MARK: - Private properties
    
    private var timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
    //MARK: - Init
    
    init() {
        
        let schedule1 = ScheduleModel(departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов", carrier: CarrierModel(carrierLogo: "brandIcon1", carrierLogoLarge: "brandIcon1Large", carrierName: "РЖД", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71"))
        
        let schedule2 = ScheduleModel(departureDate: "15 января", departureTime: "01:15", arrivalTime: "09:00", transfer: "", duration: "9 часов", carrier: CarrierModel(carrierLogo: "brandIcon2", carrierLogoLarge: "brandIcon1Large", carrierName: "ФГК", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71"))
        
        let schedule3 = ScheduleModel(departureDate: "16 января", departureTime: "12:30", arrivalTime: "21:00", transfer: "", duration: "9 часов", carrier: CarrierModel(carrierLogo: "brandIcon3", carrierLogoLarge: "brandIcon1Large", carrierName: "Урал логистика", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71"))
        
        let schedule4 = ScheduleModel(departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов", carrier: CarrierModel(carrierLogo: "brandIcon1", carrierLogoLarge: "brandIcon1Large", carrierName: "РЖД", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71"))
        
        let schedule5 = ScheduleModel(departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов", carrier: CarrierModel(carrierLogo: "brandIcon1", carrierLogoLarge: "brandIcon1Large", carrierName: "РЖД", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71"))
        
        self.schedule = [schedule1, schedule2, schedule3, schedule4, schedule5]
    }
    
    
    
    //MARK: - Private methods
    
    private func timeConverter(_ timeString: String) -> Date {
        guard let time = timeFormatter.date(from: timeString) else { return Date()}
        return time
    }
}
