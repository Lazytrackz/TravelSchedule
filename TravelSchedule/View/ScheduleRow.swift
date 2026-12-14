//
//  CarriersRow.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import SwiftUI

//MARK: - CarriersRow

struct ScheduleRow: View {
    
    //MARK: - Public properties
    
    var schedule: ScheduleModel
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            ZStack{
                RoundedRectangle(cornerRadius: 24)
                    .foregroundStyle(.ypLightGrayIOS)
                VStack {
                    HStack(spacing: 8) {
                        Image(schedule.carrier.carrierLogo)
                        VStack(alignment: .leading) {
                            Text(schedule.carrier.carrierName)
                                .font(.system(size: 17, weight: .regular))
                                .foregroundStyle(.ypBlackIOS)
                            Text(schedule.transfer)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(.ypRedIOS)
                        }
                        Spacer()
                        Text(schedule.departureDate)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.ypBlackIOS)
                            .padding(.bottom, 27)
                    }
                    .padding(.leading, 14)
                    .padding(.trailing, 8)
                    
                    HStack {
                        Text(schedule.departureTime)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundStyle(.ypBlackIOS)
                        Spacer()
                        Image(.rectangleSeparator)
                            .resizable()
                            .scaledToFit()
                        Spacer()
                        Text(schedule.duration)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.ypBlackIOS)
                        Spacer()
                        Image(.rectangleSeparator)
                            .resizable()
                            .scaledToFit()
                        Spacer()
                        Text(schedule.arrivalTime)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundStyle(.ypBlackIOS)
                            .lineLimit(1)
                    }
                    .padding(.leading, 14)
                    .padding(.trailing, 14)
                }
            }
            .frame(height: 104)
        }
        .frame(maxWidth: .infinity)
    }
}

//MARK: - Preview

#Preview {
    ScheduleRow(schedule: ScheduleModel(departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов", carrier: CarrierModel(carrierLogo: "brandIcon1", carrierLogoLarge: "", carrierName: "РЖД", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71")))
        .padding()
}
