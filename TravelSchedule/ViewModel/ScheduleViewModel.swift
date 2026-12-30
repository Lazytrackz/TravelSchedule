//
//  CarrierViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import Foundation
import SwiftUI
import OpenAPIURLSession
import Combine

//MARK: - ScheduleViewModel

@MainActor
final class ScheduleViewModel: ObservableObject {
    
    //MARK: - Public properties
    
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
    
    //MARK: - Published properties
    
    @Published var schedule: [ScheduleModel] = []
    @Published var intervals: [(String, String)] = []
    @Published var isTransfer: Bool = false
    @Published var fromStationCode: String = ""
    @Published var toStationCode: String = ""
    @Published var isLoading: Bool = true
    @Published var isServerError = false
    
    
    //MARK: - Private properties
    
    private var timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
    private var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }()
    
    private var dateFormatterForRequest: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
    
    
    //MARK: - Methods
    
    func fetchSearch() {
        Task {
            do {
                print("Fetching search...")
                let search = try await NetworkService.shared.connect()?.getScheduleBetweenStations(
                    from: fromStationCode,
                    to: toStationCode,
                    date: dateFormatterForRequest.string(from: Date()),
                    transportTypes: "train",
                    transfers: true
                )
                let scheduleList = search?.segments
                var searchArray: [SearchModel] = []
                
                scheduleList?.forEach({searchArray.append(SearchModel(departureDate: dateToStringConverter($0.departure ?? ""), departureTime: timeToStringConverter( $0.departure ?? ""), arrivalTime: timeToStringConverter($0.arrival ?? ""), hasTransfer: $0.has_transfers ?? false, duration: $0.duration ?? 0, carrier: CarrierModel(carrierLogo: $0.thread?.carrier?.logo ?? "", carrierName: $0.thread?.carrier?.title ?? "n/a", email: $0.thread?.carrier?.email ?? "", phoneNumber: $0.thread?.carrier?.phone ?? ""), details: $0.details?.map({ThreadModel(duration: $0.duration ?? 0, carrierCode: $0.thread?.carrier?.code ?? 0)}) ?? [], transferPoints: $0.transfers?.map({$0.title ?? ""}) ?? [] ))})
                
                print("Successfully fetched search")
                isServerError = false
                fetchCarrier(searchArray)
            } catch {
                isServerError = true
                print("Error fetching search: \(error)")
            }
        }
    }
    
    func fetchCarrier(_ scheduleArray: [SearchModel]) {
        Task {
            do {
                for segment in scheduleArray {
                    var totalDuration: Int = 0
                    var transfers: String = ""
                    var carrierInfo: CarrierModel
                    
                    if segment.hasTransfer == true {
                        segment.details.forEach({totalDuration += $0.duration})
                        segment.transferPoints.forEach({transfers += checkTransferPointString($0)})
                        transfers = checkTransferPointFullString(transfers)
                        let code = segment.details.first?.carrierCode ?? 0
                        
                        print("Fetching carrier...")
                        let carrier = try await NetworkService.shared.connect()?.getCarrierInfo(code: String(code))
                        carrierInfo = CarrierModel(carrierLogo: carrier?.carrier?.logo ?? "", carrierName: carrier?.carrier?.title ?? "", email: carrier?.carrier?.email ?? "", phoneNumber: carrier?.carrier?.phone ?? "")
                    } else {
                        totalDuration = segment.duration
                        carrierInfo = segment.carrier
                        transfers = ""
                    }
                    schedule.append(ScheduleModel(departureDate: segment.departureDate, departureTime: segment.departureTime, arrivalTime: segment.arrivalTime, transfer: transfers, duration: durationConverter(totalDuration), carrier: carrierInfo))
                }
                isLoading = false
                isServerError = false
                print("Successfully fetched carrier")
            } catch {
                isLoading = false
                isServerError = true
                print("Error fetching carrier: \(error)")
            }
        }
    }
    
    //MARK: - Private methods
    
    private func durationConverter(_ durationInSec: Int) -> String {
        let durationInHours = durationInSec/3600
        if durationInHours >= 1 {
            return String.localizedStringWithFormat(
                NSLocalizedString("hoursCount", comment: "Number of hours"),
                durationInHours)
        }else {
            return "Менее часа"
        }
    }
    
    private func checkTransferPointString(_ transferPoint: String) -> String {
        var transferPoint = transferPoint
        switch transferPoint.last {
        case "ь" :
            transferPoint.removeLast()
            transferPoint.append("и, ")
            return transferPoint
        case "а" :
            transferPoint.removeLast()
            transferPoint.append("е,")
            return transferPoint
        case "о" :
            transferPoint.append(", ")
            return transferPoint
        default:
            transferPoint.append(",")
            return transferPoint
        }
    }
    
    private func checkTransferPointFullString(_ transferPoint: String) -> String {
        var transferPoint = transferPoint
        if !transferPoint.isEmpty  {
            if transferPoint.last == "," {
                transferPoint.removeLast()
            }
        }
        return "С пересадкой в \(transferPoint)"
    }
    
    private func timeConverter(_ timeString: String) -> Date {
        guard let time = timeFormatter.date(from: timeString) else { return Date()}
        return time
    }
    
    private func dateToStringConverter(_ string: String) -> String {
        let isoString = string
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: isoString) else { return ""}
        return dateFormatter.string(from: date)
    }
    
    private func timeToStringConverter(_ string: String) -> String{
        let isoString = string
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: isoString) else { return ""}
        return timeFormatter.string(from: date)
        
    }
}
