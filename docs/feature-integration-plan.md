# iABH feature integration work plan

Target environment supplied by the device owner:
- X: 12.55
- YouTube: 21.51.1
- Runtime: jinsb 2.6.0 on iOS 27.0.1 / arm64e (reported by owner)

## X

The existing com.iabdullahhb.xadblock package is a JavaScript adaptation using TFNItemsDataViewController section-update hooks and promoted-item checks. Its selectors are not yet verified against X 12.55.

The new com.iabdullahhb.xdiagnostics package is deliberately read-only. It reports whether the classes and selectors referenced by the current X filter and the Albrhi reference are visible in the running app. It does not replace methods or hide content. Use its report before changing the filter: X 12.55 is newer than the Albrhi X build documented as tested (12.15), and class/selector names must not be assumed compatible.

After receiving a 12.55 report:
1. Verify exact method availability and signatures.
2. Adapt promoted-post filtering to the actual timeline data path.
3. Add media capture/download only after confirming the media model and file URL path.
4. Test timeline refresh, recycled cells, video viewer, quoted posts and DMs separately.

## YouTube

The currently published JavaScript package is 0.1.16 and the owner confirmed promoted feed items disappear on YouTube 21.51.1. Keep this working filter intact.

The Albrhi reference documents a native Objective-C download engine. Its direct route uses alternate InnerTube client profiles; its own measurements report that the iOS client matching YouTube 21.41.5 returned no direct URLs, while older iOS and Android VR profiles returned range-downloadable media. This is a promising route for 21.51.1, not proof it works on 21.51.1.

The Albrhi source also documents that forcing YouTube's SABR/Onesie bypass gates did not produce direct URLs and interfered with HLS delivery. Do not implement a SABR bypass based on assumption.

Integration requirement: jinsb's app tweaks are JavaScript hooks today; the downloader, background URL session, media muxing and Photos/Files handling are native components. A real port therefore needs a native module/bridge in the jinsb runtime or a separately built native component with an explicit integration path. Do not paste Objective-C into a JavaScript package or advertise a working downloader before device validation.

## Source and licensing

Albrhi is GPL-3.0 and jinsb is GPL-3.0. Any adapted implementation must retain required copyright notices, attribution and licence text, and should record the exact upstream files and changes. Prefer a measured, minimal port over importing the entire suite.