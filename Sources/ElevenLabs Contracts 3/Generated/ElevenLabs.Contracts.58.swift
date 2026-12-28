public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Dubbing.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            var segment: ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment { get }
            var segments: ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments { get }
            func get(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceTranscriptResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        \.projectId
        "transcript"
    }
}
