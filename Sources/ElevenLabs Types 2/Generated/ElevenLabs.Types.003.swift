public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserVoiceCollectionResponseModel: Hashable, Sendable, JSON.Coded {
        public var collectionId: String
        public var title: String
        public var icon: String
        public var permissionOnResource: ElevenLabs.UserVoiceCollectionResponseModel.PermissionOnResource

        public init(collectionId: String, title: String, icon: String, permissionOnResource: ElevenLabs.UserVoiceCollectionResponseModel.PermissionOnResource) {
            self.collectionId = collectionId
            self.title = title
            self.icon = icon
            self.permissionOnResource = permissionOnResource
        }
    }
}

extension ElevenLabs.UserVoiceCollectionResponseModel.PermissionOnResource {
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

extension ElevenLabs.UserVoiceCollectionResponseModel {
    public enum PermissionOnResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
