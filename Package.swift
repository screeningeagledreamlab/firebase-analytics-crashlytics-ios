// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Firebase",
  platforms: [.iOS(.v11), .macOS(.v10_12), .tvOS(.v12), .watchOS(.v7)],
  products: [
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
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
      name: "_FBLPromises",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FBLPromises.xcframework.zip",
      checksum: "28b345a5a42debceb8168209211e4ba309b4dbde08bf6994c1f8198eb5e9d894"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "b49755ce57f84a3001f08829d78c41f65f2f4883596614be556c0bf952d00f3e"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "41a119dee2598c2c83fef0b1322f152bda2b9ae66a3911c8da933a5153f471da"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "cb9896845b51f71a257652a6780193bd002a0dd1ab2350b3086c6f9de8c9a248"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "869084f175581cbc63b2788c18cf90169b6596bd6ceb8a0136a78175a3ca346e"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "7364c6e52fc0f4028ed8942608e8feb71f109b545369970cdcb3496c25fb54f2"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "e5c655e8cecdb6f1c78822262e191aad5fa26f1fd04abcdcd9608e0674456a6d"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "30c563df3f59c292b4eccb095c8d1313120964610d1e34586ecf344e89f271b3"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "c3875fc58ba2e79f0dc53f6df1441d520e36ad49af1de60d4079b98d5cc20683"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "e04d48e30a65a9bf2168c7668b7e7654d454cf04f074eeb5af1488701fbb5ea1"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "b7bb8c43d72a6d3907b6e30ff677ee68335a46dd07821bab25a9ae70861877c7"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "0cfd9f07c8ea1e7f2fac8811bf3fbc96e7d3c027e664ac3473001ec59b1602bd"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "a43451b06e96aa32bb2e2b8c3403b8f462957f80a988cae70c0d0b876e371a7e"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "5adf5efdb221bdbf09126fb593206628d68904d653a39bb36d133e3e438642fb"
    ),
    .binaryTarget(
      name: "_GoogleDataTransport",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_GoogleDataTransport.xcframework.zip",
      checksum: "8219a02bf80ec0e3c10a034cf404e1557fffd91e733e3215dd28a6c54dea047b"
    ),
    .binaryTarget(
      name: "_GoogleUtilities",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_GoogleUtilities.xcframework.zip",
      checksum: "a4a1fe8972b859da70381d747ca7ab6da533936408e7456a1a94926564891691"
    ),
    .binaryTarget(
      name: "_nanopb",
      url: "https://github.com/screeningeagledreamlab/firebase-analytics-crashlytics-ios/releases/download/13.3.0/_nanopb.xcframework.zip",
      checksum: "46c42edf14a7eff2ad2e432fd45cfe4d72a11b496c3f8dd0d82f5c7453e8f7b4"
    )
  ]
)
    