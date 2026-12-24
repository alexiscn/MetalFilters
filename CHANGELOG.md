# Changelog

All notable changes to MetalFilters are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

Revival release, first maintenance round since 2020.

### Changed

- Raised the deployment target from iOS 11 to iOS 15.
- Updated MetalPetal from 1.10.1 to 1.25.2 (CocoaPods, including the
  `MetalPetal/Swift` and `MetalPetal/AppleSilicon` subspecs).
  Run `pod install` to regenerate `Podfile.lock` before building.
- Modernized photo-library authorization to use access levels and
  handle limited (`.limited`) access instead of showing an empty
  library.
- Replaced `@UIApplicationMain` with `@main`.
- Bumped the app version to 1.1 (2).

### Fixed

- `viewWillDisappear` incorrectly called `super.viewWillAppear`;
  the long-press preview gesture is now stored and removed correctly
  instead of being re-added on every appearance.
- Saving a photo now reports failure honestly instead of always
  showing "Photo Saved!"; added the missing
  `NSPhotoLibraryAddUsageDescription`.
- Removed crash-prone force unwraps for the cropped image, sampler
  images, the filter-assets bundle, the Metal device, and filter
  output images; missing assets now degrade gracefully.
- Thumbnail generation uses `UIGraphicsImageRenderer` instead of the
  deprecated `UIGraphicsBeginImageContextWithOptions`, and thumbnail
  results are published on the main queue.
- Photo-library change notifications are handled on the main queue.
- Removed the obsolete `armv7` required-device capability.

### Added

- GitHub Actions CI that builds the workspace on macOS without code
  signing.
- This changelog, `CONTRIBUTING.md`, and issue templates.
- README build instructions, filter list, and maintenance status.
