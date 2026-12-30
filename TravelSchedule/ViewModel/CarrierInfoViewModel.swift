//
//  CarrierInfoViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 23.12.2026.
//

import Foundation
import Combine

//MARK: - CarrierInfoViewModel

@MainActor
final class CarrierInfoViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var carrierInfo: CarrierModel
    
    //MARK: - Init
    
    init(carrierInfo: CarrierModel) {
        self.carrierInfo = carrierInfo
    }
}
