# Changelog

Notable changes to the PAYRDR Mobile SDK. Versions follow [Semantic Versioning](https://semver.org); the format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [4.0.0] - 2026-12-10

The first stable release of SDK 4: one Kotlin Multiplatform SDK for Android and iOS in place of SDK 3.x
(`Radarpayments/android-sdk` and `Radarpayments/ios-sdk`). Its API is new, so an app moving from 3.x rewrites the code
that opens the payment and reads its result, following the [README](https://github.com/Radarpayments/mobile-sdk/blob/main/README.md). Apps on a 4.0.0 beta find what
changed since `4.0.0-beta.1` at the end of this section.

### Added

- A payment sheet the app opens over its own screen: card payment with 3-D Secure, saved cards, Google Pay, Apple Pay
  and the camera card scanner, then the result as `CheckoutResult` (`Completed`, `Failed`, `Canceled`, `Unknown`). It
  takes an API V1 order (`mdOrder`) or an API V2 session (`ps_…`), and one-leg P2P transfers (AFT) besides payments.
  Android: `PayrdrCheckout`, `rememberPayrdrCheckout` in Compose, `PayrdrCheckoutIntent` for a plain `Activity`. iOS:
  `PayrdrCheckout` with a completion handler or `async`, and the SwiftUI modifier `.payrdrCheckout(...)`.
- The sheet in English, Russian, Romanian, Greek, Bulgarian, German, French, Spanish and Arabic (right to left);
  `PaymentTheme` `System`, `Light`, `Dark` or `Custom` with the app's colours, text styles, font and corners; an
  optional result screen (`showResultScreen`).
- SDK Core for an app with its own card form (PCI DSS): validates card data and encrypts it into a `seToken`.
- The Flutter plugin `payrdr_sdk` and the React Native module `@payrdr/react-native-sdk`, version `1.0.0`, as packages
  in the GitHub release: the same native sheet and SDK Core.

### Changed

- Android: the Maven coordinates stay `io.github.radarpayments:sdk-payment` and `sdk-core`, and the card scanner is
  `sdk-payment-scanner`. The entry points `SDKPayment` and `SDKCore` of 3.x are gone; see the README.
- iOS: the Swift package is `https://github.com/Radarpayments/mobile-sdk` (was `ios-sdk`), with the binary products
  `RadarpaymentsSDKPayment`, `RadarpaymentsSDKScanner` and `RadarpaymentsSDKCore` instead of `SDKPayment` and
  `SDKCore`.
- Minimum versions: Android minSdk 21 → 24, and Kotlin 2.1 or newer in the app; iOS 12 → 14.

### Since 4.0.0-beta.1

#### Added

- `PaymentTextStyle.fontFamily` takes a font the app ships (`PaymentFontFamily`); `null` keeps the system font.
- iOS: `SdkCoreConfig(cardParams:timestamp:)` without `registeredFrom:`.

#### Changed

- Android: the libraries come with the GitHub release as a Maven repository, `payrdr-sdk-maven-<version>.zip`, to
  unpack and add to the app's repositories (see the README); the betas were on Maven Central. The Flutter and React
  Native plugins take the SDK from the same folder through `payrdrMavenUrl`. The iOS klibs (`sdk-payment-iosarm64`
  and the like) are no longer published, so a Kotlin Multiplatform app cannot depend on the SDK from `commonMain`: it
  takes the Android library in `androidMain` and the Swift package in the iOS app.
- iOS: the SDK ships as three Swift Package Manager products instead of the one `PayrdrSDK` / `sdk_payment_scanner`:
  `RadarpaymentsSDKPayment` (the payment sheet, with SDK Core inside), `RadarpaymentsSDKScanner` (the card scanner) and
  `RadarpaymentsSDKCore` (SDK Core alone, for an app with its own payment form). Replace `import sdk_payment_scanner`
  with `import RadarpaymentsSDKPayment`; an app that passes `MlKitVisionCardScannerProvider` also adds the
  `RadarpaymentsSDKScanner` product and imports it. An app takes either `RadarpaymentsSDKPayment` or
  `RadarpaymentsSDKCore`, never both. The release assets are `RadarpaymentsSDKPayment-<version>.xcframework.zip`,
  `RadarpaymentsSDKCore-<version>.xcframework.zip` and `RadarpaymentsSDKScanner-<version>.zip` (Swift sources); in
  `4.0.0-beta.3` the two framework zips had no version in the name.
- iOS: the payment framework no longer contains camera code, so an app without the scanner product links no capture
  API. `MlKitVisionCardScannerProvider(logTransport:)` now comes from `RadarpaymentsSDKScanner`, and `logTransport` may
  be left out.
- iOS: SDK Core types lose the `Sdk_core` prefix in Swift: `Sdk_coreTokenResult` is `TokenResult`,
  `Sdk_corePaymentCardParams` is `PaymentCardParams`.
- The Flutter plugin's release archive is `payrdr-flutter-sdk-<version>.tar.gz` (was `payrdr_sdk-<version>.tar.gz`);
  the folder inside is still `payrdr_sdk`.
- iOS: the checkout and the card scanner screens are SwiftUI instead of Compose Multiplatform. The framework no longer
  carries the Compose and Skia runtime: the stripped binary drops from about 39 MB to about 9 MB and the zipped
  XCFramework from 71 MB to 22 MB. `PayrdrCheckout`, the SwiftUI modifier and the results are unchanged.
- The theme no longer uses Compose types, so the same `PaymentTheme.Custom` works on both platforms: colours are
  `PaymentColor` (ARGB), text styles `PaymentTextStyle` (size, weight, line height, letter spacing, tabular figures)
  and corners `PaymentCorners` (`Radius` or `Pill`). On Android, `PaymentColors(...)` and `PaymentTypography(...)`
  overloads take Compose `Color` and `TextStyle`, and `Color.toPaymentColor()`, `PaymentColor.toColor()` and
  `TextStyle.toPaymentTextStyle()` convert single values; iOS apps build the theme from `PaymentColor` values.
- `CardParams.mdOrder` and `BindingParams.mdOrder` have no default any more. The empty default always failed with
  `ParamField.MD_ORDER` `required`; pass the order, or use `CardInstantParams` / `BindingInstantParams` without one.
- `sdk-payment` exposes `androidx.activity` to the app's compile classpath, since `PayrdrCheckout` takes its types.
- Android: a Google Pay payment always asks Google for the buyer's email, phone and short billing address and sends the
  email and phone to the gateway with the token. Without them the gateway declined a card that Google passes as a
  plain number (`PAN_ONLY`) when the bank requires the payer's contacts. In a payment
  `GooglePayConfig.billingAddressRequired` now only chooses the full address over the short one; a transfer (AFT) asks
  for nothing new. The app changes nothing.

#### Fixed

- After a card was added (a save-card-only session), the next payment sheet opened as "New card" and switched to the
  saved cards a moment later: the add-card session overwrote the remembered card count used for the skeleton. It no
  longer does.
- iOS: a step whose content had not been measured yet no longer makes the sheet jump up for one frame.
- SDK Core reports a card whose expiry month has passed: `generate` returns `ParamField.EXPIRY` with `invalid`, and
  the bridge `{"errors": {"expiry": "invalid"}}`. Before, only the payment sheet's form checked the date, so an app
  with its own form got a token for an expired card and the buyer saw the gateway's decline instead. The date is that
  of `SdkCoreConfig.timestamp` in the device's time zone: pass the current time in milliseconds.
- Google Pay and Apple Pay are offered for an AFT transfer whose mandatory payer and recipient details all came with
  the order. Before, any mandatory field in `payerDataParamsNeedToBeFilled` hid the wallets, even when the order's
  `billingPayerData` and `billingRecipientData` held it, and the gateway marks them mandatory for every payment system.
  The wallet transfer now sends those values to `p2p/perform.do` as a card payment does. A wallet stays hidden when a
  mandatory field of any payment system is missing from the order or would not pass the card form (e.g. a name not in
  Latin letters): register the order with all of them.
- A payment or AFT transfer the gateway starts with 3DS2 (the merchant may not run 3DS2 as 3DS1) fails with
  `SdkNotConfiguredException`. Before, it ended `Unknown` with no error when the card's ACS had no 3DS Method: the SDK
  recognised 3DS2 only by `threeDSMethodURL`, read the answer as a frictionless payment and the order stayed waiting for
  the 3DS Method. Enable 3DS2-as-3DS1 for the merchant to take such cards.
- A checkout the SDK cannot take (`SdkNotConfiguredException`: an OCT or two-leg P2P order, a merchant that requires
  3DS2) shows "Payment unavailable" and asks the buyer to contact the store, instead of "Payment declined" with advice to
  try another card. The app still gets the exception in `CheckoutResult.Failed`.
