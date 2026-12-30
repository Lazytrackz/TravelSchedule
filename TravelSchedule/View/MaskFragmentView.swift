//
//  MaskFragmentView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 10.12.2026.
//

import SwiftUI

//MARK: - MaskFragmentView

struct MaskFragmentView: View {
    
    //MARK: - Body
    
    var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .fixedSize(horizontal: false, vertical: true)
            .frame(height: 6)
            .foregroundStyle(.ypWhiteIOS)
    }
}

//MARK: - Preview

#Preview {
    Color.pink
        .ignoresSafeArea()
        .overlay(
            HStack {
                MaskFragmentView()
                MaskFragmentView()
                MaskFragmentView()
            }
                .padding()
        )
}
