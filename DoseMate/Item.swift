//
//  Item.swift
//  DoseMate
//
//  Created by Rohit Makwana on 08/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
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
