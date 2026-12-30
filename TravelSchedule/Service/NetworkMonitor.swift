//
//  NetworkMonitor.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 28.12.2026.
//
import Network
import Combine

//MARK: - NetworkMonitor

final class NetworkMonitor: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var isConnected = false
    
    //MARK: - Private properties
    
    private let monitor = NWPathMonitor()
    
    //MARK: - Methods
    
    func isOnline() async {
        for await path in NWPathMonitor() {
            isConnected = path.status == .satisfied
        }
    }
}
