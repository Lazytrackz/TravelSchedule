//
//  StationView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 21.11.2026.
//

import SwiftUI

//MARK: - StationView

struct StationView: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    @State private var searchText = ""
    
    //MARK: - ObservedObjects
    
    @ObservedObject var stationViewModel: StationViewModel
    @ObservedObject var contentViewModel: ContentViewModel
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Binding properties
    
    @Binding var path: NavigationPath
    @Binding var isFrom: Bool
    
    //MARK: - Private properties
    
    private var filteredStations: [StationModel] {
        guard !searchText.isEmpty else { return stationViewModel.stations }
        return stationViewModel.stations.filter { station in
            station.title.localizedCaseInsensitiveContains(searchText.lowercased())
        }
    }
    
    //MARK: - Body
    
    var body: some View {
        VStack {
            if !isInternetError && !isServerError {
                SearchBar(searchText: $searchText)
                if !filteredStations.isEmpty {
                    HStack {
                        List {
                            ForEach(filteredStations, id: \.self) { station in
                                HStack {
                                    Text(station.title)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundStyle(.ypBlackIOSDark)
                                        .background(.ypWhiteIOSDark)
                                    Spacer()
                                    Image(colorScheme == .dark ? .pointerDark : .pointerLight)
                                        .background(.ypWhiteIOSDark)
                                }
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    
                                    if isFrom {
                                        contentViewModel.fromTextField += "(\(station.title))"
                                        contentViewModel.fromStationCode = station.code
                                    }else {
                                        contentViewModel.toTextField += "(\(station.title))"
                                        contentViewModel.toStationCode = station.code
                                    }
                                    path.removeLast(path.count)
                                }
                                .listRowBackground(Color.ypWhiteIOSDark)
                                .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 18))
                            }
                            .listRowSeparator(.hidden)
                            .frame(height: 60)
                            .background(.ypWhiteIOSDark)
                        }
                        .listStyle(.plain)
                        .scrollIndicators(.hidden)
                        .background(.ypWhiteIOSDark)
                    }
                    .background(.ypWhiteIOSDark)
                } else {
                    Spacer()
                    Text("Станция не найдена")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.ypBlackIOSDark)
                    Spacer()
                }
            }else {
                VStack{
                    if isInternetError {
                        InternetErrorView()
                    } else {
                        ServerErrorView()
                    }
                    Spacer()
                }
            }
        }
        .background(.ypWhiteIOSDark)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Выбор станции").font(.system(size: 17, weight: .bold))
                    .foregroundColor(.ypBlackIOSDark)
            }
        }
        .toolbarRole(.editor)
        .onChange(of: path) {
            if !path.isEmpty && isFrom {
                contentViewModel.fromTextField = ""
            } else if !path.isEmpty && !isFrom {
                contentViewModel.toTextField = ""
            }
        }
        .task {
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    StationView(stationViewModel: StationViewModel(), contentViewModel: ContentViewModel(), networkMonitor: NetworkMonitor(), path: .constant(NavigationPath()), isFrom: .constant(false))
}
