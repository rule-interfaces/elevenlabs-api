public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPronunciationDictionaryMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var latestVersionId: String
        public var latestVersionRulesNum: Int64
        public var name: String
        public var createdBy: String
        public var creationTimeUnix: Int64
        public var permissionOnResource: ElevenLabs.GetPronunciationDictionaryMetadataResponseModel.PermissionOnResource?
        public var archivedTimeUnix: Int64?
        public var description: String?

        public init(
            id: String,
            latestVersionId: String,
            latestVersionRulesNum: Int64,
            name: String,
            createdBy: String,
            creationTimeUnix: Int64,
            permissionOnResource: ElevenLabs.GetPronunciationDictionaryMetadataResponseModel.PermissionOnResource? = nil,
            archivedTimeUnix: Int64? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.latestVersionId = latestVersionId
            self.latestVersionRulesNum = latestVersionRulesNum
            self.name = name
            self.createdBy = createdBy
            self.creationTimeUnix = creationTimeUnix
            self.permissionOnResource = permissionOnResource
            self.archivedTimeUnix = archivedTimeUnix
            self.description = description
        }
    }
}

extension ElevenLabs.GetPronunciationDictionaryMetadataResponseModel.PermissionOnResource {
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

extension ElevenLabs.GetPronunciationDictionaryMetadataResponseModel {
    public enum PermissionOnResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
