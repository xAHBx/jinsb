# iABH TikTok — development status

Target under test:
- App: `com.zhiliaoapp.musically`
- TikTok version: `48.3.0`
- Runtime: Jinsb 2.6.0
- Device OS: iOS 27.0.1 (arm64e)

## Verified on device

- Jinsb injects into TikTok and starts the iABH TikTok script.
- Runtime class lookup finds `AWEAwemeModel` and `AWEFeedAdController`.
- `AWEAwemeModel` reports these selectors: `isAds`, `isAdsOrPseudoAds`, `isSoftAds`, `isCPCAd`, `isNoAccountAd`, `isBiddingAdVideo`, and `isDouPlusVideo`.
- `isAd`, `isPseudoAd`, `isContextualAd`, and `isAuthAuctionAdVideo` report unavailable/false in the tested runtime.
- The initializer observer attaches, but no model samples are emitted in the captured sessions.
- `AWEFeedAdController` exists, but `insertAdToDatasourceAtIndex:` is not available on that class in the tested runtime.

## Current limitation

The current package is a diagnostic build. It does **not** remove feed items. Selector names found in a third-party binary's string table are not proof that those selectors are called on the current TikTok version, nor do they identify the correct feed data-source owner.

## Next implementation requirement

Before enabling removal, identify the actual feed data-source class and the method receiving/inserting feed items on TikTok 48.3.0. Then log the item class and ad flags for a small sample, verify ordinary videos remain untouched, and only then add a preference-controlled filter.

## Safety and compatibility

Do not change the iABH X or iABH YouTube packages as part of TikTok work. Do not advertise TikTok ad removal as working until it has been verified on-device.
