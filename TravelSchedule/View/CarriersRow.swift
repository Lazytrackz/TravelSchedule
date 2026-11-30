//
//  CarriersRow.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 24.11.2026.
//

import SwiftUI

//MARK: - CarriersRow

struct CarriersRow: View {
    
    //MARK: - Public properties
    
    var carrier: CarrierModel
    
    //MARK: - Body
    
    var body: some View {
            VStack{
                    ZStack{
                        RoundedRectangle(cornerRadius: 24)
                            .foregroundColor(.ypLightGrayIOS)
                        VStack {
                            HStack(spacing: 8) {
                                Image(carrier.carrierLogo)
                                VStack(alignment: .leading) {
                                    Text(carrier.carrierName)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.ypBlackIOS)
                                    Text(carrier.transfer)
                                        .font(.system(size: 12, weight: .regular))
                                        .foregroundColor(.ypRedIOS)
                                }
                                Spacer()
                                Text(carrier.departureDate)
                                    .font(.system(size: 12, weight: .regular))
                                    .foregroundColor(.ypBlackIOS)
                                    .padding(.bottom, 27)
                            }
                            .padding(.leading, 14)
                            .padding(.trailing, 8)
                            
                            HStack {
                                Text(carrier.departureTime)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.ypBlackIOS)
                                Spacer()
                                Image(.rectangleSeparator)
                                    .resizable()
                                    .scaledToFit()
                                Spacer()
                                Text(carrier.duration)
                                    .font(.system(size: 12, weight: .regular))
                                    .foregroundColor(.ypBlackIOS)
                                Spacer()
                                Image(.rectangleSeparator)
                                    .resizable()
                                    .scaledToFit()
                                Spacer()
                                Text(carrier.arrivalTime)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.ypBlackIOS)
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
    CarriersRow(carrier: CarrierModel(carrierLogo: "brandIcon1", carrierName: "РЖД", departureDate: "14 января", departureTime: "22:30", arrivalTime: "08:15", transfer: "С пересадкой в Костроме", duration: "20 часов"))
        .padding()
}
