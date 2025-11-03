//
//  Factory_MethodApp.swift
//  Factory Method
//
//  Created by Keitiely Silva Viana on 30/10/25.
//

import SwiftUI

@main
struct MyApp: App {
    init() {
        #if DEBUG
        FactoryMethodCarDemo.run()
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
