# TCSASExtPlaylet

TCSASExtPlaylet is a Swift Package Manager package for the iOS platform.

It provides the playlet (short drama) extension for TCMPP mini programs,
including the built-in `TUIDramaPlayer` UI.

## Requirements

- iOS 12.0+
- Xcode 12.0+
- Swift 5.5+

## Installation

### Swift Package Manager

1. In Xcode, select **File > Add Packages...**
2. Enter the repository URL: `https://github.com/TCMPP-Team/TCSASExtPlaylet.git`
3. Select the version rule (Up to Next Major Version is recommended)
4. Click **Add Package**

## Dependencies

This package does not declare its dependencies. You must integrate the following
by yourself, otherwise the build will fail at link time with undefined symbols:

| Dependency | How to integrate |
| --- | --- |
| [TCMPPSDK](https://github.com/TCMPP-Team/TCMPPSDK.git) | Swift Package Manager |
| [SDWebImage](https://github.com/SDWebImage/SDWebImage.git) | Swift Package Manager (5.21.2+ recommended) |
| TXLiteAVSDK_Professional | CocoaPods, or add the xcframework manually (no official SwiftPM package) |

## Setup

Add `-ObjC` to **Build Settings > Linking > Other Linker Flags** of your app target,
so that the Objective-C categories inside the static library are loaded correctly.

## Bundled libraries

`TUIPlayerCore` and `TUIPlayerShortVideo` are **statically merged into the
`TCSASExtPlaylet` binary**, so you do not need to integrate them separately.
They are internal implementation details: the public headers expose only the
`TUIDrama*` types, so you never import `TUIPlayer*` yourself.

> **Do not integrate TUIPlayerCore / TUIPlayerShortVideo again** (via CocoaPods,
> SwiftPM or manually). Their symbols already live inside this binary, and adding
> them a second time causes duplicate symbol errors at link time. If your app
> needs those SDKs independently, use the CocoaPods distribution of
> TCSASExtPlaylet instead, which keeps the three frameworks separate.

## Resources

Unlike most other TCMPP extensions, this package ships a wrapper target
(`TCSASExtPlayletWrapper`) that carries the following resource bundles, because
`binaryTarget` cannot declare resources:

- `TUIDramaPlayer.bundle` — UI images of the playlet player
- `TUIPlayerCore-Privacy.bundle` / `TUIPlayerShortVideo-Privacy.bundle` — privacy manifests
  required by App Store review

These bundles are pre-built artifacts and **must be committed to this repository**;
do not remove them or add them to `.gitignore`. When publishing a new version, copy
them from the build output of the main repository:

| Bundle | Source |
| --- | --- |
| `TUIDramaPlayer.bundle` | `Output/TCSASExtPlaylet.xcframework/TUIDramaPlayer.bundle` |
| `TUIPlayerCore-Privacy.bundle` | `Frameworks/TUIPlayerCoreSDK/SDKProduct/TUIPlayerCore.xcframework/` |
| `TUIPlayerShortVideo-Privacy.bundle` | `Frameworks/TUIPlayerShortVideoSDK/SDKProduct/TUIPlayerShortVideo.xcframework/` |

## Documentation

For detailed API documentation, please refer to the comments in the header file.

See also the [TCMPP extension modules guide](https://www.tencentcloud.com/document/product/1219/61432).
