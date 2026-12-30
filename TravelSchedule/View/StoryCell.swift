//
//  StoryCell.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.12.2026.
//

import SwiftUI

//MARK: - StoryCell

struct StoryCell: View {
    
    //MARK: - Properties
    
    var storyCollectionModel: StoryCollectionModel
    
    //MARK: - Body
    
    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                Image(storyCollectionModel.collectionImage)
                    .resizable()
                    .scaledToFill()
                HStack {
                    Text(storyCollectionModel.title)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.ypWhiteIOS)
                }
                .padding(.top, 83)
                .padding(.leading, 8)
                .padding(.trailing, 8)
                .padding(.bottom, 12)
            }
            .overlay(!storyCollectionModel.isShowed ?
                     RoundedRectangle(cornerRadius: 16)
                .stroke(.ypBlueIOS, lineWidth: 8) : nil
            )
        }
        .frame(width: 92, height: 140)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .opacity(storyCollectionModel.isShowed ? 0.5 : 1)
    }
}

//MARK: - Preview

#Preview {
    StoryCell(storyCollectionModel: StoryCollectionModel(collectionImage: "5", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "5big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "6big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "7big")]))
}
