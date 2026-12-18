// swift-tools-version: 5.9
//
// Distribusi binary SDK iOS livechat 3Dolphins.
// Kode sumber ada di repo privat; repo ini hanya berisi manifest yang menunjuk ke xcframework
// di GitHub Releases. SwiftStomp, CryptoSwift, dan Reachability sudah tergabung di dalamnya.
//
// Setiap rilis: ganti `version` dan `checksum` (dari `scripts/build-xcframework.sh` di repo SDK),
// commit, lalu buat tag dan release dengan nama yang sama.
import PackageDescription

let version = "3.0.0-beta.3"
let checksum = "1b9be648523d896e3aaa773ed9d97462ecf58e7188109a4e0e41bdc7f6fb9c96"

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
