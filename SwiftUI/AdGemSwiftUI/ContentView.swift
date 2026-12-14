//
//  ContentView.swift
//  AdGemSwiftUI
//
//  Copyright © AdGem. All rights reserved.
//

import SwiftUI
import AdGemSdk

struct ContentView: View {

  let player: AdGemPlayerMetadata

  @State private var showingOfferwall = false
  @State private var lastEvent = "No AdGem event yet"

  var body: some View {
    VStack(spacing: 30) {
      Text(lastEvent)
        .frame(maxWidth: .infinity, alignment: .trailing)

      Image("diamond")
        .resizable()
        .scaledToFit()
        .padding(.horizontal, 30)

      Button {
        showingOfferwall = true
      } label: {
        Text("Show Offerwall")
          .frame(maxWidth: .infinity, minHeight: 44)
          .background(Color.white)
          .foregroundColor(Color(red: 0.451, green: 0.349, blue: 0.639))
      }
      .padding(.horizontal, 30)
      // 3. Show the wall for the player while the binding is true. The SDK sets it
      //    back to false when the wall closes or cannot open.
      .adgemOfferwall(isPresented: $showingOfferwall, player: player)

      Spacer()

      Text("iOS - V\(AdGem.sdkVersion)")
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
    .foregroundColor(.white)
    .padding()
    .background(
      Image("background")
        .resizable()
        .scaledToFill()
        .ignoresSafeArea()
    )
    .onReceive(NotificationCenter.default.publisher(for: .adGemEventReceived)) { notification in
      if let text = notification.object as? String {
        lastEvent = text
      }
    }
  }
}
