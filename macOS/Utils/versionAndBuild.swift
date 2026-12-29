import Foundation

extension Bundle {
    static var versionAndBuild: String {
        "v\(Bundle.version ?? "?") (\(Bundle.build ?? "?"))"
    }
}
