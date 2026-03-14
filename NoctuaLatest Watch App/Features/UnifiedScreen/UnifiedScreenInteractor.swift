//
//  UnifiedScreenInteractor.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//


import Foundation
import SwiftUI

/// WATCH tarafında interaktör veri kaynağı değildir.
/// Sadece UI yardımcıları sağlar (sayfa/başlık/ikon/renk vb).
final class UnifiedScreenInteractor {
    
    //  private değil; Presenter buraya erişebilecek
    let selectedOffice: Office?
    
  
    init(selectedOffice: Office? = nil) {
    self.selectedOffice = selectedOffice
    }

    
    
    /// (İsteğe bağlı) iOS'ta API’den veri çekmek için kullanıyor; watch’ta kullanmıyor.
    func fetchOffices(completion: @escaping ([Office]) -> Void) {
        if let selectedOffice = selectedOffice {
            completion([selectedOffice])
        } else {
            // WATCH tarafında veri WatchSessionManager’dan gelir.
            completion([])
        }
    }

    func getAlarms(for office: Office, page: Int) -> [Alarm] {
        switch page {
        case 0:
            return office.alarms
        case 1:
            return office.rooms.first(where: { $0.name == "System Room" })?.alarms ?? []
        case 2:
            return office.rooms.first(where: { $0.name == "Service Room" })?.alarms ?? []
        default:
            return []
        }
    }
    
 

    func getTitle(for office: Office, page: Int) -> String {
        switch page {
        case 0: return office.name
        case 1: return "System Room"
        case 2: return "Service Room"
        default: return ""
        }
    }

    func getIcon(for page: Int) -> Image {
        switch page {
        case 0: return Image(systemName: "building.2.fill")
        case 1: return Image(systemName: "gearshape")
        case 2: return Image(systemName: "slider.horizontal.3")
        default: return Image(systemName: "questionmark")
        }
    }

    func getColor(for alarmName: String) -> Color {
        switch alarmName {
        case "Fine": return Color("color_fine")
        case "Connection": return Color("color_connection")
        case "Critical": return Color("color_critical")
        case "Warning": return Color("color_warning")
        case "Alert": return Color("color_alert")
        case "Passive": return Color("color_passive")
        default: return Color("color_background_first")
        }
    }
}


