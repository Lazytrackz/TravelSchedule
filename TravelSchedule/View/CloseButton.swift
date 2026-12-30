//
//  CloseButton.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 10.12.2026.
//

import SwiftUI

//MARK: - CloseButton

struct CloseButton: View {
    
    //MARK: - Properties
    
    let action: () -> Void
    
    //MARK: - Body
    
    var body: some View {
        Button("", image: .close) {
            action()
        }
    }
}
