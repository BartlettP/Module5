//
//  ViewController.swift
//  Module5
//
//  Created by Bartlett Powell on 11/23/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var storyLabel: UILabel!
    
    @IBOutlet weak var option1Button: UIButton!
    
    @IBOutlet weak var option2Button: UIButton!
    
    var storyLogic = StoryLogic()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
       
    }
    
    @IBAction func option1Tapped(_ sender: UIButton) {
        storyLogic.makeChoice(1)
        updateUI()
    }
    
    @IBAction func option2Tapped(_ sender: UIButton) {
        storyLogic.makeChoice(2)
        updateUI()
    }
    
    func updateUI() {
        storyLabel.text = storyLogic.getStoryText()
        option1Button.setTitle(storyLogic.getChoice1Text(), for: .normal)
        option2Button.setTitle(storyLogic.getChoice2Text(), for: .normal)
    }
    
}
