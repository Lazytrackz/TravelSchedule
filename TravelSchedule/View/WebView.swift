//
//  WebView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 11.12.2026.
//

import SwiftUI

//MARK: - WebView

struct WebView: View {
    
    //MARK: - State properties
    
    @State private var isServerError: Bool = false
    
    //MARK: - State StateObject
    
    @StateObject var webViewModel = WebViewModel()
    
    //MARK: - ObservedObjects
    
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Body
    
    var body: some View {
        ZStack {
            if networkMonitor.isConnected && !isServerError {
                WebViewService(url: URL(string: URLConstants.legalUrl), webViewModel: webViewModel)
                    .background(.ypWhiteIOSDark)
                if !webViewModel.isLoading {
                    ProgressView("Загрузка...")
                        .progressViewStyle(CircularProgressViewStyle(tint: .ypBlueIOS))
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
        .onDisappear() {
            webViewModel.isLoading.toggle()
        }
        .background(.ypWhiteIOSDark)
        .task {
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    WebView(networkMonitor: NetworkMonitor())
}
