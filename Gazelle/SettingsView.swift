//
//  SettingsView.swift
//  Gazelle
//
//  Created by Will N on 12/22/26.

import SwiftUI
import KeyboardShortcuts
import ServiceManagement

struct SettingsView: View {
    
    @State private var launchAtLogin = false
    
    var body: some View {
        Form {
            
            KeyboardShortcuts.Recorder("Toggle Searchbar:", name: .toggleGazelle)
            
            
            Toggle("Launch at Login", isOn: $launchAtLogin)
                .onChange(of: launchAtLogin) { _, newValue in
                    do {
                        if newValue {
                            try SMAppService.mainApp.register()
                        } else {
                            try SMAppService.mainApp.unregister()
                        }
                    } catch {
                        print("Login Error: \(error)")
                    }
                }
            
            
            Button("Reset Shortcut") {
                KeyboardShortcuts.reset(.toggleGazelle)
            }
            .frame(maxWidth: .infinity)
            
            
        }
        .formStyle(.grouped)
        
        .onAppear {
            launchAtLogin = SMAppService.mainApp.status == .enabled
        }
        
        .padding(20)
        .frame(width:400, height: 200)
    }
}

#Preview {
    SettingsView()
}
