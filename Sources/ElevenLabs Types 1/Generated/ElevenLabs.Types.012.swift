public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPronunciationDictionaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdBy: String
        public var creationTimeUnix: Int64
        public var versionId: String
        public var versionRulesNum: Int64
        public var description: String?
        public var permissionOnResource: ElevenLabs.AddPronunciationDictionaryResponseModel.PermissionOnResource?

        public init(
            id: String,
            name: String,
            createdBy: String,
            creationTimeUnix: Int64,
            versionId: String,
            versionRulesNum: Int64,
            description: String? = nil,
            permissionOnResource: ElevenLabs.AddPronunciationDictionaryResponseModel.PermissionOnResource? = nil
        ) {
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.creationTimeUnix = creationTimeUnix
            self.versionId = versionId
            self.versionRulesNum = versionRulesNum
            self.description = description
            self.permissionOnResource = permissionOnResource
        }
    }
}

extension ElevenLabs.AddPronunciationDictionaryResponseModel.PermissionOnResource {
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

extension ElevenLabs.AddPronunciationDictionaryResponseModel {
    public enum PermissionOnResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
