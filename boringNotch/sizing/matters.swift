//
//  sizeMatters.swift
//  boringNotch
//
//  Created by Harsh Vardhan  Goswami  on 05/08/24.
//

import Defaults
import Foundation
import SwiftUI

let downloadSneakSize: CGSize = .init(width: 65, height: 1)
let batterySneakSize: CGSize = .init(width: 160, height: 1)

let shadowPadding: CGFloat = 20
let openNotchSize: CGSize = .init(width: 640, height: 190)
// Dynamic Island Air (2017 MacBook Air, no notch): the island floats below the
// menu bar instead of fusing with the top edge. floatingTopOffset is the gap
// between the menu bar's bottom edge and the pill's top edge; the shadow
// insets reserve transparent window area so the drop shadow renders on all
// sides instead of clipping at the window bounds.
let floatingTopOffset: CGFloat = 10
let islandShadowInset: CGFloat = 12
let islandSideShadowInset: CGFloat = 16
let windowSize: CGSize = .init(
    width: openNotchSize.width + 2 * islandSideShadowInset,
    height: openNotchSize.height + islandShadowInset + shadowPadding
)
// Full corner radius on every corner (floating pill, no notch fusion):
// closed is a true pill at the 32pt closed height, opened matches mockup 5.
let cornerRadiusInsets: (opened: (top: CGFloat, bottom: CGFloat), closed: (top: CGFloat, bottom: CGFloat)) = (opened: (top: 24, bottom: 24), closed: (top: 16, bottom: 16))

/// Menu bar height for a screen (0 in full screen, where visibleFrame
/// reaches the top edge). Falls back to the Monterey non-notch height.
func menuBarHeight(on screen: NSScreen?) -> CGFloat {
    guard let screen else { return 24 }
    return max(0, screen.frame.maxY - screen.visibleFrame.maxY)
}

/// Origin adjustment that detaches the island window from the top edge:
/// window top sits (menuBar + floatingTopOffset - islandShadowInset) below
/// the screen top, so the pill itself starts floatingTopOffset below the
/// menu bar. Horizontal centring is the caller's, unchanged.
func floatingIslandOrigin(_ point: NSPoint, windowSize size: NSSize) -> NSPoint {
    let topCentre = NSPoint(x: point.x + size.width / 2, y: point.y + size.height - 1)
    let screen = NSScreen.screens.first { $0.frame.contains(topCentre) } ?? NSScreen.main
    let drop = menuBarHeight(on: screen) + floatingTopOffset - islandShadowInset
    return NSPoint(x: point.x, y: point.y - drop)
}

enum MusicPlayerImageSizes {
    static let cornerRadiusInset: (opened: CGFloat, closed: CGFloat) = (opened: 13.0, closed: 4.0)
    static let size = (opened: CGSize(width: 90, height: 90), closed: CGSize(width: 20, height: 20))
}

@MainActor func getScreenFrame(_ screenUUID: String? = nil) -> CGRect? {
    var selectedScreen = NSScreen.main

    if let uuid = screenUUID {
        selectedScreen = NSScreen.screen(withUUID: uuid)
    }
    
    if let screen = selectedScreen {
        return screen.frame
    }
    
    return nil
}

@MainActor func getClosedNotchSize(screenUUID _: String? = nil) -> CGSize {
    // Dynamic Island Air: the target display has no notch, so non-notch
    // geometry is forced unconditionally (upstream branched on
    // safeAreaInsets / auxiliaryTop*Area; dropping those reads also keeps
    // this file Monterey-safe). Height floors at 32 so the closed pill
    // keeps its full 16pt corner radius instead of matching the 24pt
    // menu bar.
    let notchHeight = max(Defaults[.nonNotchHeight], 32)
    return .init(width: 185, height: notchHeight)
}
