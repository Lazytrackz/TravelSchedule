//
//  ContentViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 19.12.2026.
//

import Foundation
import Combine

//MARK: - ContentViewModel

@MainActor
final class ContentViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var fromTextField: String = ""
    @Published var toTextField: String = ""
    @Published var fromStationCode: String = ""
    @Published var toStationCode: String = ""
}
