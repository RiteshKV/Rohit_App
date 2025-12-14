//
//  AppRouter.swift
//  DoseMate
//
//  Created by Rohit Makwana on 10/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import Foundation
import SwiftUI

protocol RoutableProtocol : Equatable, Hashable { }

final class AppRouter: ObservableObject {
    
    enum Route: RoutableProtocol {
        case splash
        case home
    }
    
    @Published var navPath = NavigationPath()
    
    func navigateTo(_ destination: any RoutableProtocol) {
        navPath.append(destination)
    }
    
    func goBack() {
        navPath.removeLast()
    }
    
    func popToRoot() {
        navPath.removeLast(navPath.count)
    }
    
}
