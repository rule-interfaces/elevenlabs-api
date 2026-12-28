public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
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
    public struct SpeechEngine: SpeechEngine.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListSpeechEnginesResponse
            func create(_ request: ElevenLabsContracts4.V1.SpeechEngine.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse
            func get(speechEngineId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse
            func update(speechEngineId: String, _ request: ElevenLabsContracts4.V1.SpeechEngine.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse
            func delete(speechEngineId: String) async throws(ElevenLabs.Failure)
            func duplicate(speechEngineId: String, _ request: ElevenLabs.DuplicateSpeechEngineRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SpeechEngine.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/speech-engine"
        HTTP.Query.form(ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/speech-engine"
        HTTP.Body.json(ElevenLabsContracts4.V1.SpeechEngine.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/speech-engine"
        \.speechEngineId
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/speech-engine"
        \.speechEngineId
        HTTP.Body.json(ElevenLabsContracts4.V1.SpeechEngine.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/speech-engine"
        \.speechEngineId
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/speech-engine"
        \.speechEngineId
        "duplicate"
        HTTP.Body.json(ElevenLabs.DuplicateSpeechEngineRequest.self)
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var sortDirection: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortDirection?
        public var sortBy: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortBy?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            search: String? = nil,
            sortDirection: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortDirection? = nil,
            sortBy: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortBy? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.search = search
            self.sortDirection = sortDirection
            self.sortBy = sortBy
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var speechEngine: ElevenLabs.SpeechEngineConfig
        public var name: String?
        public var asr: ElevenLabs.ASRConversationalConfig?
        public var tts: ElevenLabs.TTSConversationalConfigInput?
        public var turn: ElevenLabs.BaseTurnConfig?
        public var vad: ElevenLabs.VADConfig?
        public var conversation: ElevenLabs.ConversationConfigInput?
        public var privacy: ElevenLabs.PrivacyConfigInput?
        public var callLimits: ElevenLabs.AgentCallLimits?
        public var auth: ElevenLabs.SpeechEngineAuthConfig?
        public var language: String?
        public var cascadeTimeoutSeconds: Double?
        public var tags: [String]?
        public var overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig?

        @inline(never)
        public init(
            speechEngine: ElevenLabs.SpeechEngineConfig,
            name: String? = nil,
            asr: ElevenLabs.ASRConversationalConfig? = nil,
            tts: ElevenLabs.TTSConversationalConfigInput? = nil,
            turn: ElevenLabs.BaseTurnConfig? = nil,
            vad: ElevenLabs.VADConfig? = nil,
            conversation: ElevenLabs.ConversationConfigInput? = nil,
            privacy: ElevenLabs.PrivacyConfigInput? = nil,
            callLimits: ElevenLabs.AgentCallLimits? = nil,
            auth: ElevenLabs.SpeechEngineAuthConfig? = nil,
            language: String? = nil,
            cascadeTimeoutSeconds: Double? = nil,
            tags: [String]? = nil,
            overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig? = nil
        ) {
            self.speechEngine = speechEngine
            self.name = name
            self.asr = asr
            self.tts = tts
            self.turn = turn
            self.vad = vad
            self.conversation = conversation
            self.privacy = privacy
            self.callLimits = callLimits
            self.auth = auth
            self.language = language
            self.cascadeTimeoutSeconds = cascadeTimeoutSeconds
            self.tags = tags
            self.overrides = overrides
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var speechEngine: ElevenLabs.SpeechEngineConfig?
        public var asr: ElevenLabs.ASRConversationalConfig?
        public var tts: ElevenLabs.TTSConversationalConfigInput?
        public var turn: ElevenLabs.BaseTurnConfig?
        public var vad: ElevenLabs.VADConfig?
        public var conversation: ElevenLabs.ConversationConfigInput?
        public var privacy: ElevenLabs.PrivacyConfigInput?
        public var callLimits: ElevenLabs.AgentCallLimits?
        public var auth: ElevenLabs.SpeechEngineAuthConfig?
        public var language: String?
        public var cascadeTimeoutSeconds: Double?
        public var tags: [String]?
        public var overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig?

        @inline(never)
        public init(
            name: String? = nil,
            speechEngine: ElevenLabs.SpeechEngineConfig? = nil,
            asr: ElevenLabs.ASRConversationalConfig? = nil,
            tts: ElevenLabs.TTSConversationalConfigInput? = nil,
            turn: ElevenLabs.BaseTurnConfig? = nil,
            vad: ElevenLabs.VADConfig? = nil,
            conversation: ElevenLabs.ConversationConfigInput? = nil,
            privacy: ElevenLabs.PrivacyConfigInput? = nil,
            callLimits: ElevenLabs.AgentCallLimits? = nil,
            auth: ElevenLabs.SpeechEngineAuthConfig? = nil,
            language: String? = nil,
            cascadeTimeoutSeconds: Double? = nil,
            tags: [String]? = nil,
            overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig? = nil
        ) {
            self.name = name
            self.speechEngine = speechEngine
            self.asr = asr
            self.tts = tts
            self.turn = turn
            self.vad = vad
            self.conversation = conversation
            self.privacy = privacy
            self.callLimits = callLimits
            self.auth = auth
            self.language = language
            self.cascadeTimeoutSeconds = cascadeTimeoutSeconds
            self.tags = tags
            self.overrides = overrides
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case callCount7D = "call_count_7d"
    }
}
