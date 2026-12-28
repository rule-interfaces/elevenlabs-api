public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regenerate: Regenerate.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                languageId: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingRegenerateResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/project"
        \.projectId
        "language"
        \.languageId
        "transcript/regenerate"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var segmentIds: [String]?

        public init(segmentIds: [String]? = nil) {
            self.segmentIds = segmentIds
        }
    }
}
