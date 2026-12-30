//
//  Network Client.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 29.12.2026.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

//MARK: - Typealias

typealias Carrier = Components.Schemas.CarrierResponse
typealias Copyrights = Components.Schemas.Copyrights
typealias NearestSettlement = Components.Schemas.NearestCityResponse
typealias NearestStations = Components.Schemas.Stations
typealias Schedule = Components.Schemas.ScheduleResponse
typealias Search = Components.Schemas.Segments
typealias StationList =  Components.Schemas.AllStationsResponse
typealias Thread = Components.Schemas.ThreadStationsResponse

//MARK: - Protocols

protocol CarrierServiceProtocol {
    func getCarrierInfo(code: String) async throws -> Carrier
}

protocol CopyrightServiceProtocol {
    func getCopyright() async throws -> Copyrights
}

protocol NearestSettlementServiceProtocol {
    func getNearestCity(lat: Double, lng: Double) async throws -> NearestSettlement
}

protocol NearestStationsServiceProtocol {
    func getNearestStations(lat: Double, lng: Double, distance: Int) async throws -> NearestStations
}

protocol ScheduleServiceProtocol {
    func getStationSchedule(station: String) async throws -> Schedule
}

protocol SearchServiceProtocol {
    func getScheduleBetweenStations(from: String, to: String, date: String, transportTypes: String, transfers: Bool) async throws -> Search
}


protocol StationListServiceProtocol {
    func getAllStations() async throws -> StationList
}

protocol ThreadServiceProtocol {
    func getRouteStations(uid: String) async throws -> Thread
}


//MARK: - NetworkClient

actor NetworkClient {
    
    //MARK: - Private properties
    
    private let client: Client
    private let apikey: String
    
    
    //MARK: - Init
    
    init(client: Client, apikey: String) {
        self.client = client
        self.apikey = apikey
    }
    
    //MARK: - Methods
    
    func getCarrierInfo(code: String) async throws -> Carrier {
        let response = try await client.getCarrierInfo(query: .init(
            apikey: apikey,
            code: code,
        ))
        return try await response.ok.body.json
    }
    
    func getCopyright() async throws -> Copyrights {
        let response = try await client.getCopyright(query: .init(
            apikey: apikey
        ))
        return try await response.ok.body.json
    }
    
    func getNearestCity(lat: Double, lng: Double) async throws -> NearestSettlement {
        let response = try await client.getNearestCity(query: .init(
            apikey: apikey,
            lat: lat,
            lng: lng
        ))
        return try await response.ok.body.json
    }
    
    func getNearestStations(lat: Double, lng: Double, distance: Int) async throws -> NearestStations {
        let response = try await client.getNearestStations(query: .init(
            apikey: apikey,
            lat: lat,
            lng: lng,
            distance: distance
        ))
        return try await response.ok.body.json
    }
    
    func getStationSchedule(station: String) async throws -> Schedule {
        let response = try await client.getStationSchedule(query: .init(
            apikey: apikey,
            station: station
        ))
        return try await response.ok.body.json
    }
    
    func getScheduleBetweenStations(from: String, to: String, date: String, transportTypes: String, transfers: Bool) async throws -> Search {
        let response = try await client.getScheduleBetweenStations(query: .init(
            apikey: apikey,
            from: from,
            to: to,
            date: date,
            transport_types: transportTypes,
            transfers: transfers
        ))
        return try await response.ok.body.json
    }
    
    @MainActor
    func getAllStations() async throws -> StationList {
        let response = try await client.getAllStations(query: .init(apikey: apikey))
        let responseBody = try response.ok.body.text_html_charset_utf_hyphen_8
        let limit = 50 * 1024 * 1024
        let fullData = try await Data(collecting: responseBody, upTo: limit)
        let allStations = try JSONDecoder().decode(StationList.self, from: fullData)
        return allStations
    }
    
    func getRouteStations(uid: String) async throws -> Thread {
        let response = try await client.getRouteStations(query: .init(
            apikey: apikey,
            uid: uid
        ))
        return try await response.ok.body.json
    }
}
