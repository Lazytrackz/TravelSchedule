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
    
    //MARK: - ObservedObjects
    
    @ObservedObject var scheduleViewModel: ScheduleViewModel
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            ZStack{
                RoundedRectangle(cornerRadius: 24)
                    .foregroundStyle(.ypLightGrayIOS)
                VStack {
                    HStack(spacing: 8) {
                        AsyncImage(url: URL(string: schedule.carrier.carrierLogo)){ image in
                            image.resizable()
                                .frame(maxWidth: 38, maxHeight: 38, alignment: .center)
                                .aspectRatio(1, contentMode: .fill)
                                .clipped()
                        }
                        placeholder: {
                            Image(.stub)
                                .resizable()
                                .frame(maxWidth: 38, maxHeight: 38, alignment: .center)
                                .aspectRatio(1, contentMode: .fill)
                                .clipped()
                        }
                        .background(.ypGrayIOS)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .frame(maxWidth: 38, maxHeight: 38)
                        
                        VStack(alignment: .leading) {
                            Text(schedule.carrier.carrierName)
                                .lineLimit(1)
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
    ScheduleRow(schedule: ScheduleModel(departureDate: "", departureTime: "", arrivalTime: "", transfer: "", duration: "", carrier: CarrierModel(carrierLogo: "", carrierName: "", email: "", phoneNumber: "")), scheduleViewModel: ScheduleViewModel())
}
