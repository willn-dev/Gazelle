//
//  GazelleApp.swift
//  Gazelle
//
//  Created by Will N on 12/13/26.
//

import SwiftUI
import AppKit

@main
struct GazelleApp: App {
    
    
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var menuBarIcon: NSImage {
        let image = NSImage(named: "MenuBarIcon")!
        image.size = NSSize(width: 19, height: 18)
        image.isTemplate = true
        return image
    }
    
    
    
    var body: some Scene {
        Settings{
            SettingsView()
        }
        .defaultLaunchBehavior(.suppressed)
        
        
        MenuBarExtra{
            SettingsLink{
                Text("Settings")
            }
            
            Divider()
            
            Button("Quit Gazelle"){
                NSApp.terminate(nil)
            }
            
        } label: {
            Image(nsImage: menuBarIcon)
        }
        
    }
}
