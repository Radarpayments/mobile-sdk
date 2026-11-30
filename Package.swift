// swift-tools-version:5.9

// Root manifest for integrators: File → Add Package Dependencies → https://github.com/Radarpayments/mobile-sdk
// Written by scripts/package-release.sh for each release: the frameworks are attached to the GitHub release.

import PackageDescription

let package = Package(
    name: "RadarpaymentsSDK",
    platforms: [.iOS(.v14)],
    products: [
        // The checkout, with SDK Core inside.
        .library(name: "RadarpaymentsSDKPayment", targets: ["RadarpaymentsSDKPayment"]),
        // The camera of the checkout's card scanner; add it next to RadarpaymentsSDKPayment.
        .library(name: "RadarpaymentsSDKScanner", targets: ["RadarpaymentsSDKScanner"]),
        // SDK Core alone, for an app with its own payment form. Not together with RadarpaymentsSDKPayment.
        .library(name: "RadarpaymentsSDKCore", targets: ["RadarpaymentsSDKCore"]),
    ],
    targets: [
        .binaryTarget(
            name: "RadarpaymentsSDKPayment",
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0-beta.5/RadarpaymentsSDKPayment-4.0.0-beta.5.xcframework.zip",
            checksum: "a48a4cc07df7032193bb04ca95097bb8a6ba4804c2487bb0a8dcfcbafa64ad7a"
        ),
        .binaryTarget(
            name: "RadarpaymentsSDKCore",
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0-beta.5/RadarpaymentsSDKCore-4.0.0-beta.5.xcframework.zip",
            checksum: "f1c475827110ce1255b1c9abb7d0a9aa45fa7cc681cac6f463de592cc363fd79"
        ),
        .target(
            name: "RadarpaymentsSDKScanner",
            dependencies: ["RadarpaymentsSDKPayment"],
            path: "sdk-payment-scanner/ios/Sources/RadarpaymentsSDKScanner"
        ),
    ]
)
