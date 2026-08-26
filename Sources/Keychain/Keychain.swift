//
//  Keychain.swift
//  swift-keychain
//
//  Created by Michael Einreinhof on 7/13/25.
//

// This is from https://www.swiftdevjournal.com/saving-passwords-in-the-keychain-in-swift/

import AuthenticationServices

public class Keychain {
    public let service: String
    public let account: String
    public let client: KeychainClient

    public init(service: String, account: String, client: KeychainClient = SystemKeychainClient()) {
        self.service = service
        self.account = account
        self.client = client
    }

    @discardableResult
    public func save(_ data: Data) -> OSStatus {
        let query = [
            kSecValueData: data,
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account
        ] as CFDictionary

        let status = client.add(query)

        if status == errSecDuplicateItem {
            return update(data)
        }

        return status
    }

    @discardableResult
    public func update(_ data: Data) -> OSStatus {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account
        ] as CFDictionary

        let attributes = [kSecValueData: data] as CFDictionary
        return client.update(query, attributes)
    }

    public func read() -> Data? {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account,
            kSecReturnData: true
        ] as CFDictionary

        var result: AnyObject?
        let status = client.copyMatching(query, &result)

        return (status == errSecSuccess) ? result as? Data : nil
    }

    @discardableResult
    public func delete() -> OSStatus {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account
        ] as CFDictionary

        return client.delete(query)
    }
}
