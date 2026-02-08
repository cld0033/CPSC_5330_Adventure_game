//
//  ViewController.swift
//  adventure game
//
//  Created by Chester Davidson on 2/8/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var background: UIImageView!
    
    @IBOutlet weak var storyLabel: UILabel!
    
    @IBOutlet weak var optionOne: UIButton!
    
    @IBOutlet weak var optionTwo: UIButton!
    
    @IBOutlet weak var rewardImage: UIImageView!
    
    @IBOutlet weak var rewardLabel: UILabel!
    
    @IBOutlet weak var resetButton: UIButton!
    
    var game = StoryGame()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        optionOne.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        optionTwo.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        rewardLabel.isHidden = true
        updateUI()
        
    }

    
    @IBAction func choiceSubmitted(_ sender: UIButton) {
        let choices = game.currentNode.choices
        var selectedChoice: Choice?

        if sender == optionOne, choices.count > 0 {
            selectedChoice = choices[0]
        } else if sender == optionTwo, choices.count > 1 {
            selectedChoice = choices[1]
        }

        guard let choice = selectedChoice else { return }

        game.choose(choice)

        updateUI()
    }



    
    func updateUI() {
        // Update story text
        storyLabel.text = game.currentNode.text

        let choices = game.currentNode.choices

        // Option One
        if choices.count > 0 {
            optionOne.setTitle(choices[0].text, for: .normal)
            optionOne.isHidden = false
        } else {
            optionOne.isHidden = true
        }

        // Option Two
        if choices.count > 1 {
            optionTwo.setTitle(choices[1].text, for: .normal)
            optionTwo.isHidden = false
        } else {
            optionTwo.isHidden = true
        }

        // Check for game ending
        if game.hasEnded {
            optionOne.isHidden = true
            optionTwo.isHidden = true

            if game.didWin {
                showVictoryScreen(reward: game.reward)
            } else {
                showGameOverScreen()
            }
        }
    }


    
    func showVictoryScreen(reward: Reward?) {
        guard let reward = reward else {
            rewardImage.image = nil
            rewardLabel.isHidden = true
            return
        }
        rewardImage.image = UIImage(named: reward.name)
        rewardLabel.isHidden = false
        rewardLabel.text = reward.name
    }

    
    func showGameOverScreen(reason: String? = nil) {
        // Hide the reward image
        rewardImage.image = nil
        
        // Show the game over message
        rewardLabel.isHidden = false
        rewardLabel.text = reason ?? "Game Over"
        
        // Hide choice buttons so player cannot continue
        optionOne.isHidden = true
        optionTwo.isHidden = true
        
        
    }

    
    
    @IBAction func restartGameTapped(_ sender: UIButton) {
        //resets the game
        rewardImage.isHidden = true
        rewardLabel.isHidden = true
        game = StoryGame(startNodeID: "intro")
        updateUI()
    }
    
}

