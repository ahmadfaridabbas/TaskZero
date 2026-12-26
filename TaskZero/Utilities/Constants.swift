import Foundation
import SwiftUI
import AppKit

enum TaskZeroPalette {
    // Quiet monochrome surfaces keep the process data legible without competing
    // with status colors. The dark appearance uses near-black layers and clean
    // white accents; light mode stays paper-white rather than tinted gray.
    static let ink = adaptive(light: 0x111315, dark: 0xF7F8F9)
    static let deepBrown = adaptive(light: 0xF5F6F7, dark: 0x101214)
    static let cocoa = adaptive(light: 0xE9EBED, dark: 0x1B1E21)
    static let warmTaupe = adaptive(light: 0x454A50, dark: 0xD7DADD)
    static let cream = adaptive(light: 0x17191B, dark: 0xF7F8F9)

    static let canvas = adaptive(light: 0xFFFFFF, dark: 0x0B0D0F)
    static let surface = adaptive(light: 0xF7F8F9, dark: 0x15181B)
    static let primaryText = adaptive(light: 0x17191B, dark: 0xF7F8F9)
    static let secondaryText = adaptive(light: 0x5F656B, dark: 0xA9AFB5)
    static let mutedText = adaptive(light: 0x777E84, dark: 0x777E84)
    static let accent = adaptive(light: 0x30353A, dark: 0xE4E7E9)
    static let accentHighlight = adaptive(light: 0x202428, dark: 0xFFFFFF)
    static let success = adaptive(light: 0x287B58, dark: 0x45C77A)
    static let warning = adaptive(light: 0x8A6F46, dark: 0xD0B78F)
    static let failure = adaptive(light: 0x914F4F, dark: 0xD69A9A)
    static let separator = adaptive(light: 0xE2E5E7, dark: 0x2A2F34)

    private static func adaptive(light: UInt32, dark: UInt32) -> Color {
        Color(nsColor: NSColor(name: nil) { appearance in
            let hex = appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? dark : light
            return NSColor(
                calibratedRed: CGFloat((hex >> 16) & 0xFF) / 255,
                green: CGFloat((hex >> 8) & 0xFF) / 255,
                blue: CGFloat(hex & 0xFF) / 255,
                alpha: 1
            )
        })
    }
}

enum TaskZeroConstants {
    static let bundleIdentifier = "net.ahmadfaridabbas.TaskZero"
    static let productName = "TaskZero"
    static let tagline = "One click. Zero clutter."
    static let minimumSystemVersion = "macOS 13.0 or later"
    static let historyLimit = 20
    static let preferencesKey = "taskzero.preferences"
    static let historyKey = "taskzero.cleanup-history"
    static let notificationCategory = "TASKZERO_CLEANUP"

    static let protectedProcessNames: Set<String> = [
        "launchd",
        "kernel_task",
        "kernelmanagerd",
        "WindowServer",
        "loginwindow",
        "Finder",
        "Dock",
        "SystemUIServer",
        "ControlCenter",
        "NotificationCenter",
        "UserEventAgent",
        "runningboardd",
        "trustd",
        "securityd",
        "coreservicesd",
        "lsd",
        "cfprefsd",
        "distnoted",
        "opendirectoryd",
        "notifyd",
        "configd",
        "mDNSResponder",
        "networkserviceproxy",
        "nesessionmanager",
        "airportd",
        "sharingd",
        "coreaudiod",
        "audioaccessoryd",
        "bluetoothd",
        "usbd",
        "diskarbitrationd",
        "powerd",
        "logd",
        "syslogd",
        "mds",
        "mdworker",
        "fseventsd",
        "backupd",
        "screencaptureui"
    ]

    static let protectedPathPrefixes = [
        "/System/",
        "/usr/libexec/",
        "/usr/sbin/",
        "/sbin/",
        "/bin/",
        "/usr/bin/",
        "/library/apple/",
        "/private/system/",
        "/private/usr/",
        "/private/etc/",
        "/private/var/db/",
        "/private/var/run/"
    ]
}

extension TimeInterval {
    var formattedDuration: String {
        if self < 1 {
            return "Less than a second"
        }
        if self < 60 {
            return String(format: "%.1f seconds", self)
        }
        return String(format: "%.0f seconds", self)
    }
}
