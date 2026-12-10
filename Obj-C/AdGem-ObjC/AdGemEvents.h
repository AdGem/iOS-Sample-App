//
//  AdGemEvents.h
//  AdGem-ObjC
//
//  Copyright © AdGem LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
@import AdGemSdk;

/// Posted with a short description of each AdGem event so the visible screen can show it.
extern NSString * const AdGemEventReceivedNotification;

// The one listener the SDK reports every event to, on the main thread. It lives as
// long as the app: the SDK holds it strongly until close.
@interface AdGemEvents : NSObject <AdGemEventListener>

@property (class, nonatomic, readonly) AdGemEvents *shared;

@end
