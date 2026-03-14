//
//  IconModel.swift
//  NoctuaLatest
//
//  Created by EBRU KÖSE on 14.03.2026.
//
//Örnek olarak Apiden gelecek icon un modeli 
import Foundation

struct IconModel: Identifiable, Codable {
    var id = UUID()
    let title: String
    let icon: String
}
