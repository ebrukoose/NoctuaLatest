//
//  NoctuaLatestApp.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import SwiftUI

@main
struct NoctuaLatestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    // WCSession’i erken başlat (iPhone tarafı)
                    _ = PhoneSessionManager.shared
                    print("DEBUG iPhoneApp: App onAppear, WCSession başlatıldı.")

                    // API'den ofisleri çek ve WATCH’a push et
                    APIService.shared.fetchOffices { offices in
                        DispatchQueue.main.async {
                            // iPhone UI için (ContentView) zaten kendi verisini kullanıyor,
                            // burada WATCH’a göndermek için PhoneSessionManager’a yazıyoruz.
                            PhoneSessionManager.shared.lastSentOffices = offices
                            print("DEBUG iPhoneApp: API offices push edildi. count=\(offices.count)")
                        }
                    }
                }
        }
    }
}


/*
@main
struct NoctuaLatestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
*/
