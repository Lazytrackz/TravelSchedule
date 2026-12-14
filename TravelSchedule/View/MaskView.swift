//
//  MaskView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 10.12.2026.
//

import SwiftUI

//MARK: - MaskView

struct MaskView: View {
    
    //MARK: - Properties
    
    let numberOfSections: Int
    
    //MARK: - Body
    
    var body: some View {
        HStack {
            ForEach(0..<numberOfSections, id: \.self) { _ in
                MaskFragmentView()
            }
        }
    }
}
