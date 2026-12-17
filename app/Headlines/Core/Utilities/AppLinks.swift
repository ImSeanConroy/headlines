//
//  AppLinks.swift
//  Headlines
//
//  External URLs shared across the app. Policy paths mirror the web
//  frontend's `policyPath()` in `frontend/src/components/data/policies.ts`.
//

import Foundation

enum AppLinks {
    static let website = URL(string: "https://headlines.imseanconroy.co.uk")!
    static let terms = website.appending(path: "policies/terms")
    static let privacy = website.appending(path: "policies/privacy")
    static let sourceCode = URL(string: "https://github.com/imseanconroy/headlines")!

    // TODO: Replace with the real App Store ID once the app is listed.
    static let appStoreID = "0000000000"

    /// Opens the App Store listing on the "Write a Review" sheet.
    static let rateApp = URL(string: "https://apps.apple.com/app/id\(appStoreID)?action=write-review")!

    /// The public App Store listing.
    static let appStore = URL(string: "https://apps.apple.com/app/id\(appStoreID)")!
}
