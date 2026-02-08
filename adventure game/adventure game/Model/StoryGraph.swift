//
//  StoryGraph.swift
//  adventure game
//
//  Created by Chester Davidson on 2/8/26.
//

import Foundation

let storyNodes: [String: StoryNode] = [
    // INTRO
    "intro" : StoryNode(
        id: "intro",        
        text: "You wake up in a cave, unsure how long you've been unconscious",
        choices: [
            Choice(text: "venture into the woods", nextNodeID: "woods_1"),
            Choice(text: "Delve deeper into the cave", nextNodeID: "cave_1")
        ],
        reward: nil,
        ending: nil
    ),
    
    //woods - level 1
    
    "woods_1": StoryNode(
        id: "woods_1",
        text: "The trees sway without wind. A narrow trail splits ahead.",
        choices: [
            Choice(text:"Follow the glowing trail", nextNodeID: "woods_2A"),
            Choice(text:"Hide and observe the shadows", nextNodeID: "woods_2B")
                         ],
        reward: nil,
        ending: nil
    ),
    
    // woods - endings
    "woods_2A": StoryNode(
        id: "woods_2A",
        text: "The trail leads to a clearing lit by floating fireflies, you find a ring at the center of the clearing.",
        choices: [],
        reward: Reward(
            name: "Forest Charm",
            description: "Reveals hidden paths"
        ),
        ending: .win
    ),
    
    "woods_2B": StoryNode(
        id: "woods_2B",
        text: "The ritualists notice you. The forest closes in, trapping you forever",
        choices: [],
        reward: nil,
        ending: .lose
    ),
    
    // Cave Path
    
    // Level 1
    
    "cave_1": StoryNode(
        id: "cave_1",
        text: "The cave narrows. Blue crystals glow faintly along the walls.",
        choices: [
            Choice(text: "Mine the crystals", nextNodeID: "cave_2A"),
            Choice(text: "Follow the echoing sound", nextNodeID: "cave_2B")
        ],
        reward: nil,
        ending: nil
    ),
    
    // Level 2-A
    "cave_2A": StoryNode(
        id: "cave_2A",
        text: "The cave collapses as you pry the crystal loose",
        choices: [],
        reward: nil,
        ending: .lose
    ),
    
    "cave_2B": StoryNode(
        id: "cave_2B",
        text: "A hidden pool reflects strange stars. Knowledge floods your mind.",
        choices: [],
        reward: Reward(
            name: "White Lotus",
            description: "Reveals future choices"
        ),
        ending: .win
    )
]
