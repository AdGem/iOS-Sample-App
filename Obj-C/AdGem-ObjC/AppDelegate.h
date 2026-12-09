//
//  AppDelegate.h
//  AdGem-ObjC
//
//  Created by Matthew Knippen on 2/20/19.
//  Copyright © 2019 AdGem LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class AdGemPlayerMetadata;

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (strong, nonatomic) UIWindow *window;

/// The player every show passes to the SDK.
@property (class, nonatomic, readonly) AdGemPlayerMetadata *player;

@end
