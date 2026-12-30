//
//  DestinationView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 20.11.2026.
//

import SwiftUI

//MARK: - DestinationView

struct DestinationView: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    @State private var searchText = ""
    @State private var isShowingStationView = false
    
    //MARK: - ObservedObjects
    
    @ObservedObject var viewModel: DestinationViewModel
    @ObservedObject var stationViewModel: StationViewModel
    @ObservedObject var contentViewModel: ContentViewModel
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Binding properties
    
    @Binding var path: NavigationPath
    @Binding var isFrom: Bool
    
    //MARK: - Private properties
    
    private var filteredCities: [DestinationModel] {
        guard !searchText.isEmpty else { return viewModel.destinations }
        return viewModel.destinations.filter { city in
            city.city.localizedCaseInsensitiveContains(searchText.lowercased())
        }
    }
    
    //MARK: - Body
    
    var body: some View {
        ZStack {
            VStack {
                if networkMonitor.isConnected && !viewModel.isServerError {
                    SearchBar(searchText: $searchText)
                    if !filteredCities.isEmpty {
                        HStack {
                            List {
                                ForEach(filteredCities) { destination in
                                    ZStack {
                                        HStack {
                                            Text(destination.city)
                                                .font(.system(size: 17, weight: .regular))
                                                .foregroundStyle(.ypBlackIOSDark)
                                            Spacer()
                                            Image(colorScheme == .dark ? .pointerDark : .pointerLight)
                                        }
                                        
                                        .background(.ypWhiteIOSDark)
                                    }
                                    .background(.ypWhiteIOSDark)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        isFrom ? (contentViewModel.fromTextField = destination.city) : (contentViewModel.toTextField = destination.city)
                                        
                                        stationViewModel.stations = destination.stations
                                        path.append(MainViewNavigationList.stationView)
                                    }
                                    .listRowBackground(Color.ypWhiteIOSDark)
                                    .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 18))
                                }
                                .background(.ypWhiteIOSDark)
                                .listRowSeparator(.hidden)
                                .frame(height: 60)
                            }
                            .background(.ypWhiteIOSDark)
                            .listStyle(.plain)
                            .scrollIndicators(.hidden)
                        }
                    }else {
                        Spacer()
                        Text("Город не найден")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.ypBlackIOSDark)
                        Spacer()
                    }
                }else {
                    VStack{
                        if !networkMonitor.isConnected {
                            InternetErrorView()
                        } else {
                            ServerErrorView()
                        }
                        Spacer()
                    }
                }
            }
            .opacity(viewModel.isLoading ? 0 : 1)
            ProgressView("Загрузка...")
                .progressViewStyle(CircularProgressViewStyle(tint: .ypBlueIOS))
                .opacity(viewModel.isLoading ? 1 : 0)
        }
        .background(.ypWhiteIOSDark)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Выбор города").font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.ypBlackIOSDark)
            }
        }
        .onAppear {
            UISearchBar.appearance().showsCancelButton = false
        }
        .task {
            viewModel.isLoading ? viewModel.fetchStationList() : nil
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    DestinationView(viewModel: DestinationViewModel(), stationViewModel: StationViewModel(), contentViewModel: ContentViewModel(), networkMonitor: NetworkMonitor(), path: .constant(NavigationPath()) , isFrom: .constant(true))
}
