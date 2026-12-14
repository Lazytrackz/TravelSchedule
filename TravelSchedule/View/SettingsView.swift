//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 08.12.2026.
//

import SwiftUI

//MARK: - SettingsView

struct SettingsView: View {
    
    //MARK: - State
    
    @State private var isDarkMode = false
    
    //MARK: - Binding
    
    @Binding var path: NavigationPath
    
    //MARK: - Body
    
    var body: some View {
        VStack() {
            HStack{
                Text("Темная тема")
                    .background(.ypWhiteIOSDark)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundStyle(.ypBlackIOSDark)
                Spacer()
                Toggle("", isOn: $isDarkMode)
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
        .padding(.leading, 16)
        .padding(.top, 24)
        .padding(.bottom, 24)
        .background(.ypWhiteIOSDark)
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

//MARK: - Preview

#Preview {
    SettingsView(path: .constant(NavigationPath()))
}
