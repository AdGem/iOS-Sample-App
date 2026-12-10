//
//  ContentView.swift
//  AdGemSwiftUI
//
//  Copyright © AdGem. All rights reserved.
//

import SwiftUI
import AdGemSdk

struct ContentView: View {

  @AppStorage("coins") private var coins = 0

  var body: some View {
    VStack(spacing: 30) {
      Text("\(coins) coins")
        .frame(maxWidth: .infinity, alignment: .trailing)

      Image("diamond")
        .resizable()
        .scaledToFit()
        .padding(.horizontal, 30)

      Button {
        AdGem.showOfferwall()
      } label: {
        Text("Show Offerwall")
          .frame(maxWidth: .infinity, minHeight: 44)
          .background(Color.white)
          .foregroundColor(Color(red: 0.451, green: 0.349, blue: 0.639))
      }
      .padding(.horizontal, 30)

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
  }
}
