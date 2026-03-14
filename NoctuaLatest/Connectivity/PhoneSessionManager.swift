//
//  PhoneSessionManager.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import WatchConnectivity
internal import Combine


final class PhoneSessionManager: NSObject, ObservableObject, WCSessionDelegate {

    static let shared = PhoneSessionManager()

    @Published var lastSentOffices: [Office] = [] {
        didSet {
            //debug
            print("DEBUG iPhone: lastSentOffices didSet. count=\(lastSentOffices.count)")
            // Veri değişince push ile en günceli gönder
            pushOfficesToWatch(lastSentOffices)
        }
    }

    private override init() {
        super.init()
        guard WCSession.isSupported() else {
            print("WCSession not supported on iOS")
            return
        }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        print("iPhone: WCSession activate()")
    }

    // WATCH: "getOffices" isteğine cevap
    func session(_ session: WCSession,
                 didReceiveMessage message: [String : Any],
                 replyHandler: @escaping ([String : Any]) -> Void) {
        print("iPhone: message aldı:", message)
        if message["request"] as? String == "getOffices" {
            sendOffices(replyHandler: replyHandler)
        }
    }

    private func sendOffices(replyHandler: @escaping ([String : Any]) -> Void) {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(lastSentOffices)
            replyHandler(["offices": data])
            print("iPhone: offices gönderildi (reply)")
        } catch {
            replyHandler(["error": error.localizedDescription])
        }
    }

    private func pushOfficesToWatch(_ offices: [Office]) {
        let session = WCSession.default
        guard session.isPaired, session.isWatchAppInstalled else {
            print("iPhone: Watch paired/appInstalled değil")
            return
        }
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(offices)
            try session.updateApplicationContext(["offices": data])
            print("iPhone: applicationContext ile gönderildi")
        } catch {
            print("iPhone: applicationContext error:", error)
        }
    }

    // Zorunlu delegate'ler
    func sessionDidBecomeInactive(_ session: WCSession) {
        print("iPhone: session inactive")
    }

    func sessionDidDeactivate(_ session: WCSession) {
        print("iPhone: session deactivated")
        WCSession.default.activate()
    }

    func session(_ session: WCSession,
                 activationDidCompleteWith activationState: WCSessionActivationState,
                 error: Error?) {
        print("iPhone activation:", activationState.rawValue)
        if let error = error {
            print("Activation error:", error)
        }
    }
}



