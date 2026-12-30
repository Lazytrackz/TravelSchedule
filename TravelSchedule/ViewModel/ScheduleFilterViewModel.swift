//
//  ScheduleFilterViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 23.12.2026.
//

import Foundation
import Combine

//MARK: - ScheduleFilterViewModel

@MainActor
final class ScheduleFilterViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var intervals: [(String, String)] = []
    @Published var isTransfer = false
    @Published var isMorningCheck = false
    @Published var isDayCheck = false
    @Published var isEveningCheck = false
    @Published var isNightCheck = false
    
    //MARK: - Methods
    
    func checkIntervals() {
        intervals.removeAll()
        if isMorningCheck {
            intervals.append((DepartureTimeFrom.morning, DepartureTimeTo.morning))
        }
        if isDayCheck {
            intervals.append((DepartureTimeFrom.day, DepartureTimeTo.day))
        }
        if isEveningCheck {
            intervals.append((DepartureTimeFrom.evening, DepartureTimeTo.evening))
        }
        if isNightCheck {
            intervals.append((DepartureTimeFrom.night, DepartureTimeTo.night))
        }
    }
    
    func resetFilter() {
        intervals.removeAll()
        isTransfer = false
        isMorningCheck = false
        isDayCheck = false
        isEveningCheck = false
        isNightCheck = false
    }
}
