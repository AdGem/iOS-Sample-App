//
//  AdGemEvents.swift
//  AdGemSwiftUI
//
//  Copyright © AdGem. All rights reserved.
//

import Foundation
import AdGemSdk

extension Notification.Name {
  /// Posted with a short description of each AdGem event so the visible screen can show it.
  static let adGemEventReceived = Notification.Name("AdGemEventReceived")
}

// The one listener the SDK reports every event to, on the main thread. It lives as
// long as the app: the SDK holds it strongly until close().
@MainActor
final class AdGemEvents: NSObject, @preconcurrency AdGemEventListener {

  static let shared = AdGemEvents()

  func offerwallEvent(_ event: AdGemEvent) {
    let text: String
    switch event.kind {
    case .sessionFailed:
      text = "Session failed (HTTP \(event.httpStatus?.stringValue ?? "none"))"
    case .offerwallOpened:
      text = "Offerwall opened"
    case .offerwallLoaded:
      text = "Offerwall loaded \(event.count?.intValue ?? 0) offers"
    case .offerwallClosed:
      // Rewards reach your server as postbacks: refresh the player's balance from there.
      text = "Offerwall closed (\(event.reason ?? "unknown"))"
    case .offerwallFailed:
      text = "No offerwall (\(event.reason ?? "error \((event.error as NSError?)?.code ?? 0)"))"
    @unknown default:
      return
    }
    print("AdGem: \(text)")
    NotificationCenter.default.post(name: .adGemEventReceived, object: text)
  }
}
