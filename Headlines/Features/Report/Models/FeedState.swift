//
//  FeedState.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

enum FeedState {
    case idle
    case loading
    case loaded(FeedResponse)
    case failed(String)
}
