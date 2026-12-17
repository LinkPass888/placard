import Foundation

// The app itself needs iOS/iPadOS 18 or later. The supported range then
// follows the selected sandbox escape: hotd0g covers iOS 15.0 – 27.3 (RC),
// worse_query needs iOS 26 or later. Access is still checked when acquiring
// a lease.
enum SystemCompatibility {
    static var isSupported: Bool {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        guard version.majorVersion >= 18 else { return false }
        return SandboxAccess.backend.isSupported(on: version)
    }

    static var supportedRangeDescription: String {
        SandboxAccess.backend.systemRequirement
    }
}
