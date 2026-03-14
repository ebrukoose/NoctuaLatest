//
//  Office.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation

struct Office: Identifiable,Codable{
    let id: UUID
    let name: String
    let alarms: [Alarm]
    let rooms: [Room]
}
