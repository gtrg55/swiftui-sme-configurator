//
//  ChocoMarketApp.swift
//  ChocoMarket — BusinessTemplates
//
//  Entry point for the ChocoMarket template standalone preview.
//  In production this file is replaced by the Core Engine entry point
//  that reads choco_market_config.json and mounts ChocoMainTabView
//  via ConfigurationManager.resolvedTemplateView().
//

import SwiftUI

@main
struct ChocoMarketApp: App {
    var body: some Scene {
        WindowGroup {
            ChocoMainTabView()
        }
    }
}
