public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PronunciationDictionaries: PronunciationDictionaries.Interface, Sendable {
        public protocol Interface {
            var addFromFile: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile { get }
            var addFromRules: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules { get }
            var download: ElevenLabsContracts4.V1.PronunciationDictionaries.Download { get }
            func get(pronunciationDictionaryId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel
            func update(
                pronunciationDictionaryId: String,
                _ request: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionaryMetadataResponseModel
            func setRules(
                pronunciationDictionaryId: String,
                _ request: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel
            func addRules(
                pronunciationDictionaryId: String,
                _ request: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel
            func removeRules(
                pronunciationDictionaryId: String,
                _ request: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.RemoveRules
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel
            func list(_ query: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionariesMetadataResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries: HTTP.Interface {}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pronunciation-dictionaries"
        \.pronunciationDictionaryId
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/pronunciation-dictionaries"
        \.pronunciationDictionaryId
        HTTP.Body.json(ElevenLabsContracts4.V1.PronunciationDictionaries.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.SetRules: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pronunciation-dictionaries"
        \.pronunciationDictionaryId
        "set-rules"
        HTTP.Body.json(ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddRules: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pronunciation-dictionaries"
        \.pronunciationDictionaryId
        "add-rules"
        HTTP.Body.json(ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.RemoveRules: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pronunciation-dictionaries"
        \.pronunciationDictionaryId
        "remove-rules"
        HTTP.Body.json(ElevenLabsContracts4.V1.PronunciationDictionaries.Request.RemoveRules.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pronunciation-dictionaries"
        HTTP.Query.form(ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var archived: Bool?
        public var name: String?

        public init(archived: Bool? = nil, name: String? = nil) {
            self.archived = archived
            self.name = name
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetRules: Hashable, Sendable, JSON.Coded {
        public var rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.Rules]

        public init(rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.Rules]) {
            self.rules = rules
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddRules: Hashable, Sendable, JSON.Coded {
        public var rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.Rules]

        public init(rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.Rules]) {
            self.rules = rules
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveRules: Hashable, Sendable, JSON.Coded {
        public var ruleStrings: [String]

        public init(ruleStrings: [String]) {
            self.ruleStrings = ruleStrings
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var sort: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.Sort?
        public var sortDirection: String?
        public var includeArchived: Bool?

        public init(
            cursor: String? = nil,
            pageSize: Int64? = nil,
            sort: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.Sort? = nil,
            sortDirection: String? = nil,
            includeArchived: Bool? = nil
        ) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.sort = sort
            self.sortDirection = sortDirection
            self.includeArchived = includeArchived
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.Rules {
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

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case pronunciationDictionaryAliasRuleRequestModel(ElevenLabs.PronunciationDictionaryAliasRuleRequestModel)
        indirect case pronunciationDictionaryPhonemeRuleRequestModel(ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.Rules {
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

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case pronunciationDictionaryAliasRuleRequestModel(ElevenLabs.PronunciationDictionaryAliasRuleRequestModel)
        indirect case pronunciationDictionaryPhonemeRuleRequestModel(ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creationTimeUnix = "creation_time_unix"
        case name
    }
}
