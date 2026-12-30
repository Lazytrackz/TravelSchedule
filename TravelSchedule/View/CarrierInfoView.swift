//
//  carrierInfoView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 29.11.2026.
//

import SwiftUI

//MARK: - CarrierInfoView

struct CarrierInfoView: View {
    
    //MARK: - Binding
    
    @Binding var carrierInfo: CarrierModel
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            HStack {
                VStack {
                    HStack {
                        Spacer()
                        Image(carrierInfo.carrierLogoLarge)
                            .resizable()
                            .frame(width: 343, height: 104)
                        Spacer()
                    }
                    HStack{
                        Text(carrierInfo.carrierName)
                            .background(.ypWhiteIOSDark)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.ypBlackIOSDark)
                        Spacer()
                    }
                    .padding(.bottom, 16)
                    HStack{
                        VStack(alignment: .leading){
                            Text("E-mail")
                                .background(.ypWhiteIOSDark)
                                .font(.system(size: 17, weight: .regular))
                                .foregroundStyle(.ypBlackIOSDark)
                            Text(carrierInfo.email)
                                .background(.ypWhiteIOSDark)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(.ypBlueIOS)
                        }
                        Spacer()
                    }
                    .padding(.bottom, 16)
                    HStack{
                        VStack(alignment: .leading){
                            Text("Телефон")
                                .background(.ypWhiteIOSDark)
                                .font(.system(size: 17, weight: .regular))
                                .foregroundStyle(.ypBlackIOSDark)
                            Text(carrierInfo.phoneNumber)
                                .background(.ypWhiteIOSDark)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(.ypBlueIOS)
                        }
                        Spacer()
                    }
                }
                Spacer()
            }
            Spacer()
        }
        .padding(.leading, 16)
        .padding(.top, 18)
        .background(.ypWhiteIOSDark)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Информация о перевозчике").font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.ypBlackIOSDark)
            }
        }
    }
}

//MARK: - Preview

#Preview {
    CarrierInfoView(carrierInfo: .constant( CarrierModel(carrierLogo: "brandIcon1", carrierLogoLarge: "brandIcon1Large", carrierName: "РЖД", email: "i.lozgkina@yandex.ru", phoneNumber: "+7 (904) 329-27-71")))
}
