//
//  Alarm.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation

struct Alarm: Identifiable, Codable {
    let id: UUID
    let name: String
    let value: Int
}
