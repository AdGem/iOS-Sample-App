//
//  AppDelegate.swift
//  AdGemTester
//
//  Created by Matthew Knippen on 4/11/18.
//  Copyright © 2018 AdGem. All rights reserved.
//

import UIKit
import AdGemSdk

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

  var window: UIWindow?

  /// The player every show passes to the SDK.
  static let player: AdGemPlayerMetadata = {
    // Persist a stable player id across launches. Player ids are lowercase.
    let playerId: String = {
      if let storedId = UserDefaults.standard.string(forKey: "AdGem-UserId") {
          return storedId.lowercased()
      }
      let newId = UUID().uuidString.lowercased()
      UserDefaults.standard.set(newId, forKey: "AdGem-UserId")
      return newId
    }()

    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy/MM/dd HH:mm"
    let createdAt = formatter.date(from: "2016/10/08 22:31") ?? Date()

    return AdGemPlayerMetadata.Builder(playerId: playerId)
      .age(20)
      .gender(.male)
      .level(5)
      .placement(1000)
      .isPayer(true)
      .iapTotalUsd(10.0)
      .createdAt(createdAt)
      .customField1("custom_field_1")
      .customField2("custom_field_2")
      .customField3("custom_field_3")
      .customField4("custom_field_4")
      .customField5("custom_field_5")
      .build()
  }()

  internal func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    // 1. Configure the SDK once, at launch, with the listener that hears every
    //    event. configure() does not hit the network.
    AdGem.configure(appId: "1", listener: AdGemEvents.shared)

    // 2. Once the player's identity is known, prepare their session so the first
    //    show opens faster. Every show passes the player again.
    AdGem.prepare(player: AppDelegate.player)

    return true
  }
}
