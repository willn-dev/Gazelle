//
//  PanelControl.swift
//  Gazelle
//
//  Created by Will N on 12/18/26.
//

import AppKit
import SwiftUI
import KeyboardShortcuts


extension KeyboardShortcuts.Name {
    static let toggleGazelle = Self(
        "toggleGazelle",
        initial: .init(.space, modifiers:[.option])
    )
}



class SearchPanel: NSPanel {
    override var canBecomeKey: Bool {
        return true
    }
    
    override var canBecomeMain: Bool {
        return false
    }
}



class PanelControl: NSObject {
    var panel: NSPanel!
    
    override init() {
        super.init()
        
        panel = SearchPanel(
            contentRect: NSRect(x: 0, y: 0, width: 686, height: 100),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.isFloatingPanel = true
        panel.level = .floating
        panel.hidesOnDeactivate = false
        panel.contentView = NSHostingView(
            rootView: ContentView(onSearchSubmitted: {[weak self] in self?.hide()
            })
        )
    }
    
    func show() {
        guard let screen = NSScreen.main else { return }
        
        let screenFrame = screen.frame
        let panelFrame = panel.frame
        
        let x = screenFrame.midX - panelFrame.width / 2
        let y = screenFrame.midY - panelFrame.height / 2
        
        panel.setFrameOrigin(NSPoint(x: x, y: y))
        
        panel.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)    }
    
    func hide(){
        panel.orderOut(nil)
    }
    
    func toggle(){
        if panel.isVisible {
            hide()
        }else {
            show()
        }
    }
    
}
