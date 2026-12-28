public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceAccessInfo: Hashable, Sendable, JSON.Coded {
        public var isCreator: Bool
        public var creatorName: String
        public var creatorEmail: String
        public var role: ElevenLabs.ResourceAccessInfo.Role
        public var anonymousAccessLevelOverride: ElevenLabs.ResourceAccessInfo.AnonymousAccessLevelOverride?
        public var accessSource: ElevenLabs.ResourceAccessInfo.AccessSource?

        public init(
            isCreator: Bool,
            creatorName: String,
            creatorEmail: String,
            role: ElevenLabs.ResourceAccessInfo.Role,
            anonymousAccessLevelOverride: ElevenLabs.ResourceAccessInfo.AnonymousAccessLevelOverride? = nil,
            accessSource: ElevenLabs.ResourceAccessInfo.AccessSource? = nil
        ) {
            self.isCreator = isCreator
            self.creatorName = creatorName
            self.creatorEmail = creatorEmail
            self.role = role
            self.anonymousAccessLevelOverride = anonymousAccessLevelOverride
            self.accessSource = accessSource
        }
    }
}

extension ElevenLabs.ResourceAccessInfo.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResourceAccessInfo.AnonymousAccessLevelOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResourceAccessInfo.AccessSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "creator": .creator
            case "explicit": .explicit
            case "workspace_admin": .workspaceAdmin
            case "workspace_default": .workspaceDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creator: "creator"
        case .explicit: "explicit"
        case .workspaceAdmin: "workspace_admin"
        case .workspaceDefault: "workspace_default"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResourceAccessInfo {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabs.ResourceAccessInfo {
    public enum AnonymousAccessLevelOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabs.ResourceAccessInfo {
    public enum AccessSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creator
        case explicit
        case workspaceAdmin
        case workspaceDefault
        case other(String)
    }
}
