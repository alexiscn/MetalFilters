# Contributing to MetalFilters

Thanks for helping revive MetalFilters. The project was unmaintained
for several years, so clear, small, verifiable changes are especially
welcome.

## Getting set up

- iOS 15.0+, Xcode 15 or later, CocoaPods.
- Run `pod install`, then open `MetalFilters.xcworkspace`.
- A physical iPhone is recommended for verifying Metal rendering and
  photo-library behavior; the simulator cannot fully validate either.

## Reporting issues

Please use the issue templates and include:

- iOS version and device model
- Xcode version, if it is a build problem
- Steps to reproduce, expected result, and actual result
- A screenshot or screen recording for filter/color problems, ideally
  comparing the original photo with the filtered result at strength 1.0
  and at adjustment values of 0

## Pull requests

- Keep each PR focused on one change (a fix, a filter, a build update).
- Describe how you verified the change. "Builds in CI" plus "ran on
  device X with iOS Y" is ideal for rendering changes.
- For shader or color changes, include before/after screenshots.
- Do not commit `Pods/` changes or a regenerated `Podfile.lock` unless
  the PR is specifically a dependency update.
- Note that filter resources and shaders are copyright Instagram and
  are for educational/demo use only; do not add assets you do not have
  the rights to redistribute.
