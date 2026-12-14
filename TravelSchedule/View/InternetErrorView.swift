//
//  InternetErrorView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 28.11.2026.
//

import SwiftUI

//MARK: - InternetErrorView

struct InternetErrorView: View {
    
    //MARK: - Body
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(.noInternet)
                .scaledToFit()
            HStack {
                Spacer()
                Text("Нет интернета")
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
    InternetErrorView()
}
