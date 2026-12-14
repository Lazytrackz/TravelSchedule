//
//  StoryView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.12.2026.
//

import SwiftUI

//MARK: - StoryView

struct StoryView: View {
    
    //MARK: - Properties
    
    let story: StoryModel
    
    //MARK: - Body
    
    var body: some View {
        ZStack{
            Image(story.storyImage)
                .resizable()
                //.scaledToFill()
            VStack {
                Spacer()
                VStack(alignment: .leading, spacing: 10) {
                    Text(story.title)
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.ypWhiteIOS)
                    Text(story.description)
                        .font(.system(size: 20, weight: .regular))
                        .foregroundStyle(.ypWhiteIOS)
                        .lineLimit(3)
                }
                .padding(.bottom, 40)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 40))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.ypBlackIOS)
    }
}

//MARK: - Preview

#Preview {
    StoryView(story: StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "2big"))
}
