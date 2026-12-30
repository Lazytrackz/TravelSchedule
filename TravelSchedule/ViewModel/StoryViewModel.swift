//
//  StoryViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.12.2026.
//

import Foundation
import Combine

//MARK: - StoryViewModel

@MainActor
final class StoryViewModel: ObservableObject {
    
    //MARK: - Published properties
    
    @Published var storiesCollection: [StoryCollectionModel]
    
    //MARK: - Init
    
    init() {
        let story1 = StoryCollectionModel(collectionImage: "1", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "1.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "2big")])
        
        let story2 = StoryCollectionModel(collectionImage: "2", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "2big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "2.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "3big")])
        
        let story3 = StoryCollectionModel(collectionImage: "3", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "3big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "3.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "4big")])
        
        let story4 = StoryCollectionModel(collectionImage: "4", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "4big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "4.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "5big")])
        
        let story5 = StoryCollectionModel(collectionImage: "5", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "5big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "5.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "6big")])
        
        let story6 = StoryCollectionModel(collectionImage: "6", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "6big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "6.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "7big")])
        
        let story7 = StoryCollectionModel(collectionImage: "7", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "7big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "7.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "8big")])
        
        let story8 = StoryCollectionModel(collectionImage: "8", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "8big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "8.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "9big")])
        
        let story9 = StoryCollectionModel(collectionImage: "9", title: "Text Text Text Text Text Text Text Text Text Text", isShowed: false, story: [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "9big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "9.1big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "1big")])
        
        self.storiesCollection = [story1, story2, story3, story4, story5, story6, story7, story8, story9]
    }
}
