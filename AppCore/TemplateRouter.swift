//
//  TemplateRouter.swift
//  swiftui-sme-configurator / AppCore
//
//  Runtime resolution of Application Engineering variability.
//  ConfigurationManager reads AppConfiguration.businessType and
//  this router mounts the correct Business Template root view.
//
//  Adding a new vertical requires only:
//  1. A new BusinessType case in AppConfiguration
//  2. A new case in the switch below
//  3. A new BusinessTemplates/<Name>/ folder
//  The Core Engine (AppCore) itself stays untouched — SPL principle.
//

import SwiftUI

// MARK: - Template Router View

struct TemplateRouterView: View {

    @EnvironmentObject var config: AppConfiguration

    var body: some View {
        switch config.businessType {
        case .barberService:
            BarberServiceRootPlaceholder()
        case .ecommerce:
            AuraHomeRootPlaceholder()
        case .nicheMarket:
            ChocoMarketRootPlaceholder()
        }
    }
}

// MARK: - Root Placeholders
// Replace these with actual template root views when integrating into a single Xcode project.

private struct BarberServiceRootPlaceholder: View {
    @EnvironmentObject var config: AppConfiguration
    var body: some View {
        ZStack {
            config.primaryColor.ignoresSafeArea()
            Text("BarberService: \(config.brandName)")
                .font(.title2.bold())
                .foregroundColor(.white)
        }
    }
}

private struct AuraHomeRootPlaceholder: View {
    @EnvironmentObject var config: AppConfiguration
    var body: some View {
        ZStack {
            config.primaryColor.ignoresSafeArea()
            Text("AuraHome: \(config.brandName)")
                .font(.title2.bold())
                .foregroundColor(.white)
        }
    }
}

private struct ChocoMarketRootPlaceholder: View {
    @EnvironmentObject var config: AppConfiguration
    var body: some View {
        ZStack {
            config.primaryColor.ignoresSafeArea()
            Text("ChocoMarket: \(config.brandName)")
                .font(.title2.bold())
                .foregroundColor(config.highlightColor)
        }
    }
}
