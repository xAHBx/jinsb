# iABH feature integration work plan

Target environment supplied by the device owner:
- X: 12.55
- YouTube: 21.51.1
- Runtime: jinsb 2.6.0 on iOS 27.0.1 / arm64e (reported by owner)

## X

The owner supplied runtime logs from X 12.55 on jinsb 2.6.0 / iOS 27.0.1 / arm64e. The existing com.iabdullahhb.xadblock package ran successfully and logged promoted-item removals (14 in one timeline refresh, with other runs showing 2 and 7). This confirms that its current timeline hooks are active on the target build and the filter is operational in the tested session.

The detailed TFNItemsDataViewController method dump confirms these exact methods exist on X 12.55:
- setSections:restoreScrollPosition:
- updateSections:reconfigureItemIdentifiers:withRowAnimation:completion:
- tableViewCellForItem:atIndexPath:

The compact diagnostics check printed `not listed` for two selectors even though the detailed method dump lists them. Treat that compact result as a diagnostics false negative, not as evidence that the methods are absent. The four TTAStatusInline*Button classes also exist, and expose a `viewModel` property. ImmersiveCardView and ImmersiveActionsStackView were not found under those exact names. T1FleetLineHeaderController exists and exposes _t1_shouldShowFleetLine.

Next X work should preserve the working promoted-post filter and use the verified runtime method list to inspect media item models and the video viewer before adding download UI. Test timeline refresh, recycled cells, quoted posts and video viewers separately; do not hook guessed media selectors.

## YouTube

The currently published JavaScript package is 0.1.16 and the owner confirmed promoted feed items disappear on YouTube 21.51.1. Keep this working filter intact.

The Albrhi reference documents a native Objective-C download engine. Its direct route uses alternate InnerTube client profiles; its own measurements report that the iOS client matching YouTube 21.41.5 returned no direct URLs, while older iOS and Android VR profiles returned range-downloadable media. This is a promising route for 21.51.1, not proof it works on 21.51.1.

The Albrhi source also documents that forcing YouTube's SABR/Onesie bypass gates did not produce direct URLs and interfered with HLS delivery. Do not implement a SABR bypass based on assumption.

Integration requirement: jinsb's app tweaks are JavaScript hooks today; the downloader, background URL session, media muxing and Photos/Files handling are native components. A real port therefore needs a native module/bridge in the jinsb runtime or a separately built native component with an explicit integration path. Do not paste Objective-C into a JavaScript package or advertise a working downloader before device validation.

## Source and licensing

Albrhi is GPL-3.0 and jinsb is GPL-3.0. Any adapted implementation must retain required copyright notices, attribution and licence text, and should record the exact upstream files and changes. Prefer a measured, minimal port over importing the entire suite.