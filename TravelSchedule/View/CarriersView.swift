//
//  CarriersView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 23.11.2026.
//

import SwiftUI

//MARK: - CarrierViewNavigationList

enum CarrierViewNavigationList: Hashable {
    case scheduleFilterView
    case carrierInfoView
}

//MARK: - CarriersView

struct CarriersView: View {
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    @State private var carrierViewModel = CarrierViewModel()
    @State private var intervals: [(String, String)] = []
    @State private var isFiltered = false
    @State private var isTransfer = false
    
    //MARK: - Binding properties
    
    @Binding var direction: String
    @Binding var path: NavigationPath
    
    //MARK: - Body
    
    var body: some View {
        
        ZStack {
            if !isInternetError && !isServerError {
                VStack {
                    Text(direction)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.ypBlackIOSDark)
                        .multilineTextAlignment(.leading)
                    
                    ZStack {
                        VStack {
                            if !carrierViewModel.filteredCarriers.isEmpty {
                                List {
                                    ForEach(carrierViewModel.filteredCarriers) { carrier in
                                        CarriersRow(carrier: carrier)
                                    }
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        path.append(CarrierViewNavigationList.carrierInfoView)
                                    }
                                    .listRowBackground(Color.ypWhiteIOSDark)
                                    .listRowSeparator(.hidden)
                                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                                }
                                .listStyle(.plain)
                                .scrollIndicators(.hidden)
                                .listRowSpacing(8)
                                .background(.ypWhiteIOSDark)
                            }else {
                                HStack{
                                    Spacer()
                                    Text("Вариантов нет")
                                        .font(.system(size: 24, weight: .bold))
                                        .foregroundColor(.ypBlackIOSDark)
                                    Spacer()
                                }
                                .background(.ypWhiteIOSDark)
                                .padding(.top, 237)
                                Spacer()
                            }
                        }
                        .background(.ypWhiteIOSDark)
                        VStack{
                            Spacer()
                            Button(action: {
                                intervals.removeAll()
                                isFiltered = false
                                path.append(CarrierViewNavigationList.scheduleFilterView)
                            }) {
                                VStack(){
                                    Spacer()
                                    HStack(spacing: 4){
                                        Spacer()
                                        Text("Уточнить время")
                                            .font(.system(size: 17, weight: .bold))
                                            .foregroundColor(.ypWhiteIOS)
                                            .contentShape(Rectangle())
                                        if isFiltered {
                                            Image(.filterOn)
                                        }
                                        Spacer()
                                    }
                                    Spacer()
                                }
                                .background(.ypBlueIOS)
                                .cornerRadius(16)
                                .frame(height: 60)
                            }
                            .padding(.bottom, 24)
                        }
                    }
                    .background(.ypWhiteIOSDark)
                    
                }
                .background(.ypWhiteIOSDark)
                .padding(.top, 16)
                .padding(.leading, 16)
                .padding(.trailing, 16)
                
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
        .navigationDestination(for: CarrierViewNavigationList.self) { view in
            
            switch view {
            case .scheduleFilterView:
                ScheduleFilterView(path: $path, isTransfer: $isTransfer, direction: $direction, intervals: $intervals, isFiltered: $isFiltered)
            case .carrierInfoView:
                CarrierInfoView()
            }
        }
        .navigationTitle("")
        .onAppear() {
            carrierViewModel.intervals = self.intervals
            carrierViewModel.isTransfer = self.isTransfer
        }
        
    }
}

//MARK: - Preview

#Preview {
    CarriersView(direction: .constant("dfdf"), path: .constant(NavigationPath()))
}
