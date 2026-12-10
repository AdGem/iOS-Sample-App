//
//  ViewController.m
//  AdGem-ObjC
//
//  Created by Matthew Knippen on 2/20/19.
//  Copyright © 2019 AdGem LLC. All rights reserved.
//

#import "ViewController.h"
#import "AppDelegate.h"
#import "AdGemEvents.h"
@import AdGemSdk;

@interface ViewController ()

@property (weak, nonatomic) IBOutlet UILabel *versionLabel;
@property (weak, nonatomic) IBOutlet UILabel *eventLabel;

/// Token for the event observer, removed on dealloc.
@property (strong, nonatomic) id eventObserver;

@end

@implementation ViewController

- (void)dealloc {
    if (_eventObserver != nil) {
        [[NSNotificationCenter defaultCenter] removeObserver:_eventObserver];
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.versionLabel.text = [NSString stringWithFormat:@"iOS - V%@", AdGem.sdkVersion];

    __weak typeof(self) weakSelf = self;
    self.eventObserver = [[NSNotificationCenter defaultCenter] addObserverForName:AdGemEventReceivedNotification
                                                                          object:nil
                                                                           queue:[NSOperationQueue mainQueue]
                                                                      usingBlock:^(NSNotification * _Nonnull note) {
        weakSelf.eventLabel.text = note.object;
    }];
}

- (IBAction)showOfferwallTapped:(id)sender {
    // 3. Show the wall over this screen, for the player.
    [AdGem showOfferwallFrom:self player:AppDelegate.player];
}


@end
