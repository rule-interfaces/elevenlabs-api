public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Dubbing.Transcripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Format: Format.Interface, Sendable {
        public protocol Interface {
            func get(dubbingId: String, languageCode: String, formatType: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTranscriptsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcripts.Format: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Transcripts.Format.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/dubbing/project/{}/language/{}/transcript", "v1/dubbing/resource/{}/speaker/{}/similar-voices")
        "v1/dubbing"
        \.dubbingId
        "transcripts"
        \.languageCode
        "format"
        \.formatType
    }
}
