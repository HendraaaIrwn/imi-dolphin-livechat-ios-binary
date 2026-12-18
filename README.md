# imi-dolphin-livechat-ios (binary)

Distribusi **binary** (`.xcframework`) SDK iOS livechat 3Dolphins lewat Swift Package Manager.
Repo ini tidak berisi kode sumber. Kamu tidak perlu akses repo privat SDK untuk memakainya.

## Kebutuhan

| | Minimal |
|---|---|
| iOS | 15.0 |
| Xcode | Sama atau lebih baru dari Xcode yang dipakai untuk build rilis (lihat catatan rilis) |

## Pemasangan

### Lewat Xcode
1. **File → Add Package Dependencies…**
2. URL: `https://github.com/HendraaaIrwn/imi-dolphin-livechat-ios-binary.git`
3. Untuk versi beta, pilih aturan **Exact Version** lalu isi `3.0.0-beta.3`.
4. Centang produk `imi-dolphin-livechat-ios`.

### Lewat `Package.swift`
```swift
dependencies: [
    .package(url: "https://github.com/HendraaaIrwn/imi-dolphin-livechat-ios-binary.git", exact: "3.0.0-beta.3")
],
targets: [
    .target(
        name: "AppKamu",
        dependencies: [.product(name: "imi-dolphin-livechat-ios", package: "imi-dolphin-livechat-ios-binary")]
    )
]
```

Lalu di kode:
```swift
import imi_dolphin_livechat_ios
```

## Penting: jangan pasang SwiftStomp atau CryptoSwift sendiri

SwiftStomp, CryptoSwift, dan Reachability **sudah tergabung** di dalam xcframework ini. Kalau app kamu
juga memasang salah satunya, akan ada dua salinan kelas yang sama saat runtime. Hapus dependency itu dari
app kamu, atau pakai SDK versi source.

## Pemakaian

API-nya sama dengan versi source. Lihat [Dokumentasi 3Dolphins LiveChat iOS](https://3dp-docs-ios.vercel.app/) untuk panduan integrasi dan referensi API.
