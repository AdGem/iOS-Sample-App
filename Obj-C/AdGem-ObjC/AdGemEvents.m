//
//  AdGemEvents.m
//  AdGem-ObjC
//
//  Copyright © AdGem LLC. All rights reserved.
//

#import "AdGemEvents.h"

NSString * const AdGemEventReceivedNotification = @"AdGemEventReceived";

@implementation AdGemEvents

+ (AdGemEvents *)shared {
    static AdGemEvents *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        shared = [[AdGemEvents alloc] init];
    });
    return shared;
}

- (void)offerwallEvent:(AdGemEvent *)event {
    NSString *text;
    switch (event.kind) {
        case AdGemEventKindSessionFailed:
            text = [NSString stringWithFormat:@"Session failed (HTTP %@)", event.httpStatus ?: @"none"];
            break;
        case AdGemEventKindOfferwallOpened:
            text = @"Offerwall opened";
            break;
        case AdGemEventKindOfferwallLoaded:
            text = [NSString stringWithFormat:@"Offerwall loaded %ld offers", (long)event.count.integerValue];
            break;
        case AdGemEventKindOfferwallClosed:
            // Rewards reach your server as postbacks: refresh the player's balance from there.
            text = [NSString stringWithFormat:@"Offerwall closed (%@)", event.reason ?: @"unknown"];
            break;
        case AdGemEventKindOfferwallFailed:
            text = [NSString stringWithFormat:@"No offerwall (%@)",
                    event.reason ?: [NSString stringWithFormat:@"error %ld", (long)((NSError *)event.error).code]];
            break;
        default:
            return;
    }
    NSLog(@"AdGem: %@", text);
    [[NSNotificationCenter defaultCenter] postNotificationName:AdGemEventReceivedNotification object:text];
}

@end
