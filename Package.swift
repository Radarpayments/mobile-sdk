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
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0/RadarpaymentsSDKPayment-4.0.0.xcframework.zip",
            checksum: "3b974b6e42b8ff75b44abb0410f365d964381e7f5ad7f428567001a1175f01d0"
        ),
        .binaryTarget(
            name: "RadarpaymentsSDKCore",
            url: "https://github.com/Radarpayments/mobile-sdk/releases/download/4.0.0/RadarpaymentsSDKCore-4.0.0.xcframework.zip",
            checksum: "1d90959d850fe07c4a65a71b92846399035da6b07ce1601730163558deef9d04"
        ),
        .target(
            name: "RadarpaymentsSDKScanner",
            dependencies: ["RadarpaymentsSDKPayment"],
            path: "sdk-payment-scanner/ios/Sources/RadarpaymentsSDKScanner"
        ),
    ]
)
