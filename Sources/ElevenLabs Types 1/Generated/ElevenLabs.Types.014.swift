public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultSharingGroupConfig: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var permissionLevel: ElevenLabs.DefaultSharingGroupConfig.PermissionLevel

        public init(groupId: String, permissionLevel: ElevenLabs.DefaultSharingGroupConfig.PermissionLevel) {
            self.groupId = groupId
            self.permissionLevel = permissionLevel
        }
    }
}

extension ElevenLabs.DefaultSharingGroupConfig.PermissionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DefaultSharingGroupConfig {
    public enum PermissionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case viewer
        case other(String)
    }
}
