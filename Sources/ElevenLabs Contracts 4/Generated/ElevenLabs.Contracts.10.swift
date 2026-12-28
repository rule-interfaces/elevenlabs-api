public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.PronunciationDictionaries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddFromRules: AddFromRules.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddPronunciationDictionaryResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules: HTTP.Interface {}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pronunciation-dictionaries/add-from-rules"
        HTTP.Body.json(ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.Rules]
        public var name: String
        public var description: String?
        public var workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.WorkspaceAccess?

        public init(
            rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.Rules],
            name: String,
            description: String? = nil,
            workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.WorkspaceAccess? = nil
        ) {
            self.rules = rules
            self.name = name
            self.description = description
            self.workspaceAccess = workspaceAccess
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.Rules {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phoneme") {
                    return .pronunciationDictionaryPhonemeRuleRequestModel(try ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("alias") {
                    return .pronunciationDictionaryAliasRuleRequestModel(try ElevenLabs.PronunciationDictionaryAliasRuleRequestModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pronunciationDictionaryAliasRuleRequestModel(let value): try ElevenLabs.PronunciationDictionaryAliasRuleRequestModel.coder.json(value)
                case .pronunciationDictionaryPhonemeRuleRequestModel(let value): try ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.WorkspaceAccess {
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

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case pronunciationDictionaryAliasRuleRequestModel(ElevenLabs.PronunciationDictionaryAliasRuleRequestModel)
        indirect case pronunciationDictionaryPhonemeRuleRequestModel(ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create {
    public enum WorkspaceAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
