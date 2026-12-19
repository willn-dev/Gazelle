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
    
    
    var body: some Scene {
        Settings{
            EmptyView()
        }
      }
}
