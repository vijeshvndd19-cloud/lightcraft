import Foundation
import LightCraftFFI

enum LightCraftBridge {
    static func engineVersion() -> String {
        guard let ptr = lightcraft_ios_version() else {
            return "Unknown"
        }
        defer { lightcraft_ios_free_string(ptr) }
        return String(cString: ptr)
    }
}
