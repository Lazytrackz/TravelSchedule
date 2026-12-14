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
    @State private var isMorningCheck = false
    @State private var isDayCheck = false
    @State private var isEveningCheck = false
    @State private var isNightCheck = false
    @State private var isButtonShow = false
    @State private var carrierViewModel = ScheduleViewModel()
    
    //MARK: - Binding properties
    
    @Binding var path: NavigationPath
    @Binding var isTransfer: Bool
    @Binding var direction: String
    @Binding var intervals: [(String, String)]
    @Binding var isFiltered: Bool
    
    //MARK: - Private properties
    
    private var isChecked: Bool {(!isTransfer || isTransfer) && (isMorningCheck || isDayCheck || isEveningCheck || isNightCheck)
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
                                    Image(isMorningCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isMorningCheck.toggle()
                                        }
                                }else {
                                    Image(isMorningCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isMorningCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("День \(DepartureTimeFrom.day) - \(DepartureTimeTo.day)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(isDayCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isDayCheck.toggle()
                                        }
                                }else {
                                    Image(isDayCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isDayCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Вечер \(DepartureTimeFrom.evening) - \(DepartureTimeTo.evening)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(isEveningCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isEveningCheck.toggle()
                                        }
                                }else {
                                    Image(isEveningCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isEveningCheck.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Ночь \(DepartureTimeFrom.night) - \(DepartureTimeTo.night)")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.ypBlackIOSDark)
                                Spacer()
                                if colorScheme == .light {
                                    Image(isNightCheck ? .markedCheckboxLight : .emptyCheckboxLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isNightCheck.toggle()
                                        }
                                }else {
                                    Image(isNightCheck ? .markedCheckboxDark : .emptyCheckboxDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isNightCheck.toggle()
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
                                    Image(isTransfer ? .markedCheckpointLight : .emptyCheckpointLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isTransfer.toggle()
                                        }
                                }else {
                                    Image(isTransfer ? .markedCheckpointDark : .emptyCheckpointDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isTransfer.toggle()
                                        }
                                }
                            }
                            HStack(){
                                Text("Нет")
                                    .font(.system(size: 17, weight: .regular))
                                Spacer()
                                if colorScheme == .light {
                                    Image(!isTransfer ? .markedCheckpointLight : .emptyCheckpointLight)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isTransfer.toggle()
                                        }
                                }else {
                                    Image(!isTransfer ? .markedCheckpointDark : .emptyCheckpointDark)
                                        .scaledToFit()
                                        .onTapGesture {
                                            isTransfer.toggle()
                                        }
                                }
                            }
                            Spacer()
                        }
                    }
                    if isChecked {
                        Button(action: {
                            checkIntervals()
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
    }
    
    //MARK: - Private methods
    
    private func checkIntervals() {
        intervals.removeAll()
        if isMorningCheck {
            intervals.append((DepartureTimeFrom.morning, DepartureTimeTo.morning))
        }
        if isDayCheck {
            intervals.append((DepartureTimeFrom.day, DepartureTimeTo.day))
        }
        if isEveningCheck {
            intervals.append((DepartureTimeFrom.evening, DepartureTimeTo.evening))
        }
        if isNightCheck {
            intervals.append((DepartureTimeFrom.night, DepartureTimeTo.night))
        }
    }
}

//MARK: - Preview

#Preview {
    ScheduleFilterView(path: .constant(NavigationPath()), isTransfer: .constant(true), direction: .constant("abc"), intervals: .constant([("a", "b")]), isFiltered: .constant(true))
}
