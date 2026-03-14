//
//  ContentView.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 31.12.2025.
//



import SwiftUI

struct ContentView: View {
    @State private var offices: [Office] = []
    @State private var isLoading = false
    @State private var lastPushCount: Int = 0
    @State private var lastError: String?

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                // İstersen ekranda hiç liste göstermeyebilirsin; bu bölümü yorumlayabilirsin.
                if isLoading {
                    ProgressView("Yükleniyor…")
                        .padding(.vertical)
                }

                if !offices.isEmpty {
                    List(offices) { office in
                        Section(header: Text(office.name)) {
                            ForEach(office.alarms) { alarm in
                                HStack {
                                    Text(alarm.name)
                                    Spacer()
                                    Text("\(alarm.value)")
                                        .foregroundColor(color(for: alarm.name))
                                }
                            }
                        }
                    }
                } else {
                    Text("Veri yok (Henüz API’den çekilmedi)")
                        .foregroundColor(.secondary)
                        .padding(.top)
                }

                // Durum satırı
                VStack(spacing: 4) {
                    Text("Watch’a son push: \(lastPushCount) ofis")
                        .font(.footnote)
                        .foregroundColor(.blue)
                    if let err = lastError {
                        Text("Hata: \(err)")
                            .font(.footnote)
                            .foregroundColor(.orange)
                    }
                }
                .padding(.vertical, 4)

                // Kontrol butonları
                HStack {
                    Button {
                        load()
                    } label: {
                        Label("Yenile", systemImage: "arrow.clockwise")
                    }
                    .buttonStyle(.borderedProminent)

                   // Button {
                   //     pushManuelTest()
                   // } label: {
                   //     Label("Test Push", systemImage: "paperplane.fill")
                   // }
                    //.buttonStyle(.bordered)
                }
            }
            .padding(.horizontal)
            .navigationTitle("Ofisler (iPhone)")
        }
        .onAppear {
            // WCSession’i erken başlat (iPhone tarafı)
            _ = PhoneSessionManager.shared
            load() // Uygulama açılır açılmaz veri çek ve push et
        }
    }

    // MARK: - API’den veri çek ve Watch’a push et
    private func load() {
        isLoading = true
        lastError = nil

        APIService.shared.fetchOffices { fetched in
            DispatchQueue.main.async {
                self.offices = fetched
                self.isLoading = false

                // WATCH’a gönder (iPhone → Watch applicationContext)
                PhoneSessionManager.shared.lastSentOffices = fetched
                self.lastPushCount = fetched.count
            }
        }
    }

  
    // MARK: - Alarm renkleri
    private func color(for name: String) -> Color {
        switch name {
        case "Fine": return .green
        case "Connection": return .blue
        case "Critical": return .red
        case "Warning": return .orange
        case "Alert": return .yellow
        case "Passive": return .gray
        default: return .primary
        }
    }
}

#Preview {
    ContentView()
}



