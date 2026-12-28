public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segment: Segment.Interface, Sendable {
        public protocol Interface {
            func update(
                projectId: String,
                languageId: String,
                segmentId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTargetSegmentUpdateResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/dubbing/project"
        \.projectId
        "language"
        \.languageId
        "transcript/segment"
        \.segmentId
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var translation: String?

        public init(translation: String? = nil) {
            self.translation = translation
        }
    }
}
