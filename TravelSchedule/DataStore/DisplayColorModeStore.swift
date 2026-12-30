//
//  DisplayColorModeStore.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 18.12.2026.
//

import Foundation

final class DisplayColorModeStore {
    
    //MARK: - Private properties
    
    private let userDefaults = UserDefaults.standard
    
    //MARK: - Methods
    
    func setColorMode (_ isDarkMode: Bool) {
        userDefaults.set(isDarkMode, forKey: DataStoreConstants.colorTheme)
    }
    
    func loadColorMode() -> Bool {
        userDefaults.bool(forKey: DataStoreConstants.colorTheme)
    }
    
    
}
