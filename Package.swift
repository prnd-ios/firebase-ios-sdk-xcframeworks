// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Firebase",
  platforms: [.iOS(.v15)],
  products: [
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
    ),
    .library(
      name: "FirebaseAppCheck",
      targets: ["FirebaseAppCheckTarget"]
    ),
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebaseMessaging",
      targets: ["FirebaseMessagingTarget"]
    ),
    .library(
      name: "FirebasePerformance",
      targets: ["FirebasePerformanceTarget"]
    ),
    .library(
      name: "FirebaseRemoteConfig",
      targets: ["FirebaseRemoteConfigTarget"]
    )
  ],
  dependencies: [
  ],
  targets: [
    .target(
      name: "Firebase",
      publicHeadersPath: "./"
    ),
    .target(
      name: "FirebaseAnalyticsTarget",
      dependencies: [
        "Firebase",
        "_FBLPromises",
        "_FirebaseAnalytics",
        "_FirebaseCore",
        "_FirebaseCoreInternal",
        "_FirebaseInstallations",
        .target(name: "_GoogleAdsOnDeviceConversion", condition: .when(platforms: [.iOS])),
        "_GoogleAppMeasurement",
        "_GoogleAppMeasurementIdentitySupport",
        "_GoogleUtilities",
        "_nanopb"
      ],
      path: "Sources/FirebaseAnalytics"
    ),
    .target(
      name: "FirebaseAppCheckTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppCheck"
    ),
    .target(
      name: "FirebaseCrashlyticsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseCoreExtension",
        "_FirebaseCrashlytics",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseCrashlytics",
      exclude: [
        "run",
        "upload-symbols"
      ]
    ),
    .target(
      name: "FirebaseMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseMessaging",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseMessaging"
    ),
    .target(
      name: "FirebasePerformanceTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseCoreExtension",
        .target(name: "_FirebasePerformance", condition: .when(platforms: [.iOS, .tvOS])),
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_FirebaseSharedSwift",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebasePerformance"
    ),
    .target(
      name: "FirebaseRemoteConfigTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSharedSwift"
      ],
      path: "Sources/FirebaseRemoteConfig"
    ),
    .binaryTarget(
      name: "_AppCheckCore",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_AppCheckCore.xcframework.zip",
      checksum: "19f5a2060c41dcf599854106e284f03781bf69418e91666655a183fb83336f9a"
    ),
    .binaryTarget(
      name: "_FBLPromises",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FBLPromises.xcframework.zip",
      checksum: "0d1074e117018757ff074d5e484c6c13933685c7ec7185c8161b472a410ef3d7"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "60d008aa2f360c1b550ba36acd6a8f0e7fb0b447ec058d1cabd1e795dba19112"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "a66bbe1b3dff8308ce0d9f7f77f27a9cf01d925bff41a9c20db593f6add45eba"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheck",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheck.xcframework.zip",
      checksum: "bbfbdda737ed8d6c3886dd2e3515fc70066a3383a0d0cdb135a2e3e5c778226e"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheckInterop",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheckInterop.xcframework.zip",
      checksum: "bee4ae39c76668e278cb2d57bf7f0c742fa0f1b022c9d1a1d37086f8d138d956"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "8aa6b6634d089a1f121570f53afe191b9306caf6b859bfe5ded82665c3897a6c"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "526d485fa1129badbe0a5d8db35e448bba0495ffa1eb63b9040e4165bf8fb59a"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "0b448e30f1647a2eeacb0bd12eff413ffbd89ec92dcdc21179679a83957dc65f"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "26773c830f1f82b4a7370a99be98b3db5f1e7d821b04228e55b934221841c78e"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "bdf11de891207f957f489565c683e70b1f268ac880a42c7d092cbf22a8b6c59e"
    ),
    .binaryTarget(
      name: "_FirebaseMessaging",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessaging.xcframework.zip",
      checksum: "358ccc94e49f362b7ec6ca5fa8b4de0dddafd79e5a75dfedb23c423f2d312270"
    ),
    .binaryTarget(
      name: "_FirebasePerformance",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebasePerformance.xcframework.zip",
      checksum: "7b1089e6535f0f4eb3320c63d074deea581610e5ae646e050e4df89c4137d393"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "14c4e0f059e6873f3e1e50bd0a6d0294272ee00f29bd4a3d0f9a742df5a681c4"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "64b88d2568d1639f437c587a413c118d763d34415ff645211314b58841082cca"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "c0b166090aa7e8c19aea91105d6496cd15edc2e85cebddf9a68feacfb0d0dd30"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "d4ef7147ddb09f69d7d693252496ad9009d349b33141784a3090caacad2eaeaa"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "9ca43cb5b80cb8bf8a42d8ead6339cfd5ac89d3dd209260f3318b38e36b8e175"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "9c4d91279a713de5c2cba7c229ccfb1c90215864f8aad0d70d3b76b9973dd5d5"
    ),
    .binaryTarget(
      name: "_GoogleDataTransport",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleDataTransport.xcframework.zip",
      checksum: "2fcc47b665f3270b32af0a020f66d528dba320e7931dcee93c9ec5a1ab309a8c"
    ),
    .binaryTarget(
      name: "_GoogleUtilities",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleUtilities.xcframework.zip",
      checksum: "cb5ab2ba4bcb27a34b5c0e8ee7b021798835fc22f50e972e9a8c7c11fffa8214"
    ),
    .binaryTarget(
      name: "_nanopb",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_nanopb.xcframework.zip",
      checksum: "562c37a9888a9ca6a82ebc9e81b21fd025ef4245439433797cb0dcecdc9500d4"
    ),
    .binaryTarget(
      name: "_RecaptchaInterop",
      url: "https://github.com/prnd-ios/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_RecaptchaInterop.xcframework.zip",
      checksum: "300691e2a5250e46e26bd7427e252bf3e94b945937f5307c37eea60790d7d526"
    )
  ]
)
    