public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultSharingGroupResponseModel: Hashable, Sendable, JSON.Coded {
        public var group: ElevenLabs.WorkspaceGroupResponseModel
        public var permissionLevel: ElevenLabs.DefaultSharingGroupResponseModel.PermissionLevel

        public init(group: ElevenLabs.WorkspaceGroupResponseModel, permissionLevel: ElevenLabs.DefaultSharingGroupResponseModel.PermissionLevel) {
            self.group = group
            self.permissionLevel = permissionLevel
        }
    }
}

extension ElevenLabs.DefaultSharingGroupResponseModel.PermissionLevel {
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

extension ElevenLabs.DefaultSharingGroupResponseModel {
    public enum PermissionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case viewer
        case other(String)
    }
}
