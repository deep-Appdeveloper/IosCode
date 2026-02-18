//
//  Item.swift
//  MVVMSample
//
//  Created by deepak saini on 15/10/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    var name: String
    init(timestamp: Date, name: String) {
        self.timestamp = timestamp
        self.name = name
    }
}
