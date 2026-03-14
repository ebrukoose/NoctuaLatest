//
//  UnifiedScreenPresenter.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//


import SwiftUI
internal import Combine

final class UnifiedScreenPresenter: ObservableObject {
    
    
    @Published var offices: [Office] = []
    @Published var currentOfficeIndex = 0
    @Published var currentPage = 0
    @Published var isLoading = true

    private let interactor: UnifiedScreenInteractor
    private let wc = WatchSessionManager.shared
    private var cancellables = Set<AnyCancellable>()

    // Seçili ofisi hatırlamak için:
    private let preferredOfficeId: UUID?

    init(interactor: UnifiedScreenInteractor) {
        self.interactor = interactor
        // Interaktör seçili ofis taşıyorsa onu al
        self.preferredOfficeId = interactor.selectedOffice?.id

        // Başlangıçta interaktörden veri (selectedOffice varsa):
        if let selected = interactor.selectedOffice {
            self.offices = [selected]
            self.currentOfficeIndex = 0
            self.isLoading = false
        }

        
        
        // WatchConnectivity verisini dinle, ama seçili ofisi koru:
        wc.$offices
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newOffices in
                guard let self = self else { return }

                // Eğer tercih edilen ofis varsa, wc’den gelen listede onun indeksini bul
                if let preferredId = self.preferredOfficeId,
                   let idx = newOffices.firstIndex(where: { $0.id == preferredId }) {
                    self.offices = newOffices
                    self.currentOfficeIndex = idx
                } else {
                    // Tercih yoksa normal listeyi yükle
                    self.offices = newOffices
                    // currentOfficeIndex’i 0’da bırakmak yerine,
                    // Screen3’ten gelecek ofis adını eşleyecek şekilde de güncelleyebilirsin.
                }
                self.isLoading = false
            }
            .store(in: &cancellables)
    }

    func onAppear() {
        if offices.isEmpty {
            isLoading = true
        }
        wc.requestOffices()
    }

    func getAlarms() -> [Alarm] {
        guard !offices.isEmpty else { return [] }
        return interactor.getAlarms(for: offices[currentOfficeIndex], page: currentPage)
    }
    

    func getTitle() -> String {
        guard !offices.isEmpty else { return "" }
        return interactor.getTitle(for: offices[currentOfficeIndex], page: currentPage)
    }

    func getIcon() -> Image { interactor.getIcon(for: currentPage) }
    
    
    
    func getColor(for name: String) -> Color { interactor.getColor(for: name) }
}


