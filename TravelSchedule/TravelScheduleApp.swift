//
//  TravelScheduleApp.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.11.2026.
//

import SwiftUI

//MARK: - TravelScheduleApp

@main
struct TravelScheduleApp: App {
    
    //MARK: - AppStorage
    
    @AppStorage(DataStoreConstants.colorTheme) private var currentTheme: Bool = false
    
    //MARK: - Body
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(currentTheme ? .dark : .light)
        }
    }
}
