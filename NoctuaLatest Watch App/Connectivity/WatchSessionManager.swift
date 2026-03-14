//
//  WatchSessionManager.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import WatchConnectivity
internal import Combine

final class WatchSessionManager: NSObject, ObservableObject, WCSessionDelegate {

    static let shared = WatchSessionManager()

    @Published var offices: [Office] = []
    @Published var isReachable: Bool = false
    @Published var lastError: String?

    private override init() {
        super.init()
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        print("Watch: WCSession activate()")
    }

    // Veri iste
    func requestOffices() {
        let session = WCSession.default
        print("Watch: reachable =", session.isReachable)

        if session.isReachable {
            session.sendMessage(
                ["request": "getOffices"],
                replyHandler: { reply in
                    if let data = reply["offices"] as? Data {
                        self.decodeAndAssign(data)
                        print("Watch: offices alındı (reply)")
                    } else if let err = reply["error"] as? String {
                        DispatchQueue.main.async { self.lastError = err }
                    }
                },
                errorHandler: { error in
                    DispatchQueue.main.async { self.lastError = error.localizedDescription }
                }
            )
        } else {
            // Reachable değilken en son push edilen context’i oku
            if let data = session.receivedApplicationContext["offices"] as? Data {
                decodeAndAssign(data)
                print("Watch: offices alındı (receivedApplicationContext)")
            } else {
                DispatchQueue.main.async { self.lastError = "Veri yok (reachable false & context boş)" }
            }
        }
    }

    private func decodeAndAssign(_ data: Data) {
        do {
            let decoded = try JSONDecoder().decode([Office].self, from: data)
            DispatchQueue.main.async {
                self.offices = decoded
                self.lastError = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.lastError = error.localizedDescription
            }
        }
    }

    // PUSH handler
    func session(_ session: WCSession,
                 didReceiveApplicationContext applicationContext: [String : Any]) {
        if let data = applicationContext["offices"] as? Data {
            decodeAndAssign(data)
            print("Watch: didReceiveApplicationContext ile offices alındı")
        }
    }

    // Delegate’ler
    func session(_ session: WCSession,
                 activationDidCompleteWith activationState: WCSessionActivationState,
                 error: Error?) {
        DispatchQueue.main.async {
            self.isReachable = session.isReachable
        }
        print("Watch activation:", activationState.rawValue, error ?? "")
    }

    func sessionReachabilityDidChange(_ session: WCSession) {
        DispatchQueue.main.async {
            self.isReachable = session.isReachable
        }
        print("Watch: Reachability changed:", session.isReachable)
    }
}

