//
//  StoryLogic.swift
//  Module5
//
//  Created by Bartlett Powell on 11/23/25.
//
import Foundation

struct StoryLogic {
    
    var currentStage: Stage = .start
    
    mutating func makeChoice(_ choice: Int) {
        if choice == 1 {
            switch currentStage {
            case .start: currentStage = .forest
            case .forest: currentStage = .deepForest
            case .deepForest: currentStage = .foundTreasure
            case .riverside: currentStage = .crossedRiver
            case .cave: currentStage = .darkTunnel
            case .darkTunnel: currentStage = .escaped
            case .crystalChamber: currentStage = .crystalPower
            default: currentStage = .start
            }
        } else {
            switch currentStage {
            case .start: currentStage = .cave
            case .forest: currentStage = .riverside
            case .riverside: currentStage = .crossedRiver
            case .cave: currentStage = .crystalChamber
            case .crystalChamber: currentStage = .crystalPower
            case .deepForest: currentStage = .wolfAttack
            case .darkTunnel: currentStage = .fallenTrap
            default: currentStage = .start
            }
        }
    }
    
    func getStoryText() -> String {
        switch currentStage {
        case .start:
            return "You stand at a crossroads in an enchanted land. Which path will you choose?"
        case .forest:
            return "The forest is dense and mysterious. You hear strange sounds. What do you do?"
        case .cave:
            return "The cave is dark and cold. You see two passages ahead."
        case .deepForest:
            return "You've reached the heart of the forest. An ancient tree stands before you with something glowing inside."
        case .riverside:
            return "You find a peaceful river with a sturdy bridge. The other side looks safe."
        case .darkTunnel:
            return "The tunnel leads deep underground. You see a faint light ahead."
        case .crystalChamber:
            return "Beautiful crystals illuminate the chamber. One crystal pulses with energy."
        case .foundTreasure:
            return "You found the legendary treasure! You WIN!"
        case .wolfAttack:
            return "A pack of wolves surrounds you! Game Over."
        case .crossedRiver:
            return "You safely crossed to a peaceful village! You WIN!"
        case .escaped:
            return "You found the exit and escaped to freedom! You WIN!"
        case .fallenTrap:
            return "You fell into a trap! Game Over."
        case .crystalPower:
            return "The crystal grants you magical powers! You WIN!"
        }
    }
    
    func getChoice1Text() -> String {
        switch currentStage {
        case .start: return "Enter the Mysterious Forest"
        case .forest: return "Follow the path deeper"
        case .cave: return "Take the narrow tunnel"
        case .deepForest: return "Reach for the glow"
        case .riverside: return "Cross the bridge"
        case .darkTunnel: return "Move toward the light"
        case .crystalChamber: return "Touch the pulsing crystal"
        default: return "Play Again"
        }
    }
    
    func getChoice2Text() -> String {
        switch currentStage {
        case .start: return "Explore the Dark Cave"
        case .forest: return "Head toward the river"
        case .cave: return "Enter the glowing chamber"
        case .deepForest: return "Wait and observe"
        case .riverside: return "Follow the river downstream"
        case .darkTunnel: return "Search the walls carefully"
        case .crystalChamber: return "Take a small crystal"
        default: return "Play Again"
        }
    }
}
