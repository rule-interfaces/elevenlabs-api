public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPronunciationDictionaryWithRulesResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var latestVersionId: String
        public var latestVersionRulesNum: Int64
        public var name: String
        public var createdBy: String
        public var creationTimeUnix: Int64
        public var rules: [ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.Rules]
        public var permissionOnResource: ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.PermissionOnResource?
        public var archivedTimeUnix: Int64?
        public var description: String?

        public init(
            id: String,
            latestVersionId: String,
            latestVersionRulesNum: Int64,
            name: String,
            createdBy: String,
            creationTimeUnix: Int64,
            rules: [ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.Rules],
            permissionOnResource: ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.PermissionOnResource? = nil,
            archivedTimeUnix: Int64? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.latestVersionId = latestVersionId
            self.latestVersionRulesNum = latestVersionRulesNum
            self.name = name
            self.createdBy = createdBy
            self.creationTimeUnix = creationTimeUnix
            self.rules = rules
            self.permissionOnResource = permissionOnResource
            self.archivedTimeUnix = archivedTimeUnix
            self.description = description
        }
    }
}

extension ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.PermissionOnResource {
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

extension ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.Rules {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phoneme") {
                    return .pronunciationDictionaryPhonemeRuleResponseModel(try ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("alias") {
                    return .pronunciationDictionaryAliasRuleResponseModel(try ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pronunciationDictionaryAliasRuleResponseModel(let value): try ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.coder.json(value)
                case .pronunciationDictionaryPhonemeRuleResponseModel(let value): try ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel {
    public enum PermissionOnResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case pronunciationDictionaryAliasRuleResponseModel(ElevenLabs.PronunciationDictionaryAliasRuleResponseModel)
        indirect case pronunciationDictionaryPhonemeRuleResponseModel(ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel)
        case other(JSON)
    }
}
