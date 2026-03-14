//
//  NoctuaLatestApp.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import SwiftUI


@main
struct NoctuaLatest_Watch_App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    let _ = WatchSessionManager.shared
                    print("DEBUG WatchApp: App onAppear, WCSession başlatıldı.")
                }
        }
    }
}


/*
@main
struct NoctuaLatest_Watch_AppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
*/
