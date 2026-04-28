//
//  Themed Background.swift
//  Student Film Assistant.2
//
//  Created by Guelos, Rwyn on 2026-04-16.
//

import SwiftUI

struct Themed_Background: View {
    @EnvironmentObject var settings: App_Settings

    var body: some View {
        Group {
            switch settings.theme {
            case .colored:
                App_Background()
            case .light:
                Color.white
            case .dark:
                Color.black
            }
        }
        .ignoresSafeArea()
    }
}
