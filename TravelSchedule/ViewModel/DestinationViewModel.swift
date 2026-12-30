//
//  DestinationView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 20.11.2026.
//

import Foundation
import SwiftUI
import OpenAPIURLSession
import Combine

//MARK: - DestinationViewModel

@MainActor
final class DestinationViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var destinations: [DestinationModel] = []
    @Published var isLoading  = true
    @Published var testModel: [StationModel] = []
    @Published var isServerError = false
    
    
    //MARK: - Methods
    
    func fetchStationList() {
        Task {
            do {
                print("Fetching station list...")
                let stationList = try await NetworkService.shared.connect()?.getAllStations().countries
                stationList?.forEach({$0.regions?.forEach({$0.settlements?.forEach({destinations.append(DestinationModel(city: $0.title ?? "", stations: $0.stations?.map({StationModel(title: $0.title ?? "", code: $0.codes?.yandex_code ?? "")}) ?? [] ))})})})
                
                isLoading = false
                isServerError = false
            } catch {
                isLoading = false
                isServerError = true
                print("Error fetching station list: \(error)")
            }
        }
    }
}
