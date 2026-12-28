public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segment: Segment.Interface, Sendable {
        public protocol Interface {
            func update(
                projectId: String,
                segmentId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceSegmentUpdateResponse
            func delete(projectId: String, segmentId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTranscriptRevisionResponse
            func create(
                projectId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceSegmentUpdateResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/dubbing/project"
        \.projectId
        "transcript/segment"
        \.segmentId
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dubbing/project"
        \.projectId
        "transcript/segment"
        \.segmentId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/project"
        \.projectId
        "transcript/segment"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var speakerId: String?
        public var startS: Double?
        public var endS: Double?

        public init(text: String? = nil, speakerId: String? = nil, startS: Double? = nil, endS: Double? = nil) {
            self.text = text
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var speakerId: String
        public var startS: Double
        public var endS: Double

        public init(text: String, speakerId: String, startS: Double, endS: Double) {
            self.text = text
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
        }
    }
}
