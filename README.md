# Keychain

A small Swift wrapper around the macOS/iOS Keychain (`Security` framework) for storing, reading, updating, and deleting generic password items, with a mockable `KeychainClient` protocol for unit testing.

## Installation

Add it to your `Package.swift` dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/Altered-Tech/swift-keychain.git", branch: "main")
]
```

Then add `Keychain` to your target's dependencies.

## Usage

```swift
import Keychain

let keychain = Keychain(service: "com.example.app", account: "user@example.com")

let status = keychain.save("secret-token".data(using: .utf8)!)
// status is an OSStatus (errSecSuccess on success)

let data = keychain.read() // Data?

keychain.delete()
```

`Keychain` defaults to talking to the real Keychain via `SystemKeychainClient`. For your own tests, inject `MockKeychainClient`, an in-memory `KeychainClient` conformance:

```swift
import Keychain

let mockClient = MockKeychainClient()
let keychain = Keychain(service: "test-service", account: "test-account", client: mockClient)

keychain.save("value".data(using: .utf8)!)
keychain.read() // "value"
```
