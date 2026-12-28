public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextToSpeech: TextToSpeech.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationListResponse
            func create(_ request: ElevenLabs.TextToSpeechGenerationRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationCreateResponse
            func get(generationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/text-to-speech"
        HTTP.Query.form(ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/flows/text-to-speech"
        HTTP.Body.json(ElevenLabs.TextToSpeechGenerationRequest.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/text-to-speech"
        \.generationId
    }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var status: ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.Status?
        public var modelId: String?

        public init(cursor: String? = nil, pageSize: Int64? = nil, status: ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.Status? = nil, modelId: String? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.status = status
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case generating
        case completed
        case failed
    }
}
