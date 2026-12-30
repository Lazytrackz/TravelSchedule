//
//  carrierInfoView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 29.11.2026.
//

import SwiftUI

//MARK: - CarrierInfoView

struct CarrierInfoView: View {
    
    //MARK: - State properties
    
    @State private var isServerError: Bool = false
    
    //MARK: - ObservedObjects
    
    @ObservedObject var carrierInfoViewModel: CarrierInfoViewModel
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Body
    
    var body: some View {
        ZStack {
            if networkMonitor.isConnected && !isServerError {
                VStack {
                    HStack {
                        VStack {
                            HStack {
                                Spacer()
                                AsyncImage(url: URL(string: carrierInfoViewModel.carrierInfo.carrierLogo)){ image in
                                    image.resizable()
                                        .frame(maxWidth: 343, maxHeight: 104, alignment: .center)
                                        .aspectRatio(contentMode: .fit)
                                        .clipped()
                                }
                                placeholder: {
                                    Image(.stub)
                                        .resizable()
                                        .frame(maxWidth: 343, maxHeight: 104, alignment: .center)
                                        .aspectRatio(1, contentMode: .fill)
                                        .clipped()
                                }
                                .background(.ypGrayIOS)
                                .frame(maxWidth: 343, maxHeight: 104)
                                Spacer()
                            }
                            HStack{
                                Text(carrierInfoViewModel.carrierInfo.carrierName)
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
                                    Text(carrierInfoViewModel.carrierInfo.email)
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
                                    Text(carrierInfoViewModel.carrierInfo.phoneNumber)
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
            } else {
                VStack{
                    Spacer()
                    if !networkMonitor.isConnected {
                        InternetErrorView()
                    } else {
                        ServerErrorView()
                    }
                    Spacer()
                }
            }
        }
        .padding(.leading, 16)
        .padding(.top, 18)
        .background(.ypWhiteIOSDark)
        .task {
            await networkMonitor.isOnline()
        }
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
    CarrierInfoView(carrierInfoViewModel: CarrierInfoViewModel(carrierInfo: CarrierModel(carrierLogo: "", carrierName: "Apple", email: "", phoneNumber: "")), networkMonitor: NetworkMonitor())
}
