// BHTwitterX: first compatibility proof-of-concept for jinsb Target Mode.
// The selector names are based on the earlier BHTwitter hook and must be verified
// against the installed X build before treating this as a working feature.

#import <UIKit/UIKit.h>

%hook THFHomeTimelineContainerViewController

- (void)_t1_showPremiumUpsellIfNeeded {
    return;
}

- (void)_t1_showPremiumUpsellIfNeededWithScribing:(BOOL)arg1 {
    return;
}

%end
