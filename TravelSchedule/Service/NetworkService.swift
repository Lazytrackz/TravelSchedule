//
//  Network.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 30.12.2026.
//

import Foundation
import OpenAPIURLSession

//MARK: - NetworkService

final class NetworkService {
    
    //MARK: - Static properties
    
    static let shared = NetworkService()
    
    //MARK: - Private properties
    
    private let client = try? Client(
        serverURL: Servers.Server1.url(),
        transport: URLSessionTransport()
    )
    
    //MARK: - Methods
    
    func connect() -> NetworkClient? {
        guard let client = self.client else { return nil }
        return NetworkClient(
            client: client,
            apikey: APIConstants.apikey
        )
    }
}
