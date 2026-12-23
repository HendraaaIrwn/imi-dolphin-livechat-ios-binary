// swift-tools-version: 5.9
//
// Distribusi binary SDK iOS livechat 3Dolphins.
// Kode sumber ada di repo privat; repo ini hanya berisi manifest yang menunjuk ke xcframework
// di GitHub Releases. SwiftStomp, CryptoSwift, dan Reachability sudah tergabung di dalamnya.
//
// Setiap rilis: ganti `version` dan `checksum` (dari `scripts/build-xcframework.sh` di repo SDK),
// commit, lalu buat tag dan release dengan nama yang sama.
import PackageDescription

let version = "3.0.0-beta.5"
let checksum = "17e643196c5c4bfba21bb0778028577c957e3794db56a510b3778ff2b65edd5c"

let package = Package(
    name: "imi-dolphin-livechat-ios",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "imi-dolphin-livechat-ios", targets: ["imi_dolphin_livechat_ios"])
    ],
    targets: [
        .binaryTarget(
            name: "imi_dolphin_livechat_ios",
            url: "https://github.com/HendraaaIrwn/imi-dolphin-livechat-ios-binary/releases/download/\(version)/imi_dolphin_livechat_ios.xcframework.zip",
            checksum: checksum
        )
    ]
)
