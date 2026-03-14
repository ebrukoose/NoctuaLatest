//
//  UnifiedScreenView.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import SwiftUI

struct UnifiedScreenView: View {
    @ObservedObject var presenter: UnifiedScreenPresenter
   
    
    var body: some View {
        NavigationView {
            VStack(spacing: 8) {
                if presenter.isLoading {
                    ProgressView("Yükleniyor...")
                } else if presenter.offices.isEmpty {
                    Text("Ofis verisi bulunamadı.")
                } else {
                    headerView
                    Divider()
                        .background(Color.gray)
                    
                    alarmListView
                    Divider()
                        .background(Color.gray)
                    pageNavigationButtons
                }
            }.background(Color("color_background"))
            .onAppear {
                presenter.onAppear()
            }
        }
    }

    
    
    // MARK: - Başlık
    private var headerView: some View {
        _ = presenter.offices[presenter.currentOfficeIndex]
        return HStack {
            NavigationLink(destination: Screen3()) {
                Image(systemName: "arrow.backward")
                    .foregroundColor(Color("color_background"))
                    .font(.system(size: 15))
                    .frame(width: 10, height: 10)
            }
            .buttonStyle(.plain)
            .contentShape(Rectangle())

            Spacer()

            Text(presenter.getTitle())
                .font(.subheadline)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity)

            presenter.getIcon()
                .foregroundColor(.black)
                .font(.system(size: 18))
                .frame(width: 30, height: 30)
        } .frame(maxWidth: 162, maxHeight: 46, alignment: .center)
            .padding(EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12))
            .frame(maxWidth: .infinity, alignment: .center)
    }
    
    
    
    
    // MARK: - Alarm Listesi
    private var alarmListView: some View {
        let alarms = presenter.getAlarms()

        return VStack(spacing: 5) {
            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(0..<3, id: \.self) { i in
                        if i < alarms.count {
                            alarmRow(alarms[i])
                        }
                    }
                }
                .frame(maxWidth: .infinity)
               
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(3..<6, id: \.self) { i in
                        if i < alarms.count {
                            alarmRow(alarms[i])
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(width: 162, height: 109)
    }

    
    
    
    
    
    // MARK: - Alarm Satırı
    private func alarmRow(_ alarm: Alarm) -> some View {
        HStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 2)
                .fill(presenter.getColor(for: alarm.name))
                .frame(width: 6, height: 18)

            Text("\(alarm.value) \(alarm.name)")
                .font(.system(size: 8)) // Sabit ve küçük font
                .foregroundColor(.black)
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: 18)
        .padding(.horizontal, 4)
    }


    
    
    
    // MARK: - Sayfa Geçiş Butonları
    private var pageNavigationButtons: some View {
        HStack(spacing: 40) {
            Button {
                if presenter.currentPage > 0 {
                    presenter.currentPage -= 1
                }
            } label: {
                Text(ButtonNames.previousButtonName)
                    .font(.body)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .padding()
                    .frame(width: 62, height: 26)
                    .background(Color("color_shade"))
                    .cornerRadius(4)
                   
            }
            .buttonStyle(.plain)

            Button {
                presenter.currentPage = (presenter.currentPage + 1) % 3
            } label: {
                Text(ButtonNames.nextButtonName)
                    .font(.body)
                    .minimumScaleFactor(0.5)
                    .foregroundColor(.white)
                    .padding(8)
                    .frame(width: 62, height: 26)
                    .background(Color("color_shade"))
                    .cornerRadius(4)
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: 162, maxHeight: 42, alignment: .center)
        .padding(EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12))
      
    }
}

#Preview {
    UnifiedScreenView(presenter: UnifiedScreenPresenter(interactor: UnifiedScreenInteractor()))
}
