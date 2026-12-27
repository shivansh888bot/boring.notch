//
//  Color+AccentColor.swift
//  boringNotch
//
//  Created by Alexander on 2025-10-24.
//

import SwiftUI
import Defaults

extension Color {
    // Deep Cabernet (Sir's accent, sampled from mockup 5-cabernet.png):
    // deep wine for fills, brighter highlight for waveform/progress/border.
    // The island body stays black.
    static let cabernetDeep = Color(red: 0x80 / 255, green: 0x14 / 255, blue: 0x2A / 255) // #80142A
    static let cabernetHighlight = Color(red: 0xC4 / 255, green: 0x3C / 255, blue: 0x58 / 255) // #C43C58

    static var effectiveAccent: Color {
        if Defaults[.useCustomAccentColor],
           let colorData = Defaults[.customAccentColorData],
           let nsColor = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSColor.self, from: colorData) {
            return Color(nsColor: nsColor)
        }
        // Fork default accent is Deep Cabernet, not the system accent.
        // A custom colour chosen in Settings still wins (above).
        return .cabernetHighlight
    }
    
    /// Returns a darker version of the accent color suitable for backgrounds
    static var effectiveAccentBackground: Color {
        if Defaults[.useCustomAccentColor],
           let colorData = Defaults[.customAccentColorData],
           let nsColor = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSColor.self, from: colorData) {
            return Color(nsColor: nsColor.withSystemEffect(.disabled))
        }
        return Color.effectiveAccent.opacity(0.25)
    }
}

extension NSColor {
    static let cabernetDeep = NSColor(red: 0x80 / 255, green: 0x14 / 255, blue: 0x2A / 255, alpha: 1) // #80142A
    static let cabernetHighlight = NSColor(red: 0xC4 / 255, green: 0x3C / 255, blue: 0x58 / 255, alpha: 1) // #C43C58

    static var effectiveAccent: NSColor {
        if Defaults[.useCustomAccentColor],
           let colorData = Defaults[.customAccentColorData],
           let nsColor = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSColor.self, from: colorData) {
            return nsColor
        }
        return .cabernetHighlight
    }
    
    /// Returns a darker version of the accent color as NSColor suitable for backgrounds
    static var effectiveAccentBackground: NSColor {
        if Defaults[.useCustomAccentColor],
           let colorData = Defaults[.customAccentColorData],
           let nsColor = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSColor.self, from: colorData) {
            return nsColor.withSystemEffect(.disabled)
        }
        return NSColor.cabernetHighlight.withAlphaComponent(0.25)
    }
}
