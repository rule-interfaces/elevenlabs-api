public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accents: Accents.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts3.V1.Voices.Accents.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoiceAccentsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Accents: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Accents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/accents"
        HTTP.Query.form(ElevenLabsContracts3.V1.Voices.Accents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Accents {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Accents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var language: String?
        public var modelId: String?

        public init(language: String? = nil, modelId: String? = nil) {
            self.language = language
            self.modelId = modelId
        }
    }
}
