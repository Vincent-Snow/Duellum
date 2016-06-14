//
//  VictoryViewController.swift
//  iDuel
//
//  Created by Gibson Smiley on 5/16/16.
//  Copyright © 2016 Gibson Smiley. All rights reserved.
//

import UIKit

class VictoryViewController: UIViewController {
    
    @IBOutlet weak var playAgainButton: UIButton!
    @IBOutlet weak var exitGameButton: UIButton!
    @IBOutlet weak var victoryImageView: UIImageView!
    
    var duel: Duel?
    var winner: User?
    var loser: User?
    
    // MARK: - View
    
    override func viewWillAppear(animated: Bool) {
        super.viewWillAppear(animated)
        guard let currentUser = UserController.sharedController.currentUser,
            winner = self.winner,
            loser = self.loser else { return }
        if currentUser.nickname == winner.nickname {
            self.victoryImageView.image = UIImage(named: "VICTORYViewScreen")
            self.winner = currentUser
        } else if currentUser.nickname == loser.nickname {
            self.victoryImageView.image = UIImage(named: "DEADViewScreen")
            self.loser = currentUser
        } else {
            self.victoryImageView.image = UIImage(named: "tutorial")
        }
    }
    
    override func viewWillDisappear(animated: Bool) {
        guard let duel = self.duel else { return }
        DuelController.deleteDuel(duel) { (success) in
            if success == true {
                print("Duel successfully deleted")
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        print("Memory warning on \(self)")
    }
    
    // MARK: - Methods
    
    func updateWithDuel(duel: Duel, winner: User, loser: User) {
        self.winner = winner
        self.loser = loser
        self.duel = duel
    }
    
    // MARK: - Actions
    
    @IBAction func playAgainButtonTapped(sender: AnyObject) {
        guard let currentUser = UserController.sharedController.currentUser else { return }
        if currentUser == self.loser {
            performSegueWithIdentifier("toRematch", sender: self)
        }
    }
    
    @IBAction func exitGameButtonTapped(sender: AnyObject) {
        // Delete current duel
        // Move back to set up duel view
    }
    
    // MARK: - Navigation
    
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        if segue.identifier == "toRematch" {
            guard let destinationViewController = segue.destinationViewController as? SetUpDuelViewController else { return }
            guard let loser = loser,
                    loserID = loser.id else { return }
            DuelController.createDuel(loserID, opponentID: nil) { (success, duel) in
                if success == true {
                    guard let duel = duel else { return }
                    destinationViewController.updateWithDuel(duel)
                }
            }
        }
    }
}
