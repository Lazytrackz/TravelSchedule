//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 08.12.2026.
//

import SwiftUI

//MARK: - SettingsView

struct SettingsView: View {
    
    //MARK: - State properties
    
    @State private var isServerError: Bool = false
    
    //MARK: - StateObjects
    
    @StateObject private var viewModel = SettingsViewModel()
    
    //MARK: - Binding
    
    @Binding var path: NavigationPath
    
    //MARK: - ObservedObject
    
    @ObservedObject var networkMonitor: NetworkMonitor
    
    //MARK: - Body
    
    var body: some View {
        HStack {
            if networkMonitor.isConnected && !isServerError {
                VStack() {
                    HStack{
                        Text("Темная тема")
                            .background(.ypWhiteIOSDark)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundStyle(.ypBlackIOSDark)
                        Spacer()
                        Toggle("", isOn: $viewModel.isDarkMode)
                            .onChange(of: viewModel.isDarkMode) {
                                viewModel.setMode()
                            }
                            .tint(.ypBlueIOS)
                            .padding(.trailing, 16)
                    }
                    .padding(.bottom, 38)
                    HStack{
                        Text("Пользовательское соглашение")
                            .background(.ypWhiteIOSDark)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundStyle(.ypBlackIOSDark)
                        Spacer()
                        Image(.pointerLight)
                            .padding(.trailing, 18)
                    }
                    .onTapGesture {
                        path.append(MainViewNavigationList.userAgreementView)
                    }
                    Spacer()
                    
                    HStack {
                        Text("Приложение использует API «Яндекс.Расписания»")
                            .background(.ypWhiteIOSDark)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.ypBlackIOSDark)
                    }
                    .padding(.bottom, 16)
                    HStack{
                        Text("Версия 1.0 (beta)")
                            .background(.ypWhiteIOSDark)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.ypBlackIOSDark)
                    }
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
        .padding(.top, 24)
        .padding(.bottom, 24)
        .background(.ypWhiteIOSDark)
        .onAppear() {
            viewModel.loadMode()
        }
        .task {
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    SettingsView(path: .constant(NavigationPath()), networkMonitor: NetworkMonitor())
}
