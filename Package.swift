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
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0-beta.6/RadarpaymentsSDKPayment-4.0.0-beta.6.xcframework.zip",
            checksum: "1c04bdedeae0dd77ba2c1275bea99ec1f96e6fb68662556304aa00a3f36e3e3d"
        ),
        .binaryTarget(
            name: "RadarpaymentsSDKCore",
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0-beta.6/RadarpaymentsSDKCore-4.0.0-beta.6.xcframework.zip",
            checksum: "524f43b1487a6f202df19ed1a87812d8386294eedde12508f389fa3155495a96"
        ),
        .target(
            name: "RadarpaymentsSDKScanner",
            dependencies: ["RadarpaymentsSDKPayment"],
            path: "sdk-payment-scanner/ios/Sources/RadarpaymentsSDKScanner"
        ),
    ]
)
