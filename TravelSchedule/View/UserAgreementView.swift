//
//  UserAgreementView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.12.2026.
//

import SwiftUI
import WebKit

//MARK: - UserAgreementView

struct UserAgreementView: View {
    
    //MARK: - State properties
    
    @State private var isServerError: Bool = false
    
    //MARK: - ObservedObjects
    
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Body
    
    var body: some View {
        VStack {
            WebView(networkMonitor: networkMonitor)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Пользовательское соглашение").font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.ypBlackIOSDark)
            }
        }
    }
}

//MARK: - Preview

#Preview {
    UserAgreementView(networkMonitor: NetworkMonitor())
}
