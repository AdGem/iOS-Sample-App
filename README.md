# iOS-Sample-App

[![Build/Tests](https://github.com/AdGem/iOS-Sample-App/actions/workflows/build.yml/badge.svg)](https://github.com/AdGem/iOS-Sample-App/actions/workflows/build.yml)
[![Release](https://github.com/AdGem/iOS-Sample-App/actions/workflows/release.yml/badge.svg)](https://github.com/AdGem/iOS-Sample-App/actions/workflows/release.yml)
[![semantic-release: angular](https://img.shields.io/badge/semantic--release-angular-e10079?logo=semantic-release)](https://github.com/semantic-release/semantic-release)

Sample apps demonstrating the integration and usage of the AdGem SDK for iOS.

## Project Structure

This repository contains the same integration three times:

1. **Swift (UIKit) Sample App**
   - Located in the `Swift` directory
   - Project name: `AdGemTester`

2. **SwiftUI Sample App**
   - Located in the `SwiftUI` directory
   - Project name: `AdGemSwiftUI`

3. **Objective-C Sample App**
   - Located in the `Obj-C` directory
   - Project name: `AdGem-ObjC`

## Setup Instructions

All three sample apps consume the AdGem SDK via Swift Package Manager. Xcode resolves
the package automatically on open — there is no separate install step.

1. Navigate to the app's directory (`Swift`, `SwiftUI` or `Obj-C`)
2. Open its `.xcodeproj` in Xcode
3. Wait for Xcode to resolve the Swift package dependencies
4. Build and run the project

## Basic Usage

The SDK has three calls: **configure** once at launch, **show** the offerwall for a player,
and **close** on logout. What happens arrives on one listener.

1. Write a listener: an object that lives as long as the app. The SDK holds it strongly until
   `close()` and calls it on the main thread:

    ```swift
    import AdGemSdk

    @MainActor
    final class AdGemEvents: NSObject, @preconcurrency AdGemEventListener {
        static let shared = AdGemEvents()

        func offerwallEvent(_ event: AdGemEvent) {
            switch event.kind {
            case .offerwallOpened:
                break // The wall is on screen: pause your media
            case .offerwallLoaded:
                break // The wall listed event.count offers
            case .offerwallClosed:
                break // Refresh the player's balance from your server
            case .offerwallFailed, .sessionFailed:
                print("AdGem: \(event)")
            @unknown default:
                break
            }
        }
    }
    ```

2. Configure the SDK once, at launch, in `application(_:didFinishLaunchingWithOptions:)`.
   `configure` does not hit the network:

    ```swift
    AdGem.configure(appId: "YOUR_APP_ID", listener: AdGemEvents.shared)
    ```

3. Build the player. Optionally, prepare their session as soon as you know them, so the first
   show opens faster:

    ```swift
    let player = AdGemPlayerMetadata.Builder(playerId: "player-8f3a2c")
        .age(20)
        .gender(.male)
        .level(5)
        .build()

    AdGem.prepare(player: player)
    ```

4. Show the offerwall from the screen the player is on, for example from a button. The player
   goes with every show:

    ```swift
    AdGem.showOfferwall(from: self, player: player)
    ```

5. On logout, call `AdGem.close()`. It releases the listener: configure again at the next login.

Rewards are not reported on the device: AdGem sends them to your server as
[postbacks](https://docs.adgem.com/docs/integrate/reward-mechanism/postbacks-v3), and your app
refreshes the balance from your server when the wall closes.

### SwiftUI

Configure in the `App` initializer, and show the wall with the `adgemOfferwall` modifier:

```swift
@main
struct MyApp: App {
    init() {
        AdGem.configure(appId: "YOUR_APP_ID", listener: AdGemEvents.shared)
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct RewardsView: View {
    let player: AdGemPlayerMetadata
    @State private var showingOfferwall = false

    var body: some View {
        Button("Show Offerwall") { showingOfferwall = true }
            .adgemOfferwall(isPresented: $showingOfferwall, player: player)
    }
}
```

The wall opens when the binding turns `true`, and the SDK sets it back to `false` when the
wall closes or cannot open.

### Objective-C

```objc
@import AdGemSdk;

[AdGem configureWithAppId:@"YOUR_APP_ID" listener:AdGemEvents.shared];

AdGemPlayerMetadata *player = [[[[[[AdGemPlayerMetadataBuilder alloc] initWithPlayerId:@"player-8f3a2c"]
    age:20]
    gender:AdGemGenderMale]
    level:5]
    build];
[AdGem prepareWithPlayer:player];

[AdGem showOfferwallFrom:self player:player];
```

The listener implements `- (void)offerwallEvent:(AdGemEvent *)event`; see
`Obj-C/AdGem-ObjC/AdGemEvents.m`.

## Upgrading from 3.x

Follow the [migration guide](https://docs.adgem.com/docs/resources/migrations/ios-sdk-v3-migration).
In short:

| 3.x | 4.x |
| --- | --- |
| `AdGem.initialize(configuration: AdGemConfiguration(appId:))` | `AdGem.configure(appId:listener:)` |
| `AdGem.delegate` and the `AdGemDelegate` methods | One `AdGemEventListener`, passed to `configure` |
| `AdGem.setPlayer(_:)`, once | The player passed to every `showOfferwall`; `AdGem.prepare(player:)` to warm the session |
| `AdGem.showOfferwall()` | `AdGem.showOfferwall(from:player:)`, or `.adgemOfferwall(isPresented:player:)` in SwiftUI |
| `offerwallRewardReceived(amount:)` | Removed: rewards are server postbacks |
| Objective-C `Builder` | `AdGemPlayerMetadataBuilder` |

Upgrading from 2.x? Follow the
[2.x to 3.x guide](https://docs.adgem.com/docs/resources/migrations/ios-sdk-v2-to-v3) first.

## Features Demonstrated

- Configuring the AdGem SDK with a listener
- Preparing the player's session at launch
- Showing the offerwall from UIKit, SwiftUI and Objective-C
- Reacting to the offerwall's events

## Requirements

- iOS 15.0+
- Xcode 26.0+
- Swift 5.0+ (for the Swift and SwiftUI projects)

## Dependencies

The project uses Swift Package Manager for dependency management. The main dependency is:

- **AdGem SDK** — [`github.com/AdGem/ios-sdk-package`](https://github.com/AdGem/ios-sdk-package)

All three projects pin the same exact released version of the SDK, so the samples always build
against an API publishers can download. `Package.resolved` is not committed; Xcode resolves the
pinned version when you open a project.
