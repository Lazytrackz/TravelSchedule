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
    @State private var viewModel = DestinationViewModel()
    @State private var isShowingStationView = false
    
    //MARK: - Binding properties
    
    @Binding var path: NavigationPath
    @Binding var destination: String
    
    //MARK: - Private properties
    
    private var filteredCities: [DestinationModel] {
        guard !searchText.isEmpty else { return viewModel.destinations }
        return viewModel.destinations.filter { city in
            city.city.localizedCaseInsensitiveContains(searchText.lowercased())
        }
    }
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            if !isInternetError && !isServerError {
                SearchBar(searchText: $searchText)
                if !filteredCities.isEmpty {
                    HStack {
                        List {
                            ForEach(filteredCities) { destination in
                                ZStack {
                                    HStack {
                                        Text(destination.city)
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.ypBlackIOSDark)
                                        Spacer()
                                        Image(colorScheme == .dark ? .pointerDark : .pointerLight)
                                    }
                                    .background(.ypWhiteIOSDark)
                                }
                                .background(.ypWhiteIOSDark)
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    self.destination = destination.city
                                    path.append(destination.station)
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
                        .foregroundColor(.ypBlackIOSDark)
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
                Text("Выбор города").font(.system(size: 17, weight: .bold))
                    .foregroundColor(.ypBlackIOSDark)
            }
        }
        .onAppear {
            UISearchBar.appearance().showsCancelButton = false
        }
        .navigationDestination(for: [String].self) { stations in
            StationView(stations: stations, station: $destination, path: $path)
        }
    }
}

//MARK: - Preview

#Preview {
    DestinationView(path: .constant(NavigationPath()), destination: .constant("abc"))
}
