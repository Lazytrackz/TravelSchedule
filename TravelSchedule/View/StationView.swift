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
    @State var stations: [String]
    
    //MARK: - Binding properties
    
    @Binding var station: String
    @Binding var path: NavigationPath
    
    //MARK: - Private properties
    
    private var filteredStations: [String] {
        guard !searchText.isEmpty else { return stations }
        return stations.filter { station in
            station.localizedCaseInsensitiveContains(searchText.lowercased())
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
                                    Text(station)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.ypBlackIOSDark)
                                        .background(.ypWhiteIOSDark)
                                    Spacer()
                                    Image(colorScheme == .dark ? .pointerDark : .pointerLight)
                                        .background(.ypWhiteIOSDark)
                                }
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    self.station += "(\(station))"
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
                Text("Выбор станции").font(.system(size: 17, weight: .bold))
                    .foregroundColor(.ypBlackIOSDark)
            }
        }
        .toolbarRole(.editor)
        .onChange(of: path) {
            !path.isEmpty ? station = "" : nil
        }
    }
}

//MARK: - Preview

#Preview {
    StationView(stations: ["a", "b"], station: .constant("abc"), path: .constant(NavigationPath()))
}
