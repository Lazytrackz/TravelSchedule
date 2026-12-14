//
//  ServerErrorView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 28.11.2026.
//

import SwiftUI

//MARK: - ServerErrorView

struct ServerErrorView: View {
    
    //MARK: - Body
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(.serverError)
                .scaledToFit()
            HStack{
                Spacer()
                Text("Ошибка сервера")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.ypBlackIOS)
                Spacer()
            }
            Spacer()
        }
        .background(.ypWhiteIOSDark)
    }
}

//MARK: - Preview

#Preview {
    ServerErrorView()
}
