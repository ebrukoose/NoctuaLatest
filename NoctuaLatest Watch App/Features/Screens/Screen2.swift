//
//  Screen2.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import SwiftUI
import UIKit
struct Screen2: View {
    @State private var rotation: Double = 0
    @State private var navigateToScreen3 = false
    let router = UnifiedScreenRouter()

    var body: some View {
        NavigationStack {
            ZStack {
               Color("color_background_first")
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    HStack {
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)

                        Text("Noctua")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                    }
                    .padding(.top, 10)

                    Image("circle")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .rotationEffect(.degrees(rotation))
                        .onAppear {
                            withAnimation(.linear(duration: 3)) {
                                rotation = 360
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                navigateToScreen3 = true
                            }
                        }

                    Text(UserMessages.areasMessage)
                        .font(.body)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                }
                .padding()
            }
            .navigationDestination(isPresented: $navigateToScreen3) {
                router.navigateToScreen3()
            }
        }
    }
}

#Preview {
    Screen2()
}
