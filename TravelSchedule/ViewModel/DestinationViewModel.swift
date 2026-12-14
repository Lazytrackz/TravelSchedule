//
//  DestinationView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 20.11.2026.
//

import Foundation
import SwiftUI

//MARK: - DestinationViewModel

@Observable class DestinationViewModel {
    
    //MARK: - Public properties
    
    var destinations: [DestinationModel]
    
    //MARK: - Init
    
    init() {
        let destination1 = DestinationModel(city: "Москва", station: ["Киевский вокзал", "Курский вокзал", "Ярославский вокзал", "Белорусский вокзал", "Савеловский вокзал", "Ленинградский вокзал"])
        let destination2 = DestinationModel(city: "Санкт Петербург", station: ["Балтийский вокзал"])
        let destination3 = DestinationModel(city: "Сочи", station: ["Балтийскйи вокзал"])
        let destination4 = DestinationModel(city: "Горный воздух", station: ["Балтийский вокзал"])
        let destination5 = DestinationModel(city: "Краснодар", station: ["Балтийский вокзал"])
        let destination6 = DestinationModel(city: "Казань", station: ["Балтийский вокзал"])
        let destination7 = DestinationModel(city: "Омск", station: ["Балтийский вокзал"])
        self.destinations = [destination1, destination2, destination3, destination4, destination5, destination6, destination7]
    }
}
