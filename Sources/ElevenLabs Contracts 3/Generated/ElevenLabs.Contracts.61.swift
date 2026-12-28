public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speaker: Speaker.Interface, Sendable {
        public protocol Interface {
            var similarVoices: ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices { get }
            func segment(
                dubbingId: String,
                speakerId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Segment
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentCreateResponse
            func update(
                dubbingId: String,
                speakerId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerUpdatedResponse
            func create(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerCreatedResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Segment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "speaker"
        \.speakerId
        "segment"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Segment.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/dubbing/resource"
        \.dubbingId
        "speaker"
        \.speakerId
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "speaker"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public var startTime: Double
        public var endTime: Double
        public var text: String?
        public var translations: [String: String]?

        public init(startTime: Double, endTime: Double, text: String? = nil, translations: [String: String]? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.text = text
            self.translations = translations
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var speakerName: String?
        public var voiceId: String?
        public var voiceStability: Double?
        public var voiceSimilarity: Double?
        public var voiceStyle: Double?
        public var languages: [String]?

        public init(speakerName: String? = nil, voiceId: String? = nil, voiceStability: Double? = nil, voiceSimilarity: Double? = nil, voiceStyle: Double? = nil, languages: [String]? = nil) {
            self.speakerName = speakerName
            self.voiceId = voiceId
            self.voiceStability = voiceStability
            self.voiceSimilarity = voiceSimilarity
            self.voiceStyle = voiceStyle
            self.languages = languages
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var speakerName: String?
        public var voiceId: String?
        public var voiceStability: Double?
        public var voiceSimilarity: Double?
        public var voiceStyle: Double?

        public init(speakerName: String? = nil, voiceId: String? = nil, voiceStability: Double? = nil, voiceSimilarity: Double? = nil, voiceStyle: Double? = nil) {
            self.speakerName = speakerName
            self.voiceId = voiceId
            self.voiceStability = voiceStability
            self.voiceSimilarity = voiceSimilarity
            self.voiceStyle = voiceStyle
        }
    }
}
