//
//  AppDelegate.m
//  AdGem-ObjC
//
//  Created by Matthew Knippen on 2/20/19.
//  Copyright © 2019 AdGem LLC. All rights reserved.
//

#import "AppDelegate.h"
#import "AdGemEvents.h"
@import AdGemSdk;

@implementation AppDelegate

+ (AdGemPlayerMetadata *)player {
    static AdGemPlayerMetadata *player;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        // Persist a stable player id across launches. Player ids are lowercase.
        NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
        NSString *playerId = [defaults stringForKey:@"AdGem-UserId"].lowercaseString;
        if (playerId == nil) {
            playerId = [[NSUUID UUID] UUIDString].lowercaseString;
            [defaults setObject:playerId forKey:@"AdGem-UserId"];
        }

        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        formatter.dateFormat = @"yyyy/MM/dd HH:mm";
        NSDate *createdAt = [formatter dateFromString:@"2016/10/08 22:31"];

        player = [[[[[[[[[[[[[[[AdGemPlayerMetadataBuilder alloc] initWithPlayerId:playerId]
            age:20]
            gender:AdGemGenderMale]
            level:5]
            placement:1000]
            isPayer:YES]
            iapTotalUsd:10.0]
            createdAt:createdAt]
            customField1:@"custom_field_1"]
            customField2:@"custom_field_2"]
            customField3:@"custom_field_3"]
            customField4:@"custom_field_4"]
            customField5:@"custom_field_5"]
            build];
    });
    return player;
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // 1. Configure the SDK once, at launch, with the listener that hears every
    //    event. configure does not hit the network.
    [AdGem configureWithAppId:@"1" listener:AdGemEvents.shared];

    // 2. Once the player's identity is known, prepare their session so the first
    //    show opens faster. Every show passes the player again.
    [AdGem prepareWithPlayer:AppDelegate.player];

    return YES;
}

@end
