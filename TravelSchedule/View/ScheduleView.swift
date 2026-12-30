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

struct ScheduleView: View {
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    @State private var carrierViewModel = ScheduleViewModel()
    @State private var intervals: [(String, String)] = []
    @State private var isFiltered = false
    @State private var isTransfer = false
    @State private var carrierInfo: CarrierModel = .init(carrierLogo: "", carrierLogoLarge: "", carrierName: "", email: "", phoneNumber: "")
    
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
                        .foregroundStyle(.ypBlackIOSDark)
                        .multilineTextAlignment(.leading)
                    
                    ZStack {
                        VStack {
                            if !carrierViewModel.filteredSchedule.isEmpty {
                                List {
                                    ForEach(carrierViewModel.filteredSchedule) { result in
                                        ScheduleRow(schedule: result)
                                            .contentShape(Rectangle())
                                            .onTapGesture {
                                                carrierInfo = result.carrier
                                                path.append(CarrierViewNavigationList.carrierInfoView)
                                            }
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
                                        .foregroundStyle(.ypBlackIOSDark)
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
                                            .foregroundStyle(.ypWhiteIOS)
                                            .contentShape(Rectangle())
                                        if isFiltered {
                                            Image(.filterOn)
                                        }
                                        Spacer()
                                    }
                                    Spacer()
                                }
                                .background(.ypBlueIOS)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .frame(height: 60)
                            }
                            .padding(.bottom, 24)
                        }
                    }
                    .background(.ypWhiteIOSDark)
                    
                }
                .background(.ypWhiteIOSDark)
                .padding([.top, .horizontal], 16)
                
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
                CarrierInfoView(carrierInfo: $carrierInfo)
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
    ScheduleView(direction: .constant("dfdf"), path: .constant(NavigationPath()))
}
