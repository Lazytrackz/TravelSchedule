//
//  ProgressBar.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 10.12.2026.
//

import SwiftUI

//MARK: - ProgressBar

struct ProgressBar: View {
    
    //MARK: - Properties
    
    let numberOfSections: Int
    let progress: CGFloat
    
    //MARK: - Body
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(width: geometry.size.width, height: .progressBarHeight)
                    .foregroundStyle(.ypWhiteIOS)
                
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(
                        width: min(
                            progress * geometry.size.width,
                            geometry.size.width
                        ),
                        height: .progressBarHeight
                    )
                    .foregroundStyle(.progressBarFill)
            }
            .mask {
                MaskView(numberOfSections: numberOfSections)
            }
        }
    }
}

//MARK: - Preview

#Preview {
    Color.white
        .ignoresSafeArea()
        .overlay(
            ProgressBar(numberOfSections: 3, progress: 0.5)
                .padding()
        )
}

//MARK: - Extension

extension CGFloat {
    static let progressBarCornerRadius: CGFloat = 6
    static let progressBarHeight: CGFloat = 6
}
