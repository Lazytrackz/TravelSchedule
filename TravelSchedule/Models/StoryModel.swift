//
//  StoryModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.12.2026.
//

import Foundation

//MARK: - StoryModel

struct StoryModel: Hashable, Identifiable, Sendable {
    let id = UUID()
    let title: String
    let description: String
    let storyImage: String
}
