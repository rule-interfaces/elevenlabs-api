public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Dubbing.Project.Language {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            var segment: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment { get }
            var segments: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments { get }
            var regenerate: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate { get }
            func get(projectId: String, languageId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTargetTranscriptResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        \.projectId
        "language"
        \.languageId
        "transcript"
    }
}
