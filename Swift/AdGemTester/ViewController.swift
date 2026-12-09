//
//  ViewController.swift
//  AdGemTester
//
//  Created by Matthew Knippen on 4/11/18.
//  Copyright © 2018 AdGem. All rights reserved.
//

import UIKit
import AdGemSdk

class ViewController: UIViewController {

    @IBOutlet weak var versionLabel: UILabel!
    @IBOutlet weak var eventLabel: UILabel!

    /// Token for the event observer, removed on deinit.
    private var eventObserver: NSObjectProtocol?

    deinit {
        if let eventObserver = eventObserver {
            NotificationCenter.default.removeObserver(eventObserver)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.versionLabel.text = "iOS - V\(AdGem.sdkVersion)"

        eventObserver = NotificationCenter.default.addObserver(
            forName: .adGemEventReceived,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            self?.eventLabel.text = notification.object as? String
        }
    }

    @IBAction func showOfferwallTapped(_ sender: Any) {
        // 3. Show the wall over this screen, for the player.
        AdGem.showOfferwall(from: self, player: AppDelegate.player)
    }
}
