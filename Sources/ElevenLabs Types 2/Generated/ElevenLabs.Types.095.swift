public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryVersionResponseModel: Hashable, Sendable, JSON.Coded {
        public var versionId: String
        public var versionRulesNum: Int64
        public var pronunciationDictionaryId: String
        public var dictionaryName: String
        public var versionName: String
        public var createdBy: String
        public var creationTimeUnix: Int64
        public var permissionOnResource: ElevenLabs.PronunciationDictionaryVersionResponseModel.PermissionOnResource?
        public var archivedTimeUnix: Int64?

        public init(
            versionId: String,
            versionRulesNum: Int64,
            pronunciationDictionaryId: String,
            dictionaryName: String,
            versionName: String,
            createdBy: String,
            creationTimeUnix: Int64,
            permissionOnResource: ElevenLabs.PronunciationDictionaryVersionResponseModel.PermissionOnResource? = nil,
            archivedTimeUnix: Int64? = nil
        ) {
            self.versionId = versionId
            self.versionRulesNum = versionRulesNum
            self.pronunciationDictionaryId = pronunciationDictionaryId
            self.dictionaryName = dictionaryName
            self.versionName = versionName
            self.createdBy = createdBy
            self.creationTimeUnix = creationTimeUnix
            self.permissionOnResource = permissionOnResource
            self.archivedTimeUnix = archivedTimeUnix
        }
    }
}

extension ElevenLabs.PronunciationDictionaryVersionResponseModel.PermissionOnResource {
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

extension ElevenLabs.PronunciationDictionaryVersionResponseModel {
    public enum PermissionOnResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
