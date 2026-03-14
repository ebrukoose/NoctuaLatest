//
//  IconViewModel.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 14.03.2026.
//
//örnek olarak tazılan apiden gelecek iconlar için  view model 
import Foundation
internal import Combine
@MainActor

class IconViewModel: ObservableObject {
    
    @Published var items: [IconModel] = []
    
    private let api = IconAPI()
    
    func loadMenu() async {
        items = await api.fetchIconItems()
    }
}
