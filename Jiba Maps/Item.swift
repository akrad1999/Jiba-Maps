//
//  Item.swift
//  Jiba Maps
//
//  Created by Akshay on 6/26/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
