//
//  AdGemSwiftUIApp.swift
//  AdGemSwiftUI
//
//  Copyright © AdGem. All rights reserved.
//

import SwiftUI

@main
struct AdGemSwiftUIApp: App {

  @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

  var body: some Scene {
    WindowGroup {
      ContentView()
    }
  }
}
