# BHTwitterX

Initial, minimal BHTwitter-to-jinsb compatibility experiment.

This folder contains one Logos hook intended to suppress two known Premium
upsell entry points in X. The class and selectors are not guaranteed to exist
in every X version; runtime validation on the user's installed X build is
required before calling this feature compatible.

## Target Mode

The jinsb app reads `Documents/target.txt` when launched without target
arguments. For the official X app, the expected values are:

```
Twitter com.atebits.Tweetie2
```

Create that text file in the jinsb app's Documents directory using a file
manager with access to the app container. Start X first, then launch jinsb.
Do not add `nopac` unless the target is confirmed to be an arm64 (non-arm64e)
process.

The first test should be performed with X and jinsb both closed/reopened and
with the ability to remove the tweak immediately if X becomes unstable.
