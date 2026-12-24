![App Logo](Assets/MetalFiltersAppLogo.png)

# MetalFilters

An iOS photo editor demo that implements Instagram-style filters with
[MetalPetal](https://github.com/MetalPetal/MetalPetal) and Metal shaders.

![](Assets/preview.gif)

## Features

- Instagram-like photo picker with limited-library access support
- 41 filters (see below), each with adjustable strength
- Adjustment tools: brightness, contrast, warmth, saturation, fade,
  highlights, shadows, vignette, sharpen, tint color, and more
- Long-press the preview to compare with the unedited photo
- Save the edited photo back to the photo library

## Filters

Normal, Clarendon, Gingham, Moon, Lark, Reyes, Juno, Slumber, Crema,
Ludwig, Aden, Perpetua, Amaro, Mayfair, Rise, Hudson, Valencia,
X-Pro II, Sierra, Willow, Lo-Fi, Earlybird, Brannan, Inkwell, Hefe,
Nashville, Sutro, Toaster, Walden, 1977, Kelvin, Stinson, Vesper,
Maven, Ginza, Skyline, Dogpatch, Brooklyn, Helena, Ashby, Charmes.

## Requirements

- iOS 15.0+
- Xcode 15 or later
- CocoaPods
- A physical iPhone is recommended: Metal rendering and photo-library
  behavior are best verified on a real device.

## Building

```sh
git clone https://github.com/alexiscn/MetalFilters.git
cd MetalFilters
pod install
open MetalFilters.xcworkspace
```

Then select the `MetalFilters` scheme and run on your device.
Always open the `.xcworkspace`, not the `.xcodeproj`, so the
MetalPetal pod is linked.

> Note: after updating the `Podfile`, run `pod install` once to
> regenerate `Podfile.lock` and the `Pods/` project before building.

## Maintenance status

This project was unmaintained from 2020 to 2026 and is now being
revived: the deployment target was raised to iOS 15, MetalPetal was
updated to 1.25.2, photo-library authorization was modernized
(including limited access), and CI builds were added. Issues and pull
requests are welcome again; please include your iOS version, device,
and steps to reproduce.

Known follow-ups being tracked:

- Verify filter color/brightness parity on device after the
  MetalPetal 1.10.1 -> 1.25.2 upgrade.
- Finish the basic-adjust filter so zero values are an identity
  transform.
- Consider migrating from CocoaPods to Swift Package Manager as a
  separate, verifiable step.

## License

MetalFilters source code is MIT-licensed; see [LICENSE](LICENSE).

Filter resources and shaders are copyright Instagram and are included
for educational/demo purposes only. Do not use them in commercial apps.
