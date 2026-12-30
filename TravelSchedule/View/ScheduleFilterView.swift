//
//  ScheduleFilterView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import SwiftUI

//MARK: - DepartureTimeFrom

enum DepartureTimeFrom: Hashable {
    static let morning = "06:00"
    static let day = "12:00"
    static let evening = "18:00"
    static let night = "00:00"
}

//MARK: - DepartureTimeTo

enum DepartureTimeTo: Hashable {
    static let morning = "12:00"
    static let day = "18:00"
    static let evening = "00:00"
    static let night = "06:00"
}

//MARK: - ScheduleFilterView

struct ScheduleFilterView: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    
    //MARK: - ObservedObjects
    
    @ObservedObject var scheduleFilterViewModel: ScheduleFilterViewModel
    @ObservedObject var scheduleViewModel: ScheduleViewModel
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Binding properties
    
    @Binding var path: NavigationPath
    @Binding var isFiltered: Bool
    
    //MARK: - Private properties
    
    private var isChecked: Bool {(!scheduleFilterViewModel.isTransfer || scheduleFilterViewModel.isTransfer) && (scheduleFilterViewModel.isMorningCheck || scheduleFilterViewModel.isDayCheck || scheduleFilterViewModel.isEveningCheck || scheduleFilterViewModel.isNightCheck)
    }
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            if !isInternetError && !isServerError {
                VStack{
                    VStack{
                        HStack(){
                            Text("Время отправления")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(.ypBlackIOSDark)
                            Spacer()
                        }
                        .padding(.bottom, 35)
                        VStack(spacing: 38) {
                            HStack(){
                                Text("Утро \(DepartureTimeFrom.morning) - \(DepartureTimeTo.morning)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(scheduleFilterViewModel.isMorningCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isMorningCheck.toggle()
                                        }
                                }else {
                                    Image(scheduleFilterViewModel.isMorningCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isMorningCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("День \(DepartureTimeFrom.day) - \(DepartureTimeTo.day)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(scheduleFilterViewModel.isDayCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isDayCheck.toggle()
                                        }
                                }else {
                                    Image(scheduleFilterViewModel.isDayCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isDayCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Вечер \(DepartureTimeFrom.evening) - \(DepartureTimeTo.evening)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(scheduleFilterViewModel.isEveningCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isEveningCheck.toggle()
                                        }
                                }else {
                                    Image(scheduleFilterViewModel.isEveningCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isEveningCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Ночь \(DepartureTimeFrom.night) - \(DepartureTimeTo.night)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(scheduleFilterViewModel.isNightCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isNightCheck.toggle()
                                        }
                                }else {
                                    Image(scheduleFilterViewModel.isNightCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isNightCheck.toggle()
                                        }
                                }
                            }
                            .padding(.bottom, 35)
                        }
                        Spacer()
                        HStack(){
                            Text("Показывать варианты с пересадками")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(.ypBlackIOSDark)
                            Spacer()
                        }
                        .padding(.bottom, 35)
                        Spacer()
                        VStack(spacing: 38) {
                            HStack(){
                                Text("Да")
                                    .font(.system(size: 17, weight: .regular))
                                Spacer()
                                if colorScheme == .light {
                                    Image(scheduleFilterViewModel.isTransfer ? .markedCheckpointLight : .emptyCheckpointLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isTransfer.toggle()
                                        }
                                }else {
                                    Image(scheduleFilterViewModel.isTransfer ? .markedCheckpointDark : .emptyCheckpointDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isTransfer.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Нет")
                                    .font(.system(size: 17, weight: .regular))
                                Spacer()
                                if colorScheme == .light {
                                    Image(!scheduleFilterViewModel.isTransfer ? .markedCheckpointLight : .emptyCheckpointLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isTransfer.toggle()
                                        }
                                }else {
                                    Image(!scheduleFilterViewModel.isTransfer ? .markedCheckpointDark : .emptyCheckpointDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            scheduleFilterViewModel.isTransfer.toggle()
                                        }
                                }
                            }
                            Spacer()
                        }
                    }
                    if isChecked {
                        Button(action: {
                            scheduleFilterViewModel.checkIntervals()
                            scheduleViewModel.isTransfer = scheduleFilterViewModel.isTransfer
                            scheduleViewModel.intervals = scheduleFilterViewModel.intervals
                            isFiltered = true
                            path.removeLast()
                        }) {
                            Text("Применить")
                                .frame(width: 343, height: 60)
                                .font(.system(size: 17, weight: .bold))
                                .foregroundStyle(.ypWhiteIOS)
                                .background(.ypBlueIOS)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .contentShape(Rectangle())
                        }
                        .padding(.bottom, 24)
                    }
                }
                .background(.ypWhiteIOSDark)
                .frame(maxWidth: .infinity)
                .navigationTitle("")
                .padding(.leading, 16)
                .padding(.trailing, 20)
                .padding(.top, 16)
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
        
        .onAppear() {
            scheduleFilterViewModel.resetFilter()
        }
        
        .task {
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    ScheduleFilterView(scheduleFilterViewModel: ScheduleFilterViewModel(), scheduleViewModel: ScheduleViewModel(), networkMonitor: NetworkMonitor(), path: .constant(NavigationPath()), isFiltered: .constant(false))
}
