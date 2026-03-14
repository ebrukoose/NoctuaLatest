//
//  Screen3.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import SwiftUI

struct Screen3: View {
    @StateObject private var wc = WatchSessionManager.shared

    @State private var index = 0
    @State private var isLoading = true

    let router = UnifiedScreenRouter()

    var body: some View {
        VStack(spacing: 30) {
            // Logo ve başlık
            HStack {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 15, height: 15)
                Text("Noctua")
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
            }
            .padding(.top, 10)

            // Office kartı
            if wc.offices.indices.contains(index) {
                let office = wc.offices[index]
                HStack {
                    Button {
                        if index > 0 { index -= 1 }
                    } label: {
                        Image("arrow_backward")
                            .foregroundColor(.black)
                            .frame(width: 10, height: 10)
                    }
                    .buttonStyle(.plain)

                    VStack(spacing: 10) {
                        Image("business")
                            .font(.body)
                            .foregroundColor(.black)
                        Text(office.name)
                            .font(.headline)
                            .foregroundColor(.black)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: 600)
                    .frame(height: 60)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)

                    Button {
                        if index < wc.offices.count - 1 { index += 1 }
                    } label: {
                        Image("arrow_forward")
                            .foregroundColor(.black)
                            .frame(width: 5, height: 5)
                    }
                    .buttonStyle(.plain)
                }

            } else if isLoading {
                ProgressView("Yükleniyor…")
                    .font(.body)
                    .foregroundColor(.gray)
            } else {
                Text("Ofis verisi bulunamadı")
                    .font(.body)
                    .foregroundColor(.red)
            }

            // Butonlar
            VStack {
                HStack(spacing: 10) {
                    NavigationLink(destination: router.navigateToScreen7()) {
                        VStack {
                            Image("monitor")
                                .font(.body)
                                .foregroundColor(.black)
                            Text("Monitor")
                                .font(.body)
                                .foregroundColor(.black)
                        }
                        .frame(maxWidth: 500)
                        .frame(height: 60)
                        .background(Color("color_background_second"))
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                    }

                    if wc.offices.indices.contains(index) {
                        NavigationLink(
                            destination: UnifiedScreenRouter()
                                .navigateToUnifiedScreen(selectedOffice: wc.offices[index])
                        ) {
                            VStack {
                                Image("data_usage")
                                    .font(.body)
                                    .foregroundColor(.black)
                                Text("Summary")
                                    .font(.body)
                                    .foregroundColor(.black)
                            }
                            .frame(maxWidth: 500)
                            .frame(height: 60)
                            .background(Color("color_background_second"))
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                        }
                    }
                }
            }

            Spacer()
        }
        .padding()
        .background(Color("color_background_first"))
        .edgesIgnoringSafeArea(.all)
        .onAppear {
            isLoading = true
            wc.requestOffices() // iPhone’dan veri iste
        }
        .onReceive(wc.$offices) { new in
            isLoading = false
            if !new.isEmpty { index = min(index, new.count - 1) }
        }
    }
}
#Preview {
    Screen3()
}
