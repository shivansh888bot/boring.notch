//
//  BoringNotchWindow.swift
//  boringNotch
//
//  Created by Harsh Vardhan  Goswami  on 06/08/24.
//

import Cocoa

class BoringNotchWindow: NSPanel {
    override init(
        contentRect: NSRect,
        styleMask: NSWindow.StyleMask,
        backing: NSWindow.BackingStoreType,
        defer flag: Bool
    ) {
        super.init(
            contentRect: contentRect,
            styleMask: styleMask,
            backing: backing,
            defer: flag
        )
        
        isFloatingPanel = true
        isOpaque = false
        titleVisibility = .hidden
        titlebarAppearsTransparent = true
        backgroundColor = .clear
        isMovable = false
        
        collectionBehavior = [
            .fullScreenAuxiliary,
            .stationary,
            .canJoinAllSpaces,
            .ignoresCycle,
        ]
        
        isReleasedWhenClosed = false
        // NSPanel fallback level (SkyLight private API is unverified on
        // Monterey): above the status bar, joins every Space, never
        // activates. The pill floats below the menu bar, so it no longer
        // needs to sit above the menu bar itself.
        level = .statusBar + 1
        hasShadow = false
        appearance = NSAppearance(named: .darkAqua)
    }

    override func setFrameOrigin(_ point: NSPoint) {
        // Detach from the top edge: float below the menu bar (see
        // floatingIslandOrigin in sizing/matters.swift). Callers compute
        // the origin from the screen frame, so repeated calls don't drift.
        super.setFrameOrigin(floatingIslandOrigin(point, windowSize: frame.size))
    }
    
    override var canBecomeKey: Bool {
        false
    }
    
    override var canBecomeMain: Bool {
        false
    }
}
