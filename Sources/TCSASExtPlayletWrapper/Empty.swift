// Copyright (c) 2025 Tencent. All rights reserved.
//
// 占位文件。
// TCSASExtPlayletWrapper 是一个「只带资源」的 target，本身没有业务代码，
// 但 SwiftPM 要求每个非 binaryTarget 至少有一个源文件才会识别该 target，
// 因此保留此文件，请勿删除。
//
// 实际代码在 TCSASExtPlaylet.xcframework 内；
// 本 target 的作用是携带 TUIDramaPlayer.bundle 与两个隐私清单 bundle，
// 因为 binaryTarget 无法声明 resources。
