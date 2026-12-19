//
//  AppDelegate.swift
//  Gazelle
//
//  Created by Will N on 12/18/26.
//


import AppKit
import KeyboardShortcuts


class AppDelegate: NSObject, NSApplicationDelegate {
    private let panelControl = PanelControl()
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        KeyboardShortcuts.onKeyUp(for: .toggleGazelle) { [weak self] in
            self?.panelControl.toggle()
        }
        
    }
}
