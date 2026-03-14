//
//  IconAPI.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 14.03.2026.
//

//örnek icon apisi servisi
import Foundation
class IconAPI {
    
    func fetchIconItems() async -> [IconModel] {
        // API gecikmesi simülasyonu
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        return [
            IconModel(title: "Monitor", icon: "monitor"),
            IconModel(title: "Summary", icon: "data_usage"),
            IconModel(title: "Settings", icon: "settings_icon")
        ]
    }
}
