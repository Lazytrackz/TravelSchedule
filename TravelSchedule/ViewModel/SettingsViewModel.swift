//
//  SettingsViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 18.12.2026.
//

import Foundation
import Combine

//MARK: - SettingsViewModel

@MainActor
class SettingsViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var isDarkMode: Bool = false
    
    //MARK: - Private properties
    
    private var dataStore = DisplayColorModeStore()
    
    //MARK: - Methods
    
    func setMode() {
        dataStore.setColorMode(isDarkMode)
    }
    
    func loadMode() {
        isDarkMode = dataStore.loadColorMode()
    }
}
