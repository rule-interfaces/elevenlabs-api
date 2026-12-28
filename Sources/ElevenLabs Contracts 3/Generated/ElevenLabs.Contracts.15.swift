public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Voices.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edit: Edit.Interface, Sendable {
        public protocol Interface {
            func create(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Settings.Edit.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.EditVoiceSettingsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Settings.Edit: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Settings.Edit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/voices/add/{}/{}")
        "v1/voices"
        \.voiceId
        "settings/edit"
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Settings.Edit.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Settings.Edit {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Settings.Edit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var stability: Double?
        public var useSpeakerBoost: Bool?
        public var similarityBoost: Double?
        public var style: Double?
        public var speed: Double?
        public var cloneStrength: Double?

        public init(stability: Double? = nil, useSpeakerBoost: Bool? = nil, similarityBoost: Double? = nil, style: Double? = nil, speed: Double? = nil, cloneStrength: Double? = nil) {
            self.stability = stability
            self.useSpeakerBoost = useSpeakerBoost
            self.similarityBoost = similarityBoost
            self.style = style
            self.speed = speed
            self.cloneStrength = cloneStrength
        }
    }
}
