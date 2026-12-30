//
//  StationViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 20.12.2026.
//

import Foundation
import Combine
import SwiftUI

//MARK: - StationViewModel

@MainActor
class StationViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var stations: [StationModel] = []
    
}
