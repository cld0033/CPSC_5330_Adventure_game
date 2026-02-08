//
//  GameLogic.swift
//  adventure game
//
//  Created by Chester Davidson on 2/8/26.
//

import Foundation

class StoryGame {
    private(set) var currentNode: StoryNode
    
    init(startNodeID: String = "intro") {
        currentNode = storyNodes[startNodeID]!
    }
    
    func choose (_ choice: Choice) {
        if let nextNode = storyNodes[choice.nextNodeID] {
            currentNode = nextNode
        }
    }
    
    var hasEnded: Bool { currentNode.ending != nil }
    var didWin: Bool { currentNode.ending == .win }
    var reward: Reward? { currentNode.reward }
}
