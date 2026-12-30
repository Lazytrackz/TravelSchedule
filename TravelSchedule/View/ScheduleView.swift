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
    @State private var isFiltered = false
    
    //MARK: - StateObjects
    
    @StateObject private var carrierInfoViewModel: CarrierInfoViewModel = CarrierInfoViewModel(carrierInfo: CarrierModel(carrierLogo: "", carrierName: "", email: "", phoneNumber: ""))
    
    //MARK: - ObservedObjects
    
    @ObservedObject var scheduleViewModel: ScheduleViewModel
    @ObservedObject var scheduleFilterViewModel: ScheduleFilterViewModel
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Binding properties
    
    @Binding var direction: String
    @Binding var path: NavigationPath
    
    //MARK: - Body
    
    var body: some View {
        ZStack {
            if networkMonitor.isConnected && !scheduleViewModel.isServerError {
                VStack {
                    Text(direction)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.ypBlackIOSDark)
                        .multilineTextAlignment(.leading)
                    
                    ZStack {
                        VStack {
                            if !scheduleViewModel.filteredSchedule.isEmpty {
                                List {
                                    ForEach(scheduleViewModel.filteredSchedule) { result in
                                        ScheduleRow(schedule: result, scheduleViewModel: scheduleViewModel)
                                            .contentShape(Rectangle())
                                            .onTapGesture {
                                                carrierInfoViewModel.carrierInfo = result.carrier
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
                                scheduleViewModel.intervals.removeAll()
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
                    .opacity(scheduleViewModel.isLoading ? 0 : 1)
                }
                .background(.ypWhiteIOSDark)
                .padding([.top, .horizontal], 16)
                ProgressView("Загрузка...")
                    .progressViewStyle(CircularProgressViewStyle(tint: .ypBlueIOS))
                    .opacity(scheduleViewModel.isLoading ? 1 : 0)
            } else {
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
        .background(.ypWhiteIOSDark)
        .navigationDestination(for: CarrierViewNavigationList.self) { view in
            switch view {
            case .scheduleFilterView:
                ScheduleFilterView(scheduleFilterViewModel: scheduleFilterViewModel, scheduleViewModel: scheduleViewModel, networkMonitor: networkMonitor, path: $path, isFiltered: $isFiltered)
            case .carrierInfoView:
                CarrierInfoView(carrierInfoViewModel: carrierInfoViewModel, networkMonitor: networkMonitor)
            }
        }
        .navigationTitle("")
        .task {
            if scheduleViewModel.isLoading {
                scheduleViewModel.schedule.removeAll()
                scheduleViewModel.fetchSearch()
            }
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    ScheduleView(scheduleViewModel: ScheduleViewModel(), scheduleFilterViewModel: ScheduleFilterViewModel(), networkMonitor: NetworkMonitor(), direction: .constant(""), path: .constant(NavigationPath()))
}
