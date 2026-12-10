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

The sample apps demonstrate how to integrate and use the AdGem SDK. Here's a basic overview of the integration process:

1. Import the AdGem SDK in your `AppDelegate`:

    ```swift
    import AdGemSdk
    ```

2. Adopt the `AdGemDelegate` protocol in your `AppDelegate`:

    ```swift
    class AppDelegate: UIResponder, UIApplicationDelegate, AdGemDelegate {
      // ...
    }
    ```

3. In `application(_:didFinishLaunchingWithOptions:)`, set the delegate and initialize the SDK
   with your App ID. `initialize` does not hit the network:

    ```swift
    AdGem.delegate = self
    AdGem.initialize(configuration: AdGemConfiguration(appId: "YOUR_APP_ID"))
    ```

4. Once the player's identity is known, build the player metadata and set the player. This
   starts the session and makes the offerwall available:

    ```swift
    let metaData = AdGemPlayerMetadata.Builder(playerId: playerId)
      .age(20)
      .gender(.male)
      .level(5)
      .build()

    AdGem.setPlayer(metaData)
    ```

5. Show the offerwall, for example from a button:

    ```swift
    AdGem.showOfferwall()
    ```

6. Implement the delegate methods you need. All of them are optional:

    ```swift
    func offerwallLoadingStarted() {
        // The offerwall started loading
    }

    func offerwallLoadingFinished() {
        // The offerwall finished loading
    }

    func offerwallLoadingFailed(error: Error) {
        // The offerwall failed to load
    }

    func offerwallRewardReceived(amount: Int) {
        // Reward the player
    }

    func offerwallClosed() {
        // The offerwall was closed
    }
    ```

### SwiftUI

A SwiftUI app keeps the same `AppDelegate` and attaches it with
`@UIApplicationDelegateAdaptor`, so the SDK is initialized and the player set at launch exactly
as above:

```swift
@main
struct MyApp: App {
  @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

  var body: some Scene {
    WindowGroup {
      ContentView()
    }
  }
}
```

Views call `AdGem.showOfferwall()` from a `Button`. The sample stores the coin balance in
`UserDefaults` and reads it with `@AppStorage`, so the balance on screen refreshes when a reward
arrives.

### Objective-C

The same API is available from Objective-C:

```objc
@import AdGemSdk;

AdGem.delegate = self;
[AdGem initializeWithConfiguration:[[AdGemConfiguration alloc] initWithAppId:@"YOUR_APP_ID"]];

AdGemPlayerMetadata *metaData = [[[[[[Builder alloc] initWithPlayerId:playerId]
    age:20]
    gender:AdGemGenderMale]
    level:5]
    build];
[AdGem setPlayer:metaData];

[AdGem showOfferwall];
```

## Upgrading from 2.x

| 2.x | 3.x |
| --- | --- |
| `AdGem.startSession(appId:usesStandardVideo:usesRewardedVideo:usesOfferwall:)` | `AdGem.initialize(configuration: AdGemConfiguration(appId:))`, then `AdGem.setPlayer(_:)` |
| `AdGem.setPlayerMetaData(metaData:)` | `AdGem.setPlayer(_:)` |
| `AdGemPlayerMetadata.Builder.initWithPlayerId(playerId:)` | `AdGemPlayerMetadata.Builder(playerId:)`; the setters drop their argument labels |
| `adGemRewardUser(amount:)` | `offerwallRewardReceived(amount:)` |
| `adGemOfferwallStartedLoading()` | `offerwallLoadingStarted()` |
| `adGemOfferwallFinishedLoading()` | `offerwallLoadingFinished()` |
| `adGemOfferwallFailedToLoad(error:)` | `offerwallLoadingFailed(error:)` |
| `adGemOfferwallClosed()` | `offerwallClosed()` |
| Standard and rewarded video, and their delegate methods | Removed |

## Features Demonstrated

- Initializing the AdGem SDK and setting the player
- Showing the offerwall
- Rewarding the player and keeping the balance on screen up to date
- The same integration in Swift (UIKit), SwiftUI and Objective-C

## Requirements

- iOS 15.0+
- Xcode 16.0+
- Swift 5.0+ (for the Swift and SwiftUI projects)

## Dependencies

The project uses Swift Package Manager for dependency management. The main dependency is:

- **AdGem SDK** — [`github.com/AdGem/ios-sdk-package`](https://github.com/AdGem/ios-sdk-package)

All three projects pin the same exact released version of the SDK, so the samples always build
against an API publishers can download. `Package.resolved` is not committed; Xcode resolves the
pinned version when you open a project.
