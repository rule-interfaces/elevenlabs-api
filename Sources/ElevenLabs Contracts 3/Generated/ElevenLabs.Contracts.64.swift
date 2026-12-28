public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resource: Resource.Interface, Sendable {
        public protocol Interface {
            var speaker: ElevenLabsContracts3.V1.Dubbing.Resource.Speaker { get }
            var segment: ElevenLabsContracts3.V1.Dubbing.Resource.Segment { get }
            var render: ElevenLabsContracts3.V1.Dubbing.Resource.Render { get }
            func get(dubbingId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingResource
            func language(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Request.Language) async throws(ElevenLabs.Failure) -> ElevenLabs.LanguageAddedResponse
            func migrateSegments(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Request.MigrateSegments) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentMigrationResponse
            func transcribe(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Request.Transcribe) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentTranscriptionResponse
            func translate(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Request.Translate) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentTranslationResponse
            func dub(dubbingId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Request.Dub) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentDubResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/resource"
        \.dubbingId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Language: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "language"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Request.Language.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.MigrateSegments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "migrate-segments"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Request.MigrateSegments.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Transcribe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "transcribe"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Request.Transcribe.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Translate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "translate"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Request.Translate.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Dub: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "dub"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Request.Dub.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Language: Hashable, Sendable, JSON.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrateSegments: Hashable, Sendable, JSON.Coded {
        public var segmentIds: [String]
        public var speakerId: String

        public init(segmentIds: [String], speakerId: String) {
            self.segmentIds = segmentIds
            self.speakerId = speakerId
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcribe: Hashable, Sendable, JSON.Coded {
        public var segments: [String]

        public init(segments: [String]) {
            self.segments = segments
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translate: Hashable, Sendable, JSON.Coded {
        public var segments: [String]
        public var languages: [String]?

        public init(segments: [String], languages: [String]? = nil) {
            self.segments = segments
            self.languages = languages
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dub: Hashable, Sendable, JSON.Coded {
        public var segments: [String]
        public var languages: [String]?

        public init(segments: [String], languages: [String]? = nil) {
            self.segments = segments
            self.languages = languages
        }
    }
}
