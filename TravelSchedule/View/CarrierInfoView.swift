//
//  carrierInfoView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 29.11.2026.
//

import SwiftUI

//MARK: - CarrierInfoView

struct CarrierInfoView: View {
    
    //MARK: - Body
    
    var body: some View {
        VStack{
            Spacer()
            HStack{
                Spacer()
                Text("Карточка перевозчика")
                    .background(.ypWhiteIOSDark)
                Spacer()
            }
            Spacer()
        }
        .background(.ypWhiteIOSDark)
    }
}      
//MARK: - Preview

#Preview {
    CarrierInfoView()
}
