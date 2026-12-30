//
//  StoryCollectionModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 10.12.2026.
//

import Foundation

//MARK: - StoryCollectionModel

struct StoryCollectionModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let collectionImage: String
    let title: String
    var isShowed: Bool
    let story: [StoryModel]
}
