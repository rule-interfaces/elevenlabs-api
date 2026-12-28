import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PronunciationRules: PronunciationRules.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPronunciationRulesResponse
            func replace(
                _ headers: ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPronunciationRulesResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/pronunciation-rules"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/pronunciation-rules"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [ElevenLabs.ReceptionPronunciationRule]

        public init(rules: [ElevenLabs.ReceptionPronunciationRule]) {
            self.rules = rules
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
