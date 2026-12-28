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
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func update(
                projectId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingBulkSourceSegmentUpdateResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/dubbing/project"
        \.projectId
        "transcript/segments"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var segments: [String: ElevenLabs.DubbingSegmentUpdateRequest]

        public init(segments: [String: ElevenLabs.DubbingSegmentUpdateRequest]) {
            self.segments = segments
        }
    }
}
