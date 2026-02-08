//
//  StoryNode.swift
//  adventure game
//
//  Created by Chester Davidson on 2/8/26.
//

import Foundation

struct StoryNode {
    let id: String
    let text: String
    let choices: [Choice]
    let reward: Reward?
    let ending: EndingType?
}
