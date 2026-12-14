//
//  WebView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 11.12.2026.
//

import SwiftUI

//MARK: - WebView

struct WebView: View {
    
    //MARK: - State
    
    @State private var viewModel = WebViewCoordinator()
    
    //MARK: - Body
    
    var body: some View {
        ZStack {
            WebViewModel(url: URL(string: "https://yandex.ru/legal/practicum_offer"))
                .background(.ypWhiteIOSDark)
            if !WebViewCoordinator.shared.isLoading {
                ProgressView("Загрузка...")
                    .progressViewStyle(CircularProgressViewStyle(tint: .ypBlueIOS))
            }
        }
        .onDisappear() {
            WebViewCoordinator.shared.isLoading.toggle()
        }
        .background(.ypWhiteIOSDark)
    }
}

//MARK: - Preview

#Preview {
    WebView()
}
