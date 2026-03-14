//
//  UnifiedScreenRouter.swift
//  NoctuaLatest Watch App
//
//  Created by EBRU KÖSE on 31.12.2025.
//

import Foundation
import SwiftUI

class UnifiedScreenRouter {
    func navigateToScreen2() -> some View {
           Screen2()
       }

       func navigateToScreen3() -> some View {
           Screen3()
       }

       func navigateToScreen7() -> some View {
           Screen7()
       }

       func navigateToScreen8() -> some View {
           Screen8()
       }
    
  

    func navigateToUnifiedScreen(selectedOffice: Office) -> some View {
        UnifiedScreenView(
            presenter: UnifiedScreenPresenter(
                interactor: UnifiedScreenInteractor(selectedOffice: selectedOffice)
            )
        )
    }
}
